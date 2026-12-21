---
name: fix-build
description: Diagnoses and fixes a failed iPhone build or update check in the user's VN build repo (imnotanotter/claude-work), then rebuilds. Use when the user says "/fix-build <game>", "fix the <game> build", "the build failed", or a "build-failed" / "check-failed" alert arrives.
argument-hint: "[game id or run id]"
---

# Fix a failed VN iPhone build

The repo **imnotanotter/claude-work** builds unsigned IPAs of Ren'Py visual novels on GitHub's macOS runners (see the repo's CLAUDE.md and the `add-vn` skill). The user has given blanket permission to diagnose, patch, rebuild and clean up. Ask only if the fix would change how the game plays, or the game became paid.

Hard rules: never publish a draft release, never commit game files, IPAs or keys, keep workflows on `main`.

## 1. Find the failed run
- Attach the repo with push access (add_repo `imnotanotter/claude-work`, access `push`), clone or `git pull`.
- If given a game id: `gh run list -R imnotanotter/claude-work --workflow build-ios.yml --limit 10 --json databaseId,displayTitle,conclusion,createdAt` and take the newest run whose title starts with `Build <id> `.
- If no argument: read the last lines of `status/notifications.log` and take the newest `build-failed` / `check-failed` line; its `(log: …/runs/<id>)` gives the run.
- Runs use continue-on-error, so "success" can hide a failed step. Check steps:
  `gh run view <id> -R imnotanotter/claude-work --json jobs --jq '.jobs[].steps[] | "\(.name) \(.conclusion)"'`.

## 2. Read the failing step
`gh run view <id> -R imnotanotter/claude-work --log-failed | tail -120` (or `--log | grep -nE 'error|Error|BUILD FAILED|429|Traceback' | tail -60`). The run also uploads a `logs` artifact (lint.txt, ios_create.log, xcodebuild.log) on failure.

## 3. Match and fix

| Symptom | Fix |
|---|---|
| Ren'Py parse/lint error in a `.rpy` (old Ren'Py 7 game on 8.x) | Add a game-specific patch in build-ios.yml's "Prepare Ren'Py project" step, keyed on `"$GAME_ID" = <id>`, like Echo's `yalign` patch. Smallest possible change, same behavior. |
| Errors loading `.rpyc` / `archive.rpa`, "compiled with a newer/older Ren'Py", pickle errors | Wrong Ren'Py version: set `"renpy": "auto"` in games.json (games with only compiled scripts must use their own version). |
| "No checksums for Ren'Py X" | renpy.org has no checksums for that version: check https://www.renpy.org/dl/X/ exists; if it does, add its SHA-256 pair to the `case` in build-ios.yml. |
| itch.io 429 / download failed after 5 attempts | Transient. Just rebuild later; don't change the scripts' user agent. |
| "refused the download: you must buy this game" | Game became paid: stop and tell the user. |
| "No PC build found: the file naming on itch.io may have changed" | Run `bash scripts/itch_uploads.sh <page>` and update the game's `pattern` in games.json to match the new PC zip name (keep the version in group 1). |
| `ios_create` fails | Read ios_create.log; often a game folder layout issue (no `*/game/`). |
| xcodebuild errors on `macos-26` | Retry with input `runner=macos-15`. |
| Disk full on the runner | Retry; if repeated, delete `dl/` contents after unzipping in the workflow. |

Anything else: read the log carefully, fix the root cause, and say what you changed.

## 4. Commit, rebuild, watch
- Commit fixes to `main` (workflow and games.json changes must be on main), push.
- Rebuild via REST (`gh workflow run` fails in cloud sessions):
  `gh api -X POST repos/imnotanotter/claude-work/actions/workflows/build-ios.yml/dispatches -f ref=main -f 'inputs[game]=<id>' -f 'inputs[notify]=false'`
  Add `inputs[upload_id]` / `inputs[app_version]` when the failure was for a specific new version (take them from the failed run's inputs or title).
- Watch with `gh run view <id> --json status,conclusion` and the step check above (usually 5–15 minutes).

## 5. Verify and clean up
- The new release must be a **draft** with a `.ipa` asset (see add-vn step 6 for the release list command and the IPA checks: `unzip -t`, Info.plist bundle id/version, `game/` inside). Delete the local IPA after.
- Remove the now-solved `build-failed` / `check-failed` line(s) for this game from `status/notifications.log` (leave every other line), commit, push, so the 11:07 UTC alert doesn't push an old problem.
- Delete duplicate drafts from retries with release-admin.yml (`action=delete`).

## 6. Tell the user
Plain words: what broke, what you changed (patches, games.json edits), the draft link (signed in to GitHub, never press Publish), IPA size, and that Sideloadly or SideStore installs it.
