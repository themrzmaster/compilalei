from http.server import BaseHTTPRequestHandler
import json
import urllib.parse
from api._core import load_sim_index


class handler(BaseHTTPRequestHandler):
    def do_GET(self):
        qs = urllib.parse.parse_qs(urllib.parse.urlparse(self.path).query)
        slug = (qs.get("slug", [""])[0]).strip()
        q = (qs.get("q", [""])[0]).strip().lower()
        idx = load_sim_index()
        nm = idx["norms"].get(slug)
        if not nm:
            payload = {"slug": slug, "items": []}
        else:
            inc = idx["incoming"].get(slug, {})
            scored = []
            for p, st in nm["provs"].items():
                if st != "vigente":
                    continue
                if q and q not in p.lower():
                    continue
                cnt = len(inc.get(p, []))
                scored.append({"path": p, "level": "dispositivo", "incoming_refs": cnt, "preview": ""})
            scored.sort(key=lambda x: (-x["incoming_refs"], x["path"]))
            payload = {"slug": slug, "items": scored[:60]}
        raw = json.dumps(payload, ensure_ascii=False).encode("utf-8")
        self.send_response(200)
        self.send_header("Content-Type", "application/json; charset=utf-8")
        self.send_header("Content-Length", str(len(raw)))
        self.end_headers()
        self.wfile.write(raw)
