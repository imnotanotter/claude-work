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
- Budget: bio about 1,400, scenario about 200, total about 1,600.

## How it runs on Janitor (tested on DeepSeek V3.2)
- The script's Message Depth must be 10. At 2 it forgets the day, the commands and who's in the scene.
- The script can't save anything, so every reply ends in a hidden line, `[//]: # (Day 2, Tuesday night. Others besides Zach: none. Commands: none.)`. Janitor doesn't show it. It isn't a status line, so keep it. A garbled or old copy of it can't wipe out settings.
- Commands last until changed, except `[on duty]` / `[off duty]` (until the next day) and `[pov todd]` (one reply).
- The last five lorebook entries aren't lore: `LENGTH: short`, `LENGTH: long`, `POV`, `COMMANDS` and `REPLY` (always on). Lorebook text sits next to the newest message, so the model obeys it better than the script. Keep the list in `COMMANDS` the same as the one in the script.
- `{{user}}` isn't filled in inside lorebook text.
