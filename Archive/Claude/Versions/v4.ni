"The Lost Island" by Your Name

[ =====================================================
  PART A - GENERIC RULES (work for ANY person)
  PART B - CONTENT (world and per-character texts)
  PART C - DEBUG AND TESTS
  A conversation is started once with TALK TO and then runs
  through all of the character's menus without retyping.
  ===================================================== ]

Part A - Generic rules

Section 1 - Relationship data

A person can be romanced or unromanced. A person is usually unromanced.
A person has a number called affection.
A person has a number called talk stage.
A person has a number called chat count.
A person has a thing called favorite gift.

The talk partner is a person that varies. The talk partner is Mira.

Tablet-read is a truth state that varies. Tablet-read is false.

Section 2 - Talking (numbered choices, chained menus)

Chatting is an action applying to one thing.
Understand "talk to [someone]" as chatting.
Understand "chat with [someone]" as chatting.
Understand "speak to [someone]" as chatting.

Picking is an action applying to one number.
Understand "[number]" as picking.

Check chatting when the noun is yourself:
	say "You mutter something to yourself. It does not help." instead.

Check chatting when the talk stage of the talk partner is not 0:
	say "[The talk partner] is waiting for your answer. Type the number of your choice." instead.

Before chatting when the number of romanced people is at least 1 and the noun is unromanced:
	say "[The noun] gives you a wary look. 'People talk on this island, you know.'[paragraph break]"

[ The first talk starts the conversation at menu 1. Later visits only show a short line. ]
Carry out chatting:
	now the talk partner is the noun;
	increase the chat count of the noun by 1;
	if the chat count of the noun is 1:
		now the talk stage of the noun is 1;
	otherwise:
		now the talk stage of the noun is 0.

Report chatting:
	if the talk stage of the noun is not 0:
		show the menu for the noun;
	otherwise:
		show the idle line for the noun.

Before going when the talk stage of the talk partner is not 0:
	say "You can't just walk away mid-conversation. Type the number of your choice." instead.

Check picking when the talk stage of the talk partner is 0:
	say "There is nothing to choose right now." instead.

Check picking when the number understood is less than 1 or the number understood is greater than 3:
	say "Choose 1, 2 or 3." instead.

[ Runs after the reaction text from part B. Moves on to the next menu automatically,
  or closes the conversation after the last one. ]
Last carry out picking rule:
	if the talk stage of the talk partner is less than 3:
		increase the talk stage of the talk partner by 1;
		say "[paragraph break]";
		show the menu for the talk partner;
	otherwise:
		now the talk stage of the talk partner is 0;
		say "[paragraph break]The conversation winds down."

Section 3 - Gifts

Instead of giving something to someone when the player carries the noun and the favorite gift of the second noun is the noun:
	move the noun to the second noun;
	increase the affection of the second noun by 2;
	say "[The second noun] takes [the noun], turning it over in careful hands. 'Where did you find this?'"

Section 4 - Confession (the point of no return)

Confessing is an action applying to one thing.
Understand "confess to [someone]" as confessing.
Understand "confess my love to [someone]" as confessing.

Check confessing when the noun is yourself:
	say "That would be a very short conversation." instead.

Check confessing when the noun is romanced:
	say "You have already told [the noun] how you feel." instead.

Check confessing when the affection of the noun is less than 6:
	say "It is too soon. [The noun] would not understand." instead.

Carry out confessing:
	now the noun is romanced.

To warn of rivals:
	if the number of romanced people is at least 2:
		say "[paragraph break]Somewhere on the island, a door slams. You have a bad feeling about this."

Section 5 - Leaving the island (the player chooses when)

Departing is an action applying to nothing.
Understand "sail away" or "sail" or "row away" or "depart" or "leave the island" as departing.

Check departing when the player is not in the Cove:
	say "You would need a boat for that. Perhaps there is one somewhere along the coast." instead.

Check departing when the talk stage of the talk partner is not 0:
	say "Finish the conversation first. Type the number of your choice." instead.

Carry out departing:
	say "This is it. Once you sail, you will not come back. Leave the island for good? ";
	if the player consents:
		conclude the story;
	otherwise:
		say "You step back from the boat. There is still time."

To conclude the story:
	if the number of romanced people is at least 2:
		end the story saying "Word travels fast on a small island. Mira and Kael learn the truth, and neither will look at you. The boat leaves without you.";
	otherwise if Mira is romanced:
		end the story finally saying "You and Mira sail away together. Behind you, the curse fades.";
	otherwise if Kael is romanced:
		end the story finally saying "You and Kael sail away at dawn, his music carrying across the water.";
	otherwise:
		if tablet-read is true:
			end the story saying "You leave the island alone, carrying the tablet's warning. You will never forget it.";
		otherwise:
			end the story saying "You leave the island alone, and forget it by morning."

Part B - Content

Section 6 - World

The Beach is a room. "You stand on a cold, pebbly beach. A dark cave opens to the north, a path climbs to the east, and rocky tidepools lie to the south."
The Cave is north of the Beach. "The cave smells of damp stone. Strange symbols cover the walls. A narrow passage leads further north."
The Shrine is north of the Cave. "Moss covers a ring of standing stones. A stone tablet leans against the largest one."
The Cliff is east of the Beach. "Wind howls at the edge of the cliff. A steep path leads down to a hidden cove."
The Cove is below the Cliff. "A small wooden boat rests on the sand, its oars neatly stowed. Whenever you are ready, you could SAIL AWAY."
The Tidepools are south of the Beach. "Shallow pools glitter between black rocks."

The silver amulet is in the Beach. "A silver amulet glints between the pebbles."
The description of the silver amulet is "A tarnished amulet engraved with the same symbols you saw in the cave."

The sea-glass shard is in the Tidepools. "A shard of green sea-glass catches the light."
The description of the sea-glass shard is "Smooth and green, worn round by the waves."

The stone tablet is in the Shrine. It is fixed in place.
The description of the stone tablet is "You brush off the moss. The symbols spell out a warning: those who stay on the island forget themselves, and those who leave carry its secret."

Carry out examining the stone tablet:
	now tablet-read is true.

Mira is a woman in the Cave.
The description of Mira is "A dark-haired woman with ink-stained fingers. She studies the cave wall as if it might answer back."

Kael is a man in the Beach.
The description of Kael is "A black-haired man with golden eyes and tanned skin. He wears a shell necklace and carries a staff in one hand and an instrument in the other."

When play begins:
	now the favorite gift of Mira is the silver amulet;
	now the favorite gift of Kael is the sea-glass shard;
	say "You wake up on a beach with no memory of how you got here.[paragraph break]";
	say "A man approaches you. 'I have never seen you before. Are you a castaway? What is your name?'[paragraph break]"

Section 7 - Menus (one phrase for all characters)

To show the menu for (P - a person):
	if P is Mira:
		if the talk stage of Mira is 1:
			say "Mira looks up. 'You're finally awake.'[paragraph break]1. Ask about the island.[line break]2. Compliment her work.[line break]3. Stay silent.";
		otherwise if the talk stage of Mira is 2:
			say "'Back again?' Mira says, not unkindly.[paragraph break]1. Offer to help her decipher the wall.[line break]2. Ask about her past.[line break]3. Tease her about the curse.";
		otherwise if the talk stage of Mira is 3:
			say "Mira studies you for a long moment. 'I think the symbols form a map. Do you want to see?'[paragraph break]1. Say you would follow her anywhere.[line break]2. Ask her to explain it first.[line break]3. Say it is a waste of time.";
	otherwise if P is Kael:
		if the talk stage of Kael is 1:
			say "Kael plucks a string on his instrument. 'So, castaway. What brings you to my beach?'[paragraph break]1. Admit you remember nothing.[line break]2. Praise his music.[line break]3. Ask him to leave you alone.";
		otherwise if the talk stage of Kael is 2:
			say "Kael sits on a rock, tuning his instrument. 'You look like someone with questions.'[paragraph break]1. Ask him to teach you a song.[line break]2. Ask about his staff.[line break]3. Accuse him of knowing about the curse.";
		otherwise if the talk stage of Kael is 3:
			say "Kael looks out at the sea. 'The boat in the cove is the only way off. Have you thought about leaving?'[paragraph break]1. Say you would sail with him.[line break]2. Say you are not ready to decide.[line break]3. Say you will go alone."

To show the idle line for (P - a person):
	if P is Mira:
		say "Mira smiles. 'I think we've said everything for now.'";
		if the affection of Mira is at least 6:
			say " Maybe it is time to tell her how you feel. (Try CONFESS TO MIRA.)";
	otherwise if P is Kael:
		say "Kael grins. 'Come find me when you have a new story.'";
		if the affection of Kael is at least 6:
			say " Maybe it is time to tell him how you feel. (Try CONFESS TO KAEL.)"

Section 8 - Mira's reactions

Carry out picking when the talk partner is Mira and the talk stage of Mira is 1:
	if the number understood is 1:
		say "'This island is cursed,' she says quietly. 'Everyone who stays forgets who they were.'";
		increase the affection of Mira by 1;
	otherwise if the number understood is 2:
		say "She smiles, caught off guard. 'Nobody ever notices.'";
		increase the affection of Mira by 2;
	otherwise:
		say "She shrugs and turns back to the wall.";
		decrease the affection of Mira by 1.

Carry out picking when the talk partner is Mira and the talk stage of Mira is 2:
	if the number understood is 1:
		say "'Really?' She hands you a piece of charcoal. 'Start with the left column.'";
		increase the affection of Mira by 2;
	otherwise if the number understood is 2:
		say "'I was a cartographer,' she says. 'I think. It is hard to remember.'";
		increase the affection of Mira by 1;
	otherwise:
		say "'Funny,' she says flatly.";
		decrease the affection of Mira by 1.

Carry out picking when the talk partner is Mira and the talk stage of Mira is 3:
	if the number understood is 1:
		say "Her cheeks color. 'Careful. I might hold you to that.'";
		increase the affection of Mira by 2;
	otherwise if the number understood is 2:
		say "'Good,' she says. 'Someone who asks before leaping.'";
		increase the affection of Mira by 1;
	otherwise:
		say "Her face closes like a door. 'Then leave me to my work.'";
		decrease the affection of Mira by 2.

Report confessing when the noun is Mira:
	say "Mira takes your hand. 'I feel the same,' she says.";
	warn of rivals.

Section 9 - Kael's reactions

Carry out picking when the talk partner is Kael and the talk stage of Kael is 1:
	if the number understood is 1:
		say "'Then we have something in common,' he says, and the grin softens.";
		increase the affection of Kael by 1;
	otherwise if the number understood is 2:
		say "He laughs, surprised and pleased. 'Most people just ask me to stop.'";
		increase the affection of Kael by 2;
	otherwise:
		say "He shrugs and strums something low and mournful.";
		decrease the affection of Kael by 1.

Carry out picking when the talk partner is Kael and the talk stage of Kael is 2:
	if the number understood is 1:
		say "He places your fingers on the strings. 'Slowly. Let the sound find you.'";
		increase the affection of Kael by 2;
	otherwise if the number understood is 2:
		say "'It was my father's,' he says. 'It points to the sea when I am lost.'";
		increase the affection of Kael by 1;
	otherwise:
		say "His golden eyes narrow. 'Careful what you say on my beach.'";
		decrease the affection of Kael by 1.

Carry out picking when the talk partner is Kael and the talk stage of Kael is 3:
	if the number understood is 1:
		say "He stops playing. 'I would like that more than I can say.'";
		increase the affection of Kael by 2;
	otherwise if the number understood is 2:
		say "'Fair enough,' he says. 'The tide will wait.'";
		increase the affection of Kael by 1;
	otherwise:
		say "He nods slowly, hiding something behind the smile. 'Of course.'";
		decrease the affection of Kael by 2.

Report confessing when the noun is Kael:
	say "Kael sets down his instrument and takes your hand. 'I hoped you would say that,' he says.";
	warn of rivals.

Part C - Debug and tests (remove before release)

Checking mood is an action out of world.
Understand "mood" as checking mood.

Carry out checking mood:
	say "Mira: affection [affection of Mira], romanced: [if Mira is romanced]yes[otherwise]no[end if].[line break]";
	say "Kael: affection [affection of Kael], romanced: [if Kael is romanced]yes[otherwise]no[end if].[line break]";
	say "Tablet read: [if tablet-read is true]yes[otherwise]no[end if]."

Test mira-route with "take amulet / north / talk to mira / 2 / 1 / 1 / give amulet to mira / mood / confess to mira / south / east / down / sail away / yes".
Test kael-route with "south / take glass / north / talk to kael / 2 / 1 / 1 / give glass to kael / mood / confess to kael / east / down / sail away / yes".
Test both-bad with "take amulet / north / talk to mira / 2 / 1 / 1 / give amulet to mira / confess to mira / south / south / take glass / north / talk to kael / 2 / 1 / 1 / give glass to kael / confess to kael / east / down / sail away / yes".
Test alone with "east / down / sail away / yes".
Test lore-alone with "north / north / examine tablet / south / south / east / down / sail away / yes".
Test no-return with "east / down / sail away / no / mood / up / west".
Test too-soon with "north / talk to mira / 2 / confess to mira / mood".
Test bad-choices with "north / talk to mira / 3 / 3 / 3 / mood".
Test chain with "north / talk to mira / 2 / 2 / 2 / talk to mira / mood".
