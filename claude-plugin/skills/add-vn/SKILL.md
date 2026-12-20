---
name: add-vn
description: Adds a Ren'Py visual novel from itch.io to the user's iPhone build setup and builds it as an iPhone app, just like Echo, The Smoke Room and Burrows. Use whenever the user says "add <game> vn", "add <game>", "build <game> for my iPhone", "put <game> on my phone", or gives an itch.io game link to add. Also use for "rebuild <game>", "update <game>" or "remove <game>" for games in that setup.
---

# Add a visual novel to the iPhone build setup

The user sideloads Ren'Py visual novels on their iPhone. A public GitHub repo, **imnotanotter/claude-work** (bundle ids start with `io.github.echo-ios.`, a legacy prefix: keep it so installed apps update in place), builds unsigned iPhone apps (IPAs) on GitHub's macOS runners, because the user has no Mac:

- `games.json` lists every game: id, label, name, page, upload_id, version, renpy, bundle_id, pattern, auto_update.
- Workflow **add-game.yml** ("Add a game") takes an itch.io link, picks the PC zip, checks that it is Ren'Py, adds the game to games.json and starts the build.
- **build-ios.yml** builds one game by id and puts the IPA in a **private draft release**.
- **check-updates.yml** runs daily at 09:23 UTC and builds new versions of games with `auto_update: true`.
- **release-admin.yml** makes a release a draft or deletes it (inputs: `tag`, `action` = make-draft | delete).
- A Claude scheduled task, "VN iPhone build alerts", runs daily at 11:07 UTC. It reads `status/notifications.log` and pushes one notification to the user's phone. GitHub must send the user no alerts of its own: no issues, @mentions or failure emails.

The user has given blanket permission for this whole flow. Don't ask before each step. Do ask, and send a push notification first, if you hit something you can't resolve, such as a paid game or a conflict.

## Hard rules
- The repo holds all of the user's Claude work: keep the game-build workflows on `main` (scheduled workflows only run from the default branch), and put unrelated projects on their own side branches, not in new repos. The game must never be publicly downloadable. Never publish a draft release, never commit game files or IPAs, and never commit any private key.
- Only free or name-your-own-price games can be downloaded automatically. For a paid game, stop and tell the user.
- Credit the creators and don't redistribute anything.

## Steps for "add <game> vn"

1. **Find the itch.io page.** Search the web for `<game> itch.io visual novel`. itch.io hides 18+ games from logged-out search, so a web search works better than itch's own. Confirm that the page is the right game (title, creator), that it's made with Ren'Py, and that it's free or name-your-own-price. Games sometimes move to a new creator page (The Smoke Room did), so prefer the page that currently has downloads. If several games match, pick the obvious one and say which; ask only if it's truly ambiguous.

2. **Attach the repo.** Call add_repo with owner `imnotanotter`, repo `claude-work`, access `push`. Clone it (or `git pull` an existing clone) and read `games.json`. If the game is already listed, don't add it again: offer to rebuild it (see below).

3. **Start "Add a game".** In cloud sessions `gh workflow run` fails (GraphQL is blocked), so use REST:
   ```
   gh api -X POST repos/imnotanotter/claude-work/actions/workflows/add-game.yml/dispatches \
     -f ref=main -f 'inputs[page]=<itch url>' -f 'inputs[label]=<nice game name>'
   ```
   Pass `label` when the itch title is messy (e.g. "Little Detective, A renpy demo"). Find the run with `gh run list -R imnotanotter/claude-work --workflow add-game.yml --limit 1 --json databaseId`. Wait for it by polling `gh run view <id> --json status,conclusion` and reading `--log`. The run's "conclusion" is "success" even when a step failed (continue-on-error), so check the steps: `--json jobs --jq '.jobs[].steps[] | "\(.name) \(.conclusion)"'`.

4. **If adding failed, fix it.** Read the log:
   - "refused the download: you must buy this game": the game is paid. Stop and tell the user.
   - "no Ren'Py PC/Windows zip among the downloads": look at the uploads (`bash scripts/itch_uploads.sh <url>`). If a Ren'Py PC zip exists under an odd name, add the entry to games.json by hand (copy the shape of the existing entries; `auto_update` false if the file name has no version), commit, push, and dispatch build-ios.yml with `inputs[game]=<id>` and `inputs[notify]=true`. If the PC download isn't a zip, or the game isn't Ren'Py, tell the user it can't be built this way.
   - "not a Ren'Py game": tell the user.
   - Running the failed add made the 11:07 alert queue a "check-failed" line. Once you've fixed things, remove that line from status/notifications.log (commit and push) so the user isn't pushed about a problem that's already solved. Leave every other line.

5. **Watch the build** (`build-ios.yml`, run name "Build <id> <version> for iOS", usually 5–15 minutes). On failure, read the log (`gh run view <id> --log | grep -E 'error|Error|BUILD'`) and fix it:
   - Lint or parse errors in old games (Ren'Py 7 scripts on Ren'Py 8): add a game-specific patch in build-ios.yml's "Prepare Ren'Py project" step, keyed on `"$GAME_ID" = <id>`, like Echo's 4-line `yalign` patch. Keep the game's behavior unchanged.
   - Wrong Ren'Py version: set `renpy` in games.json. `auto` means the version the game ships with. A game that ships only compiled scripts or .rpa archives must use its own version.
   - Then rebuild, and remove that game's stale build-failed line from status/notifications.log.

6. **Verify the result.** List the releases with `gh api repos/imnotanotter/claude-work/releases --jq '.[] | "\(.tag_name) draft=\(.draft) \(.name) \(.html_url) " + ([.assets[]|"\(.name) \(.size)"]|join(","))'`. The new one must be a draft with a `.ipa` asset. Download it and check it:
   - `gh api -H 'Accept: application/octet-stream' repos/imnotanotter/claude-work/releases/assets/<asset id> > x.ipa`;
   - `unzip -t`;
   - Info.plist bundle id and version;
   - the `game/` files are inside.

   Check that a logged-out request to the release URL gets 404. Then delete the local IPA.

7. **Tell the user**, in plain words:
   - the draft link; they must be signed in to GitHub, and must never press Publish;
   - the IPA size;
   - how to install it: Sideloadly or SideStore. AltStore/AltServer fails with "bad allocation" on IPAs of about 700 MB and up;
   - whether the game is now checked daily for new versions (`auto_update`);
   - any patches you made;
   - credit to the creator;
   - that the 11:07 UTC Claude alert will also announce the build, since the add ran with notify on.

## Rebuild / update / remove
- **Rebuild** a listed game: dispatch build-ios.yml with `inputs[game]=<id>` (add `inputs[upload_id]` and `inputs[app_version]` for a specific build). Or force the checker: check-updates.yml with `inputs[only]=<id>` and `inputs[force]=true`.
- **Remove** a game: delete its entry from games.json, then commit and push. Delete its drafts only if the user asks, using release-admin.yml.
- **Duplicate drafts** from tests or retries: delete them with release-admin.yml. Draft tags look like `<id>-private-<run id>` (older ones copied from the previous repo end in a small run number).

## Useful facts
- itch.io answers 429 to browser-like user agents and to rapid repeats. The repo scripts use `curl/8` with retries, so wait and retry instead of changing them.
- GitHub's scheduled runs often start 20–40 minutes late. That's normal.
- Known games: echo (Echo Project; Ren'Py 7 game built with 8.6.2 plus a patch; no update checks), smoke-room (The Goodnight Fellowship), burrows (Nikko), echo-route-65 (Echo Project's prequel to Echo; Ren'Py 7.2.2, built with 8.6.2, no patch).
- Ren'Py 7.2 and older keep their version in `renpy/__init__.py` (`version_tuple`), not `vc_version.py`; both workflows read either.
- After a build, check the IPA's `CFBundleDisplayName`. If it clashes with another game's (Route 65's own name is "Echo"), set `display_name` in games.json and rebuild with `inputs[notify]=false`, then delete the first draft.
