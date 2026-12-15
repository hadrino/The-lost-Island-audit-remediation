"The Lost Island" by Your Name

[ =====================================================
  PART A - GENERIC RULES (work for ANY person)
  PART B - CONTENT (world and per-character texts)
  PART C - DEBUG AND TESTS

  HOW RELATIONSHIPS WORK
  - Each character has six dialogue tiers. A tier opens only when its
    condition is met (see "tier is open for" in Part A).
  - Affection goes from 0 to 10. When one character passes 6 and then 8,
    the other character loses 1 point each time (rivalry).
  - Confession needs affection 8. The rival then becomes indifferent
    (affection below 6) or hostile (affection 6 or more).
  - If BOTH characters reach 10 before any confession, the love triangle
    collapses: both turn hostile, no romance and no final tier are possible,
    and the only ending left is the lonely one.
  ===================================================== ]

Part A - Generic rules

Section 1 - Relationship data

Attitude is a kind of value. The attitudes are friendly, indifferent and hostile.

A person has an attitude.
A person can be romanced or unromanced. A person is usually unromanced.
A person can be familiar or unfamiliar. A person is usually unfamiliar.
A person can be warned or unwarned. A person is usually unwarned.
A person can be fulfilled or unfulfilled. A person is usually unfulfilled.
A person has a number called affection.
A person has a number called talk stage.
A person has a number called progress.
A person has a number called last stage.
A person has a number called drain level.
A person has a thing called favorite gift.
A person has some text called nickname.
A person has some text called affectionate nickname.

The talk partner is a person that varies. The talk partner is Mira.

Tablet-read is a truth state that varies. Tablet-read is false.
Logbook-read is a truth state that varies. Logbook-read is false.
Cove-found is a truth state that varies. Cove-found is false.
Compass-found is a truth state that varies. Compass-found is false.
Page-found is a truth state that varies. Page-found is false.
Triangle-collapse is a truth state that varies. Triangle-collapse is false.
Final-warning-given is a truth state that varies. Final-warning-given is false.

To decide which person is the rival of (P - a person):
	if P is Mira:
		decide on Kael;
	otherwise:
		decide on Mira.

To reveal the hidden path:
	now cove-found is true.

Section 2 - Affection, rivalry and the love triangle

To raise affection of (P - a person) by (N - a number):
	let R be the rival of P;
	increase the affection of P by N;
	if the affection of P is greater than 10:
		now the affection of P is 10;
	if P is unromanced:
		if the affection of P is at least 6 and the drain level of P is less than 1:
			now the drain level of P is 1;
			drain R because of P;
		if the affection of P is at least 8 and the drain level of P is less than 2:
			now the drain level of P is 2;
			drain R because of P;
	settle the love triangle.

To drain (R - a person) because of (P - a person):
	if R is unromanced and the affection of R is greater than 0:
		decrease the affection of R by 1;
		if R is unwarned:
			now R is warned;
			say "[paragraph break][R] glances your way and says nothing. Something between you has cooled a little."

To settle the love triangle:
	if triangle-collapse is false and Mira is unromanced and Kael is unromanced:
		if the affection of Mira is at least 10 and the affection of Kael is at least 10:
			now triangle-collapse is true;
			now the attitude of Mira is hostile;
			now the attitude of Kael is hostile;
			say "[paragraph break]Word travels fast on a small island. Mira and Kael have both come to understand how much the other means to you, and neither can forgive being only half of a choice. When you look for them again, both have turned away.";
		otherwise:
			let H be the affection of Mira;
			if the affection of Kael is greater than H:
				now H is the affection of Kael;
			if H is at least 8 and final-warning-given is false and Mira is familiar and Kael is familiar:
				now final-warning-given is true;
				say "[paragraph break]The air between Mira and Kael has changed. You cannot give your heart to both of them, and the longer you wait, the less either will believe you. If you mean to choose, now is the time."

To update familiarity of (P - a person):
	if P is unfamiliar and the affection of P is at least 4 and the attitude of P is friendly:
		now P is familiar;
		say "[paragraph break][italic type]From now on, [P] calls you [affectionate nickname of P].[roman type]".

To say address of (P - a person):
	if P is familiar:
		say "[affectionate nickname of P]";
	otherwise:
		say "[nickname of P]".

Section 3 - Dialogue tiers and their unlock conditions

To decide whether tier (N - a number) is open for (P - a person):
	if the attitude of P is not friendly:
		decide no;
	if N is greater than the last stage of P:
		decide no;
	if P is Mira:
		if N is 3 and tablet-read is false:
			decide no;
		if N is 4 and page-found is false:
			decide no;
		if N is 5 and Kael is unfamiliar:
			decide no;
		if N is 6 and Mira is unromanced:
			decide no;
	otherwise:
		if N is 4 and compass-found is false:
			decide no;
		if N is 5 and Mira is unfamiliar:
			decide no;
		if N is 6 and Kael is unromanced:
			decide no;
	decide yes.

Section 4 - Talking (numbered choices, chained menus)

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

[ A talk starts at the next unfinished tier if it is open. ]
Carry out chatting:
	now the talk partner is the noun;
	let T be the progress of the noun plus 1;
	if tier T is open for the noun:
		now the talk stage of the noun is T;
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

[ Runs after the reaction text from part B. It records the finished tier and moves on
  to the next one if its condition is met, otherwise it ends the conversation. ]
Last carry out picking rule:
	now the progress of the talk partner is the talk stage of the talk partner;
	update familiarity of the talk partner;
	let T be the progress of the talk partner plus 1;
	if tier T is open for the talk partner:
		now the talk stage of the talk partner is T;
		say "[paragraph break]";
		show the menu for the talk partner;
	otherwise:
		now the talk stage of the talk partner is 0;
		say "[paragraph break]";
		show the farewell for the talk partner.

Section 5 - Gifts

Instead of giving something to someone when the attitude of the second noun is not friendly:
	say "[The second noun] does not seem interested in anything you have to offer." instead.

Instead of giving something to someone when the player carries the noun and the attitude of the second noun is friendly and the favorite gift of the second noun is the noun:
	move the noun to the second noun;
	raise affection of the second noun by 2;
	show the gift reaction for the second noun;
	update familiarity of the second noun.

Section 6 - Confession (the point of no return)

Confessing is an action applying to one thing.
Understand "confess to [someone]" as confessing.
Understand "confess my love to [someone]" as confessing.

Check confessing when the noun is yourself:
	say "That would be a very short conversation." instead.

Check confessing when the noun is romanced:
	say "You have already told [the noun] how you feel." instead.

Check confessing when the attitude of the noun is not friendly:
	say "[The noun] will not even look at you." instead.

Check confessing when the affection of the noun is less than 8:
	say "It is too soon. [The noun] would not understand." instead.

[ The rival reacts: hostile if they were already close, indifferent otherwise. ]
Carry out confessing:
	now the noun is romanced;
	let R be the rival of the noun;
	if the affection of R is at least 6:
		now the attitude of R is hostile;
	otherwise:
		now the attitude of R is indifferent.

Section 7 - Leaving the island (the player chooses when)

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
	if triangle-collapse is true:
		end the story saying "At the cove, you wait for someone to come, and no one does. Mira and Kael have each learned what the other meant to you, and neither forgives it. You row away alone, and the island's silence follows you across the water.";
	otherwise if Mira is romanced:
		if Mira is fulfilled:
			end the story finally saying "Mirabel stands beside you in the boat, the sailcloth map folded against her heart. Behind you, the island's forgetting loosens its grip, and for the first time in years she remembers every name she ever knew.";
		otherwise:
			end the story finally saying "You and Mira sail away together. Behind you, the curse fades, though some of what she lost will never come back.";
	otherwise if Kael is romanced:
		if Kael is fulfilled:
			end the story finally saying "Kael plays the finished song as the cove slips away behind you. By the time the shore is a thin line, he has stopped trying to remember the missing verse, because you have given it a new ending.";
		otherwise:
			end the story finally saying "You and Kael sail away at dawn, his music carrying across the water.";
	otherwise:
		if tablet-read is true or logbook-read is true:
			end the story saying "You leave the island alone, carrying its warning. You will never forget it.";
		otherwise:
			end the story saying "You leave the island alone, and forget it by morning."

Part B - Content

Section 8 - World

The Beach is a room. "You stand on a cold, pebbly beach. A dark cave opens to the north, a path climbs to the east, rocky tidepools lie to the south, and the broken ribs of a shipwreck jut from the sand to the west."
The Cave is north of the Beach. "The cave smells of damp stone. Strange symbols cover the walls. A narrow passage leads further north."
The Shrine is north of the Cave. "Moss covers a ring of standing stones. A stone tablet leans against the largest one."
The Cliff is east of the Beach. "Wind howls at the edge of the cliff.[if cove-found is true] A steep path leads down to a hidden cove.[end if] A crumbling lighthouse stands to the north, its iron door shut."
The Cove is below the Cliff. "A small wooden boat rests on the sand, its oars neatly stowed. Whenever you are ready, you could SAIL AWAY."
The Tidepools are south of the Beach. "Shallow pools glitter between black rocks. A narrow channel winds on to the south."
The Spring is south of the Tidepools. "A clear freshwater pool lies among the rocks, fed by a tide channel that comes and goes with the sea."
The Wreck is west of the Beach. "The hull of an old ship lies on its side, half-buried in sand. A rusted chest is wedged beneath the deck."
The Lighthouse is a room. "The keeper left in a hurry. A spiral staircase climbs into darkness, and a writing desk stands beneath the single window."

The iron door is north of the Cliff and south of the Lighthouse. It is a door. It is closed, locked and lockable.
The brass key unlocks the iron door.

Instead of going down when the player is in the Cliff and cove-found is false:
	say "The cliff drops away in sheer rock. You see no way down."

The silver amulet is in the Beach. "A silver amulet glints between the pebbles."
The description of the silver amulet is "A tarnished amulet engraved with the same symbols you saw in the cave."

The sea-glass shard is in the Tidepools. "A shard of green sea-glass catches the light."
The description of the sea-glass shard is "Smooth and green, worn round by the waves."

The weathered compass is in the Spring. "A weathered compass lies half-buried in the sand beneath the water."
The description of the weathered compass is "Scratched initials are worn into the brass back. The needle still swings toward the sea."

Carry out taking the weathered compass:
	now compass-found is true.

The rusted chest is a closed openable container in the Wreck. It is fixed in place.
The brass key is in the rusted chest.
The description of the brass key is "A small brass key, green at the edges."

The writing desk is a supporter in the Lighthouse. It is fixed in place.
The torn journal page is on the writing desk. "A torn journal page lies on the desk."
The description of the torn journal page is "A page torn from a keeper's log, covered in a neat, anxious hand. Half of it is a map of the coast."

Carry out taking the torn journal page:
	now page-found is true.

The logbook is on the writing desk. It is fixed in place.
The description of the logbook is "The last entries are written in a failing hand. 'Day forty. I forgot my daughter's name today.' Further down: 'There is a boat in the cove beneath the cliff. The path starts where the wind goes quiet. I will not leave while there is still someone to warn.'"

Carry out examining the logbook:
	now logbook-read is true;
	reveal the hidden path.

The stone tablet is in the Shrine. It is fixed in place.
The description of the stone tablet is "You brush off the moss. The symbols spell out a warning: those who stay on the island forget themselves, and those who leave carry its secret."

Carry out examining the stone tablet:
	now tablet-read is true.

The cave wall is in the Cave. It is scenery.
Understand "symbols" or "carvings" or "wall" or "walls" as the cave wall.

Instead of examining the cave wall:
	if tablet-read is true:
		if cove-found is false:
			reveal the hidden path;
			say "With the tablet's warning fresh in your mind, the spirals finally make sense. They wind inward toward the east, where a line of wave marks ends at the cliff. There must be a hidden path down to the sea.";
		otherwise:
			say "The spiral still points east, toward the cliff and the hidden path below it.";
	otherwise:
		say "Spirals and wavy lines wind across the stone. They mean nothing to you yet."

The wooden boat is in the Cove. It is scenery.
The description of the wooden boat is "A small wooden boat, patched but sound. Its oars are neatly stowed."

Instead of giving the weathered compass to Kael:
	say "Better to tell Kael where you found it first. Try talking to him."

Instead of giving the torn journal page to Mira:
	say "Mira should hear where you found it first. Try talking to her."

Mira is a woman in the Cave.
The description of Mira is "A dark-haired woman with ink-stained fingers. She studies the cave wall as if it might answer back."

Kael is a man in the Beach.
The description of Kael is "A black-haired man with golden eyes and tanned skin. He wears a shell necklace and carries a staff in one hand and an instrument in the other."

When play begins:
	now the favorite gift of Mira is the silver amulet;
	now the favorite gift of Kael is the sea-glass shard;
	now the last stage of Mira is 6;
	now the last stage of Kael is 6;
	now the nickname of Mira is "stranger";
	now the affectionate nickname of Mira is "wanderer";
	now the nickname of Kael is "castaway";
	now the affectionate nickname of Kael is "little tide";
	say "You wake up on a beach with no memory of how you got here.[paragraph break]".

Section 9 - Menus (one phrase for all characters)

To show the menu for (P - a person):
	if P is Mira:
		if the talk stage of Mira is 1:
			say "Mira looks up. 'You're finally awake, [address of Mira].'[paragraph break]1. Ask about the island.[line break]2. Compliment her work.[line break]3. Stay silent.";
		otherwise if the talk stage of Mira is 2:
			say "Mira turns back to the wall and traces a symbol with one finger. 'Strange. I have not talked to anyone in a long while.'[paragraph break]1. Offer to help her decipher the wall.[line break]2. Ask about her past.[line break]3. Tease her about the curse.";
		otherwise if the talk stage of Mira is 3:
			say "Mira looks up from the wall as you approach. 'You have been to the shrine, [address of Mira]. What did the tablet say?'[paragraph break]1. Tell her the whole warning.[line break]2. Say it was only moss and cracks.[line break]3. Suggest she read it herself.";
		otherwise if the talk stage of Mira is 4:
			say "Mira kneels and spreads a scrap of sailcloth across the floor. 'You found something in the lighthouse,' she says, studying you. 'I have been copying these symbols for weeks. Tell me about it.'[paragraph break]1. Tell her about the lighthouse.[line break]2. Ask her to read the page with you.[line break]3. Keep the page to yourself.";
		otherwise if the talk stage of Mira is 5:
			say "Mira keeps her eyes on the sailcloth. 'You have been spending time with the musician on the beach.'[paragraph break]1. Say he is only a friend.[line break]2. Ask what she remembers of her past.[line break]3. Say it is none of her business.";
		otherwise if the talk stage of Mira is 6:
			say "Mira takes your hands in front of the wall. 'I remembered something this morning,' she says, breathless. 'My name. It is Mirabel.'[paragraph break]1. Say her name back to her.[line break]2. Tell her you will go wherever the boat goes.[line break]3. Say you need a little more time.";
	otherwise if P is Kael:
		if the talk stage of Kael is 1:
			say "Kael plucks a string on his instrument. 'So, [address of Kael]. What brings you to my beach?'[paragraph break]1. Admit you remember nothing.[line break]2. Praise his music.[line break]3. Ask him to leave you alone.";
		otherwise if the talk stage of Kael is 2:
			say "Kael sits on a rock, tuning his instrument. 'You look like someone with questions.'[paragraph break]1. Ask him to teach you a song.[line break]2. Ask about his staff.[line break]3. Accuse him of knowing about the curse.";
		otherwise if the talk stage of Kael is 3:
			say "Kael looks out at the sea. 'Sooner or later everyone wants off this island. Have you thought about leaving?'[paragraph break]1. Say you would leave with him.[line break]2. Say you are not ready to decide.[line break]3. Say you will go alone.";
		otherwise if the talk stage of Kael is 4:
			say "Kael stops playing. 'You have been to the tide channel,' he says slowly. 'Did you find a compass there? My father's?'[paragraph break]1. Give him the compass.[line break]2. Ask what it meant to his father.[line break]3. Say you want to keep it for now.";
		otherwise if the talk stage of Kael is 5:
			say "Kael watches the cave entrance. 'You have been to see the woman in the cave,' he says, lightly. Too lightly.[paragraph break]1. Say she is only a friend.[line break]2. Ask him to tell you about his father.[line break]3. Tell him he sounds jealous.";
		otherwise if the talk stage of Kael is 6:
			say "Kael sits with you on the sand at dusk, his instrument across his knees. 'My father wrote me a song before he left,' he says. 'I never learned the ending. I want you to hear what I remember.'[paragraph break]1. Ask him to play it.[line break]2. Offer to hum along.[line break]3. Say you need a little more time."

Section 10 - Idle lines, farewells, hints and reactions to gifts

To show the idle line for (P - a person):
	if the attitude of P is hostile:
		show the cold shoulder for P;
	otherwise if the attitude of P is indifferent:
		show the distant line for P;
	otherwise if P is Mira:
		if Mira is fulfilled:
			say "Mira squeezes your hand. 'Whenever you are ready, [address of Mira].'";
		otherwise:
			say "Mira smiles. 'I think we've said everything for now.'";
			show the waiting hint for Mira;
			if the affection of Mira is at least 8 and Mira is unromanced:
				say " Maybe it is time to tell her how you feel. (Try CONFESS TO MIRA.)";
	otherwise if P is Kael:
		if Kael is fulfilled:
			say "Kael smiles at you over his instrument. 'Whenever you are ready, [address of Kael].'";
		otherwise:
			say "Kael grins. 'Come find me when you have a new story, [address of Kael].'";
			show the waiting hint for Kael;
			if the affection of Kael is at least 8 and Kael is unromanced:
				say " Maybe it is time to tell him how you feel. (Try CONFESS TO KAEL.)"

To show the cold shoulder for (P - a person):
	if P is Mira:
		say "Mira does not look up from the wall. 'We have nothing more to say to each other.'";
	otherwise if P is Kael:
		say "Kael turns his back and plays a harsh, broken chord."

To show the distant line for (P - a person):
	if P is Mira:
		say "Mira glances up politely. 'Good to see you,' she says, in the tone of someone greeting a stranger.";
	otherwise if P is Kael:
		say "Kael nods without breaking his melody. 'Castaway,' he says, and nothing more."

To show the farewell for (P - a person):
	if the attitude of P is hostile:
		show the cold shoulder for P;
	otherwise if the attitude of P is indifferent:
		show the distant line for P;
	otherwise if P is Mira:
		if the affection of Mira is at least 4:
			say "Mira turns back to the wall, tracing the symbols once more. The silence between you is comfortable.";
		otherwise:
			say "Mira turns back to the wall and does not look at you again.";
		show the waiting hint for Mira;
	otherwise if P is Kael:
		say "Kael returns to his instrument, and a soft melody drifts across the beach.";
		show the waiting hint for Kael.

[ Tells the player what a locked tier is waiting for. ]
To show the waiting hint for (P - a person):
	let T be the progress of P plus 1;
	if P is Mira:
		if T is 3:
			say " 'I wonder what is written on that tablet in the shrine,' she murmurs.";
		otherwise if T is 4:
			say " 'There is a page missing from this record,' she mutters. 'Perhaps the old keeper took it up to the lighthouse.'";
		otherwise if T is 5:
			say " She glances toward the beach. 'The musician plays beautifully. Have you spoken with him?'";
	otherwise if P is Kael:
		if T is 4:
			say " 'I keep thinking about my father's compass,' he says. 'It was lost near the tide channel to the south.'";
		otherwise if T is 5:
			say " He looks toward the cave. 'The woman in there keeps to herself. Have you spoken with her?'"

To show the gift reaction for (P - a person):
	if P is Mira:
		say "Mira takes the silver amulet, turning it over in careful hands. 'I have not seen one of these in years,' she says softly. 'Thank you.'";
	otherwise if P is Kael:
		say "Kael takes the sea-glass shard and holds it up to the light. 'The sea gives and takes,' he says, smiling. 'Thank you for this.'"

To show the rival reaction for (P - a person):
	let R be the rival of P;
	if the attitude of R is hostile:
		say "[paragraph break][R] hears of it before the day is out. When your eyes meet, the warmth drains from [R] and something cold and hurt takes its place.";
	otherwise:
		say "[paragraph break][R] hears of it before the day is out, and only nods, distant, as if you had become a stranger again."

Section 11 - Mira's reactions

Carry out picking when the talk partner is Mira and the talk stage of Mira is 1:
	if the number understood is 1:
		say "'This island is cursed,' she says quietly. 'Everyone who stays forgets who they were.'";
		raise affection of Mira by 1;
	otherwise if the number understood is 2:
		say "She smiles, caught off guard. 'Nobody ever notices.'";
		raise affection of Mira by 2;
	otherwise:
		say "She shrugs and turns back to the wall.";
		decrease the affection of Mira by 1.

Carry out picking when the talk partner is Mira and the talk stage of Mira is 2:
	if the number understood is 1:
		say "'Really?' She hands you a piece of charcoal. 'Start with the left column.'";
		raise affection of Mira by 2;
	otherwise if the number understood is 2:
		say "'I was a cartographer,' she says. 'I think. It is hard to remember.'";
		raise affection of Mira by 1;
	otherwise:
		say "'Funny,' she says flatly.";
		decrease the affection of Mira by 1.

Carry out picking when the talk partner is Mira and the talk stage of Mira is 3:
	if the number understood is 1:
		say "She listens without interrupting, then lets out a slow breath. 'Those who stay forget themselves. So I am running out of time.' She looks at you differently now.";
		raise affection of Mira by 2;
	otherwise if the number understood is 2:
		say "She raises an eyebrow. 'Cracks do not make a person go pale.' You have lost a little of her trust.";
		decrease the affection of Mira by 1;
	otherwise:
		say "'I would rather hear it from you,' she says, a little shyly. 'I trust your eyes more than mine.'";
		raise affection of Mira by 1.

Carry out picking when the talk partner is Mira and the talk stage of Mira is 4:
	if the number understood is 1:
		say "'A lighthouse,' she breathes. She presses the page against her sailcloth, and the missing line of the map snaps into place. 'The spiral ends in a cove below the Cliff. A hidden path starts at the edge, where the wind goes quiet.'";
		raise affection of Mira by 3;
		reveal the hidden path;
	otherwise if the number understood is 2:
		say "'Read it with me,' she says, and together you piece it out: the keeper hid a boat in a cove below the Cliff, reached by a path that starts where the wind goes quiet.";
		raise affection of Mira by 2;
		reveal the hidden path;
	otherwise:
		say "Her face closes like a door. 'Then keep your secrets.'";
		decrease the affection of Mira by 2.

Carry out picking when the talk partner is Mira and the talk stage of Mira is 5:
	if the number understood is 1:
		say "'Only a friend,' she repeats, and something in her shoulders eases. 'Good. I did not like how that felt.'";
		raise affection of Mira by 2;
	otherwise if the number understood is 2:
		say "She hesitates. 'I was a cartographer. I mapped these coasts. I remember the ink, but not my own face.' She smiles faintly. 'It helps to say it out loud.'";
		raise affection of Mira by 3;
	otherwise:
		say "'Of course,' she says coldly. 'It is none of my business.'";
		decrease the affection of Mira by 2.

Carry out picking when the talk partner is Mira and the talk stage of Mira is 6:
	if the number understood is 1:
		say "'Mirabel,' you say. She laughs, shakily, and tears spill over. 'Nobody has said it in so long.'";
		now Mira is fulfilled;
	otherwise if the number understood is 2:
		say "'Then we go together,' she whispers, resting her forehead against yours. 'Wherever the boat goes.'";
		now Mira is fulfilled;
	otherwise:
		say "She nods, though something dims behind her eyes. 'I understand. I will wait.'"

Report confessing when the noun is Mira:
	say "Mira takes your hand. 'I feel the same, [address of Mira],' she says.";
	show the rival reaction for Mira.

Section 12 - Kael's reactions

Carry out picking when the talk partner is Kael and the talk stage of Kael is 1:
	if the number understood is 1:
		say "'Then we have something in common,' he says, and the grin softens.";
		raise affection of Kael by 1;
	otherwise if the number understood is 2:
		say "He laughs, surprised and pleased. 'Most people just ask me to stop.'";
		raise affection of Kael by 2;
	otherwise:
		say "He shrugs and strums something low and mournful.";
		decrease the affection of Kael by 1.

Carry out picking when the talk partner is Kael and the talk stage of Kael is 2:
	if the number understood is 1:
		say "He places your fingers on the strings. 'Slowly. Let the sound find you.'";
		raise affection of Kael by 2;
	otherwise if the number understood is 2:
		say "'It was my father's,' he says. 'It points to the sea when I am lost.'";
		raise affection of Kael by 1;
	otherwise:
		say "His golden eyes narrow. 'Careful what you say on my beach.'";
		decrease the affection of Kael by 1.

Carry out picking when the talk partner is Kael and the talk stage of Kael is 3:
	if the number understood is 1:
		say "He stops playing. 'Then listen,' he says in a low voice. 'There is a boat hidden in a cove below the Cliff. The path starts behind the rocks at the edge. Not many people know.'";
		raise affection of Kael by 2;
		reveal the hidden path;
	otherwise if the number understood is 2:
		say "'Fair enough,' he says. 'The tide will wait.'";
		raise affection of Kael by 1;
	otherwise:
		say "He nods slowly, hiding something behind the smile. 'Of course.'";
		decrease the affection of Kael by 2.

Carry out picking when the talk partner is Kael and the talk stage of Kael is 4:
	if the number understood is 1:
		if the player carries the weathered compass:
			move the weathered compass to Kael;
			say "Kael takes the compass as if it might break. His thumb finds the scratched initials on its back. 'The sea gives and takes,' he whispers. 'Thank you.'";
			raise affection of Kael by 3;
		otherwise:
			say "'Under the sand of the tide channel,' you tell him. He closes his eyes. 'Then it is still there. Thank you.'";
			raise affection of Kael by 1;
	otherwise if the number understood is 2:
		say "'He said a compass does not tell you where to go,' Kael says. 'Only where you are. He never knew the difference.'";
		raise affection of Kael by 2;
	otherwise:
		say "His smile goes thin. 'Keep it, then,' he says, and plays a sharp, bitter chord.";
		decrease the affection of Kael by 2.

Carry out picking when the talk partner is Kael and the talk stage of Kael is 5:
	if the number understood is 1:
		say "'A friend,' he says. The tension leaves his shoulders. 'Good. Then I have no reason to be foolish.'";
		raise affection of Kael by 2;
	otherwise if the number understood is 2:
		say "He sets the instrument down. 'He was a fisherman. He sang while he mended nets, and he stopped when he started forgetting my name.' His voice cracks on the last word.";
		raise affection of Kael by 3;
	otherwise:
		say "His smile slips. 'Jealous? Of a woman who talks to walls?' But his playing falters, and you know you struck true.";
		decrease the affection of Kael by 1.

Carry out picking when the talk partner is Kael and the talk stage of Kael is 6:
	if the number understood is 1:
		say "He plays the melody slowly, stopping where his memory fails. You listen until the last note fades, and he does not look away.";
		now Kael is fulfilled;
	otherwise if the number understood is 2:
		say "You hum what you heard, and Kael's eyes widen. He finds the missing phrase beneath your voice. 'There it is,' he breathes.";
		now Kael is fulfilled;
	otherwise:
		say "He nods slowly. 'Of course. The tide will wait.' But the song stays unfinished."

Report confessing when the noun is Kael:
	say "Kael sets down his instrument and takes your hand. 'I hoped you would say that, [address of Kael],' he says.";
	show the rival reaction for Kael.

Part C - Debug and tests (remove before release)

Checking mood is an action out of world.
Understand "mood" as checking mood.

Carry out checking mood:
	say "Mira: affection [affection of Mira], [attitude of Mira], progress [progress of Mira], romanced: [if Mira is romanced]yes[otherwise]no[end if].[line break]";
	say "Kael: affection [affection of Kael], [attitude of Kael], progress [progress of Kael], romanced: [if Kael is romanced]yes[otherwise]no[end if].[line break]";
	say "Tablet [if tablet-read is true]yes[otherwise]no[end if], logbook [if logbook-read is true]yes[otherwise]no[end if], cove [if cove-found is true]yes[otherwise]no[end if], compass [if compass-found is true]yes[otherwise]no[end if], page [if page-found is true]yes[otherwise]no[end if], collapse [if triangle-collapse is true]yes[otherwise]no[end if]."

Test mira-route with "north / north / examine tablet / south / talk to mira / 2 / 1 / 1 / south / west / open chest / take key / east / east / unlock iron door with key / open iron door / north / take page / south / west / talk to kael / 2 / 1 / 2 / north / talk to mira / 1 / 2 / confess to mira / talk to mira / 1 / mood / south / east / down / sail away / yes".
Test kael-route with "south / south / take compass / north / north / talk to kael / 2 / 1 / 1 / 1 / north / talk to mira / 2 / 1 / south / talk to kael / 2 / confess to kael / talk to kael / 1 / mood / east / down / sail away / yes".
Test triangle with "take amulet / south / take shard / south / take compass / north / north / north / north / examine tablet / south / give amulet to mira / talk to mira / 2 / 1 / 1 / south / give shard to kael / talk to kael / 2 / 1 / 1 / 1 / 2 / west / open chest / take key / east / east / unlock iron door with key / open iron door / north / take page / south / west / north / talk to mira / 1 / 2 / mood / confess to mira / south / east / down / sail away / yes".
Test alone with "talk to kael / 3 / 3 / 1 / east / down / sail away / yes".
Test lore-alone with "north / north / examine tablet / south / examine wall / south / east / down / sail away / yes".
Test logbook-route with "west / open chest / take key / east / east / unlock iron door with key / open iron door / north / examine logbook / south / down / sail away / yes".
Test hidden-cove with "east / down / sail away / mood".
Test no-return with "north / north / examine tablet / south / examine wall / south / east / down / sail away / no / mood / up / west".
Test gated with "north / talk to mira / 2 / 1 / talk to mira / mood".
Test too-soon with "north / talk to mira / 2 / confess to mira / mood".
Test bad-choices with "north / talk to mira / 3 / 3 / mood".
Test nickname with "north / talk to mira / 2 / 1 / mood".
