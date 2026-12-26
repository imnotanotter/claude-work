# Todd Bronson (The Smoke Room)

Files: `todd_main_personality_bio.txt` (bio, about 1,400 tokens), `smoke_room_todd_lorebook.json`, `todd_behavior_pack.txt` (ES5 script), `todd_initial_message.txt` (the opening), `todd_scenario.txt` (scenario), `todd_example_dialogues.txt` (example dialogues), `todd_public_description.txt` (the public bio on the page on Janitor; readers see it, the model doesn't).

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
- Jack Abner was found on the Monday morning the story starts, as in the public description on Janitor. Without a date the model guesses anything from five days to two weeks.
- Hattie and Andy are in the Windy City and Todd has never met them, unless the chat brings them to Echo. `PEOPLE: William's family, once they're in Echo` loads only then.
- Todd wears no hat (none in canon).
- The user's full name, family, home and past are the user's to tell. The bot asks, or leaves them out.
- Budget: bio about 1,400, scenario about 200, total about 1,600.

## How it runs on Janitor
- Best model for the price, December 2026: `deepseek/deepseek-v4.1-flash-1017` with thinking on Low. Second: `z-ai/glm-5.3-flash` on Low. On `deepseek/deepseek-v3.2:floor` leave thinking off, or Janitor stops sending the temperature.
- The script's Message Depth must be 10. At 2 it forgets the day, the commands and who's in the scene.
- The script can't save anything, so every reply starts with a hidden line, `>~~~ [ ](# "Day 2, Tuesday night. Others besides Zach: none. Commands: none.")`, then a blank line. The `>~~~` opens an empty quote, and Janitor's chat shows nothing of what follows on that line, brackets included, even while the reply is still coming in. The story may never stand on that line, or it's hidden too. Until December 26, 2026 the line began at `[ ](#`: half of it flashed by in 22 of 25 test replies, and Janitor cut it off at the first ")", so anything with a bracket left the rest above the story. The My Chats cards still do that, so the script keeps brackets out of the line. The space between the brackets matters: with `[](# ...)` the cards show the raw line, and an HTML comment shows in the chat. (A card keeps its old text when a message is edited, so test a new format with a new reply.) It isn't a status line, so keep it. A garbled or old copy of it can't wipe out settings, and if a reply leaves it out the script goes by the last one it can see. Older chats have it as `[ ](# "...")`, as `[](# "...")`, or at the end as `[//]: # (...)`, and the script still reads all three. In a chat that has the first of these, the model goes over to the new form by itself (99 of 100 test replies). A reply that already shows a leftover keeps it until it's edited with the pencil.
- Only Janitor's web chat was checked, not the phone app. If the app puts an empty box above the replies, take `>~~~ ` out of `hiddenLine()` in the script and out of the lorebook entry `REPLY: where the orders are` (twice there); the older form hides the line too, apart from what is said above.
- A label in the persona's name ("Zach (1915)") stays out of the line and the story. The script gets the name as `persona_name`, uses it without the label wherever the bio, the scenario or the script says {{user}}, and tells the model it's only a label. For the same message, the label got into the story in 22 of 40 replies before and in 1 of 40 after. Replies from before December 25, 2026 still have it on their line, and the model sometimes copies it from there (6 of 35): take it out with the pencil.
- The opening has no hidden line and no {{user}} in it. Janitor takes the line out before the script or the model sees it, so it did nothing there, and Janitor fills in {{user}} itself, label included. To start the story on another day or hour, change the scenario.
- The model once wrote itself a reminder above the line ("... only appears as already written; keep him off the page now"). `REPLY` now says nothing goes above the line. It's too rare to measure: 0 of 132 test replies to that same message had one, with the old files or the new. The model doesn't copy one from an earlier reply either (0 of 30).
- The model likes to copy the line from its last reply, mistakes included. The last line of `REPLY` tells it where the right one is, and that corrects a wrong day within a reply or two. Say it plainly ("the line in the last reply is out of date"): "don't copy it" did worse in tests.
- The script has already counted a jump like `[next day]` or `[three days later]`, and it ignores a reply that counts the jump twice. It also ignores a setting that turns up in the line without anybody having typed it.
- After a jump, "morning, sheriff" or "supper" in the user's message sets the hour.
- Whoever is on the line stays in the scene. "On the walk home", "when she's gone" or "marcy heads home" takes them off; "marcy walks home with us" keeps her on. When only one of them leaves ("nik says hes beat n heads home"), the others stay; until December 24, 2026 that emptied the scene. Questions and wishes ("nik wants to go home") don't count, and "she heads home" means the only woman there.
- The script reads the short forms the user types: "n", "w", "w/o", "r", "sittin".
- "nik n cynthia go up to get another round so its just us" clears them even though they're named; only a name after "just us" stays ("its just us n nik"). "later that night" counts as now, not as an old story.
- An (ooc) request is followed without anybody in the story mentioning it. `(ooc: undo that)` plays the scene again without it.
- Commands last until changed, except `[on duty]` / `[off duty]` (until the next day) and `[pov todd]` (one reply).
- The last five lorebook entries aren't lore: `LENGTH: short`, `LENGTH: long`, `POV`, `COMMANDS` and `REPLY` (always on). Lorebook text sits next to the newest message, so the model obeys it better than the script. Keep the list in `COMMANDS` the same as the one in the script.
- A secret Todd doesn't know goes in its own entry with secondary keys, not in one that loads all the time, or the model leaks it. `PEOPLE: Jack Abner, the truth` loads only when Sam comes up along with Jack.
- A fact the model keeps getting wrong usually means its entry didn't load. Check the keys first, including how people really ask ("your ear", "your boy", "mom"). Janitor matches whole words, so a name also needs its form without the apostrophe ("marcys", "mamas").
- `{{user}}` isn't filled in inside lorebook text.
- Ask for about 100 words and the model writes about 145; ask for 120 and it writes about 155.
- The example dialogues set the length and the paragraphs, and their lines hardly ever turn up in replies. Leave out facts about the user (a family, a house) and new names, since those are what gets copied.
- The user's custom prompt on the proxy isn't needed for Todd: his files already say the same things. Its line "Move the scene forward with something new in each reply" makes him run long: with the older files, 74 of 270 replies went over 170 words with the prompt and 39 of 270 without it. The other bots don't all have a no-asterisks rule of their own, so for them delete only that line.
- A dance loads `PLACES: The Stag`. Without it the model invents a harvest dance at a grange hall.
- The public bio sums up the opening, names a few commands and the tested model, and lists the content warnings that Janitor requires with the Dead Dove tag. Change it together with any of those. It says "you", since `{{user}}` shows up there as typed, and it gives away no secrets.
