from http.server import BaseHTTPRequestHandler
import json
import urllib.parse
from api._core import load_articles


class handler(BaseHTTPRequestHandler):
    def do_GET(self):
        qs = urllib.parse.parse_qs(urllib.parse.urlparse(self.path).query)
        slug = (qs.get("slug", [""])[0]).strip()
        art = urllib.parse.unquote((qs.get("art", [""])[0]).strip())
        arts = load_articles()
        item = arts.get(f"{slug}:{art}")
        if not item:
            payload = {"error": f"Artigo '{art}' não disponível no índice compacto de {slug}."}
            status = 404
        else:
            payload = item
            status = 200
        raw = json.dumps(payload, ensure_ascii=False).encode("utf-8")
        self.send_response(status)
        self.send_header("Content-Type", "application/json; charset=utf-8")
        self.send_header("Content-Length", str(len(raw)))
        self.end_headers()
        self.wfile.write(raw)
