"""Lokale, nur lesbare Demo mit Beispieldaten."""
from http.server import BaseHTTPRequestHandler, HTTPServer


class Tasks(BaseHTTPRequestHandler):
    def do_GET(self):
        found = self.path == "/tasks"
        body = b'[{"id":1,"title":"Test"}]' if found else b'{"error":404}'
        self.send_response(200 if found else 404)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)


if __name__ == "__main__":
    HTTPServer(("127.0.0.1", 8080), Tasks).serve_forever()
