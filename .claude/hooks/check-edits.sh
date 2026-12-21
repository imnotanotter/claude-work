#!/usr/bin/env bash
# PostToolUse hook: checks the file Claude just edited.
# Silent when the file is fine, so it adds nothing to Claude's context.
# On a problem it exits 2 and prints the error, which Claude sees and fixes.
# Checkers that aren't installed are skipped (falls back to a basic syntax check).

FILE=$(python3 -c 'import json,sys; d=json.load(sys.stdin); print((d.get("tool_input") or {}).get("file_path",""))' 2>/dev/null)
[ -n "$FILE" ] && [ -f "$FILE" ] || exit 0

fail() { printf 'Check failed for %s:\n%s\n' "$FILE" "$1" | head -40 >&2; exit 2; }

case "$FILE" in
  *.json)
    OUT=$(python3 -m json.tool "$FILE" 2>&1 >/dev/null) || fail "$OUT"
    if [ "$(basename "$FILE")" = games.json ]; then
      OUT=$(python3 - "$FILE" <<'EOF' 2>&1
import json, re, sys
games = json.load(open(sys.argv[1], encoding="utf-8"))
need = ["id", "label", "name", "page", "upload_id", "version", "renpy", "bundle_id", "auto_update"]
ids = set()
for g in games:
    miss = [k for k in need if k not in g]
    if miss: sys.exit(f"{g.get('id', '?')}: missing {', '.join(miss)}")
    if g["id"] in ids: sys.exit(f"duplicate id {g['id']}")
    ids.add(g["id"])
    if g["auto_update"] and not g.get("pattern"): sys.exit(f"{g['id']}: auto_update needs a pattern")
    if g.get("pattern"): re.compile(g["pattern"])
EOF
) || fail "$OUT"
    fi ;;
  */.github/workflows/*.yml|*/.github/workflows/*.yaml)
    if command -v actionlint >/dev/null 2>&1; then
      OUT=$(actionlint -no-color "$FILE" 2>&1) || fail "$OUT"
    else
      OUT=$(python3 -c 'import sys,yaml; yaml.safe_load(open(sys.argv[1]))' "$FILE" 2>&1) || fail "$OUT"
    fi ;;
  *.sh)
    if command -v shellcheck >/dev/null 2>&1; then
      OUT=$(shellcheck -S warning "$FILE" 2>&1) || fail "$OUT"
    else
      OUT=$(bash -n "$FILE" 2>&1) || fail "$OUT"
    fi ;;
  *.py)
    OUT=$(python3 -c 'import ast,sys; ast.parse(open(sys.argv[1]).read(), sys.argv[1])' "$FILE" 2>&1) || fail "$OUT" ;;
esac
exit 0
