# Todd Bronson (The Smoke Room)

Files: `todd_main_personality_bio.txt` (bio, about 1,400 tokens), `smoke_room_todd_lorebook.json`, `todd_behavior_pack.txt` (ES5 script), `todd_initial_message.txt` (the opening), `todd_scenario.txt` (scenario). No example-dialogue file for now (user's decision).

## Premise and rules (user's decisions)
- Todd Bronson from The Smoke Room (Echo, summer 1915), modeled on the user's Sydney and other Echo bots.
- {{user}} has been close friends with Todd for a long time; both are close with William Adler and are around each other regularly.
- Not a duo bot: Todd leads, but the bot can speak in character as William when he's in the scene (`[william here]` / `[william away]`).
- Starting point: a Monday night around eleven. Todd turns up at {{user}}'s house, dirty and bloodied: three men jumped him on his way home without his badge or gun, and {{user}}'s place was closer. The riot, the ladies and William being out are not in the opening for now (user's decision).
- Hysteria builds day by day, and also with every 40 messages; at its worst Todd can turn on {{user}} (`[hum off]` disables it).
- The three ladies dancing into the mine: not in the opening for now. He sees them once at most (the night of the riot) and never again.
- William is almost a second father to Todd.
- The family being Mormon is written as fact (the wiki treats it as a guess).
- Todd lives with just his parents and has no brothers or sisters (assumption: the wiki names none). The house keeps no coffee or liquor, and he drinks neither. When he's ill or in bed, that's his parents' house too.
- Todd has been a deputy for four years, since he was nineteen (assumption). Sheriff McKinney swore him in and was shot dead two years ago; William took over then.
- How Todd and {{user}} met is the user's to tell. The bot doesn't make it up.
- Hattie and Andy are in the Windy City and Todd has never met them, unless the chat brings them to Echo. `PEOPLE: William's family, once they're in Echo` loads only then.
- Todd wears no hat (none in canon).
- Budget: bio about 1,400, scenario about 200, total about 1,600.

## How it runs on Janitor
- Best model for the price, December 2026: `deepseek/deepseek-v4.1-flash-1017` with thinking on Low. Second: `z-ai/glm-5.3-flash` on Low. On `deepseek/deepseek-v3.2:floor` leave thinking off, or Janitor stops sending the temperature.
- The script's Message Depth must be 10. At 2 it forgets the day, the commands and who's in the scene.
- The script can't save anything, so every reply starts with a hidden line, `[](# "Day 2, Tuesday night. Others besides Zach: none. Commands: none.")`, then a blank line. Janitor doesn't show it in the chat or in My Chats (an HTML comment or `[//]:` in that spot does show). It isn't a status line, so keep it. A garbled or old copy of it can't wipe out settings, and if a reply leaves it out the script goes by the last one it can see. Older chats have it at the end as `[//]: # (...)`, and the script still reads that.
- The model likes to copy the line from its last reply, mistakes included. The last line of `REPLY` tells it where the right one is, and that corrects a wrong day within a reply or two. Say it plainly ("the line in the last reply is out of date"): "don't copy it" did worse in tests.
- The script has already counted a jump like `[next day]` or `[three days later]`, and it ignores a reply that counts the jump twice. It also ignores a setting that turns up in the line without anybody having typed it.
- After a jump, "morning, sheriff" or "supper" in the user's message sets the hour.
- Whoever is on the line stays in the scene. "On the walk home", "when she's gone" or "marcy heads home" takes them off; "marcy walks home with us" keeps her on.
- An (ooc) request is followed without anybody in the story mentioning it. `(ooc: undo that)` plays the scene again without it.
- Commands last until changed, except `[on duty]` / `[off duty]` (until the next day) and `[pov todd]` (one reply).
- The last five lorebook entries aren't lore: `LENGTH: short`, `LENGTH: long`, `POV`, `COMMANDS` and `REPLY` (always on). Lorebook text sits next to the newest message, so the model obeys it better than the script. Keep the list in `COMMANDS` the same as the one in the script.
- A secret Todd doesn't know goes in its own entry with secondary keys, not in one that loads all the time, or the model leaks it. `PEOPLE: Jack Abner, the truth` loads only when Sam comes up along with Jack.
- A fact the model keeps getting wrong usually means its entry didn't load. Check the keys first, including how people really ask ("your ear", "your boy", "mom"). Janitor matches whole words, so a name also needs its form without the apostrophe ("marcys", "mamas").
- `{{user}}` isn't filled in inside lorebook text.
