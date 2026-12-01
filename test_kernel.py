#!/usr/bin/env python3
import json
import subprocess
from pathlib import Path

bin_path = Path(".lake/build/bin/ccp_node")
# A missing binary is a failure: skipping here would report success with nothing tested.
if not bin_path.exists():
    raise SystemExit(f"FAIL: {bin_path} not found. Run `lake build` first.")

out = json.loads(subprocess.check_output([str(bin_path)], text=True))
assert out["verified"] is True and out["aid_routed_F"] == 21, out

b4 = json.loads(subprocess.check_output([str(bin_path), "--base4"], text=True))
assert b4["aid_routed_F"] == "111", b4
assert b4["f_min"] == "22" and b4["h_max"] == "11", b4

charter = subprocess.check_output([str(bin_path), "--charter"], text=True)
assert "LET THERE BE LIGHT" in charter, charter

print("ALL_TESTS_PASSED")
