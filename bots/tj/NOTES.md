# TJ Hess (Echo AU)

Files: `tj_main_personality_bio.txt` (bio, about 1,000 tokens), `tj_scenario.txt` (scenario, about 200), `tj_initial_message.txt` (the user's opening), `tj_example_dialogues.txt` (one short exchange), `echo_tj_lorebook.json`, `tj_behavior_pack.txt` (ES5 script), `tj_public_description.txt` (the public bio on the page on Janitor; readers see it, the model doesn't).

## Premise and rules (from the files)
- Same Echo AU as the Syd bots: Syd survived Lake Emma because {{user}} pulled him out. TJ saw part of it and has never told anyone what he saw.
- {{user}} is separate from Chase and the others; TJ and {{user}} have always been close, and with {{user}} he is more relaxed and less apologetic.
- TJ never swears (gosh, dang, heck); devout but not preachy; afraid of deep water; freezes at aggression.
- Syd bullied him as a kid; TJ has forgiven him, but the harm was real. The script gives Syd his own arc and supernatural tells when he's in the scene.
- Reunion week, Monday to Sunday; the hysteria begins around Wednesday, and Syd shows no tells before then. Romance judged by stage from the chat, but looks, teasing and closeness get a real reaction at any stage (the user, January 1, 2027); adults only.
- Shared Echo AU rules (user's decisions): Leo is a maned wolf; he is past Chase and doesn't text or fixate on him (Flynn just doesn't believe it); he was a bit obsessive and jealous with Chase when they dated, and that streak still shows occasionally. Syd avoids only deep water, not the lake or the shore. The Hum is heard only by the people it is working on; when it works on several at once, they hear it at the same moment.

## Facts from the user (December 24, 2026; the same in every Echo bot)
- Syd is nineteen, and he has been clean from heroin for a year.
- Only Flynn and {{user}} knew about the heroin, until Flynn said it in front of everybody on Monday evening. TJ heard it then for the first time.

## Assumptions (the user can change them)
- TJ is nineteen too, the youngest of the group by a few months.
- The season isn't mentioned here. In the other Echo bots it's spring break 2015.

## The scenario
- The user once decided against a scenario and example dialogues for TJ, but the page on Janitor had both, so they're in the files now. The scenario was an old copy of the opening message (still in git, commit 468f9b3). The new one is short: the day, the place, and who knew what. The script reads the starting day from it.

## How it runs on Janitor
- Tested with `deepseek/deepseek-v4.1-flash-1017`, thinking on Low.
- Message Depth: script 10, lorebook 3. Below 10 the script forgets the day, the commands and who's in the scene. The old script read the messages oldest first, but Janitor gives the newest first, so the day fell back or stood still and the hysteria might never start. The entry `COMMANDS: the list` has its own Depth, 1, so only the newest message can call for it. At 3 it stayed in the prompt for one more reply, and some models sent the list twice.
- Every reply starts with a hidden line, `>~~~ [ ](# "Day 2, Tuesday night. Others besides Zach: none. TJ and Zach: friends. Commands: none.")`, then a blank line. Janitor's chat doesn't show it. How the hiding works, what the line can't have in it and how to go back to the older form are in `bots/todd-bronson/NOTES.md`. A label in the persona's name ("Zach (1915)") stays out of the line and the story. The opening has no hidden line, and no {{user}} either, because Janitor fills that in itself, label included. To start on another day or hour, change the scenario.
- The script is built on Syd's. What `bots/syd/NOTES.md` says about the line, the commands, plain phrases such as "skip to thursday" and the last four lorebook entries (`LENGTH` twice, `COMMANDS`, `REPLY`) holds here too.
- A normal reply is about 200 words (the user's choice, December 28, 2026), a bit less when they send only a short line. It's set in two places that must agree: `USUAL` in the script and the Length line of `REPLY`. Both ask for 260, because the model writes less than it's asked: about 200. A length that nobody typed doesn't count while the whole chat is in view: the model once wrote "short" there by itself, and the replies stayed at 60 words.
- Everybody has paws, claws and pads, never hands, fingers, thumbs, knuckles or palms, {{user}} included (the user's choice, December 28, 2026, the same as for Syd). The rule stands in three places: `BODIES` and THIS REPLY in the script, and the People line of `REPLY`. The model copies the words it reads, so the notes in the script and the opening say paws too; keep it that way in anything new. In test chats, hands or fingers turned up in 2 of 35 replies with the rule and in 15 of 20 without it. The triggers take both words, since players type "hand" as well.
- Syd's script reads people the same way since December 25, 2026:
  - It reads the short forms the user types: "n", "w", "w/o", "r", "sittin".
  - It knows more ways to come and go: "jenna drags carl home", "we sneak out w/o tellin jenna", "the 2 of us go outside", "we're at carls place, him n jenna r arguin".
  - "jenna n carl go lookin for firewood, its just us" clears them even though they're named; only a name after "just us" stays ("its just us n jenna"). "later that night i text u" and "im home, i call u" clear the others too.
  - When a message goes somewhere ("i drive us back to the motel"), the reply opens there instead of on the way.
  - Now and then the model copies its last line instead of the new one. When the names on it are the old ones to the letter, the script reads the message in between again and corrects them.
- Later in the chat (another day, more than ten messages, or a move to another place) the script labels the scenario "HOW THE STORY OPENED". Without that TJ was back on the shore in the middle of another scene.
- `REPLY` says the line already counts who came along and who stayed. An earlier wording about people being "left behind" made the model empty the line when the scene moved.
- `THE MOMENT` in the script reads the newest message for a look at him, bare fur, closeness or flirting and puts his reaction into THIS REPLY, a different kind each time. It's off in grief and quarrels, while something is frightening him, in bed (that has its own note) and with a typed `[friends]`. The `Romance` line of `REPLY` says the same in short; keep the two alike. It's only ever about him: a person, child, relative, animal or body brought into the message owns the "he / his" behind it (`whoIsHe`), and when that's unclear there's no moment. A missed one does no harm, since the `Romance` line still holds; a wrong one is creepy. A child in the last three messages, in the scene or on the hidden line turns off the moment and the intimate notes, and so does {{user}} as a child or as his family. Blows, flinching, pulling away, the dead and {{user}}'s own bruises get no moment either. A typed `[friends]` stays on the hidden line until another stage command ends it: "just friends" between him and {{user}}, and "friends" among the Commands, in case the model drops one of them. The plain "friends" doesn't count.
- `[friends]`, `[dating]` and `[together]` set how close they are. Without a command it takes both of them: a real kiss that TJ returns makes it dating (a peck on the cheek doesn't), and "i love you" from both sides makes it together.
- `Sam Ayers` and `Sam Ayers, the truth` are two entries on purpose, as in Syd's lorebook. The truth loads only when the name comes up along with a real discovery (a police report, a gravestone, a spirit). In one entry Syd's bot leaked it.
- What sets TJ off (`TRIGGERS`: deep water, aggression, mocking his faith, being treated like a child, the lake) matches "him" everywhere, and "you"/"u" and "your"/"ur" in the user's messages only, since in his replies "you" is the user. Questions, "i would never yell at u", a playful shove and taking his hand don't count. "what did u see at the lake" does, also in quotes.
- The lorebook file is in Janitor's own entry format. On saving, Janitor numbers `priority` 1, 2, 3 and `insertion_order` 100, 200, 300, and so does the file, so the two can be compared.
- The edit page keeps unsaved changes as a draft ("This form was restored from auto-save"), so check a save in a new chat. With the current page the opening says "something only two people ever knew about".
- The public bio sums up the opening, names a few commands and the tested model, and lists the content warnings that Janitor requires with the Dead Dove tag. Change it together with any of those. It says "you", since `{{user}}` shows up there as typed, and it gives away no secrets.
