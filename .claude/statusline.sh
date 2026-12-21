#!/usr/bin/env bash
# Status line: model · branch · context used · session cost (whatever Claude Code provides).
python3 -c '
import json, subprocess, sys
d = json.load(sys.stdin)
parts = [(d.get("model") or {}).get("display_name") or "Claude"]
cwd = (d.get("workspace") or {}).get("current_dir") or d.get("cwd") or "."
try:
    b = subprocess.run(["git", "-C", cwd, "branch", "--show-current"], capture_output=True, text=True, timeout=2).stdout.strip()
    if b: parts.append(b)
except Exception:
    pass
ctx = d.get("context_window") or {}
pct = ctx.get("used_percentage")
if pct is not None:
    parts.append(f"ctx {round(pct)}%")
cost = (d.get("cost") or {}).get("total_cost_usd")
if cost:
    parts.append(f"${cost:.2f}")
print(" · ".join(parts))
'
