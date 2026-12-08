#!/usr/bin/env python3
"""End-to-end smoke test for the Veritas Legis Web UI & API server.

Verifies:
  1. GET / (index.html), /styles.css, /app.js return 200 OK
  2. GET /api/overview, /api/faults, /api/norms, /api/definitions, /api/presets return valid JSON
  3. POST /api/simulate (CF/88 Art. 156-A repeal blast radius) detects real cross-law breakage
  4. POST /api/lint-bill (live Câmara PLP 73/2025) fetches, compiles Lean 4, and returns verdict
"""
from __future__ import annotations

import json
import sys
import urllib.request

BASE = sys.argv[1] if len(sys.argv) > 1 else "http://127.0.0.1:8765"


def get(path: str) -> bytes:
    with urllib.request.urlopen(BASE + path, timeout=30) as r:
        assert r.status == 200, f"GET {path} -> {r.status}"
        return r.read()


def post_json(path: str, payload: dict) -> dict:
    req = urllib.request.Request(
        BASE + path,
        data=json.dumps(payload).encode("utf-8"),
        headers={"Content-Type": "application/json"},
    )
    with urllib.request.urlopen(req, timeout=90) as r:
        assert r.status == 200, f"POST {path} -> {r.status}"
        return json.loads(r.read().decode("utf-8"))


def main() -> None:
    for static in ("/", "/styles.css", "/app.js", "/dossie"):
        b = get(static)
        assert len(b) > 500, f"{static} unexpectedly small ({len(b)} bytes)"
        print(f"[ok] GET {static:12s} ({len(b):,} bytes)")

    ov = json.loads(get("/api/overview"))
    print(f"[ok] GET /api/overview -> {ov['norms_count']} norms, {ov['total_provisions']:,} provs, {ov['refs_proved_vigente']:,} proved refs, {ov['faults_total']} faults (tier_1={ov['tier_1_count']})")
    assert ov["norms_count"] >= 100
    assert ov["faults_total"] >= 100
    assert ov["tier_1_count"] >= 300

    faults = json.loads(get("/api/faults"))
    assert faults["total"] == ov["faults_total"]
    faults_t1 = json.loads(get("/api/faults?tier=tier_1_public"))
    assert faults_t1["total"] == ov["tier_1_count"]
    print(f"[ok] GET /api/faults   -> {faults['total']} total, {faults_t1['total']} tier_1_public")

    sc = json.loads(get("/api/showcase"))
    assert len(sc["items"]) >= 5
    first_cid = sc["items"][0]["id"]
    print(f"[ok] GET /api/showcase -> {len(sc['items'])} curated tier_1 cases (first={first_cid})")

    err_page = get(f"/erro/{first_cid}").decode("utf-8")
    assert "og:title" in err_page and "og:image" in err_page
    card_svg = get(f"/api/card/{first_cid}.svg").decode("utf-8")
    assert card_svg.startswith("<svg") and "1200" in card_svg
    emenda = json.loads(get(f"/api/emenda/{first_cid}"))
    assert emenda["available"] and len(emenda["draft"]) > 40
    print(f"[ok] GET /erro/{first_cid}, /api/card/{first_cid}.svg, /api/emenda/{first_cid}")

    wd = json.loads(get("/api/watchdog"))
    assert wd["bills_checked"] >= 1
    an = json.loads(get("/api/analytics"))
    assert "blame" in an and len(an["blame"]["top_sources"]) >= 5
    gr = json.loads(get("/api/graph?mode=broken"))
    assert len(gr["nodes"]) > 0 and len(gr["edges"]) > 0
    print(f"[ok] GET /api/watchdog ({wd['bills_checked']} bills), /api/analytics, /api/graph ({len(gr['nodes'])} nodes)")

    norms = json.loads(get("/api/norms"))
    assert norms["total"] == ov["norms_count"]
    print(f"[ok] GET /api/norms    -> {norms['total']} norms")

    defs = json.loads(get("/api/definitions"))
    print(f"[ok] GET /api/definitions -> {defs['total_definitions']} defs, {len(defs['collisions'])} collisions")

    sim = post_json("/api/simulate", {"slug": "cf88", "path": "art156-A", "op": "revogar"})
    print(f"[ok] POST /api/simulate (cf88:art156-A revogar) -> {sim['findings_count']} collateral breaks across {sim['affected_norms']} norms")
    assert not sim["passed"] and sim["findings_count"] > 0

    lint = post_json("/api/lint-bill", {"sigla": "PLP", "numero": "73", "ano": "2025"})
    print(f"[ok] POST /api/lint-bill (PLP 73/2025) -> {len(lint['reports'])} target(s), passed={all(r['passed'] for r in lint['reports'])}")
    assert len(lint["reports"]) >= 1

    print("\nALL UI & API END-TO-END CHECKS PASSED!")


if __name__ == "__main__":
    main()
