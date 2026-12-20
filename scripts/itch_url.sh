#!/usr/bin/env bash
# Prints a fresh (60 s, GET-only) direct download URL for a free / pay-what-you-want itch.io upload.
# usage: itch_url.sh <upload_id> [game_page_url]
#   game_page_url defaults to Echo: https://echoproject.itch.io/echo
# Note: itch.io answers 429 to browser-like user agents and to rapid repeats, so keep curl's UA and retry.
set -euo pipefail
UPLOAD=${1:?upload id}
PAGE=${2:-https://echoproject.itch.io/echo}
PAGE=${PAGE%/}
UA="curl/8"; J=$(mktemp)
C() { curl -fsS --retry 8 --retry-delay 20 -A "$UA" -c "$J" -b "$J" "$@"; }
csrf() { grep -oE 'name="csrf_token" value="[^"]+"' | head -1 | sed -E 's/.*value="([^"]+)"/\1/'; }
CSRF=$(C "$PAGE" | csrf)
DL=$(C -X POST --data-urlencode "csrf_token=$CSRF" "$PAGE/download_url" | python3 -c '
import json, sys
d = json.load(sys.stdin)
if "url" not in d:
    sys.exit("itch.io refused the download: " + "; ".join(d.get("errors", ["no download link"]))
             + " (only free or name-your-own-price games can be downloaded automatically)")
print(d["url"])')
C2=$(C "$DL" | csrf)
C -e "$DL" -X POST --data-urlencode "csrf_token=$C2" "$PAGE/file/$UPLOAD?source=game_download" \
  | python3 -c "import json,sys;print(json.load(sys.stdin)['url'])"
rm -f "$J"
