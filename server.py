#!/usr/bin/env python3
"""Lightweight HTTP server bridging the static Sanctuary UI and verified Lean 4 kernel."""
import http.server
import json
import os
import subprocess
from pathlib import Path

PORT = int(os.environ.get("PORT", "8080"))
BIN_PATH = Path(".lake/build/bin/ccp_node")


class SanctuaryHandler(http.server.SimpleHTTPRequestHandler):
    def do_GET(self):
        if self.path == "/api/status":
            self.send_response(200)
            self.send_header("Content-Type", "application/json")
            self.end_headers()
            if BIN_PATH.exists():
                out = subprocess.check_output([str(BIN_PATH)], text=True)
                self.wfile.write(out.encode("utf-8"))
            else:
                # No kernel binary: these are canned values, so say they are not verified.
                payload = {
                    "verified": False,
                    "protocol": "RFC-0001",
                    "checksum": "0123_4",
                    "mode": "static-fallback",
                    "aid_routed_F": 21,
                }
                self.wfile.write(json.dumps(payload).encode("utf-8"))
            return

        if self.path == "/api/base4":
            self.send_response(200)
            self.send_header("Content-Type", "application/json")
            self.end_headers()
            if BIN_PATH.exists():
                out = subprocess.check_output([str(BIN_PATH), "--base4"], text=True)
                self.wfile.write(out.encode("utf-8"))
            else:
                payload = {
                    "verified": False,
                    "mode": "static-fallback",
                    "radix": 4,
                    "checksum": "0123",
                    "f_min": "22",
                    "h_max": "11",
                    "aid_routed_F": "111",
                }
                self.wfile.write(json.dumps(payload).encode("utf-8"))
            return

        super().do_GET()


if __name__ == "__main__":
    with http.server.ThreadingHTTPServer(("0.0.0.0", PORT), SanctuaryHandler) as httpd:
        print(f"Serving Cosmic Covenant Sanctuary on http://0.0.0.0:{PORT}")
        httpd.serve_forever()
