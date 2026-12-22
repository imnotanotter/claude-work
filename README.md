# claude-work

The user's repo for Claude work. Other projects live on their own branches. `main` holds the iPhone visual novel builds below.

## iPhone builds of Ren'Py visual novels

Personal build scripts that turn free Ren'Py visual novels into iOS apps for sideloading on my own phone:

| id | Game | Developer | Page |
|---|---|---|---|
| `echo` | Echo 1.01 | Echo Project | https://echoproject.itch.io/echo |
| `smoke-room` | The Smoke Room (build 39) | The Goodnight Fellowship | https://thegoodnightfellowship.itch.io/the-smoke-room |
| `burrows` | Burrows (0.19) | Nikko | https://nikkonator5000.itch.io/burrows |

- No game files are stored here. The workflow downloads each game from itch.io at build time.
- Builds are delivered in a **draft** release (visible only to the repo owner) or **encrypted**; never publicly.
- All credit goes to the games' creators. Get the games, and support the developers, on their itch.io pages.

All games and their settings are listed in `games.json`.

- **Add a game:** Actions → "Add a game" → Run workflow → paste the game's itch.io link. It finds the PC download and its version, checks that it is a Ren'Py game, adds it to `games.json` (so the daily check covers it) and starts the first iPhone build. Only free or name-your-own-price Ren'Py games with a PC or Windows `.zip` work.
- **Build a game again:** Actions → "Build a Ren'Py VN for iOS" → Run workflow → enter the game's id.
- **Daily check:** "Check for new game builds" runs every day and builds new versions of every game with `"auto_update": true`.

See `PLAN.md` for details.

`launcher/` is the source of my private launcher page: Play buttons, routes finished, endings found and notes for each game. `shelf.json` contains spoilers. Game art is not stored here.

## Claude Code setup

- `CLAUDE.md`: the repo's rules for Claude.
- `.claude/settings.json`: a hook that checks `games.json`, workflows and scripts after each edit, and turns on the plugin below.
- `.mcp.json`: GitHub MCP server (Actions and repos tools). Set `GITHUB_PERSONAL_ACCESS_TOKEN` in your environment first.
- `.claude/statusline.sh`: status line with model, branch, context used and cost.
- Plugins turned on for this repo: `vn-iphone` (skills `add-vn` and `/fix-build`), `bot-writing` (agent `continuity-reviewer`, bot file checks), and the official `commit-commands`, `hookify` and `context7`. To install this repo's plugins anywhere:

  ```
  /plugin install vn-iphone --marketplace imnotanotter/claude-work
  /plugin install bot-writing --marketplace imnotanotter/claude-work
  ```
