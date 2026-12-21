# Janitor AI bots

The user's Janitor AI character bots, kept apart from the iPhone builds on `main`.

**This repository is public**: anything on this branch can be read by anyone.

## Layout
One folder per bot under `bots/`:

```
bots/<bot-name>/
  NOTES.md                 # premise, AU rules, decisions (read first; overrides canon)
  *_bio.txt                # Personality field (permanent tokens)
  *_scenario*.txt          # Scenario field (permanent tokens)
  *_lorebook.json          # lorebook, imported through Janitor's JSON editor (<> icon)
  *_script.txt / *_behavior_pack.txt   # Advanced script, ES5
  *_initial_message.txt, *_example_dialogues*.txt   # temporary tokens
  budget.json              # optional, e.g. {"bio": 1400, "total": 1600, "hard": 2000}
```

## Checks (bot-writing plugin)
Turned on by `.claude/settings.json`. After each edit Claude Code checks:
- bio + scenario token budget (llama3 tokenizer; default bio 1,500, bio + scenario 1,600, hard 2,000)
- lorebook is valid JSON
- script parses as ES5

The `continuity-reviewer` agent reads a whole bot and reports contradictions, unmarked canon changes and style slips.
