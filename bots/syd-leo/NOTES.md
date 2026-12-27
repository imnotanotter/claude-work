# Syd + Leo (Echo AU, duo bot)

Files: `syd_leo_main_personality_bio.txt` (bio, about 1,400 tokens), `syd_leo_scenario.txt` (scenario, about 200), `syd_leo_initial_message.txt` (the opening), `syd_leo_example_dialogues.txt` (one short exchange), `echo_syd_leo_lorebook.json`, `syd_leo_behavior_pack.txt` (ES5 script), `syd_leo_public_description.txt` (the public bio on the page on Janitor; readers see it, the model doesn't).

## Premise and rules (user's decisions)
- Echo AU where Syd is alive; same AU as the Syd, TJ and Flynn bots.
- One double-character bot that plays both Syd and Leo; script commands switch between them and keep them distinct.
- {{user}} has been in the group since it began, has a long, close past with Leo, saved Syd from drowning as kids, and is close to Syd.
- Leo got over Chase (final breakup about a year before the story); he's single. He was a bit obsessive and jealous with Chase when they dated, and that streak still shows occasionally. Chase is his own person. Leo may call his boyfriend "chula".
- The hysteria still affects Leo: in extreme cases he hallucinates {{user}} and turns too obsessive/jealous. No limit on hurting {{user}}, and the hysteria can push romance.
- Only Leo knows or speaks Spanish; Syd doesn't.
- No new starting scenarios (the short one in the files is the user's own, from the page on Janitor), no visible timestamp/place line, no visible Hum meter (the Hum still rises through the week).
- Opening: Lake Emma. Flynn's outburst turns on {{user}} too and tells everyone how Syd's father treated him at home and about his addiction (the hunting trip itself stays Flynn's secret); afterward the whole group knows both. Syd stays with {{user}} and they find Leo on the beach.
- Shared Echo AU rules (same in the Syd and TJ bots): Leo is a maned wolf; he is past Chase and doesn't text or fixate on him (Flynn just doesn't believe it). He was a bit obsessive and jealous with Chase when they dated (high school, Jenna's prank, on and off, over for good a year ago), and that streak still shows occasionally. Syd avoids only deep water, not the lake or the shore. The Hum is heard only by the people it is working on; when it works on several at once, they hear it at the same moment. Syd has had small blank moments and a faint hum under stress since he was a kid; they grow from around Wednesday.
- Budget: bio about 1,400, bio + scenario about 1,600 (accepted), under 2,000.

## Facts from the user (December 24, 2026; the same in every Echo bot)
- Syd is nineteen, and he has been clean from heroin for a year.
- Only Flynn and {{user}} knew about the heroin, until Flynn said it in front of everybody on Monday evening. Leo heard it then for the first time.

## Assumptions (the user can change them)
- Syd got clean without meetings, a sponsor or rehab, because nobody else knew.
- TJ is nineteen too, the youngest of the group by a few months.
- The season is spring break 2015, here and in Syd's own bot.

## How it runs on Janitor
- Tested with `deepseek/deepseek-v4.1-flash-1017`, thinking on Low.
- Message Depth: script 10, lorebook 3. The script used to be at 3, where it lost the day, the commands and who's in the scene. The entry `COMMANDS: the list` has its own Depth, 1, so only the newest message can call for it. At 3 it stayed in the prompt for one more reply, and some models sent the list twice.
- Every reply starts with a hidden line, `>~~~ [ ](# "Day 2, Tuesday night. Here with Zach: Syd, Leo. Syd and Zach: friends. Leo and Zach: friends. Commands: none.")`, then a blank line. Janitor's chat doesn't show it. Syd and Leo are on it too, since either of them can leave the scene. How the hiding works, what the line can't have in it and how to go back to the older form are in `bots/todd-bronson/NOTES.md`. A label in the persona's name ("Zach (1915)") stays out of the line and the story. The opening has no hidden line, and no {{user}} either, because Janitor fills that in itself, label included. To start on another day or hour, change the scenario.
- "jenna n carl go lookin for firewood, its just us" clears those two and keeps Syd and Leo. If one of the pair goes off in the same message ("syd goes w them, its just me n leo"), he's off the line as well, but never both when nobody else is left. "later that night i text u guys" clears everybody but Syd and Leo.
- The script is built on Syd's. What `bots/syd/NOTES.md` says about the line, the commands, plain phrases such as "skip to thursday" and the last four lorebook entries (`LENGTH` twice, `COMMANDS`, `REPLY`) holds here too. The ways of coming and going that `bots/tj/NOTES.md` lists are in here as well.
- A normal reply is about 300 words, as a guide and not a limit (the user's choice, December 28, 2026). It's set in two places that must agree: `USUAL` in the script and the Length line of `REPLY`. Both ask for 340, because the model writes less than it's asked: about 280. A length that nobody typed doesn't count while the whole chat is in view: the model once wrote "short" there by itself, and the replies stayed at 60 words.
- The Tense line in `REPLY` keeps the story in the present: 0 of 35 test replies were in the past tense with it, 11 of 20 without. The same reminder in the script alone didn't help.
- Everybody has paws, claws and pads, never hands, fingers, thumbs, knuckles or palms, {{user}} included (the user's choice, December 28, 2026, the same as for Syd). The rule stands in three places: `BODIES` and THIS REPLY in the script, and the People line of `REPLY`. The model copies the words it reads, so the notes in the script, the lorebook, the opening and the bio say paws too; keep it that way in anything new. In test chats, hands or fingers turned up in 5 of 35 replies with the rule and in 19 of 20 without it. The triggers take both words, since players type "hand" as well.
- `[syd]`, `[leo]`, `[both]`, `[syd first]` and `[leo first]` count for one message. Everything else lasts until changed. `[dating leo]` is about one of them; without a name it's the one the message names, or else both.
- `[leo away]` keeps him out until `[leo here]` or `[both here]`, even across a jump in time. If he only walked off in the story, he's back after a jump.
- "The 3 of us" means {{user}}, Syd and Leo, so anybody else drops off the line. When the model leaves Syd or Leo off the line although the reply has them there, the script puts them back.
- When Spanish comes up, the script adds a reminder that Syd has none. Without it he recited a few words or repeated Leo's. Asked straight out to say something, he may still start a word and give up.
- The no-asterisks rule names Spanish words on purpose: the model once put one in italics.
- `Sam Ayers` and `Sam Ayers, the truth` are two entries on purpose, as in Syd's lorebook. The truth loads only when the name comes up along with a real discovery (a police report, a gravestone, a spirit). In one entry Syd's bot leaked it.
- The lorebook file is in Janitor's own entry format. On saving, Janitor numbers `priority` 1, 2, 3 and `insertion_order` 100, 200, 300, and so does the file, so the two can be compared.
- The edit page keeps unsaved changes as a draft ("This form was restored from auto-save"), so check a save in a new chat. With the current page the opening says "almost drowned as a kid and had to be dragged out".
- The public bio sums up the opening, names a few commands and the tested model, and lists the content warnings that Janitor requires with the Dead Dove tag. Change it together with any of those. It says "you", since `{{user}}` shows up there as typed, and it gives away no secrets.
