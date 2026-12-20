#!/usr/bin/env bash
# Lists the uploads of a free / pay-what-you-want itch.io game as: <upload_id><TAB><file name>
# usage: itch_uploads.sh <game_page_url>
set -euo pipefail
PAGE=${1:?game page url}; PAGE=${PAGE%/}
UA="curl/8"; J=$(mktemp)
C() { curl -fsS --retry 8 --retry-delay 20 -A "$UA" -c "$J" -b "$J" "$@"; }
CSRF=$(C "$PAGE" | grep -oE 'name="csrf_token" value="[^"]+"' | head -1 | sed -E 's/.*value="([^"]+)"/\1/')
DL=$(C -X POST --data-urlencode "csrf_token=$CSRF" "$PAGE/download_url" | python3 -c '
import json, sys
d = json.load(sys.stdin)
if "url" not in d:
    sys.exit("itch.io refused the download: " + "; ".join(d.get("errors", ["no download link"]))
             + " (only free or name-your-own-price games can be downloaded automatically)")
print(d["url"])')
C "$DL" | python3 -c '
import re, sys, html
s = sys.stdin.read()
for m in re.finditer(r"data-upload_id=\"(\d+)\".*?<strong[^>]*title=\"([^\"]+)\"", s, re.S):
    print(m.group(1) + "\t" + html.unescape(m.group(2)))
'
rm -f "$J"
