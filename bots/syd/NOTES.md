# Sydney "Syd" Bronson (Echo AU, solo bot)

Files: `syd_main_personality_bio_800_words.txt` (bio, about 1,200 tokens), `syd_scenario.txt` (scenario, about 200), `syd_initial_message.txt` (the user's opening), `syd_example_dialogues.txt` (example dialogues), `echo_syd_lorebook_optimized_800_word_bio.json`, `syd_behavior_pack_optimized_800_word_bio.txt` (ES5 script), `syd_public_description.txt` (the public bio on the page on Janitor; readers see it, the model doesn't).

## Premise and rules (from the files)
- Echo AU where Syd survived: as kids, an unexplained force dragged him under at Lake Emma and {{user}} pulled him out. Never kill him to force the original plot.
- {{user}} is separate from Chase and the others; Syd and {{user}} have always been close.
- Reunion week in spring break 2015, Monday to Sunday; the hysteria begins around Wednesday. (The files said summer 2015 for a day. That was a guess; the user's own Syd + Leo scenario says spring break, and so does canon.)
- Sam Ayers is a reveal-only secret; no character knows it until it's discovered in play.
- Voice: swears naturally but not excessively; no stock tough-guy quips. Romance and desire are judged by stage from the chat, but looks, teasing and closeness get a real reaction at any stage (the user, January 1, 2027); adults only; he stops at once when {{user}} slows or stops.
- Same AU as the Syd + Leo, TJ and Flynn bots. Shared rules (user's decisions): Leo is a maned wolf; he is past Chase and doesn't text or fixate on him (Flynn just doesn't believe it); he was a bit obsessive and jealous with Chase when they dated, and that streak still shows occasionally. Syd avoids only deep water, not the lake or the shore. The Hum is heard only by the people it is working on; when it works on several at once, they hear it at the same moment. Only Leo speaks Spanish.

## Facts from the user (December 24, 2026)
- Syd is nineteen.
- He has been clean from heroin for a year.
- Only Flynn and {{user}} knew about it, until Flynn said it in front of everybody on Monday evening.

## Assumptions (invented to keep the model from making things up; the user can change them)
- He lives alone in a small ground-floor apartment in Payton, half an hour from Echo.
- He got clean without meetings, a sponsor or rehab, because nobody else knew. How Flynn and {{user}} found out is left open.
- He drinks soda or water and keeps no beer, liquor or weed at home.
- TJ is nineteen too, a few months younger.
- His mother, his other relatives and his father's job are left open: he won't talk about them.

## How it runs on Janitor
- Tested with `deepseek/deepseek-v4.1-flash-1017`, thinking on Low.
- Message Depth: script 10, lorebook 3. Below 10 the script forgets the day, the commands and who's in the scene. The old script read the messages oldest first, but Janitor gives the newest first, so the day kept falling back to Monday. The entry `COMMANDS: the list` has its own Depth, 1, so only the newest message can call for it. At 3 it stayed in the prompt for one more reply, and some models sent the list twice.
- The script can't save anything, so every reply starts with a hidden line, `>~~~ [ ](# "Day 2, Tuesday night. Others besides Zach: none. Syd and Zach: friends. Commands: none.")`, then a blank line. Janitor's chat doesn't show it. It isn't a status line, so keep it. How the hiding works, what the line can't have in it and how to go back to the older form are in `bots/todd-bronson/NOTES.md`. If a reply leaves it out, the script goes by the last one it can see and by who has come and gone since.
- How close they are (`friends`, `dating`, `together`) is always in the line. Among the commands the model kept writing "none" over it. Without a command it moves up by itself: a real kiss that the other one doesn't pull away from makes it "dating", and "i love you" from both after that "together". A peck on the cheek, a wish or a kiss he backs out of doesn't count, and `[friends]` keeps it at friends.
- Commands in the line start with "Commands in force:". Only the script writes "in force", so a command the model makes up by itself ("Commands: short") doesn't count.
- A label in the persona's name ("Zach (1915)") stays out of the line and the story.
- The opening has no hidden line, and no {{user}} either, because Janitor fills that in itself, label included. To start the story on another day or hour, change the scenario.
- Without brackets, the script also understands "skip to thursday", "timeskip, friday night", "the next morning", "a few hours later", "its 9 pm", "just us two" and "jenna walks in w tj". A weekday that's only mentioned ("what r u doing friday night", "monday was rough") doesn't move the clock.
- Commands can be written loosely: `[shorter]`, `[long replies]`, `[hysteria 4]`, `[no hum]`, `[we're dating]`, `[short, hum 2]`.
- When they text or call, the script notes that they aren't in the same place, until somebody turns up. "later that night i text u" or "im home, i call u" also sends the others away.
- Who's in the scene is read the same way as in the TJ, Syd + Leo and Todd scripts: who comes along, who stays behind, who's only talked about, and short forms ("n", "w", "u"). "jenna n carl go lookin for firewood, its just us" clears them even though they're named.
- The last four lorebook entries aren't lore: `LENGTH: short`, `LENGTH: long`, `COMMANDS: the list` and `REPLY: where the orders are` (always on, keep it last). Lorebook text sits next to the newest message, so the model obeys it better than the script. Keep the list in `COMMANDS` the same as the one in the script.
- A normal reply is about 200 words (the user's choice, December 28, 2026), a bit less when they send only a short line. It's set in two places that must agree: `LENGTH.normal` in the script and the Length line of `REPLY`. Both ask for 320, because the model writes less than it's asked now that speech has a limit: about 200. A length that nobody typed doesn't count while the whole chat is in view: the model once wrote "short" there by itself, and the replies stayed at 60 words.
- `THE MOMENT` in the script reads the newest message for a look at him, bare fur, closeness or flirting and puts his reaction into THIS REPLY, a different kind each time. It's off in grief, fights and anything else heavy, in bed (that has its own note) and with a typed `[friends]`. The `Romance` line of `REPLY` says the same in short; keep the two alike. It's only ever about him: a person, child, relative, animal or body brought into the message owns the "he / his" behind it (`whoIsHe`), and when that's unclear there's no moment. A missed one does no harm, since the `Romance` line still holds; a wrong one is creepy. A child in the last three messages, in the scene or on the hidden line turns off the moment and the intimate notes, and so does {{user}} as a child or as his family. Blows, flinching, pulling away, the dead and {{user}}'s own bruises get no moment either. A typed `[friends]` stays on the hidden line until another stage command ends it: "just friends" between him and {{user}}, and "friends" among the Commands, in case the model drops one of them. The plain "friends" doesn't count.
- His lines are whole sentences, one or two at a time: "two short ones" gave scraps and afterthoughts, which the user didn't like (January 1, 2027).
- "Talks too much" means the words in quotes, not the length (the user, December 30, 2026). About a third of a reply is spoken: the limit of 45 words is in `LENGTH.normal` and the Speech line of `REPLY`, and the two must agree. A word count alone didn't hold: asked "how was work" he still said about 95 words. What holds is how many times he speaks, a sentence or two each, and one sentence for an answer. Going quiet when the user says so is a line in `REPLY` too. `NOTES.lighter` needs heavy words in two of the last three replies and must not order jokes: "be funny" gave a riddle right after he was asked for some rest.
- `REPLY` also makes the replies take turns: one opens with speech, the next with an action or a sound. Without that he opened up to 12 replies in a row the same way.
- `Sam Ayers` and `Sam Ayers, the truth` are two entries on purpose. The truth loads only when the name comes up along with a real discovery; in one entry the model leaked it.
- `{{user}}` isn't filled in inside lorebook text.
- Whatever is stated as a fact in the always-on notes gets recited ("thirty miles" turned up all the time), so keep numbers and colorful details out of them.
- The example dialogues set the length and the paragraphs. Leave out facts about the user and new names, since those are what gets copied.
- The public bio sums up the opening, names a few commands and the tested model, and lists the content warnings that Janitor requires with the Dead Dove tag. Change it together with any of those. It says "you", since `{{user}}` shows up there as typed, and it gives away no secrets.
