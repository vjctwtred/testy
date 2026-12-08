package main

import (
	"log"
	"net/http"
	"net/http/httputil"
	"net/url"
	"os"
	"strings"
)

func proxy(target string) http.Handler {
	u, _ := url.Parse(target)
	return httputil.NewSingleHostReverseProxy(u)
}

func main() {
	port := os.Getenv("PORT")
	if port == "" { port = "8080" }
	panelPath := strings.Trim(os.Getenv("PANEL_SECRET_PATH"), "/")
	if panelPath == "" { panelPath = "admin-hub" }
	wsPath := strings.Trim(os.Getenv("WS_SECRET_PATH"), "/")
	if wsPath == "" { wsPath = "api/v2/stream" }
	panel := proxy("http://127.0.0.1:2053")
	ws := proxy("http://127.0.0.1:10001")
	decoy := http.FileServer(http.Dir("decoy"))
	mux := http.NewServeMux()
	mux.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) {
		if r.URL.Path == "/"+wsPath { ws.ServeHTTP(w, r); return }
		if r.URL.Path == "/"+panelPath || strings.HasPrefix(r.URL.Path, "/"+panelPath+"/") { panel.ServeHTTP(w, r); return }
		decoy.ServeHTTP(w, r)
	})
	log.Println("gateway listening on", port)
	log.Fatal(http.ListenAndServe(":"+port, mux))
}
