"The Lost Island" by Your Name

[ =====================================================
  SECTION 1 - RULES FOR ALL CHARACTERS
  Everything here is written for "a person", so when you
  add Kael later you only need new content, not new logic.
  ===================================================== ]

Section 1 - Relationship data

A person can be romanced or unromanced. A person is usually unromanced.
A person has a number called affection.
A person has a number called talk stage.
A person has a number called chat count.

Section 2 - World

The Beach is a room. "You stand on a cold, pebbly beach. A dark cave opens to the north, and a path climbs to the east."
The Cave is north of the Beach. "The cave smells of damp stone. Strange symbols cover the walls."
The Cliff is east of the Beach. "Wind howls at the edge of the cliff. Far below, a small boat rocks in a hidden cove. This is your way off the island."

The silver amulet is on the Beach. "A silver amulet glints between the pebbles."
The description of the silver amulet is "A tarnished amulet engraved with the same symbols you saw in the cave."

Mira is a woman in the Cave.
The description of Mira is "A dark-haired woman with ink-stained fingers. She studies the cave wall as if it might answer back."

When play begins:
	say "You wake up on a beach with no memory of how you got here.[paragraph break]"

Section 3 - Talking (numbered choices)

Chatting is an action applying to one thing.
Understand "talk to [someone]" as chatting.
Understand "chat with [someone]" as chatting.
Understand "speak to [someone]" as chatting.

Picking is an action applying to one number.
Understand "[number]" as picking.

Check chatting when the noun is not Mira:
	say "[The noun] has nothing to say to you." instead.

Check chatting when the talk stage of Mira is not 0:
	say "Mira is waiting for your answer. Type the number of your choice." instead.

[ Carry out changes the world state. Report only prints text. ]
Carry out chatting:
	increase the chat count of Mira by 1;
	if the chat count of Mira is 1:
		now the talk stage of Mira is 1;
	otherwise if the chat count of Mira is 2:
		now the talk stage of Mira is 2;
	otherwise:
		now the talk stage of Mira is 0.

Report chatting:
	if the talk stage of Mira is 1:
		say "Mira looks up. 'You're finally awake.'[paragraph break]1. Ask about the island.[line break]2. Compliment her work.[line break]3. Stay silent.";
	otherwise if the talk stage of Mira is 2:
		say "'Back again?' Mira says, not unkindly.[paragraph break]1. Offer to help her decipher the wall.[line break]2. Ask about her past.[line break]3. Tease her about the curse.";
	otherwise:
		say "Mira smiles. 'I think we've said everything for now.'";
		if the affection of Mira is at least 5:
			say " Maybe it is time to tell her how you feel. (Try CONFESS TO MIRA.)"

Before going when the talk stage of Mira is not 0:
	say "You can't just walk away mid-conversation. Type the number of your choice." instead.

Check picking when the talk stage of Mira is 0:
	say "There is nothing to choose right now." instead.

Check picking when the number understood is less than 1 or the number understood is greater than 3:
	say "Choose 1, 2 or 3." instead.

Carry out picking when the talk stage of Mira is 1:
	if the number understood is 1:
		say "'This island is cursed,' she says quietly. 'Everyone who stays forgets who they were.'";
		increase the affection of Mira by 1;
	otherwise if the number understood is 2:
		say "She smiles, caught off guard. 'Nobody ever notices.'";
		increase the affection of Mira by 2;
	otherwise:
		say "She shrugs and turns back to the wall.";
		decrease the affection of Mira by 1;
	now the talk stage of Mira is 0.

Carry out picking when the talk stage of Mira is 2:
	if the number understood is 1:
		say "'Really?' She hands you a piece of charcoal. 'Start with the left column.'";
		increase the affection of Mira by 2;
	otherwise if the number understood is 2:
		say "'I was a cartographer,' she says. 'I think. It is hard to remember.'";
		increase the affection of Mira by 1;
	otherwise:
		say "'Funny,' she says flatly.";
		decrease the affection of Mira by 1;
	now the talk stage of Mira is 0.

Section 4 - Gifts

Instead of giving the silver amulet to Mira when the player carries the silver amulet:
	move the silver amulet to Mira;
	increase the affection of Mira by 2;
	say "Mira turns the amulet over in her hands. 'Where did you find this?' Her voice is soft."

Section 5 - Confession (the point of no return)

Confessing is an action applying to one thing.
Understand "confess to [someone]" as confessing.
Understand "confess my love to [someone]" as confessing.

Check confessing when the noun is yourself:
	say "That would be a very short conversation." instead.

Check confessing when the noun is romanced:
	say "You have already told [the noun] how you feel." instead.

Check confessing when the affection of the noun is less than 5:
	say "It is too soon. [The noun] would not understand." instead.

Carry out confessing:
	now the noun is romanced.

Report confessing:
	say "[The noun] takes your hand. 'I feel the same,' she says."

Section 6 - Endings

To conclude the story:
	if Mira is romanced:
		end the story finally saying "You and Mira sail away together. Behind you, the curse fades.";
	otherwise:
		end the story saying "You leave the island alone, and forget it by morning."

Every turn when the player is in the Cliff:
	conclude the story.

Section 7 - Debug and tests (remove before release)

Checking mood is an action out of world.
Understand "mood" as checking mood.

Carry out checking mood:
	say "Mira: affection [affection of Mira], chats [chat count of Mira], romanced: [if Mira is romanced]yes[otherwise]no[end if]."

Test good with "take amulet / north / talk to mira / 2 / talk to mira / 1 / give amulet to mira / mood / confess to mira / south / east".
Test alone with "east".
Test soon with "north / talk to mira / 2 / confess to mira / mood".
Test bad-choices with "north / talk to mira / 3 / talk to mira / 3 / mood".
