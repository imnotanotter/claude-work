# bots branch

The user's Janitor AI bots (mostly Echo Project AUs). This branch is separate from `main` (the iPhone builds) and never merges into it. The repository is public.

- Commit and push straight to `bots`. Never open pull requests.

## Conventions (from the user's earlier bots)
- Files per bot: bio, scenario, lorebook JSON, script `.txt` (ES5), optional initial message and example dialogues. Keep each bot in `bots/<bot-name>/` and read its `NOTES.md` first: the user's AU rules there override canon.
- Token budget: bio about 1,400; scenario about 200; bio + scenario about 1,600, never over 2,000 (Janitor counts Personality + Scenario as permanent tokens). Move detail into the lorebook rather than the bio.
- Style: novel-style plain actions, quoted speech, no asterisks. Never write {{user}}'s actions or words.
- Lorebook: Janitor-importable JSON; each entry's comment says canon, AU or invented.
- Scripts: ES5 only (var/function; no let/const/arrows/template strings). They read `context.chat.last_message`, `message_count`, `last_messages` and append to `context.character.personality` / `.scenario`. Test them in Node with sample chats before handing over.
- Canon source: the Echo Project wiki API (`echoproject.fandom.com/api.php?action=query&prop=revisions&rvslots=main&rvprop=content&titles=<Page>&format=json&formatversion=2`).
- After changing a bot, run the `continuity-reviewer` agent and fix what it finds. The hook warns about token budgets, broken JSON and non-ES5 scripts.
- Use the janitor-ai-bot-builder skill when it is available.
