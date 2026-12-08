from http.server import BaseHTTPRequestHandler
import json
from api._core import simulate_patch


class handler(BaseHTTPRequestHandler):
    def do_POST(self):
        try:
            length = int(self.headers.get("Content-Length", "0"))
            body = json.loads(self.rfile.read(length).decode("utf-8")) if length > 0 else {}
            res = simulate_patch(body.get("slug", ""), body.get("path", ""), body.get("op", "revogar"))
            status = 200 if "error" not in res else 400
        except Exception as exc:
            res = {"error": str(exc)}
            status = 500
        raw = json.dumps(res, ensure_ascii=False).encode("utf-8")
        self.send_response(status)
        self.send_header("Content-Type", "application/json; charset=utf-8")
        self.send_header("Content-Length", str(len(raw)))
        self.end_headers()
        self.wfile.write(raw)
