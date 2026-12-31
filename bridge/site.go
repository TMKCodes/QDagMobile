package main

import (
	"crypto/sha256"
	"encoding/hex"
	"io"
	"mime"
	"net/http"
	"os"
	"path"
	"sync"
	"time"
)

// site serves the web build. Browsers check for a new version every time, by content: by date they
// would keep a newer-looking old build.
type site struct {
	folder http.Dir
	mutex  sync.Mutex
	tags   map[string]tag
}

type tag struct {
	modified time.Time
	size     int64
	value    string
}

func newSite(folder string) *site {
	// Windows may have other types for these in its registry.
	for extension, kind := range map[string]string{
		".js":   "text/javascript; charset=utf-8",
		".mjs":  "text/javascript; charset=utf-8",
		".json": "application/json",
		".wasm": "application/wasm",
	} {
		mime.AddExtensionType(extension, kind)
	}
	return &site{folder: http.Dir(folder), tags: map[string]tag{}}
}

func (s *site) ServeHTTP(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodGet && r.Method != http.MethodHead {
		http.Error(w, "method not allowed", http.StatusMethodNotAllowed)
		return
	}
	name := path.Clean("/" + r.URL.Path)
	if name == "/" {
		name = "/index.html"
	}
	file, err := s.folder.Open(name)
	if err != nil {
		http.NotFound(w, r)
		return
	}
	defer file.Close()
	info, err := file.Stat()
	if err != nil || info.IsDir() {
		http.NotFound(w, r)
		return
	}
	etag, err := s.etag(name, info, file)
	if err != nil {
		http.Error(w, "could not read the file", http.StatusInternalServerError)
		return
	}
	header := w.Header()
	header.Set("ETag", etag)
	header.Set("Cache-Control", "no-cache")
	header.Set("X-Content-Type-Options", "nosniff")
	// Another website must not show the wallet inside its own page.
	header.Set("Content-Security-Policy", "frame-ancestors 'none'")
	header.Set("Referrer-Policy", "no-referrer")
	http.ServeContent(w, r, name, time.Time{}, file)
}

func (s *site) etag(name string, info os.FileInfo, file io.ReadSeeker) (string, error) {
	s.mutex.Lock()
	defer s.mutex.Unlock()
	if t, ok := s.tags[name]; ok && t.modified.Equal(info.ModTime()) && t.size == info.Size() {
		return t.value, nil
	}
	hash := sha256.New()
	if _, err := io.Copy(hash, file); err != nil {
		return "", err
	}
	if _, err := file.Seek(0, io.SeekStart); err != nil {
		return "", err
	}
	value := `"` + hex.EncodeToString(hash.Sum(nil)[:16]) + `"`
	s.tags[name] = tag{info.ModTime(), info.Size(), value}
	return value, nil
}
