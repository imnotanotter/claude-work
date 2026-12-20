#!/usr/bin/env bash
# Records a notification for the repo owner as a line in status/notifications.log.
# The owner's daily Claude scheduled task reads that file and sends the push notification
# through the Claude app. (No GitHub issues or mentions: the owner wants only Claude's alert.)
# usage: notify.sh <kind: ready|build-failed|check-failed> <title>
# run inside a checkout of the repo (actions/checkout keeps the push credentials).
set -euo pipefail
KIND=${1:?kind}; TITLE=${2:?title}

LINE="$(date -u +%Y-%m-%dT%H:%M:%SZ)	$KIND	$TITLE"
git config user.name "github-actions[bot]"
git config user.email "41898282+github-actions[bot]@users.noreply.github.com"
for i in 1 2 3 4 5; do
  git fetch -q --depth 1 origin main
  git checkout -q -f -B notify-tmp FETCH_HEAD
  mkdir -p status
  printf '%s\n' "$LINE" >> status/notifications.log
  git add status/notifications.log
  git commit -q -m "Notification: $TITLE"
  if git push -q origin HEAD:main; then echo "logged: $LINE"; exit 0; fi
  echo "push attempt $i failed, retrying..."; sleep $((i * 5))
done
echo "could not record the notification in status/notifications.log"; exit 1
