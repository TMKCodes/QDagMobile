package main

import (
	"context"
	"encoding/binary"
	"errors"
	"fmt"
	"io"
	"net"
	"net/http"
	"strings"
	"sync"
	"time"

	"github.com/coder/websocket"
	"google.golang.org/grpc"
	"google.golang.org/grpc/credentials/insecure"
	"google.golang.org/grpc/status"
	"google.golang.org/protobuf/encoding/protowire"
)

// One WebSocket carries many gRPC streams. Every binary message starts with the stream's number
// (4 bytes, big endian) and one of these kinds. The rest is a QDAGMessage for frameData, and for
// frameEnd the error that ended the stream, or nothing. The wallet picks the numbers; its first
// frameData with a new one opens a stream.
const (
	frameData byte = 0
	frameEnd  byte = 1

	headerSize = 5
)

const (
	maxRequestSize  = 4 << 20
	maxResponseSize = 256 << 20
	maxStreams      = 256
	writeTimeout    = 60 * time.Second
	pingInterval    = 30 * time.Second
)

// allowedRequests are the fields of QDAGMessage the wallet sends. RPC has no login and can also ban
// peers, submit blocks and shut the node down, so nothing else gets through.
var allowedRequests = map[protowire.Number]string{
	1001: "getCurrentNetwork",
	1014: "getMempoolEntry",
	1020: "submitTransaction",
	1025: "getBlock",
	1035: "getBlockDagInfo",
	1049: "notifyUtxosChanged",
	1052: "getUtxosByAddresses",
	1054: "getVirtualSelectedParentBlueScore",
	1063: "getInfo",
	1065: "stopNotifyingUtxosChanged",
	1079: "getBalancesByAddresses",
	1084: "getMempoolEntriesByAddresses",
	1100: "submitTransactionReplacement",
	1106: "getFeeEstimate",
	1120: "getTransactions",
	1124: "notifyDagInfoChanged",
}

// checkRequest accepts a QDAGMessage of exactly one allowed field. A second field must not pass,
// because the node would act on the last one.
func checkRequest(message []byte) error {
	number, wireType, tagSize := protowire.ConsumeTag(message)
	if tagSize < 0 || wireType != protowire.BytesType {
		return errors.New("not a request")
	}
	_, size := protowire.ConsumeBytes(message[tagSize:])
	if size < 0 || tagSize+size != len(message) {
		return errors.New("not a single request")
	}
	if _, ok := allowedRequests[number]; !ok {
		return fmt.Errorf("request %d is not available here", number)
	}
	return nil
}

// rawCodec passes messages on as they are.
type rawCodec struct{}

func (rawCodec) Marshal(v any) ([]byte, error) { return *v.(*[]byte), nil }

func (rawCodec) Unmarshal(data []byte, v any) error {
	*v.(*[]byte) = append([]byte(nil), data...)
	return nil
}

func (rawCodec) Name() string { return "proto" }

type bridge struct {
	node        *grpc.ClientConn
	limits      *limiter
	origins     []string
	behindProxy bool
}

func newBridge(nodeAddress string, limits *limiter) (*bridge, error) {
	node, err := grpc.NewClient("passthrough:///"+nodeAddress,
		grpc.WithTransportCredentials(insecure.NewCredentials()),
		grpc.WithConnectParams(grpc.ConnectParams{MinConnectTimeout: 10 * time.Second}),
		grpc.WithDefaultCallOptions(
			grpc.ForceCodec(rawCodec{}),
			grpc.MaxCallRecvMsgSize(maxResponseSize),
			grpc.MaxCallSendMsgSize(maxRequestSize),
		))
	if err != nil {
		return nil, err
	}
	return &bridge{node: node, limits: limits}, nil
}

func (b *bridge) visitor(r *http.Request) string {
	if b.behindProxy {
		// Only the last one was added by the proxy. The visitor can make up the others.
		all := r.Header.Values("X-Forwarded-For")
		if len(all) > 0 {
			last := all[len(all)-1]
			return strings.TrimSpace(last[strings.LastIndexByte(last, ',')+1:])
		}
	}
	host, _, err := net.SplitHostPort(r.RemoteAddr)
	if err != nil {
		return r.RemoteAddr
	}
	return host
}

func (b *bridge) ServeHTTP(w http.ResponseWriter, r *http.Request) {
	release, ok := b.limits.take(b.visitor(r))
	if !ok {
		http.Error(w, "too many connections", http.StatusTooManyRequests)
		return
	}
	defer release()

	// Without origins, only pages served from this same address may connect.
	socket, err := websocket.Accept(w, r, &websocket.AcceptOptions{OriginPatterns: b.origins})
	if err != nil {
		return
	}
	defer socket.CloseNow()
	socket.SetReadLimit(maxRequestSize + headerSize)

	ctx, cancel := context.WithCancel(r.Context())
	defer cancel()
	c := &client{bridge: b, socket: socket, ctx: ctx, cancel: cancel, streams: map[uint32]*stream{}}
	go c.keepAlive()
	if err := c.read(); err != nil {
		socket.Close(websocket.StatusPolicyViolation, err.Error())
	}
}

type client struct {
	bridge *bridge
	socket *websocket.Conn
	ctx    context.Context
	cancel context.CancelFunc

	mutex   sync.Mutex
	streams map[uint32]*stream
}

type stream struct {
	cancel   context.CancelFunc
	requests chan []byte
}

// keepAlive notices visitors that are gone, and keeps proxies from closing a quiet connection.
func (c *client) keepAlive() {
	ticker := time.NewTicker(pingInterval)
	defer ticker.Stop()
	for {
		select {
		case <-c.ctx.Done():
			return
		case <-ticker.C:
			ctx, cancel := context.WithTimeout(c.ctx, writeTimeout)
			err := c.socket.Ping(ctx)
			cancel()
			if err != nil {
				c.cancel()
				return
			}
		}
	}
}

// read handles the wallet's frames until it is gone. It returns an error for a wallet that breaks
// the protocol.
func (c *client) read() error {
	for {
		kind, frame, err := c.socket.Read(c.ctx)
		if err != nil {
			return nil
		}
		if kind != websocket.MessageBinary || len(frame) < headerSize {
			return errors.New("not a frame")
		}
		id, message := binary.BigEndian.Uint32(frame), frame[headerSize:]
		switch frame[4] {
		case frameEnd:
			c.end(id)
		case frameData:
			if err := checkRequest(message); err != nil {
				c.end(id)
				c.write(id, frameEnd, []byte(err.Error()))
				continue
			}
			c.send(id, message)
		default:
			return errors.New("unknown kind of frame")
		}
	}
}

func (c *client) end(id uint32) {
	c.mutex.Lock()
	defer c.mutex.Unlock()
	if s, ok := c.streams[id]; ok {
		s.cancel()
		delete(c.streams, id)
	}
}

func (c *client) send(id uint32, message []byte) {
	c.mutex.Lock()
	s, ok := c.streams[id]
	full := !ok && len(c.streams) >= maxStreams
	if !ok && !full {
		ctx, cancel := context.WithCancel(c.ctx)
		s = &stream{cancel: cancel, requests: make(chan []byte, 4)}
		c.streams[id] = s
		go c.run(ctx, id, s)
	}
	c.mutex.Unlock()

	if !full {
		select {
		case s.requests <- message:
			return
		default:
		}
	}
	c.end(id)
	c.write(id, frameEnd, []byte("too many requests at once"))
}

// run is one gRPC stream to the node, from its first request until either side ends it.
func (c *client) run(ctx context.Context, id uint32, s *stream) {
	err := c.pipe(ctx, id, s)
	ended := ctx.Err() != nil
	s.cancel()

	c.mutex.Lock()
	// The wallet may have ended this one and used its number again.
	if c.streams[id] == s {
		delete(c.streams, id)
	}
	c.mutex.Unlock()
	if ended {
		return
	}
	reason := ""
	if err != nil {
		reason = status.Convert(err).Message()
	}
	c.write(id, frameEnd, []byte(reason))
}

func (c *client) pipe(ctx context.Context, id uint32, s *stream) error {
	node, err := c.bridge.node.NewStream(ctx,
		&grpc.StreamDesc{ClientStreams: true, ServerStreams: true}, "/protowire.RPC/MessageStream")
	if err != nil {
		return err
	}
	go func() {
		for {
			select {
			case <-ctx.Done():
				return
			case message := <-s.requests:
				// A failure also ends RecvMsg below, with the reason.
				if node.SendMsg(&message) != nil {
					return
				}
			}
		}
	}()
	for {
		var message []byte
		if err := node.RecvMsg(&message); err == io.EOF {
			return nil
		} else if err != nil {
			return err
		}
		if err := c.write(id, frameData, message); err != nil {
			return err
		}
	}
}

func (c *client) write(id uint32, kind byte, message []byte) error {
	frame := make([]byte, headerSize, headerSize+len(message))
	binary.BigEndian.PutUint32(frame, id)
	frame[4] = kind
	frame = append(frame, message...)

	ctx, cancel := context.WithTimeout(c.ctx, writeTimeout)
	defer cancel()
	err := c.socket.Write(ctx, websocket.MessageBinary, frame)
	if err != nil {
		// Its messages would be missing something from here on.
		c.cancel()
	}
	return err
}

type limiter struct {
	mutex         sync.Mutex
	total         int
	byVisitor     map[string]int
	maxTotal      int
	maxPerVisitor int
}

func newLimiter(maxTotal, maxPerVisitor int) *limiter {
	return &limiter{byVisitor: map[string]int{}, maxTotal: maxTotal, maxPerVisitor: maxPerVisitor}
}

func (l *limiter) take(visitor string) (release func(), ok bool) {
	l.mutex.Lock()
	defer l.mutex.Unlock()
	if l.total >= l.maxTotal || l.byVisitor[visitor] >= l.maxPerVisitor {
		return nil, false
	}
	l.total++
	l.byVisitor[visitor]++
	return func() {
		l.mutex.Lock()
		defer l.mutex.Unlock()
		l.total--
		if l.byVisitor[visitor]--; l.byVisitor[visitor] == 0 {
			delete(l.byVisitor, visitor)
		}
	}, true
}
