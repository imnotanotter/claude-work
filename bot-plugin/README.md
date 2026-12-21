# bot-writing

Claude Code plugin for the user's Janitor AI bots.

- **Agent `continuity-reviewer`:** reads a bot's bio, scenario, lorebook, script and examples (and the folder's NOTES.md) and reports contradictions, unmarked canon changes, voice/style slips, script mismatches and token waste. Read-only.
- **Hook (after each edit):**
  - bio / personality / scenario `.txt`: counts tokens with the llama3 tokenizer and warns when bio + scenario go over budget (bio 1,500; bio + scenario 1,600; hard limit 2,000). Put a `budget.json` like `{"bio": 1400, "total": 1600, "hard": 2000}` in a bot's folder to change it. Silent when within budget.
  - `*lorebook*.json`: must be valid JSON.
  - `*script*` / `*behavior*` `.txt`/`.js`: must parse as ES5.

The first check installs `llama3-tokenizer-js` and `acorn` into `~/.cache/bot-writing` (needs Node and npm).

Install: `/plugin install bot-writing --marketplace imnotanotter/claude-work`
