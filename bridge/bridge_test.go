package main

import (
	"context"
	"encoding/binary"
	"io"
	"net"
	"net/http"
	"net/http/httptest"
	"os"
	"path/filepath"
	"strings"
	"testing"
	"time"

	"github.com/coder/websocket"
	"google.golang.org/grpc"
	"google.golang.org/protobuf/encoding/protowire"
)

func request(number protowire.Number, body string) []byte {
	return protowire.AppendString(protowire.AppendTag(nil, number, protowire.BytesType), body)
}

func TestOnlyWalletRequestsPass(t *testing.T) {
	if err := checkRequest(request(1063, "")); err != nil {
		t.Errorf("getInfo: %v", err)
	}
	shutDown := request(1045, "")
	for name, message := range map[string][]byte{
		"empty":               {},
		"submitBlock":         request(1003, ""),
		"shutDown":            shutDown,
		"ban":                 request(1059, ""),
		"P2P":                 request(1, ""),
		"hidden second":       append(request(1063, ""), shutDown...),
		"hidden before":       append(append([]byte{}, shutDown...), request(1063, "")...),
		"trailing byte":       append(request(1063, ""), 0),
		"length over the end": {0xba, 0x42, 5, 1},
		"number, not message": protowire.AppendVarint(protowire.AppendTag(nil, 1063, protowire.VarintType), 1),
	} {
		if checkRequest(message) == nil {
			t.Errorf("%s got through", name)
		}
	}
}

// echoNode answers each request with itself. "end" ends the stream, "twice" is answered twice.
func echoNode(t *testing.T) (address string, open chan int) {
	listener, err := net.Listen("tcp", "127.0.0.1:0")
	if err != nil {
		t.Fatal(err)
	}
	open = make(chan int, 1000)
	server := grpc.NewServer(grpc.ForceServerCodec(rawCodec{}), grpc.UnknownServiceHandler(
		func(_ any, s grpc.ServerStream) error {
			open <- 1
			defer func() { open <- -1 }()
			for {
				var message []byte
				if err := s.RecvMsg(&message); err != nil {
					return nil
				}
				if strings.HasSuffix(string(message), "end") {
					return nil
				}
				s.SendMsg(&message)
				if strings.HasSuffix(string(message), "twice") {
					s.SendMsg(&message)
				}
			}
		}))
	go server.Serve(listener)
	t.Cleanup(server.Stop)
	return listener.Addr().String(), open
}

func start(t *testing.T, node string, limits *limiter) string {
	b, err := newBridge(node, limits)
	if err != nil {
		t.Fatal(err)
	}
	server := httptest.NewServer(b)
	t.Cleanup(server.Close)
	return "ws" + strings.TrimPrefix(server.URL, "http")
}

type wallet struct {
	t      *testing.T
	socket *websocket.Conn
}

func connect(t *testing.T, url string) wallet {
	socket, _, err := websocket.Dial(context.Background(), url, nil)
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { socket.CloseNow() })
	return wallet{t, socket}
}

func (w wallet) send(id uint32, kind byte, message []byte) {
	w.t.Helper()
	frame := append(binary.BigEndian.AppendUint32(nil, id), kind)
	if err := w.socket.Write(context.Background(), websocket.MessageBinary, append(frame, message...)); err != nil {
		w.t.Fatal(err)
	}
}

func (w wallet) receive() (id uint32, kind byte, message string) {
	w.t.Helper()
	ctx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
	defer cancel()
	_, frame, err := w.socket.Read(ctx)
	if err != nil {
		w.t.Fatal(err)
	}
	return binary.BigEndian.Uint32(frame), frame[4], string(frame[headerSize:])
}

func (w wallet) expect(id uint32, kind byte, message string) {
	w.t.Helper()
	gotID, gotKind, got := w.receive()
	if gotID != id || gotKind != kind || got != message {
		w.t.Fatalf("got stream %d, kind %d, %q; expected %d, %d, %q", gotID, gotKind, got, id, kind, message)
	}
}

func TestStreams(t *testing.T) {
	node, open := echoNode(t)
	w := connect(t, start(t, node, newLimiter(10, 10)))

	twice := request(1049, "twice")
	w.send(7, frameData, twice)
	w.expect(7, frameData, string(twice))
	w.expect(7, frameData, string(twice))
	// A second stream does not disturb the first, which still answers.
	other := request(1063, "other")
	w.send(8, frameData, other)
	w.expect(8, frameData, string(other))
	w.send(7, frameData, other)
	w.expect(7, frameData, string(other))
	// The node ends one.
	w.send(8, frameData, request(1063, "end"))
	w.expect(8, frameEnd, "")
	// The wallet ends one, and the node hears about it.
	w.send(7, frameEnd, nil)
	streams := 0
	for _, want := range []int{1, 1, -1, -1} {
		select {
		case change := <-open:
			if change != want {
				t.Fatalf("stream change %d, expected %d", change, want)
			}
			streams += change
		case <-time.After(10 * time.Second):
			t.Fatal("the node was not told that a stream ended")
		}
	}
	// A refused request does not end the connection.
	w.send(9, frameData, request(1045, ""))
	w.expect(9, frameEnd, "request 1045 is not available here")
	w.send(10, frameData, other)
	w.expect(10, frameData, string(other))
}

func TestLargeAnswer(t *testing.T) {
	node, _ := echoNode(t)
	w := connect(t, start(t, node, newLimiter(10, 10)))
	w.socket.SetReadLimit(-1)
	large := request(1052, strings.Repeat("x", maxRequestSize-100))
	w.send(1, frameData, large)
	w.expect(1, frameData, string(large))
}

func TestLeavingEndsStreams(t *testing.T) {
	node, open := echoNode(t)
	w := connect(t, start(t, node, newLimiter(10, 10)))
	w.send(1, frameData, request(1063, "x"))
	w.receive()
	<-open
	w.socket.CloseNow()
	select {
	case <-open:
	case <-time.After(10 * time.Second):
		t.Fatal("the node's stream stayed open")
	}
}

func TestNodeDown(t *testing.T) {
	w := connect(t, start(t, "127.0.0.1:1", newLimiter(10, 10)))
	w.send(1, frameData, request(1063, ""))
	id, kind, reason := w.receive()
	if id != 1 || kind != frameEnd || reason == "" {
		t.Fatalf("got %d, %d, %q", id, kind, reason)
	}
}

func TestLimits(t *testing.T) {
	node, _ := echoNode(t)
	url := start(t, node, newLimiter(10, 1))
	first := connect(t, url)
	if _, response, err := websocket.Dial(context.Background(), url, nil); err == nil || response.StatusCode != http.StatusTooManyRequests {
		t.Fatal("a second connection was accepted")
	}
	first.socket.CloseNow()
	for try := 0; ; try++ {
		if socket, _, err := websocket.Dial(context.Background(), url, nil); err == nil {
			socket.CloseNow()
			break
		}
		if try == 100 {
			t.Fatal("the place was not given back")
		}
		time.Sleep(20 * time.Millisecond)
	}
}

func TestOtherWebsitesAreRefused(t *testing.T) {
	node, _ := echoNode(t)
	url := start(t, node, newLimiter(10, 10))
	_, response, err := websocket.Dial(context.Background(), url,
		&websocket.DialOptions{HTTPHeader: http.Header{"Origin": {"https://evil.example"}}})
	if err == nil || response.StatusCode != http.StatusForbidden {
		t.Fatal("another website could connect")
	}
}

func TestVisitorBehindProxy(t *testing.T) {
	r := httptest.NewRequest("GET", "/", nil)
	r.RemoteAddr = "10.0.0.1:5"
	r.Header.Add("X-Forwarded-For", "1.1.1.1, 2.2.2.2")
	if got := (&bridge{}).visitor(r); got != "10.0.0.1" {
		t.Errorf("without a proxy: %s", got)
	}
	if got := (&bridge{behindProxy: true}).visitor(r); got != "2.2.2.2" {
		t.Errorf("behind a proxy: %s", got)
	}
}

func TestSite(t *testing.T) {
	parent := t.TempDir()
	folder := filepath.Join(parent, "web")
	os.Mkdir(folder, 0o755)
	write := func(name, text string, modified time.Time) {
		if err := os.WriteFile(name, []byte(text), 0o644); err != nil {
			t.Fatal(err)
		}
		os.Chtimes(name, modified, modified)
	}
	now := time.Now()
	write(filepath.Join(folder, "index.html"), "page", now)
	write(filepath.Join(folder, "main.dart.js"), "new", now)
	write(filepath.Join(parent, "secret"), "secret", now)
	server := httptest.NewServer(newSite(folder))
	defer server.Close()
	get := func(path, etag string) (*http.Response, string) {
		r, _ := http.NewRequest("GET", server.URL+path, nil)
		if etag != "" {
			r.Header.Set("If-None-Match", etag)
		}
		response, err := http.DefaultClient.Do(r)
		if err != nil {
			t.Fatal(err)
		}
		defer response.Body.Close()
		body, _ := io.ReadAll(response.Body)
		return response, string(body)
	}

	if _, body := get("/", ""); body != "page" {
		t.Errorf("/ gave %q", body)
	}
	response, _ := get("/main.dart.js", "")
	if kind := response.Header.Get("Content-Type"); kind != "text/javascript; charset=utf-8" {
		t.Errorf("scripts are %s", kind)
	}
	etag := response.Header.Get("ETag")
	if again, _ := get("/main.dart.js", etag); again.StatusCode != http.StatusNotModified {
		t.Errorf("an unchanged file gave %d", again.StatusCode)
	}
	// An older date must not hide other content.
	write(filepath.Join(folder, "main.dart.js"), "old", now.Add(-time.Hour))
	if _, body := get("/main.dart.js", etag); body != "old" {
		t.Errorf("a changed file gave %q", body)
	}
	for _, path := range []string{"/../secret", "/..%2fsecret", "/%2e%2e/secret", "/missing"} {
		if response, body := get(path, ""); response.StatusCode != http.StatusNotFound {
			t.Errorf("%s gave %d %q", path, response.StatusCode, body)
		}
	}
}
