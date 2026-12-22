# claude-work

The user's repo for Claude work. `main` holds the iPhone builds of Ren'Py visual novels; other projects live on their own side branches (not new repos).

## Hard rules (the repo is PUBLIC)
- The games must never be publicly downloadable. Never publish a draft release (no `draft=false`, no `gh release edit --draft=false`, never press Publish).
- Never commit game files, IPAs, zips, `.age` files or any private key (`*key*.txt`). The public key `ipa-recipient.txt` is fine.
- Keep the game-build workflows on `main`: scheduled workflows only run from the default branch.
- GitHub must send the user no alerts of its own: no issues, no @mentions, keep `continue-on-error` on automatic jobs. Alerts go only through `status/notifications.log`.
- Credit the games' creators; only free or name-your-own-price games.

## Map
- `games.json`: every game (id, label, name, page, upload_id, version, renpy, bundle_id, pattern, auto_update, optional display_name). Keep it valid JSON; keep the `io.github.echo-ios.` bundle-id prefix.
- `.github/workflows/`: `add-game.yml` (add from an itch.io link), `build-ios.yml` (build one game → private draft release), `check-updates.yml` (daily 09:23 UTC), `release-admin.yml` (make-draft / delete).
- `scripts/`: itch.io download helpers, `add_game.py`, `notify.sh`.
- `launcher/`: source of the user's private "My VNs" artifact (Play, routes, endings, notes). `shelf.json` is its starting data; the live copy is in the artifact's database: `games/<id>`, and `progress/<id>`, which is the user's own (never overwrite it). After adding or updating a game, update `games/<id>` there too. Covers are the games' title art: upload them to the artifact, never commit them.
- `claude-plugin/`: the `vn-iphone` plugin (skills `add-vn`, `fix-build`); `bot-plugin/`: the `bot-writing` plugin (agent `continuity-reviewer`, bot file checks). Both install from `.claude-plugin/marketplace.json`.
- Branch `bots`: the user's Janitor AI bots (its own CLAUDE.md). Unrelated to the builds.
- `PLAN.md`: build details and gotchas.

## Working here
- Commit and push straight to the branch the work belongs on (`main`, or `bots` for bots). Never open pull requests. The user allows any edit on their GitHub without asking.
- In cloud sessions `gh workflow run` fails (GraphQL blocked): dispatch with REST, e.g.
  `gh api -X POST repos/imnotanotter/claude-work/actions/workflows/build-ios.yml/dispatches -f ref=main -f 'inputs[game]=<id>'`.
- A run's conclusion is "success" even when a step failed (continue-on-error): check the step conclusions.
- itch.io answers 429 to browser-like user agents and quick repeats; the scripts use `curl/8` with retries. Wait and retry rather than changing them.
- After edits, a hook checks `games.json` (JSON), workflows (actionlint) and scripts (shellcheck, bash -n). Fix what it reports.
- The user has given blanket permission for the add/rebuild/fix flow; ask only for paid games or real conflicts.
