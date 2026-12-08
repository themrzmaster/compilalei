from http.server import BaseHTTPRequestHandler
import json
import re
from api._core import (
    load_sim_index,
    fetch_camara_bill_serverless,
    detect_target_norms,
    extract_amend_ops,
    evaluate_bill_ops,
)


class handler(BaseHTTPRequestHandler):
    def do_POST(self):
        try:
            length = int(self.headers.get("Content-Length", "0"))
            body = json.loads(self.rfile.read(length).decode("utf-8")) if length > 0 else {}
            sigla = (body.get("sigla") or "").strip().upper()
            numero = re.sub(r"\D", "", str(body.get("numero") or ""))
            ano = re.sub(r"\D", "", str(body.get("ano") or ""))
            custom_text = (body.get("text") or "").strip()

            if custom_text:
                bill_label = "TextoCustom"
                detail = {"id": "custom", "ementa": "Texto de projeto ou emenda enviado manualmente."}
                bill_text = custom_text
            else:
                if not (sigla and numero and ano):
                    self._send({"error": "Informe sigla (PL/PLP/PEC), número e ano."}, 400)
                    return
                bill_label = f"{sigla}_{numero}_{ano}"
                detail, bill_text = fetch_camara_bill_serverless(sigla, numero, ano)

            idx = load_sim_index()
            norms = idx["norms"]
            targets = detect_target_norms(bill_text, norms, sigla=sigla)
            reports = []
            for slug, nm in targets[:4]:
                existing = set(nm["provs"].keys())
                ops = extract_amend_ops(bill_text, slug, nm, existing)
                passed, lean_out = evaluate_bill_ops(slug, ops)
                reports.append({
                    "target_slug": slug,
                    "target_short": nm["short_name"],
                    "ops": [{"kind": k, "path": pt, "context": ctx} for (k, pt, ctx) in ops],
                    "lean_module": f"BillLint/Live_{bill_label}_{slug}.lean",
                    "lean_output": lean_out,
                    "passed": passed,
                })

            self._send({
                "bill_label": bill_label,
                "camara_id": detail.get("id"),
                "ementa": detail.get("ementa", ""),
                "url_inteiro_teor": detail.get("urlInteiroTeor", ""),
                "chars_extracted": len(bill_text),
                "targets_detected": len(targets),
                "reports": reports,
            }, 200)
        except Exception as exc:
            self._send({"error": str(exc)}, 500)

    def _send(self, obj: dict, status: int):
        raw = json.dumps(obj, ensure_ascii=False).encode("utf-8")
        self.send_response(status)
        self.send_header("Content-Type", "application/json; charset=utf-8")
        self.send_header("Content-Length", str(len(raw)))
        self.end_headers()
        self.wfile.write(raw)
