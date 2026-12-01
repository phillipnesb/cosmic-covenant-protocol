#!/usr/bin/env python3
"""Turn a Lean/Lake log into GitHub annotations so results are readable on the run page.

Usage: annotate.py <logfile> <error|notice>
  error  - emit one ::error:: per Lean error (message plus the lines that follow it)
  notice - emit one ::notice:: per non-empty line (used for `#print axioms` output)
"""
import re
import sys

path, mode = sys.argv[1], sys.argv[2]
lines = open(path, encoding="utf-8", errors="replace").read().splitlines()


def emit(kind: str, title: str, body: str) -> None:
    # GitHub reads %0A as a newline inside an annotation message.
    body = body.replace("%", "%25").replace("\r", "").replace("\n", "%0A")
    print(f"::{kind} title={title}::{body}")


if mode == "notice":
    for line in [l for l in lines if l.strip()][:9]:
        emit("notice", "axioms", line)
else:
    starts = [i for i, l in enumerate(lines) if re.match(r"^\s*error: ", l)]
    for n, i in enumerate(starts[:9]):
        end = starts[n + 1] if n + 1 < len(starts) else len(lines)
        emit("error", "Lean", "\n".join(lines[i:min(end, i + 14)]))
    if not starts:
        emit("error", "build", "\n".join(lines[-20:]))
