# Audyt kodu Inform 7

- Conversation ID: `6b2079be-a2d8-83eb-90bd-f54903f92aab`
- Source file: `conversations-001.json`
- Created (UTC): `2026-12-14T23:20:31Z`
- Updated (UTC): `2026-12-15T23:17:20Z`
- Current node: `7b27ac0f-2b04-4390-8105-c500cef7d086`
- Category: `PEWNA`

Węzły są wypisane w kolejności z mapowania źródłowego. Relacje `parent`/`children` zachowują rozgałęzienia; pustych węzłów nie pominięto.

## Węzeł strukturalny `e8e90b57-0e05-4cc0-89b0-92350d31b172` (bez wiadomości)

- Parent: ``
- Children: `bbb21cd9-522c-44df-9d7a-a7313892a72e`

## user — 2026-12-14T23:21:08Z

- Message ID: `bbb21cd9-522c-44df-9d7a-a7313892a72e`
- Node ID: `bbb21cd9-522c-44df-9d7a-a7313892a72e`
- Parent: `e8e90b57-0e05-4cc0-89b0-92350d31b172`
- Children: `58e4d7ff-0582-4119-9d52-9f74f548f3c5`

### Original author object

```json
{"role":"user","name":null}
```

### Content part 1

```text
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

Cartography-level is a number that varies. Cartography-level is 0.
Glyph-level is a number that varies. Glyph-level is 0.
Ancient-level is a number that varies. Ancient-level is 0.
Music-level is a number that varies. Music-level is 0.
Rooms-charted is a number that varies. Rooms-charted is 0.
Glyphs-read is a number that varies. Glyphs-read is 0.
Translations-done is a number that varies. Translations-done is 0.

Manuscript-found is a truth state that varies. Manuscript-found is false.
Manuscript-shown is a truth state that varies. Manuscript-shown is false.
Ancient-phrase-known is a truth state that varies. Ancient-phrase-known is false.
Ruins-door-revealed is a truth state that varies. Ruins-door-revealed is false.
Vault-open is a truth state that varies. Vault-open is false.
Tune-menu-open is a truth state that varies. Tune-menu-open is false.
Dividers-delivered is a truth state that varies. Dividers-delivered is false.
Dividers-returned is a truth state that varies. Dividers-returned is false.
Songbook-returned is a truth state that varies. Songbook-returned is false.
Tablet-translated is a truth state that varies. Tablet-translated is false.
Wall-translated is a truth state that varies. Wall-translated is false.
Logbook-translated is a truth state that varies. Logbook-translated is false.
Manuscript-translated is a truth state that varies. Manuscript-translated is false.

An instrument is a kind of thing.
A thing has a number called difficulty.
A thing has a number called correct tune.
The tune instrument is a thing that varies.

A room can be charted or uncharted. A room is usually uncharted.
A room can be carved or bare. A room is usually bare.
A room can be deciphered or undeciphered. A room is usually undeciphered.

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

Check picking when the talk stage of the talk partner is 0 and tune-menu-open is false:
	say "There is nothing to choose right now." instead.

Check picking when the number understood is less than 1 or the number understood is greater than 3:
	say "Choose 1, 2 or 3." instead.

[ Runs after the reaction text from part B. It records the finished tier and moves on
  to the next one if its condition is met, otherwise it ends the conversation. ]
To finish the dialogue step:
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

Last carry out picking rule:
	if tune-menu-open is true:
		now tune-menu-open is false;
	otherwise:
		finish the dialogue step.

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
			end the story finally saying "Mirabel stands beside you in the boat, the sailcloth map folded against her heart.[if dividers-returned is true] Her old brass dividers hang at her belt.[end if] Behind you, the island's forgetting loosens its grip, and for the first time in years she remembers every name she ever knew.";
		otherwise:
			end the story finally saying "You and Mira sail away together. Behind you, the curse fades, though some of what she lost will never come back.";
	otherwise if Kael is romanced:
		if Kael is fulfilled:
			end the story finally saying "Kael plays the finished song as the cove slips away behind you.[if songbook-returned is true] The songbook lies open on his knee, its last page finally complete.[end if] By the time the shore is a thin line, he has stopped trying to remember the missing verse, because you have given it a new ending.";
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
The Shrine is north of the Cave. "Moss covers a ring of standing stones. A stone tablet leans against the largest one. Paths lead west into a grove and east toward broken walls."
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
		say "Spirals and wavy lines wind across the stone. They mean nothing to you yet.";
	translate the cave wall.

The wooden boat is in the Cove. It is scenery.
The description of the wooden boat is "A small wooden boat, patched but sound. Its oars are neatly stowed."

Instead of giving the weathered compass to Kael:
	say "Better to tell Kael where you found it first. Try talking to him."

Instead of giving the torn journal page to Mira:
	say "Mira should hear where you found it first. Try talking to her."

Mira is a woman in the Cave.
The description of Mira is "A white-haired woman with ink-stained fingers. She studies the cave wall as if it might answer back."

Kael is a man in the Beach.
The description of Kael is "A black-haired man with golden eyes and tanned skin. He wears a shell necklace and carries a staff in one hand and an instrument in the other. A small glass bottle hangs at his belt, stoppered with wax."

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
		show the teaching hint for Mira;
	otherwise if P is Kael:
		if Kael is fulfilled:
			say "Kael smiles at you over his instrument. 'Whenever you are ready, [address of Kael].'";
		otherwise:
			say "Kael grins. 'Come find me when you have a new story, [address of Kael].'";
			show the waiting hint for Kael;
			if the affection of Kael is at least 8 and Kael is unromanced:
				say " Maybe it is time to tell him how you feel. (Try CONFESS TO KAEL.)";
		show the teaching hint for Kael.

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

Section 13 - Lessons, skills and practice

[ Skills are taught once affection reaches 6.
  Mira teaches cartography, glyph reading and the ancient language.
  Kael teaches music (clay ocarina, reed pipe, silver flute).
  Mastering all three of Mira's skills reveals the stone door in the Ruins. ]

Learning is an action applying to one topic.
Understand "learn [text]" as learning.
Understand "study [text]" as learning.

Carry out learning:
	if the player's command includes "cartography" or the player's command includes "map" or the player's command includes "maps":
		run the cartography lesson;
	otherwise if the player's command includes "glyph" or the player's command includes "glyphs" or the player's command includes "signs":
		run the glyph lesson;
	otherwise if the player's command includes "ancient" or the player's command includes "language" or the player's command includes "tongue":
		run the ancient lesson;
	otherwise if the player's command includes "music" or the player's command includes "ocarina" or the player's command includes "pipe" or the player's command includes "flute" or the player's command includes "instrument":
		run the music lesson;
	otherwise:
		say "You could learn cartography, glyph reading, the ancient language or music, if the right person were willing to teach you."

To run the cartography lesson:
	if Mira is not in the location:
		say "Only Mira can teach you cartography, and she is not here.";
	otherwise if the attitude of Mira is not friendly:
		say "Mira will not teach you anything right now.";
	otherwise if the affection of Mira is less than 6:
		say "'Perhaps when we know each other better,' Mira says. She does not trust you with her craft yet.";
	otherwise if cartography-level is 0:
		now cartography-level is 1;
		say "Mira unrolls a scrap of vellum and shows you how to read a coastline: scale, bearing, the way a shore lies against the sea. 'Now practice,' she says. 'Use DRAW MAP in places you have not charted. A good map shows what the eye misses.'";
	otherwise if cartography-level is 1:
		if rooms-charted is less than 4:
			say "'You need more practice before I show you more,' Mira says. 'Chart at least four places with DRAW MAP.' (Charted so far: [rooms-charted].)";
		otherwise:
			now cartography-level is 2;
			say "Mira corrects your lines with a steady hand. 'Better,' she says. 'You are beginning to see the island as a whole.'";
	otherwise if cartography-level is 2:
		if rooms-charted is less than 8:
			say "'Not yet,' Mira says. 'Chart at least eight places before we continue.' (Charted so far: [rooms-charted].)";
		otherwise:
			now cartography-level is 3;
			say "Mira smiles, truly smiles. 'There is nothing more I can teach you about maps. You see what I see.'";
			settle the ruins door;
	otherwise:
		say "There is nothing left that Mira can teach you about maps."

To run the glyph lesson:
	if Mira is not in the location:
		say "Only Mira can teach you to read the old signs, and she is not here.";
	otherwise if the attitude of Mira is not friendly:
		say "Mira will not teach you anything right now.";
	otherwise if the affection of Mira is less than 6:
		say "'Perhaps when we know each other better,' Mira says. She does not trust you with her craft yet.";
	otherwise if glyph-level is 0:
		now glyph-level is 1;
		say "Mira shows you how to read the carved signs: the spiral for beginnings, the wave for passage, the bar for warning. 'Use READ SIGNS where something has been carved,' she says. 'The old carvers loved to hide things in their marks.'";
	otherwise if glyph-level is 1:
		if glyphs-read is less than 2:
			say "'Read more carvings first,' Mira says. 'Two places at least.' (Read so far: [glyphs-read].)";
		otherwise:
			now glyph-level is 2;
			say "Mira traces a faint pattern with one finger. 'Some marks only show themselves once you know how to look. Go back to the places you could not fully read.'";
	otherwise if glyph-level is 2:
		if glyphs-read is less than 4:
			say "'Read more carvings first,' Mira says. 'Four places at least.' (Read so far: [glyphs-read].)";
		otherwise:
			now glyph-level is 3;
			say "Mira nods slowly. 'You read the old signs better than I do now. There is nothing left to teach.'";
			settle the ruins door;
	otherwise:
		say "There is nothing left that Mira can teach you about the signs."

To run the ancient lesson:
	if Mira is not in the location:
		say "Only Mira can teach you the ancient language, and she is not here.";
	otherwise if the attitude of Mira is not friendly:
		say "Mira will not teach you anything right now.";
	otherwise if the affection of Mira is less than 6:
		say "'Perhaps when we know each other better,' Mira says. She does not trust you with her craft yet.";
	otherwise if manuscript-shown is false:
		say "'The old tongue is not something I can teach from memory,' Mira says. 'Show me something written in it first.'";
	otherwise if ancient-level is 0:
		now ancient-level is 1;
		say "'This is the old tongue of the island's first keepers,' Mira says, holding the manuscript to the light. 'I knew it once. Let me teach you what I remember. Try reading the manuscript again, and anything else carved or written in it.'";
	otherwise if ancient-level is 1:
		if translations-done is less than 2:
			say "'Translate more of the old writing first,' Mira says. 'Two pieces at least.' (Translated so far: [translations-done].)";
		otherwise:
			now ancient-level is 2;
			say "Mira hums as she corrects your pronunciation. 'Slowly. The old tongue is spoken from the chest, not from the mouth.'";
	otherwise if ancient-level is 2:
		if translations-done is less than 4:
			say "'Translate every piece of the old writing you can find,' Mira says. 'Four in all.' (Translated so far: [translations-done].)";
		otherwise:
			now ancient-level is 3;
			say "'Perfect,' Mira breathes. 'You speak it as the keepers did.'";
			settle the ruins door;
	otherwise:
		say "There is nothing left that Mira can teach you about the old tongue."

To run the music lesson:
	if Kael is not in the location:
		say "Only Kael can teach you to play, and he is not here.";
	otherwise if the attitude of Kael is not friendly:
		say "Kael will not teach you anything right now.";
	otherwise if the affection of Kael is less than 6:
		say "'Perhaps when we know each other better,' Kael says. 'I do not teach just anyone.'";
	otherwise if music-level is 0:
		if the player carries the clay ocarina:
			now music-level is 1;
			say "Kael shows you where to rest your fingers on the clay ocarina. 'Breathe from the belly, not the chest,' he says, grinning when your first note cracks. 'For the small birds, like the songbird in the grove west of the shrine, play the bright, rising tune. That is tune 2.'";
		otherwise:
			say "'Bring me something to play on first,' Kael says. 'There should be a clay ocarina somewhere on this island. Try the old places.'";
	otherwise if music-level is 1:
		if the player carries the reed pipe:
			now music-level is 2;
			say "He turns the reed pipe over, checking the bindings. 'This one speaks low and sad,' Kael says. 'The birds answer it with the soft, falling tune. That is tune 3.' It takes you an hour to stop it squeaking.";
		otherwise:
			say "'The next one is a reed pipe,' Kael says. 'Someone hid it well. Mira might know how to find hidden things, if she would teach you her craft.'";
	otherwise if music-level is 2:
		if the player carries the silver flute:
			now music-level is 3;
			say "Kael hesitates before touching the silver flute, as if it were alive. 'The hardest of them all,' he says quietly. 'It wants the slow, rolling tune, tune 1, and a very steady breath.' By dusk you can hold a note without shaking.";
		otherwise:
			say "'The last one is a silver flute,' Kael says. 'It is hidden where only a reader of the old signs would look.'";
	otherwise:
		say "'You play better than I do now,' Kael says, grinning. 'There is nothing left to teach you.'"

To settle the ruins door:
	if cartography-level is 3 and glyph-level is 3 and ancient-level is 3 and ruins-door-revealed is false:
		now ruins-door-revealed is true;
		move the stone door to the Ruins;
		say "[paragraph break]All at once, something Mira said slips into place. The broken walls east of the shrine have been hiding something, and now you know where to look."

To show the teaching hint for (P - a person):
	if P is Mira and the affection of Mira is at least 6:
		if cartography-level is less than 3 or glyph-level is less than 3:
			say " 'I could teach you my craft, if you like,' she adds. (Try LEARN CARTOGRAPHY or LEARN GLYPHS.)";
		if manuscript-shown is true and ancient-level is less than 3:
			say " (She could also teach you the old tongue. Try LEARN ANCIENT LANGUAGE.)";
	otherwise if P is Kael and the affection of Kael is at least 6:
		if music-level is less than 3:
			say " 'If you want, I could teach you to play,' he adds. (Try LEARN MUSIC.)";
		if Kael carries the glass bottle and the affection of Kael is at least 7:
			say " His hand rests on the glass bottle at his belt, as if he were deciding something."

Checking skills is an action out of world.
Understand "skills" as checking skills.

Carry out checking skills:
	say "Cartography [cartography-level] of 3, glyph reading [glyph-level] of 3, ancient language [ancient-level] of 3, music [music-level] of 3.[line break]Charted [rooms-charted], read [glyphs-read], translated [translations-done]."

Section 14 - Practising the skills

Charting is an action applying to nothing.
Understand "draw map" or "chart" or "chart area" or "map area" as charting.

Check charting when cartography-level is 0:
	say "You have no idea how to chart a place properly. Perhaps someone could teach you." instead.

Check charting when the location is charted:
	say "You have already charted this place." instead.

Carry out charting:
	now the location is charted;
	increase rooms-charted by 1;
	say "You sketch the shape of the place, noting the angle of the cliffs and the lie of the paths. (Places charted: [rooms-charted].)";
	if the location is the Wreck and the reed pipe is off-stage:
		move the reed pipe to the Wreck;
		say "[paragraph break]As you measure the line of the hull, the numbers do not add up. Beneath the keel, a hollow has been scooped out, and inside lies a reed pipe wrapped in oilcloth."

Deciphering is an action applying to nothing.
Understand "read signs" or "read glyphs" or "read carvings" or "decipher" or "decipher signs" as deciphering.

Check deciphering when glyph-level is 0:
	say "The carvings are only scratches to you. Perhaps someone could teach you to read them." instead.

Check deciphering when the location is bare:
	say "You see nothing carved here." instead.

Check deciphering when the location is deciphered:
	say "You have already read everything carved here." instead.

Check deciphering when the location is the Lighthouse and glyph-level is less than 2:
	say "The glyphs here are too faint. You can make out fragments, but nothing more. Perhaps with more skill." instead.

Carry out deciphering:
	now the location is deciphered;
	increase glyphs-read by 1;
	if the location is the Cave:
		say "The spirals on the cave wall are simpler than they look: a wave, a spiral, a bar. Together they spell a single warning: do not forget. (Places read: [glyphs-read].)";
	otherwise if the location is the Shrine:
		say "Beneath the moss, the standing stones carry the same signs, arranged in a ring. They name this place a keeper's grave, and record his last wish: that someone remember his name. (Places read: [glyphs-read].)";
	otherwise if the location is the Wreck:
		say "Scratched into one of the ship's ribs are tally marks, hundreds of them, each stroke a day on the island. The last mark is unfinished. (Places read: [glyphs-read].)";
	otherwise if the location is the Lighthouse:
		say "Beneath the lamp mount, a line of glyphs marks one loose stone. Behind it, wrapped in cloth, lies a silver flute. (Places read: [glyphs-read].)";
		if the silver flute is off-stage:
			move the silver flute to the Lighthouse;
	otherwise if the location is the Ruins:
		say "The carved lintel is eroded, but one line survives: the stone obeys only those who speak the old words. (Places read: [glyphs-read].)"

Playing is an action applying to one thing.
Understand "play [something]" as playing.

Check playing when the noun is not an instrument:
	say "You cannot play that." instead.

Check playing when the player does not carry the noun:
	say "You need to be holding it first." instead.

Check playing when the difficulty of the noun is greater than music-level:
	say "You blow into [the noun], but all you produce is a thin, tuneless squeal. You have not learned to play it properly yet." instead.

Carry out playing:
	if the player is in the Grove:
		now tune-menu-open is true;
		now the tune instrument is the noun.

Report playing:
	if the player is in the Grove:
		say "You raise [the noun] to your lips. On a branch above you, the songbird turns its head. Which tune?[paragraph break]1. A slow, rolling tune.[line break]2. A bright, rising tune.[line break]3. A soft, falling tune.";
	otherwise:
		say "You play a few notes on [the noun]. The wind carries them away over the island."

Carry out picking when tune-menu-open is true:
	if the number understood is the correct tune of the tune instrument:
		say "The songbird lifts its head. A bright, liquid song spills from its throat and fills the grove, answering your tune note for note.";
		if the tune instrument is the silver flute and dividers-delivered is false:
			now dividers-delivered is true;
			move the brass dividers to the Grove;
			say "[paragraph break]When the last note fades, the bird swoops down, drops something small and bright into the grass, and flits back to its branch.";
	otherwise:
		say "The songbird tilts its head and stays silent. Perhaps that was not the right tune."

Before going when tune-menu-open is true:
	now tune-menu-open is false.

Speaking is an action applying to one topic.
Understand "say [text]" as speaking.
Understand "speak [text]" as speaking.

Check speaking when the player is not in the Ruins:
	say "Your voice echoes and fades." instead.

Check speaking when ruins-door-revealed is false:
	say "Your voice echoes and fades." instead.

Check speaking when vault-open is true:
	say "The stone door already stands open." instead.

Check speaking when the player's command does not include "sael ruun varen":
	say "Your words fade, unanswered." instead.

Check speaking when ancient-phrase-known is false:
	say "The words feel empty in your mouth, as if you were repeating a sound without understanding it." instead.

Carry out speaking:
	now vault-open is true.

Report speaking:
	say "As the last syllable leaves your lips, the glyphs on the stone door flare a pale blue. With a long grinding sound the door slides aside, and cool air flows out of the dark beyond."

Section 15 - Expansion: new places and things

The Shrine is carved. The Cave is carved. The Wreck is carved. The Lighthouse is carved. The Ruins are carved.

The Grove is west of the Shrine. "Tall pines lean together over a carpet of needles. A small blue songbird watches you from a low branch."
The Ruins are east of the Shrine. "Broken walls and fallen pillars lie scattered across the clearing.[if ruins-door-revealed is true] A great stone door stands in the one wall that remains whole[if vault-open is true], open to the dark[otherwise], sealed[end if].[otherwise] There is nothing here but rubble and the wind.[end if] A path leads back west to the shrine."
The Vault is east of the Ruins. "A small dry chamber lined with shelves of dust. The cold air smells of ink and old stone. Whoever sealed this place meant it to be found only by the patient."

Before going east when the player is in the Ruins and vault-open is false:
	say "Only solid wall lies that way." instead.

The songbird is in the Grove. It is scenery.
The description of the songbird is "A small blue bird with a bright chest and curious eyes. It watches your hands, as if waiting for a tune."

The stone door is a thing. It is scenery.
The description of the stone door is "A great door of black stone covered in glyphs. [if vault-open is true]It stands open now, and cold air flows out of the dark beyond.[otherwise]There is no handle and no keyhole. It does not look like something that opens by force.[end if] The glyphs seem to watch you."

Instead of opening the stone door when vault-open is false:
	say "The stone door will not budge, no matter how hard you push. There is no handle, and the glyphs seem to mock you."

Instead of pushing the stone door when vault-open is false:
	say "You throw your weight against the stone door. It does not move at all."

Instead of pulling the stone door when vault-open is false:
	say "There is nothing to grip. The stone door does not move."

The clay ocarina is an instrument in the Shrine. "A clay ocarina rests on a flat stone."
The description of the clay ocarina is "A palm-sized clay ocarina with four finger holes, glazed the color of the sea."
The difficulty of the clay ocarina is 1.
The correct tune of the clay ocarina is 2.

The reed pipe is an instrument.
The initial appearance of the reed pipe is "A reed pipe lies wrapped in oilcloth beneath the keel."
The description of the reed pipe is "A shepherd's reed pipe of seven hollow tubes, bound with waxed thread."
The difficulty of the reed pipe is 2.
The correct tune of the reed pipe is 3.

The silver flute is an instrument.
The initial appearance of the silver flute is "A silver flute lies wrapped in cloth behind a loose stone."
The description of the silver flute is "A slender silver flute, tarnished but sound. Delicate glyphs run along its length."
The difficulty of the silver flute is 3.
The correct tune of the silver flute is 1.

The brass dividers are a thing.
The initial appearance of the brass dividers is "Something small and bright glints in the grass: a pair of brass dividers."
The description of the brass dividers is "A cartographer's dividers, worn smooth where a hand once held them. A tiny letter M is scratched into one leg."

The worn songbook is in the Vault. "A worn songbook lies on a stone shelf."
The description of the worn songbook is "A small, hand-stitched songbook, water-stained at the edges. The first page bears a fisherman's mark, and the last song stops mid-line."

The glass bottle is a closed openable container. It is carried by Kael.
The description of the glass bottle is "A small bottle of thick green glass, stoppered with wax."
The manuscript is in the glass bottle.
The description of the manuscript is "A brittle sheet covered in dense, flowing script. It is clearly very old."

Carry out taking the manuscript:
	now manuscript-found is true.

Instead of asking Kael for the glass bottle when Kael carries the glass bottle:
	if the attitude of Kael is not friendly:
		say "Kael will not even look at you.";
	otherwise if the affection of Kael is less than 7:
		say "Kael's hand closes over the bottle. 'That is private,' he says. 'Maybe when I know you better.'";
	otherwise:
		move the glass bottle to the player;
		say "Kael hesitates, then unhooks the glass bottle from his belt. 'My father sealed this,' he says. 'I never learned to read what is inside, but I think you might.' He places it in your hands."

Instead of showing the manuscript to Mira when the player carries the manuscript:
	if the attitude of Mira is not friendly:
		say "Mira will not even look at it.";
	otherwise if manuscript-shown is true:
		say "Mira has already studied the manuscript.";
	otherwise:
		now manuscript-shown is true;
		say "Mira takes the manuscript with trembling fingers. 'I know this script,' she whispers. 'It is the old tongue of the island's first keepers. I can teach it to you, [address of Mira]. Ask me when you are ready: LEARN ANCIENT LANGUAGE.'"

Report examining the manuscript when ancient-level is 0:
	say "You cannot read a word of it. Perhaps Mira would recognize the script."

Report examining the manuscript when ancient-level is at least 1:
	if manuscript-translated is false:
		now manuscript-translated is true;
		increase translations-done by 1;
	now ancient-phrase-known is true;
	say "The old script resolves into words. It is a ritual instruction: 'Before the stone door in the ruins, speak these words: sael ruun varen.' You commit the phrase to memory."

Report examining the stone tablet when ancient-level is at least 1 and tablet-translated is false:
	now tablet-translated is true;
	increase translations-done by 1;
	say "With the old tongue in your head, you read the faint lower lines at last: 'The sea road is guarded by speech, not by stone.'"

Report examining the logbook when ancient-level is at least 1 and logbook-translated is false:
	now logbook-translated is true;
	increase translations-done by 1;
	say "Between the entries you notice notes in the margin, written in the old tongue: a keeper copying the same carvings you saw in the cave, trying to remember something he had already forgotten."

To translate the cave wall:
	if ancient-level is at least 1 and wall-translated is false:
		now wall-translated is true;
		increase translations-done by 1;
		say "[paragraph break]Now that you know the old tongue, the lowest carvings are readable: 'We who stay become the island's memory. We who leave carry only names.'"

Instead of giving the brass dividers to Mira when the player carries the brass dividers and the attitude of Mira is friendly:
	move the brass dividers to Mira;
	now dividers-returned is true;
	raise affection of Mira by 3;
	say "Mira takes the dividers as if they might break. 'I carried these across half the world,' she whispers. 'A little bird brought them to you?' She laughs, and her eyes shine. 'Thank you.'";
	update familiarity of Mira.

Instead of giving the worn songbook to Kael when the player carries the worn songbook and the attitude of Kael is friendly:
	move the worn songbook to Kael;
	now songbook-returned is true;
	raise affection of Kael by 3;
	say "Kael opens the songbook with trembling hands. His eyes move down the page and stop. 'He wrote the ending after all,' he says, and his voice breaks. 'Thank you.'";
	update familiarity of Kael.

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
Test ruins-route with "south / take shard / north / give shard to kael / talk to kael / 2 / 1 / 1 / ask kael for bottle / open bottle / take manuscript / take amulet / north / give amulet to mira / talk to mira / 2 / 1 / show manuscript to mira / learn cartography / learn glyphs / learn ancient language / examine manuscript / examine wall / read signs / draw map / north / take ocarina / examine tablet / read signs / draw map / south / learn glyphs / learn ancient language / south / draw map / west / draw map / take pipe / read signs / open chest / take key / east / east / draw map / unlock iron door with key / open iron door / north / draw map / read signs / take flute / examine logbook / south / down / draw map / up / west / south / draw map / north / learn music / learn music / learn music / north / learn cartography / learn cartography / learn glyphs / learn ancient language / skills / north / west / play ocarina / 2 / play pipe / 3 / play flute / 1 / take dividers / east / east / examine door / say sael ruun varen / east / take songbook / west / west / south / give dividers to mira / south / give songbook to kael / mood / east / down / sail away / yes".
Test lesson-locked with "north / talk to mira / 2 / 1 / learn cartography / skills".
Test hidden-things with "learn cartography / draw map / play ocarina / say sael ruun varen".







```

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"model_slug":"auto","image_results":[]}
```

## assistant — 2026-12-14T23:21:09Z

- Message ID: `58e4d7ff-0582-4119-9d52-9f74f548f3c5`
- Node ID: `58e4d7ff-0582-4119-9d52-9f74f548f3c5`
- Parent: `bbb21cd9-522c-44df-9d7a-a7313892a72e`
- Children: `bbb217af-78f0-4980-a0e8-b3f3f75481a0`

### Original author object

```json
{"role":"assistant","name":null}
```

### Content part 1

```text
Otrzymałem kompletny kod gry **„The Lost Island”** napisanej w Inform 7.

Co chciałbyś, żebym z nim zrobił?

Mogę między innymi:
1. **Przeprowadzić audyt kodu** – znaleźć błędy składniowe, logiczne i problemy z mechaniką.
2. **Przeanalizować wszystkie ścieżki fabularne** – sprawdzić, czy zakończenia, romans i trójkąt miłosny działają zgodnie z założeniami.
3. **Naprawić testy** – przeanalizować komendy `Test` i przygotować poprawione scenariusze.
4. **Rozbudować grę** – nowe lokacje, przedmioty, dialogi, zagadki i wydarzenia.
5. **Poprawić narrację** – dialogi, emocje postaci, opisy i spójność fabularną.
6. **Przygotować uporządkowaną wersję kodu** – zachowując istniejące mechaniki i strukturę projektu.

Możemy też pracować bezpośrednio na tym kodzie, etapami, bez przepisywania całej gry od początku.
```

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"content_references":[],"view_state":{},"resolved_model_slug":"gpt-6","model_slug":"gpt-6","parent_id":"5872dc3d-44d5-4fd2-a09b-7f2d27d3e05e"}
```

## user — 2026-12-14T23:30:24Z

- Message ID: `bbb217af-78f0-4980-a0e8-b3f3f75481a0`
- Node ID: `bbb217af-78f0-4980-a0e8-b3f3f75481a0`
- Parent: `58e4d7ff-0582-4119-9d52-9f74f548f3c5`
- Children: `6899235e-e59e-44bb-9429-3332d02089d0`

### Original author object

```json
{"role":"user","name":null}
```

### Content part 1

```text
Wszystko po kolei. Chciałbym dodać nowe zakończenie, które będzie możliwe dopiero jak ukończy się grę ze złym zakończeniem.
Jak się opuści wyspę samotnie to gra rozpoczyna się od początku z tym, że npc mają już przedmioty, które dostały wcześniej więc będzie trudniej zwiększyć zażyłość. 
Nowe zakończenie będzie można odkryć tylko po spełnieniu kilku warunków. 
Przyjaźń z oboma npc lub romans tylko z jednym z nich. 
Zażyłość nie zmienia się na wrogi lub obojętny tylko jak odblokuje się ostatnią lokalizację i odkryje się tajemnicę wyspy i npc. Ojciec Kaela i Miry to ta sama osoba. Można to udowodnić znajdując grób z imieniem i z inskrypcją, poznalezieniu i połączeniu wszystkich zdjęć z różnych lokacji. Na zdjęciu są wszyscy członkowie rodziny razem. Klątwa wyspy sprawiła, że wszyscy o tym zapomnieli.
Po tym jest możliwe opuszczenie wyspy razem ze wszystkimi. To jest ostateczne szczęśliwe zakończenie.
Nie jestem pewien czy chcę żeby mieli tą samą matkę. 
```

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"model_slug":"auto","image_results":[]}
```

## assistant — 2026-12-14T23:30:28Z

- Message ID: `6899235e-e59e-44bb-9429-3332d02089d0`
- Node ID: `6899235e-e59e-44bb-9429-3332d02089d0`
- Parent: `bbb217af-78f0-4980-a0e8-b3f3f75481a0`
- Children: `00b12e32-d4db-494b-a343-15800805ef07`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"thoughts","thoughts":[{"summary":"Projektowanie relacji i pętli","content":"Utrzymuję wspólnego ojca, ale różne matki, więc Mira i Kael są przyrodnim rodzeństwem. Najpierw ustalmy ich wspólną tajemnicę, konsekwencje ujawnienia oraz zasady drugiego cyklu.","chunks":[],"finished":true}],"source_analysis_msg_id":"f2797c93-72f1-4797-897d-e3f7f512aa60"}
```

### Other original content fields

```json
{"content_type":"thoughts","thoughts":[{"summary":"Projektowanie relacji i pętli","content":"Utrzymuję wspólnego ojca, ale różne matki, więc Mira i Kael są przyrodnim rodzeństwem. Najpierw ustalmy ich wspólną tajemnicę, konsekwencje ujawnienia oraz zasady drugiego cyklu.","chunks":[],"finished":true}],"source_analysis_msg_id":"f2797c93-72f1-4797-897d-e3f7f512aa60"}
```

### Original message metadata

```json
{"tool_icons":[],"content_references":[],"resolved_model_slug":"gpt-6","model_slug":"gpt-6","parent_id":"f2797c93-72f1-4797-897d-e3f7f512aa60"}
```

## assistant — 2026-12-14T23:30:28Z

- Message ID: `00b12e32-d4db-494b-a343-15800805ef07`
- Node ID: `00b12e32-d4db-494b-a343-15800805ef07`
- Parent: `6899235e-e59e-44bb-9429-3332d02089d0`
- Children: `deb7b6dc-2083-4a40-9a29-3fb52d5d9b70`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"reasoning_recap","content":"Worked for a few seconds"}
```

### Other original content fields

```json
{"content_type":"reasoning_recap","content":"Worked for a few seconds"}
```

### Original message metadata

```json
{"resolved_model_slug":"gpt-6","model_slug":"gpt-6","parent_id":"6899235e-e59e-44bb-9429-3332d02089d0"}
```

## assistant — 2026-12-14T23:30:28Z

- Message ID: `deb7b6dc-2083-4a40-9a29-3fb52d5d9b70`
- Node ID: `deb7b6dc-2083-4a40-9a29-3fb52d5d9b70`
- Parent: `00b12e32-d4db-494b-a343-15800805ef07`
- Children: `bbb215a2-5502-43bb-9d43-27fa82c510a5`

### Original author object

```json
{"role":"assistant","name":null}
```

### Content part 1

```text
To zakończenie dobrze pasuje do historii klątwy i daje graczowi powód, żeby po pierwszym przejściu wrócić na wyspę. Co ważne, nie byłoby to po prostu kolejne zakończenie odblokowane przez wysoką zażyłość, ale **ukryta, druga warstwa fabuły**, której nie da się odkryć podczas pierwszego podejścia.

Proponuję wprowadzać to etapami, bez przebudowywania całego kodu naraz.

## 1. Nowa historia rodzinna – kto jest kim?

Mamy już trzy postacie:
- Mira – córka mężczyzny, którego tożsamość została zapomniana.
- Kael – syn tego samego mężczyzny.
- Gracz – osoba, która trafia na wyspę i stopniowo odkrywa prawdę.

Wspólny ojciec Miry i Kaela to bardzo dobry pomysł. Daje to wyjaśnienie ich więzi z wyspą i sprawia, że tajemnica jest znacznie ważniejsza niż zwykłe odkrycie kolejnego sekretu.

### Czy powinni mieć tę samą matkę?

Moja rekomendacja: **nie. Niech mają wspólnego ojca, ale różne matki.**

Widzę kilka zalet takiego rozwiązania:

1. Nie musimy tworzyć dodatkowej historii o rodzeństwie, które zostało rozdzielone w dzieciństwie.
2. Możemy zachować niezależną historię Miry i Kaela.
3. Nie trzeba zmieniać ich osobowości ani dotychczasowych relacji.
4. Możemy wprowadzić dwie różne historie rodzinne, które spotkały się na wyspie.

Ważne: skoro Mira i Kael są przyrodnim rodzeństwem, ich relacja powinna pozostać rodzinna, a romans może dotyczyć wyłącznie gracza i jednego z nich. To nie przeszkadza w realizacji Twojego pomysłu.

## 2. Nowa mechanika – druga rozgrywka

Proponuję następujący przebieg:

<box border radius="lg" padding={3} gap={3}>
  **Pierwsze przejście**
  <list connector="solid" marker="number" gap={2}>
    <list-item>Gracz poznaje Mirę i Kaela.</list-item>
    <list-item>Buduje relację z nimi i odkrywa wyspę.</list-item>
    <list-item>Może opuścić wyspę samotnie.</list-item>
  </list>
  <divider color="subtle"/>
  <badge color="warning">Odblokowanie drugiego przejścia</badge>
  **Drugie przejście**
  <list connector="solid" marker="number" gap={2}>
    <list-item>Historia zaczyna się ponownie od początku.</list-item>
    <list-item>Mira i Kael zachowują przedmioty otrzymane podczas poprzedniej rozgrywki.</list-item>
    <list-item>Gracz musi znaleźć inne sposoby na zdobycie ich zaufania.</list-item>
    <list-item>Odblokowuje się możliwość odkrycia ostatniej lokacji i prawdziwej historii wyspy.</list-item>
  </list>
  <divider color="subtle"/>
  <badge color="success">Ukryte zakończenie</badge>
  **Wspólne opuszczenie wyspy**
  <text color="secondary" size="sm">Gracz, Mira i Kael opuszczają wyspę razem, po odkryciu prawdy o swojej rodzinie i przełamaniu klątwy.</text>
</box>

Technicznie proponuję nie wykonywać zwykłego restartu gry. Lepiej przygotować specjalny mechanizm ponownego rozpoczęcia historii, który wyzeruje odpowiednie zmienne, ale zachowa informacje o poprzednim przejściu. Dzięki temu przedmioty pozostaną u NPC.

## 3. Zmiany w systemie relacji

Obecnie system może zmieniać relacje na hostile lub indifferent po przekroczeniu określonych progów.

Dla nowej wersji proponuję zmienić tę zasadę:

- W pierwszym przejściu pozostawiamy obecny system.
- W drugim przejściu relacje nie mogą automatycznie przejść w hostile lub indifferent.
- Zmiana statusu może nastąpić dopiero po odblokowaniu ostatniej lokacji i odkryciu prawdy o wyspie.

To pozwoli uniknąć sytuacji, w której gracz straci możliwość osiągnięcia ukrytego zakończenia, zanim w ogóle pozna jego warunki.

## 4. Tajemnica rodzinna – dowody

Proponuję trzy elementy, które gracz musi odnaleźć:

<box gap={3}>
  <row align=start gap={3}>
    <AsyncImage query="old weathered cemetery gravestone engraved name overgrown mysterious island fantasy game environment" aspectRatio="3:4" maxWidth="104px"/>
    <box flex="1" gap={1}>
      **1. Grób**

      Grób z imieniem ojca Miry i Kaela oraz inskrypcją wskazującą na jego rodzinę.
    </box>
  </row>
  <divider color="subtle"/>
  <row align=start gap={3}>
    <AsyncImage query="antique torn vintage family photograph fragments sepia old paper" aspectRatio="3:4" maxWidth="104px"/>
    <box flex="1" gap={1}>
      **2. Fragmenty fotografii**

      Kilka części jednego zdjęcia ukrytych w różnych lokacjach. Gracz musi odnaleźć wszystkie i połączyć je.
    </box>
  </row>
  <divider color="subtle"/>
  <row align=start gap={3}>
    <AsyncImage query="vintage sepia family portrait father mother two children old photograph" aspectRatio="3:4" maxWidth="104px"/>
    <box flex="1" gap={1}>
      **3. Pełna fotografia**

      Zdjęcie przedstawiające wszystkich członków rodziny razem. Pozwala rozpoznać ojca i potwierdzić pokrewieństwo.
    </box>
  </row>
</box>

Klątwa sprawiła, że Mira i Kael zapomnieli o swoim pochodzeniu. Nie pamiętają ojca ani tego, że są rodzeństwem. Gracz musi więc samodzielnie połączyć wszystkie wskazówki.

## 5. Warunki ostatecznego zakończenia

Widzę następujące wymagania:

| Warunek | Wymaganie |
|---|---|
| Poprzednie przejście | Ukończone samotnym odejściem |
| Relacja z Mirą | Przyjaźń lub romans |
| Relacja z Kaelem | Przyjaźń lub romans |
| Romans | Maksymalnie z jedną postacią |
| Ostatnia lokacja | Odblokowana |
| Grób | Odnaleziony i zbadany |
| Fotografie | Wszystkie fragmenty odnalezione i połączone |
| Tajemnica | Odkryta |

Daje to dwie główne drogi:

- **Przyjaźń z obojgiem** – gracz opuszcza wyspę z dwójką przyjaciół.
- **Romans z jednym z nich i przyjaźń z drugim** – gracz opuszcza wyspę z ukochaną osobą i jej rodzeństwem.

Obie prowadzą do tego samego szczęśliwego zakończenia, ale dialogi i emocjonalny wydźwięk mogą być inne.

---

## Od czego proponuję zacząć?

Zanim zmienimy kod, chciałbym ustalić jedną rzecz dotyczącą historii rodziny.

**Czy Mira i Kael mają mieć różne matki?**

Moim zdaniem to najlepsze rozwiązanie. Możemy wtedy ustalić, że ich ojciec był związany z wyspą, a obie matki również należały do historii tego miejsca. Nie musimy jednak od razu ujawniać, co się z nimi stało.
```

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"content_references":[{"type":"hidden"}],"view_state":{},"resolved_model_slug":"gpt-6","model_slug":"gpt-6","parent_id":"00b12e32-d4db-494b-a343-15800805ef07"}
```

## user — 2026-12-14T23:34:30Z

- Message ID: `bbb215a2-5502-43bb-9d43-27fa82c510a5`
- Node ID: `bbb215a2-5502-43bb-9d43-27fa82c510a5`
- Parent: `deb7b6dc-2083-4a40-9a29-3fb52d5d9b70`
- Children: `5ed4f2ed-5b18-45ab-9ba6-5a158861c7ab`

### Original author object

```json
{"role":"user","name":null}
```

### Content part 1

```text
Dobrze, chciałbym zmienić lokacje w których można znaleźć ulubione przedmioty. Trochę bez sensu jest, że Mira zawsze szukała przedmiotu, który znajduje się na plaży, która jest obok jaskini, gdzie ona cały czas przebywa.
```

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"model_slug":"auto","image_results":[]}
```

## assistant — 2026-12-14T23:34:31Z

- Message ID: `5ed4f2ed-5b18-45ab-9ba6-5a158861c7ab`
- Node ID: `5ed4f2ed-5b18-45ab-9ba6-5a158861c7ab`
- Parent: `bbb215a2-5502-43bb-9d43-27fa82c510a5`
- Children: `bbb2174b-541a-4c9b-9f6b-9d28c78b5121`

### Original author object

```json
{"role":"assistant","name":null}
```

### Content part 1

```text
Zgadzam się. To osłabia wiarygodność postaci. Jeżeli Mira od dawna przebywa na wyspie, a jej ulubiony przedmiot znajduje się w miejscu, które regularnie odwiedza, trudno uwierzyć, że sama go nie znalazła.

Proponuję zmienić nie tylko lokalizację przedmiotów, ale też uzasadnić fabularnie, dlaczego każdy z nich jest poza zasięgiem NPC.

## Proponowany nowy układ

Chciałbym zachować trzy zasady:

1. **Mira i Kael nie powinni szukać przedmiotów w miejscach, które dobrze znają.**
2. Przedmioty powinny znajdować się w lokacjach związanych z ich zainteresowaniami lub przeszłością.
3. Niektóre przedmioty mogą wymagać umiejętności gracza, dzięki czemu ich odnalezienie będzie częścią eksploracji.

Przykładowy kierunek:

<box gap={3}>
  <row align=start gap={3}>
    <AsyncImage query="ancient overgrown stone ruins hidden jungle island fantasy game environment" aspectRatio="5:4" maxWidth="116px"/>
    <box flex="1" gap={1}>
      **Mira – Brass Dividers**

      Przeniesienie do Ruins lub Vault. Mira mogła kiedyś widzieć je na wyspie, ale nie wiedziała, że są tam ukryte.
    </box>
  </row>
  <divider color="subtle"/>
  <row align=start gap={3}>
    <AsyncImage query="abandoned shipwreck interior old wooden musical instrument fantasy island" aspectRatio="5:4" maxWidth="116px"/>
    <box flex="1" gap={1}>
      **Kael – Worn Songbook**

      Przeniesienie do Wreck lub Lighthouse. Książka może pochodzić od kogoś z jego rodziny.
    </box>
  </row>
</box>

To na razie propozycje, nie ostateczny układ. Nie chciałbym przypadkowo odebrać przedmiotom znaczenia, które mają w obecnej historii.

## Potrzebuję jednej informacji

W obecnym kodzie mamy dwa ważne przedmioty:
- Brass Dividers – dla Miry.
- Worn Songbook – dla Kaela.

Czy chcesz zmienić lokalizację **tylko tych dwóch przedmiotów**, czy również pozostałych przedmiotów i sekretów, które gracz może znaleźć na wyspie?

Możemy też przy okazji rozdzielić przedmioty fabularne od przedmiotów kolekcjonerskich, żeby eksploracja miała więcej sensu.
```

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"content_references":[{"type":"hidden"}],"view_state":{},"resolved_model_slug":"gpt-6","model_slug":"gpt-6","parent_id":"8488f4ac-03e5-4f92-b4b2-61ff43cf77fe"}
```

## user — 2026-12-14T23:35:48Z

- Message ID: `bbb2174b-541a-4c9b-9f6b-9d28c78b5121`
- Node ID: `bbb2174b-541a-4c9b-9f6b-9d28c78b5121`
- Parent: `5ed4f2ed-5b18-45ab-9ba6-5a158861c7ab`
- Children: `6b05ae2c-668c-4a20-8c13-722ee842f9ea`

### Original author object

```json
{"role":"user","name":null}
```

### Content part 1

```text
Na początek tych dwóch. Chciałbym, żeby z każdym ofiarowanym przedmiotem odblokowały się zapomniane wspomnienia przez npc.
```

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"model_slug":"auto","image_results":[]}
```

## assistant — 2026-12-14T23:35:54Z

- Message ID: `6b05ae2c-668c-4a20-8c13-722ee842f9ea`
- Node ID: `6b05ae2c-668c-4a20-8c13-722ee842f9ea`
- Parent: `bbb2174b-541a-4c9b-9f6b-9d28c78b5121`
- Children: `86bc8bd8-373d-42ed-9d38-5e5ff7d7ba55`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"thoughts","thoughts":[{"summary":"Aligning the gift system","content":"I’m correcting the earlier placement mismatch: the Brass Dividers currently come from Songbird, while the Worn Songbook is in the Vault. I’ll preserve those sources and attach each gift to one NPC memory stage.","chunks":[],"finished":true},{"summary":"Aligned the gift system","content":"","chunks":[],"finished":true}],"source_analysis_msg_id":"2a7a9c6f-c5a8-436b-b38b-4c70b7232415"}
```

### Other original content fields

```json
{"content_type":"thoughts","thoughts":[{"summary":"Aligning the gift system","content":"I’m correcting the earlier placement mismatch: the Brass Dividers currently come from Songbird, while the Worn Songbook is in the Vault. I’ll preserve those sources and attach each gift to one NPC memory stage.","chunks":[],"finished":true},{"summary":"Aligned the gift system","content":"","chunks":[],"finished":true}],"source_analysis_msg_id":"2a7a9c6f-c5a8-436b-b38b-4c70b7232415"}
```

### Original message metadata

```json
{"tool_icons":[],"content_references":[],"resolved_model_slug":"gpt-6","model_slug":"gpt-6","parent_id":"2a7a9c6f-c5a8-436b-b38b-4c70b7232415"}
```

## assistant — 2026-12-14T23:35:54Z

- Message ID: `86bc8bd8-373d-42ed-9d38-5e5ff7d7ba55`
- Node ID: `86bc8bd8-373d-42ed-9d38-5e5ff7d7ba55`
- Parent: `6b05ae2c-668c-4a20-8c13-722ee842f9ea`
- Children: `5ae886c1-0021-48a4-bc93-fceae3524843`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"reasoning_recap","content":"Worked for 6s"}
```

### Other original content fields

```json
{"content_type":"reasoning_recap","content":"Worked for 6s"}
```

### Original message metadata

```json
{"resolved_model_slug":"gpt-6","model_slug":"gpt-6","parent_id":"6b05ae2c-668c-4a20-8c13-722ee842f9ea"}
```

## assistant — 2026-12-14T23:35:48Z

- Message ID: `5ae886c1-0021-48a4-bc93-fceae3524843`
- Node ID: `5ae886c1-0021-48a4-bc93-fceae3524843`
- Parent: `86bc8bd8-373d-42ed-9d38-5e5ff7d7ba55`
- Children: `bbb215e9-d07b-4cc9-8a70-d1e76c232de0`

### Original author object

```json
{"role":"assistant","name":null}
```

### Content part 1

```text
To bardzo dobry kierunek. Dzięki temu Brass Dividers i Worn Songbook przestaną być wyłącznie prezentami zwiększającymi zażyłość. Staną się **kluczami do odzyskiwania wspomnień Miry i Kaela**.

Proponuję, żeby każdy podarowany przedmiot uruchamiał osobną scenę wspomnieniową. Nie powinna ona od razu ujawniać całej tajemnicy ojca. Lepiej, żeby gracz otrzymywał fragmenty historii, które nabiorą sensu dopiero po odnalezieniu grobu i połączeniu fotografii.

## 1. Mira – Brass Dividers

<row align=start gap={3}>
  <AsyncImage query="antique brass drawing compass dividers vintage navigation drafting instrument" aspectRatio="3:4" maxWidth="112px"/>
  <box flex="1" gap={1}>
    **Nowa lokalizacja: Lighthouse**

    Dividers mogą znajdować się w zamkniętej szufladzie starego biurka lub wśród narzędzi nawigacyjnych. Ich odnalezienie może wymagać umiejętności Cartography.
  </box>
</row>

**Wspomnienie po otrzymaniu prezentu:**

Mira rozpoznaje przedmiot i przypomina sobie, że jako dziecko ktoś uczył ją używać go do rysowania map. Nie pamięta twarzy tej osoby, ale pamięta głos i charakterystyczne zdanie:

*„The world is larger than the places we know. Never stop drawing beyond the edges.”*

To może być pierwsza wskazówka, że jej ojciec był kartografem lub podróżnikiem.

## 2. Kael – Worn Songbook

<row align=start gap={3}>
  <AsyncImage query="old worn leather bound handwritten musical songbook antique sheet music" aspectRatio="3:4" maxWidth="112px"/>
  <box flex="1" gap={1}>
    **Nowa lokalizacja: Ruins**

    Songbook może być ukryty w kamiennej wnęce albo w pozostałościach dawnego pomieszczenia. Jego odnalezienie może wymagać Ancient Language lub Glyph Reading.
  </box>
</row>

**Wspomnienie po otrzymaniu prezentu:**

Kael rozpoznaje melodię zapisaną w książce. Przypomina sobie, że ktoś grał ją wieczorami, kiedy był mały. Pamięta też, że Mira siedziała wtedy obok niego.

Nie potrafi przypomnieć sobie twarzy ani nazwiska tej osoby. Pamięta jedynie, że melodia była zawsze taka sama.

To daje nam pierwszy ślad, że Mira i Kael dzielą wspólną przeszłość.

## 3. Jak powinien działać system wspomnień?

Rozdzieliłbym trzy mechanizmy, żeby nie mieszać ich ze sobą:

- **Zażyłość** – dotychczasowe punkty relacji.
- **Fulfilment** – reakcja NPC na otrzymanie ważnego przedmiotu.
- **Memory unlocked** – nowa flaga oznaczająca odzyskanie wspomnienia.

W praktyce:

| Zdarzenie | Efekt |
|---|---|
| Gracz daje Brass Dividers Mirze | +3 affection, wspomnienie Miry |
| Gracz daje Worn Songbook Kaelowi | +3 affection, wspomnienie Kaela |
| NPC otrzymuje przedmiot ponownie | Bez ponownego odblokowania wspomnienia |

Ważne, żeby wspomnienia nie były uzależnione od wysokiej zażyłości. Gracz powinien móc odkryć je również na ścieżce przyjaźni.

## 4. Powiązanie z ostatecznym zakończeniem

Każde wspomnienie powinno dostarczać innego rodzaju wskazówki:

- Mira pamięta naukę kartografii i osobę, która ją uczyła.
- Kael pamięta melodię i wspólne wieczory z Mirą.
- Po odnalezieniu grobu gracz poznaje imię ojca.
- Po połączeniu fotografii widzi całą rodzinę i może zrozumieć, dlaczego oboje zapomnieli o swojej przeszłości.

Jedna istotna uwaga techniczna: w obecnym kodzie Brass Dividers są nagrodą od Songbird, a Worn Songbook znajduje się w Vault. Przeniesienie ich oznacza również zmianę dotychczasowych źródeł przedmiotów i ewentualnych nagród w tych lokacjach. Trzeba to uwzględnić, żeby nie powstały dwa sposoby zdobycia tego samego przedmiotu.

## 5. Jedna decyzja fabularna

Czy chciałbyś, żeby wspomnienia po otrzymaniu prezentów:

**A.** Zawierały tylko niejasne obrazy i emocje – NPC nie rozpoznają jeszcze ojca ani nie wiedzą, że są rodzeństwem.

**B.** Zawierały wyraźniejsze wskazówki – oboje zaczynają podejrzewać, że ich wspomnienia dotyczą tej samej osoby, ale nie potrafią jej zidentyfikować.

Polecałbym **B**. Dzięki temu po otrzymaniu obu przedmiotów gracz zacznie podejrzewać prawdę, ale nadal będzie musiał znaleźć materialne dowody.
```

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"view_state":{},"content_references":[{"type":"hidden"}],"resolved_model_slug":"gpt-6","model_slug":"gpt-6","parent_id":"86bc8bd8-373d-42ed-9d38-5e5ff7d7ba55"}
```

## user — 2026-12-14T23:36:58Z

- Message ID: `bbb215e9-d07b-4cc9-8a70-d1e76c232de0`
- Node ID: `bbb215e9-d07b-4cc9-8a70-d1e76c232de0`
- Parent: `5ae886c1-0021-48a4-bc93-fceae3524843`
- Children: `6b668367-4a28-4267-ba33-e45c291def2d`

### Original author object

```json
{"role":"user","name":null}
```

### Content part 1

```text
Co jeśli chodzi o amulet i zielone szkło?
```

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"model_slug":"auto","image_results":[]}
```

## assistant — 2026-12-14T23:37:05Z

- Message ID: `6b668367-4a28-4267-ba33-e45c291def2d`
- Node ID: `6b668367-4a28-4267-ba33-e45c291def2d`
- Parent: `bbb215e9-d07b-4cc9-8a70-d1e76c232de0`
- Children: `77face29-e65f-44e4-8dd0-a621fd92471a`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"thoughts","thoughts":[{"summary":"Designing memory gifts","content":"I’m treating the amulet and green glass as intentional memory keys, giving Mira and Kael two distinct recollections each. I’m considering whether their locations should shift so discovery feels meaningful rather than purely convenient.","chunks":[],"finished":true}],"source_analysis_msg_id":"8e2839fd-fc7f-46ae-b55f-d07e6a69f129"}
```

### Other original content fields

```json
{"content_type":"thoughts","thoughts":[{"summary":"Designing memory gifts","content":"I’m treating the amulet and green glass as intentional memory keys, giving Mira and Kael two distinct recollections each. I’m considering whether their locations should shift so discovery feels meaningful rather than purely convenient.","chunks":[],"finished":true}],"source_analysis_msg_id":"8e2839fd-fc7f-46ae-b55f-d07e6a69f129"}
```

### Original message metadata

```json
{"tool_icons":[],"content_references":[],"resolved_model_slug":"gpt-6","conversation_context_citation_metadata":[{"citation_uuid":"e7c533d1-3da1-41f4-9178-537b9803a7e1","feedback":null,"deleted":false,"retrieval_origin":"pca","citation":{"matched_text":"","start_idx":0,"end_idx":0,"alt":"","refs":[],"prompt_text":null,"title":"Audyt kodu Inform 7","url":"https://chatgpt.com/c/6b2079be-a2d8-83eb-90bd-f54903f92aab","pub_date":1797290468.327931,"snippet":"\"The Lost Island\" by Your Name\n\n[ =====================================================\n  PART A - GENERIC RULES (work for ANY person)\n  PART B - CONTENT (world and per-character texts)\n  PART C - DEBUG AND TESTS\n\n  HOW RELATIONSHIPS WORK\n  - Each character has six dialogue tiers. A tier opens only when its\n    condition is met (see \"tier is open for\" in Part A).\n  - Affection goes from 0 to 10. When one character passes 6 and then 8,\n    the other character loses 1 point each time (rivalry).\n  - Confession needs affection 8. The rival then becomes indifferent\n    (affection below 6) or hostile (affection 6 or more).\n  - If BOTH characters reach 10 before any confession, the love triangle\n    collapses: both turn hostile, no romance and no final tier are possible,\n    and the only ending left is the lonely one.\n  ===================================================== ]\n\nPart A - Generic rules\n\nSection 1 - Relationship data\n\nAttitude is a kind of value. The attitudes are friendly, indifferent and hostile.\n\nA person has an attitude.\nA person can be romanced or unromanced. A person is usually unromanced.\nA person can be familiar or unfamiliar. A person is usually unfamiliar.\nA person can be warned or unwarned. A person is usually unwarned.\nA person can be fulfilled or unfulfilled. A person is usually unfulfilled.\nA person has a number called affection.\nA person has a number called talk stage.\nA person has a number called progress.\nA person has a number called last stage.\nA person has a number called drain level.\nA person has a thing called favorite gift.\nA person has some text called nickname.\nA person has some text called affectionate nickname.\n\nThe talk partner is a person that varies. The talk partner is Mira.\n\nTablet-read is a truth state that varies. Tablet-read is false.\nLogbook-read is a truth state that varies. Logbook-read is false.\nCove-found is a truth state that varies. Cove-found is false.\nCompass-found is a truth state that varies. Compass-found is false.\nPage-found is a truth state that varies. Page-found is false.\nTriangle-collapse is a truth state that varies. Triangle-collapse is false.\nFinal-warning-given is a truth state that varies. Final-warning-given is false.\n\nCartography-level is a number that varies. Cartography-level is 0.\nGlyph-level is a number that varies. Glyph-level is 0.\nAncient-level is a number that varies. Ancient-level is 0.\nMusic-level is a number that varies. Music-level is 0.\nRooms-charted is a number that varies. Rooms-charted is 0.\nGlyphs-read is a number that varies. Glyphs-read is 0.\nTranslations-done is a number that varies. Translations-done is 0.\n\nManuscript-found is a truth state that varies. Manuscript-found is false.\nManuscript-shown is a truth state that varies. Manuscript-shown is false.\nAncient-phrase-known is a truth state that varies. Ancient-phrase-known is false.\nRuins-door-revealed is a truth state that varies. Ruins-door-revealed is false.\nVault-open is a truth state that varies. Vault-open is false.\nTune-menu-open is a truth state that varies. Tune-menu-open is false.\nDividers-delivered is a truth state that varies. Dividers-delivered is false.\nDividers-returned is a truth state that varies. Dividers-returned is false.\nSongbook-returned is a truth state that varies. Songbook-returned is false.\nTablet-translated is a truth state that varies. Tablet-translated is false.\nWall-translated is a truth state that varies. Wall-translated is false.\nLogbook-translated is a truth state that varies. Logbook-translated is false.\nManuscript-translated is a truth state that varies. Manuscript-translated is false.\n\nAn instrument is a kind of thing.\nA thing has a number called difficulty.\nA thing has a number called correct tune.\nThe tune instrument is a thing that varies.\n\nA room can be charted or uncharted. A room is usually uncharted.\nA room can be carved or bare. A room is usually bare.\nA room can be deciphered or undeciphered. A room is usually undeciphered.\n\nTo decide which person is the rival of (P - a person):\n\tif P is Mira:\n\t\tdecide on Kael;\n\totherwise:\n\t\tdecide on Mira.\n\nTo reveal the hidden path:\n\tnow cove-found is true.\n\nSection 2 - Affection, rivalry and the love triangle\n\nTo raise affection of (P - a person) by (N - a number):\n\tlet R be the rival of P;\n\tincrease the affection of P by N;\n\tif the affection of P is greater than 10:\n\t\tnow the affection of P is 10;\n\tif P is unromanced:\n\t\tif the affection of P is at least 6 and the drain level of P is less than 1:\n\t\t\tnow the drain level of P is 1;\n\t\t\tdrain R because of P;\n\t\tif the affection of P is at least 8 and the drain level of P is less than 2:\n\t\t\tnow the drain level of P is 2;\n\t\t\tdrain R because of P;\n\tsettle the love triangle.\n\nTo drain (R - a person) because of (P - a person):\n\tif R is unromanced and the affection of R is greater than 0:\n\t\tdecrease the affection of R by 1;\n\t\tif R is unwarned:\n\t\t\tnow R is warned;\n\t\t\tsay \"[paragraph break][R] glances your way and says nothing. Something between you has cooled a little.\"\n\nTo settle the love triangle:\n\tif triangle-collapse is false and Mira is unromanced and Kael is unromanced:\n\t\tif the affection of Mira is at least 10 and the affection of Kael is at least 10:\n\t\t\tnow triangle-collapse is true;\n\t\t\tnow the attitude of Mira is hostile;\n\t\t\tnow the attitude of Kael is hostile;\n\t\t\tsay \"[paragraph break]Word travels fast on a small island. Mira and Kael have both come to understand how much the other means to you, and neither can forgive being only half of a choice. When you look for them again, both have turned away.\";\n\t\totherwise:\n\t\t\tlet H be the affection of Mira;\n\t\t\tif the affection of Kael is greater than H:\n\t\t\t\tnow H is the affection of Kael;\n\t\t\tif H is at least 8 and final-warning-given is false and Mira is familiar and Kael is familiar:\n\t\t\t\tnow final-warning-given is true;\n\t\t\t\tsay \"[paragraph break]The air between Mira and Kael has changed. You cannot give your heart to both of them, and the longer you wait, the less either will believe you. If you mean to choose, now is the time.\"\n\nTo update familiarity of (P - a person):\n\tif P is unfamiliar and the affection of P is at least 4 and the attitude of P is friendly:\n\t\tnow P is familiar;\n\t\tsay \"[paragraph break][italic type]From now on, [P] calls you [affectionate nickname of P].[roman type]\".\n\nTo say address of (P - a person):\n\tif P is familiar:\n\t\tsay \"[affectionate nickname of P]\";\n\totherwise:\n\t\tsay \"[nickname of P]\".\n\nSection 3 - Dialogue tiers and their unlock conditions\n\nTo decide whether tier (N - a number) is open for (P - a person):\n\tif the attitude of P is not friendly:\n\t\tdecide no;\n\tif N is greater than the last stage of P:\n\t\tdecide no;\n\tif P is Mira:\n\t\tif N is 3 and tablet-read is false:\n\t\t\tdecide no;\n\t\tif N is 4 and page-found is false:\n\t\t\tdecide no;\n\t\tif N is 5 and Kael is unfamiliar:\n\t\t\tdecide no;\n\t\tif N is 6 and Mira is unromanced:\n\t\t\tdecide no;\n\totherwise:\n\t\tif N is 4 and compass-found is false:\n\t\t\tdecide no;\n\t\tif N is 5 and Mira is unfamiliar:\n\t\t\tdecide no;\n\t\tif N is 6 and Kael is unromanced:\n\t\t\tdecide no;\n\tdecide yes.\n\nSection 4 - Talking (numbered choices, chained menus)\n\nChatting is an action applying to one thing.\nUnderstand \"talk to [someone]\" as chatting.\nUnderstand \"chat with [someone]\" as chatting.\nUnderstand \"speak to [someone]\" as chatting.\n\nPicking is an action applying to one number.\nUnderstand \"[number]\" as picking.\n\nCheck chatting when the noun is yourself:\n\tsay \"You mutter something to yourself. It does not help.\" instead.\n\nCheck chatting when the talk stage of the talk partner is not 0:\n\tsay \"[The talk partner] is waiting for your answer. Type the number of your choice.\" instead.\n\n[ A talk starts at the next unfinished tier if it is open. ]\nCarry out chatting:\n\tnow the talk partner is the noun;\n\tlet T be the progress of the noun plus 1;\n\tif tier T is open for the noun:\n\t\tnow the talk stage of the noun is T;\n\totherwise:\n\t\tnow the talk stage of the noun is 0.\n\nReport chatting:\n\tif the talk stage of the noun is not 0:\n\t\tshow the menu for the noun;\n\totherwise:\n\t\tshow the idle line for the noun.\n\nBefore going when the talk stage of the talk partner is not 0:\n\tsay \"You can't just walk away mid-conversation. Type the number of your choice.\" instead.\n\nCheck picking when the talk stage of the talk partner is 0 and tune-menu-open is false:\n\tsay \"There is nothing to choose right now.\" instead.\n\nCheck picking when the number understood is less than 1 or the number understood is greater than 3:\n\tsay \"Choose 1, 2 or 3.\" instead.\n\n[ Runs after the reaction text from part B. It records the finished tier and moves on\n  to the next one if its condition is met, otherwise it ends the conversation. ]\nTo finish the dialogue step:\n\tnow the progress of the talk partner is the talk stage of the talk partner;\n\tupdate familiarity of the talk partner;\n\tlet T be the progress of the talk partner plus 1;\n\tif tier T is open for the talk partner:\n\t\tnow the talk stage of the talk partner is T;\n\t\tsay \"[paragraph break]\";\n\t\tshow the menu for the talk partner;\n\totherwise:\n\t\tnow the talk stage of the talk partner is 0;\n\t\tsay \"[paragraph break]\";\n\t\tshow the farewell for the talk partner.\n\nLast carry out picking rule:\n\tif tune-menu-open is true:\n\t\tnow tune-menu-open is false;\n\totherwise:\n\t\tfinish the dialogue step.\n\nSection 5 - Gifts\n\nInstead of giving something to someone when the attitude of the second noun is not friendly:\n\tsay \"[The second noun] does not seem interested in anything you have to offer.\" instead.\n\nInstead of giving something to someone when the player carries the noun and the attitude of the second noun is friendly and the favorite gift of the second noun is the noun:\n\tmove the noun to the second noun;\n\traise affection of the second noun by 2;\n\tshow the gift reaction for the second noun;\n\tupdate familiarity of the second noun.\n\nSection 6 - Confession (the point of no return)\n\nConfessing is an action applying to one thing.\nUnderstand \"confess to [someone]\" as confessing.\nUnderstand \"confess my love to [someone]\" as confessing.\n\nCheck confessing when the noun is yourself:\n\tsay \"That would be a very short conversation.\" instead.\n\nCheck confessing when the noun is romanced:\n\tsay \"You have already told [the noun] how you feel.\" instead.\n\nCheck confessing when the attitude of the noun is not friendly:\n\tsay \"[The noun] will not even look at you.\" instead.\n\nCheck confessing when the affection of the noun is less than 8:\n\tsay \"It is too soon. [The noun] would not understand.\" instead.\n\n[ The rival reacts: hostile if they were already close, indifferent otherwise. ]\nCarry out confessing:\n\tnow the noun is romanced;\n\tlet R be the rival of the noun;\n\tif the affection of R is at least 6:\n\t\tnow the attitude of R is hostile;\n\totherwise:\n\t\tnow the attitude of R is indifferent.\n\nSection 7 - Leaving the island (the player chooses when)\n\nDeparting is an action applying to nothing.\nUnderstand \"sail away\" or \"sail\" or \"row away\" or \"depart\" or \"leave the island\" as departing.\n\nCheck departing when the player is not in the Cove:\n\tsay \"You would need a boat for that. Perhaps there is one somewhere along the coast.\" instead.\n\nCheck departing when the talk stage of the talk partner is not 0:\n\tsay \"Finish the conversation first. Type the number of your choice.\" instead.\n\nCarry out departing:\n\tsay \"This is it. Once you sail, you will not come back. Leave the island for good? \";\n\tif the player consents:\n\t\tconclude the story;\n\totherwise:\n\t\tsay \"You step back from the boat. There is still time.\"\n\nTo conclude the story:\n\tif triangle-collapse is true:\n\t\tend the story saying \"At the cove, you wait for someone to come, and no one does. Mira and Kael have each learned what the other meant to you, and neither forgives it. You row away alone, and the island's silence follows you across the water.\";\n\totherwise if Mira is romanced:\n\t\tif Mira is fulfilled:\n\t\t\tend the story finally saying \"Mirabel stands beside you in the boat, the sailcloth map folded against her heart.[if dividers-returned is true] Her old brass dividers hang at her belt.[end if] Behind you, the island's forgetting loosens its grip, and for the first time in years she remembers every name she ever knew.\";\n\t\totherwise:\n\t\t\tend the story finally saying \"You and Mira sail away together. Behind you, the curse fades, though some of what she lost will never come back.\";\n\totherwise if Kael is romanced:\n\t\tif Kael is fulfilled:\n\t\t\tend the story finally saying \"Kael plays the finished song as the cove slips away behind you.[if songbook-returned is true] The songbook lies open on his knee, its last page finally complete.[end if] By the time the shore is a thin line, he has stopped trying to remember the missing verse, because you have given it a new ending.\";\n\t\totherwise:\n\t\t\tend the story finally saying \"You and Kael sail away at dawn, his music carrying across the water.\";\n\totherwise:\n\t\tif tablet-read is true or logbook-read is true:\n\t\t\tend the story saying \"You leave the island alone, carrying its warning. You will never forget it.\";\n\t\totherwise:\n\t\t\tend the story saying \"You leave the island alone, and forget it by morning.\"\n\nPart B - Content\n\nSection 8 - World\n\nThe Beach is a room. \"You stand on a cold, pebbly beach. A dark cave opens to the north, a path climbs to the east, rocky tidepools lie to the south, and the broken ribs of a shipwreck jut from the sand to the west.\"\nThe Cave is north of the Beach. \"The cave smells of damp stone. Strange symbols cover the walls. A narrow passage leads further north.\"\nThe Shrine is north of the Cave. \"Moss covers a ring of standing stones. A stone tablet leans against the largest one. Paths lead west into a grove and east toward broken walls.\"\nThe Cliff is east of the Beach. \"Wind howls at the edge of the cliff.[if cove-found is true] A steep path leads down to a hidden cove.[end if] A crumbling lighthouse stands to the north, its iron door shut.\"\nThe Cove is below the Cliff. \"A small wooden boat rests on the sand, its oars neatly stowed. Whenever you are ready, you could SAIL AWAY.\"\nThe Tidepools are south of the Beach. \"Shallow pools glitter between black rocks. A narrow channel winds on to the south.\"\nThe Spring is south of the Tidepools. \"A clear freshwater pool lies among the rocks, fed by a tide channel that comes and goes with the sea.\"\nThe Wreck is west of the Beach. \"The hull of an old ship lies on its side, half-buried in sand. A rusted chest is wedged beneath the deck.\"\nThe Lighthouse is a room. \"The keeper left in a hurry. A spiral staircase climbs into darkness, and a writing desk stands beneath the single window.\"\n\nThe iron door is north of the Cliff and south of the Lighthouse. It is a door. It is closed, locked and lockable.\nThe brass key unlocks the iron door.\n\nInstead of going down when the player is in the Cliff and cove-found is false:\n\tsay \"The cliff drops away in sheer rock. You see no way down.\"\n\nThe silver amulet is in the Beach. \"A silver amulet glints between the pebbles.\"\nThe description of the silver amulet is \"A tarnished amulet engraved with the same symbols you saw in the cave.\"\n\nThe sea-glass shard is in the Tidepools. \"A shard of green sea-glass catches the light.\"\nThe description of the sea-glass shard is \"Smooth and green, worn round by the waves.\"\n\nThe weathered compass is in the Spring. \"A weathered compass lies half-buried in the sand beneath the water.\"\nThe description of the weathered compass is \"Scratched initials are worn into the brass back. The needle still swings toward the sea.\"\n\nCarry out taking the weathered compass:\n\tnow compass-found is true.\n\nThe rusted chest is a closed openable container in the Wreck. It is fixed in place.\nThe brass key is in the rusted chest.\nThe description of the brass key is \"A small brass key, green at the edges.\"\n\nThe writing desk is a supporter in the Lighthouse. It is fixed in place.\nThe torn journal page is on the writing desk. \"A torn journal page lies on the desk.\"\nThe description of the torn journal page is \"A page torn from a keeper's log, covered in a neat, anxious hand. Half of it is a map of the coast.\"\n\nCarry out taking the torn journal page:\n\tnow page-found is true.\n\nThe logbook is on the writing desk. It is fixed in place.\nThe description of the logbook is \"The last entries are written in a failing hand. 'Day forty. I forgot my daughter's name today.' Further down: 'There is a boat in the cove beneath the cliff. The path starts where the wind goes quiet. I will not leave while there is still someone to warn.'\"\n\nCarry out examining the logbook:\n\tnow logbook-read is true;\n\treveal the hidden path.\n\nThe stone tablet is in the Shrine. It is fixed in place.\nThe description of the stone tablet is \"You brush off the moss. The symbols spell out a warning: those who stay on the island forget themselves, and those who leave carry its secret.\"\n\nCarry out examining the stone tablet:\n\tnow tablet-read is true.\n\nThe cave wall is in the Cave. It is scenery.\nUnderstand \"symbols\" or \"carvings\" or \"wall\" or \"walls\" as the cave wall.\n\nInstead of examining the cave wall:\n\tif tablet-read is true:\n\t\tif cove-found is false:\n\t\t\treveal the hidden path;\n\t\t\tsay \"With the tablet's warning fresh in your mind, the spirals finally make sense. They wind inward toward the east, where a line of wave marks ends at the cliff. There must be a hidden path down to the sea.\";\n\t\totherwise:\n\t\t\tsay \"The spiral still points east, toward the cliff and the hidden path below it.\";\n\totherwise:\n\t\tsay \"Spirals and wavy lines wind across the stone. They mean nothing to you yet.\";\n\ttranslate the cave wall.\n\nThe wooden boat is in the Cove. It is scenery.\nThe description of the wooden boat is \"A small wooden boat, patched but sound. Its oars are neatly stowed.\"\n\nInstead of giving the weathered compass to Kael:\n\tsay \"Better to tell Kael where you found it first. Try talking to him.\"\n\nInstead of giving the torn journal page to Mira:\n\tsay \"Mira should hear where you found it first. Try talking to her.\"\n\nMira is a woman in the Cave.\nThe description of Mira is \"A white-haired woman with ink-stained fingers. She studies the cave wall as if it might answer back.\"\n\nKael is a man in the Beach.\nThe description of Kael is \"A black-haired man with golden eyes and tanned skin. He wears a shell necklace and carries a staff in one hand and an instrument in the other. A small glass bottle hangs at his belt, stoppered with wax.\"\n\nWhen play begins:\n\tnow the favorite gift of Mira is the silver amulet;\n\tnow the favorite gift of Kael is the sea-glass shard;\n\tnow the last stage of Mira is 6;\n\tnow the last stage of Kael is 6;\n\tnow the nickname of Mira is \"stranger\";\n\tnow the affectionate nickname of Mira is \"wanderer\";\n\tnow the nickname of Kael is \"castaway\";\n\tnow the affectionate nickname of Kael is \"little tide\";\n\tsay \"You wake up on a beach with no memory of how you got here.[paragraph break]\".\n\nSection 9 - Menus (one phrase for all characters)\n\nTo show the menu for (P - a person):\n\tif P is Mira:\n\t\tif the talk stage of Mira is 1:\n\t\t\tsay \"Mira looks up. 'You're finally awake, [address of Mira].'[paragraph break]1. Ask about the island.[line break]2. Compliment her work.[line break]3. Stay silent.\";\n\t\totherwise if the talk stage of Mira is 2:\n\t\t\tsay \"Mira turns back to the wall and traces a symbol with one finger. 'Strange. I have not talked to anyone in a long while.'[paragraph break]1. Offer to help her decipher the wall.[line break]2. Ask about her past.[line break]3. Tease her about the curse.\";\n\t\totherwise if the talk stage of Mira is 3:\n\t\t\tsay \"Mira looks up from the wall as you approach. 'You have been to the shrine, [address of Mira]. What did the tablet say?'[paragraph break]1. Tell her the whole warning.[line break]2. Say it was only moss and cracks.[line break]3. Suggest she read it herself.\";\n\t\totherwise if the talk stage of Mira is 4:\n\t\t\tsay \"Mira kneels and spreads a scrap of sailcloth across the floor. 'You found something in the lighthouse,' she says, studying you. 'I have been copying these symbols for weeks. Tell me about it.'[paragraph break]1. Tell her about the lighthouse.[line break]2. Ask her to read the page with you.[line break]3. Keep the page to yourself.\";\n\t\totherwise if the talk stage of Mira is 5:\n\t\t\tsay \"Mira keeps her eyes on the sailcloth. 'You have been spending time with the musician on the beach.'[paragraph break]1. Say he is only a friend.[line break]2. Ask what she remembers of her past.[line break]3. Say it is none of her business.\";\n\t\totherwise if the talk stage of Mira is 6:\n\t\t\tsay \"Mira takes your hands in front of the wall. 'I remembered something this morning,' she says, breathless. 'My name. It is Mirabel.'[paragraph break]1. Say her name back to her.[line break]2. Tell her you will go wherever the boat goes.[line break]3. Say you need a little more time.\";\n\totherwise if P is Kael:\n\t\tif the talk stage of Kael is 1:\n\t\t\tsay \"Kael plucks a string on his instrument. 'So, [address of Kael]. What brings you to my beach?'[paragraph break]1. Admit you remember nothing.[line break]2. Praise his music.[line break]3. Ask him to leave you alone.\";\n\t\totherwise if the talk stage of Kael is 2:\n\t\t\tsay \"Kael sits on a rock, tuning his instrument. 'You look like someone with questions.'[paragraph break]1. Ask him to teach you a song.[line break]2. Ask about his staff.[line break]3. Accuse him of knowing about the curse.\";\n\t\totherwise if the talk stage of Kael is 3:\n\t\t\tsay \"Kael looks out at the sea. 'Sooner or later everyone wants off this island. Have you thought about leaving?'[paragraph break]1. Say you would leave with him.[line break]2. Say you are not ready to decide.[line break]3. Say you will go alone.\";\n\t\totherwise if the talk stage of Kael is 4:\n\t\t\tsay \"Kael stops playing. 'You have been to the tide channel,' he says slowly. 'Did you find a compass there? My father's?'[paragraph break]1. Give him the compass.[line break]2. Ask what it meant to his father.[line break]3. Say you want to keep it for now.\";\n\t\totherwise if the talk stage of Kael is 5:\n\t\t\tsay \"Kael watches the cave entrance. 'You have been to see the woman in the cave,' he says, lightly. Too lightly.[paragraph break]1. Say she is only a friend.[line break]2. Ask him to tell you about his father.[line break]3. Tell him he sounds jealous.\";\n\t\totherwise if the talk stage of Kael is 6:\n\t\t\tsay \"Kael sits with you on the sand at dusk, his instrument across his knees. 'My father wrote me a song before he left,' he says. 'I never learned the ending. I want you to hear what I remember.'[paragraph break]1. Ask him to play it.[line break]2. Offer to hum along.[line break]3. Say you need a little more time.\"\n\nSection 10 - Idle lines, farewells, hints and reactions to gifts\n\nTo show the idle line for (P - a person):\n\tif the attitude of P is hostile:\n\t\tshow the cold shoulder for P;\n\totherwise if the attitude of P is indifferent:\n\t\tshow the distant line for P;\n\totherwise if P is Mira:\n\t\tif Mira is fulfilled:\n\t\t\tsay \"Mira squeezes your hand. 'Whenever you are ready, [address of Mira].'\";\n\t\totherwise:\n\t\t\tsay \"Mira smiles. 'I think we've said everything for now.'\";\n\t\t\tshow the waiting hint for Mira;\n\t\t\tif the affection of Mira is at least 8 and Mira is unromanced:\n\t\t\t\tsay \" Maybe it is time to tell her how you feel. (Try CONFESS TO MIRA.)\";\n\t\tshow the teaching hint for Mira;\n\totherwise if P is Kael:\n\t\tif Kael is fulfilled:\n\t\t\tsay \"Kael smiles at you over his instrument. 'Whenever you are ready, [address of Kael].'\";\n\t\totherwise:\n\t\t\tsay \"Kael grins. 'Come find me when you have a new story, [address of Kael].'\";\n\t\t\tshow the waiting hint for Kael;\n\t\t\tif the affection of Kael is at least 8 and Kael is unromanced:\n\t\t\t\tsay \" Maybe it is time to tell him how you feel. (Try CONFESS TO KAEL.)\";\n\t\tshow the teaching hint for Kael.\n\nTo show the cold shoulder for (P - a person):\n\tif P is Mira:\n\t\tsay \"Mira does not look up from the wall. 'We have nothing more to say to each other.'\";\n\totherwise if P is Kael:\n\t\tsay \"Kael turns his back and plays a harsh, broken chord.\"\n\nTo show the distant line for (P - a person):\n\tif P is Mira:\n\t\tsay \"Mira glances up politely. 'Good to see you,' she says, in the tone of someone greeting a stranger.\";\n\totherwise if P is Kael:\n\t\tsay \"Kael nods without breaking his melody. 'Castaway,' he says, and nothing more.\"\n\nTo show the farewell for (P - a person):\n\tif the attitude of P is hostile:\n\t\tshow the cold shoulder for P;\n\totherwise if the attitude of P is indifferent:\n\t\tshow the distant line for P;\n\totherwise if P is Mira:\n\t\tif the affection of Mira is at least 4:\n\t\t\tsay \"Mira turns back to the wall, tracing the symbols once more. The silence between you is comfortable.\";\n\t\totherwise:\n\t\t\tsay \"Mira turns back to the wall and does not look at you again.\";\n\t\tshow the waiting hint for Mira;\n\totherwise if P is Kael:\n\t\tsay \"Kael returns to his instrument, and a soft melody drifts across the beach.\";\n\t\tshow the waiting hint for Kael.\n\n[ Tells the player what a locked tier is waiting for. ]\nTo show the waiting hint for (P - a person):\n\tlet T be the progress of P plus 1;\n\tif P is Mira:\n\t\tif T is 3:\n\t\t\tsay \" 'I wonder what is written on that tablet in the shrine,' she murmurs.\";\n\t\totherwise if T is 4:\n\t\t\tsay \" 'There is a page missing from this record,' she mutters. 'Perhaps the old keeper took it up to the lighthouse.'\";\n\t\totherwise if T is 5:\n\t\t\tsay \" She glances toward the beach. 'The musician plays beautifully. Have you spoken with him?'\";\n\totherwise if P is Kael:\n\t\tif T is 4:\n\t\t\tsay \" 'I keep thinking about my father's compass,' he says. 'It was lost near the tide channel to the south.'\";\n\t\totherwise if T is 5:\n\t\t\tsay \" He looks toward the cave. 'The woman in there keeps to herself. Have you spoken with her?'\"\n\nTo show the gift reaction for (P - a person):\n\tif P is Mira:\n\t\tsay \"Mira takes the silver amulet, turning it over in careful hands. 'I have not seen one of these in years,' she says softly. 'Thank you.'\";\n\totherwise if P is Kael:\n\t\tsay \"Kael takes the sea-glass shard and holds it up to the light. 'The sea gives and takes,' he says, smiling. 'Thank you for this.'\"\n\nTo show the rival reaction for (P - a person):\n\tlet R be the rival of P;\n\tif the attitude of R is hostile:\n\t\tsay \"[paragraph break][R] hears of it before the day is out. When your eyes meet, the warmth drains from [R] and something cold and hurt takes its place.\";\n\totherwise:\n\t\tsay \"[paragraph break][R] hears of it before the day is out, and only nods, distant, as if you had become a stranger again.\"\n\nSection 11 - Mira's reactions\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 1:\n\tif the number understood is 1:\n\t\tsay \"'This island is cursed,' she says quietly. 'Everyone who stays forgets who they were.'\";\n\t\traise affection of Mira by 1;\n\totherwise if the number understood is 2:\n\t\tsay \"She smiles, caught off guard. 'Nobody ever notices.'\";\n\t\traise affection of Mira by 2;\n\totherwise:\n\t\tsay \"She shrugs and turns back to the wall.\";\n\t\tdecrease the affection of Mira by 1.\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 2:\n\tif the number understood is 1:\n\t\tsay \"'Really?' She hands you a piece of charcoal. 'Start with the left column.'\";\n\t\traise affection of Mira by 2;\n\totherwise if the number understood is 2:\n\t\tsay \"'I was a cartographer,' she says. 'I think. It is hard to remember.'\";\n\t\traise affection of Mira by 1;\n\totherwise:\n\t\tsay \"'Funny,' she says flatly.\";\n\t\tdecrease the affection of Mira by 1.\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 3:\n\tif the number understood is 1:\n\t\tsay \"She listens without interrupting, then lets out a slow breath. 'Those who stay forget themselves. So I am running out of time.' She looks at you differently now.\";\n\t\traise affection of Mira by 2;\n\totherwise if the number understood is 2:\n\t\tsay \"She raises an eyebrow. 'Cracks do not make a person go pale.' You have lost a little of her trust.\";\n\t\tdecrease the affection of Mira by 1;\n\totherwise:\n\t\tsay \"'I would rather hear it from you,' she says, a little shyly. 'I trust your eyes more than mine.'\";\n\t\traise affection of Mira by 1.\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 4:\n\tif the number understood is 1:\n\t\tsay \"'A lighthouse,' she breathes. She presses the page against her sailcloth, and the missing line of the map snaps into place. 'The spiral ends in a cove below the Cliff. A hidden path starts at the edge, where the wind goes quiet.'\";\n\t\traise affection of Mira by 3;\n\t\treveal the hidden path;\n\totherwise if the number understood is 2:\n\t\tsay \"'Read it with me,' she says, and together you piece it out: the keeper hid a boat in a cove below the Cliff, reached by a path that starts where the wind goes quiet.\";\n\t\traise affection of Mira by 2;\n\t\treveal the hidden path;\n\totherwise:\n\t\tsay \"Her face closes like a door. 'Then keep your secrets.'\";\n\t\tdecrease the affection of Mira by 2.\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 5:\n\tif the number understood is 1:\n\t\tsay \"'Only a friend,' she repeats, and something in her shoulders eases. 'Good. I did not like how that felt.'\";\n\t\traise affection of Mira by 2;\n\totherwise if the number understood is 2:\n\t\tsay \"She hesitates. 'I was a cartographer. I mapped these coasts. I remember the ink, but not my own face.' She smiles faintly. 'It helps to say it out loud.'\";\n\t\traise affection of Mira by 3;\n\totherwise:\n\t\tsay \"'Of course,' she says coldly. 'It is none of my business.'\";\n\t\tdecrease the affection of Mira by 2.\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 6:\n\tif the number understood is 1:\n\t\tsay \"'Mirabel,' you say. She laughs, shakily, and tears spill over. 'Nobody has said it in so long.'\";\n\t\tnow Mira is fulfilled;\n\totherwise if the number understood is 2:\n\t\tsay \"'Then we go together,' she whispers, resting her forehead against yours. 'Wherever the boat goes.'\";\n\t\tnow Mira is fulfilled;\n\totherwise:\n\t\tsay \"She nods, though something dims behind her eyes. 'I understand. I will wait.'\"\n\nReport confessing when the noun is Mira:\n\tsay \"Mira takes your hand. 'I feel the same, [address of Mira],' she says.\";\n\tshow the rival reaction for Mira.\n\nSection 12 - Kael's reactions\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 1:\n\tif the number understood is 1:\n\t\tsay \"'Then we have something in common,' he says, and the grin softens.\";\n\t\traise affection of Kael by 1;\n\totherwise if the number understood is 2:\n\t\tsay \"He laughs, surprised and pleased. 'Most people just ask me to stop.'\";\n\t\traise affection of Kael by 2;\n\totherwise:\n\t\tsay \"He shrugs and strums something low and mournful.\";\n\t\tdecrease the affection of Kael by 1.\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 2:\n\tif the number understood is 1:\n\t\tsay \"He places your fingers on the strings. 'Slowly. Let the sound find you.'\";\n\t\traise affection of Kael by 2;\n\totherwise if the number understood is 2:\n\t\tsay \"'It was my father's,' he says. 'It points to the sea when I am lost.'\";\n\t\traise affection of Kael by 1;\n\totherwise:\n\t\tsay \"His golden eyes narrow. 'Careful what you say on my beach.'\";\n\t\tdecrease the affection of Kael by 1.\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 3:\n\tif the number understood is 1:\n\t\tsay \"He stops playing. 'Then listen,' he says in a low voice. 'There is a boat hidden in a cove below the Cliff. The path starts behind the rocks at the edge. Not many people know.'\";\n\t\traise affection of Kael by 2;\n\t\treveal the hidden path;\n\totherwise if the number understood is 2:\n\t\tsay \"'Fair enough,' he says. 'The tide will wait.'\";\n\t\traise affection of Kael by 1;\n\totherwise:\n\t\tsay \"He nods slowly, hiding something behind the smile. 'Of course.'\";\n\t\tdecrease the affection of Kael by 2.\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 4:\n\tif the number understood is 1:\n\t\tif the player carries the weathered compass:\n\t\t\tmove the weathered compass to Kael;\n\t\t\tsay \"Kael takes the compass as if it might break. His thumb finds the scratched initials on its back. 'The sea gives and takes,' he whispers. 'Thank you.'\";\n\t\t\traise affection of Kael by 3;\n\t\totherwise:\n\t\t\tsay \"'Under the sand of the tide channel,' you tell him. He closes his eyes. 'Then it is still there. Thank you.'\";\n\t\t\traise affection of Kael by 1;\n\totherwise if the number understood is 2:\n\t\tsay \"'He said a compass does not tell you where to go,' Kael says. 'Only where you are. He never knew the difference.'\";\n\t\traise affection of Kael by 2;\n\totherwise:\n\t\tsay \"His smile goes thin. 'Keep it, then,' he says, and plays a sharp, bitter chord.\";\n\t\tdecrease the affection of Kael by 2.\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 5:\n\tif the number understood is 1:\n\t\tsay \"'A friend,' he says. The tension leaves his shoulders. 'Good. Then I have no reason to be foolish.'\";\n\t\traise affection of Kael by 2;\n\totherwise if the number understood is 2:\n\t\tsay \"He sets the instrument down. 'He was a fisherman. He sang while he mended nets, and he stopped when he started forgetting my name.' His voice cracks on the last word.\";\n\t\traise affection of Kael by 3;\n\totherwise:\n\t\tsay \"His smile slips. 'Jealous? Of a woman who talks to walls?' But his playing falters, and you know you struck true.\";\n\t\tdecrease the affection of Kael by 1.\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 6:\n\tif the number understood is 1:\n\t\tsay \"He plays the melody slowly, stopping where his memory fails. You listen until the last note fades, and he does not look away.\";\n\t\tnow Kael is fulfilled;\n\totherwise if the number understood is 2:\n\t\tsay \"You hum what you heard, and Kael's eyes widen. He finds the missing phrase beneath your voice. 'There it is,' he breathes.\";\n\t\tnow Kael is fulfilled;\n\totherwise:\n\t\tsay \"He nods slowly. 'Of course. The tide will wait.' But the song stays unfinished.\"\n\nReport confessing when the noun is Kael:\n\tsay \"Kael sets down his instrument and takes your hand. 'I hoped you would say that, [address of Kael],' he says.\";\n\tshow the rival reaction for Kael.\n\nSection 13 - Lessons, skills and practice\n\n[ Skills are taught once affection reaches 6.\n  Mira teaches cartography, glyph reading and the ancient language.\n  Kael teaches music (clay ocarina, reed pipe, silver flute).\n  Mastering all three of Mira's skills reveals the stone door in the Ruins. ]\n\nLearning is an action applying to one topic.\nUnderstand \"learn [text]\" as learning.\nUnderstand \"study [text]\" as learning.\n\nCarry out learning:\n\tif the player's command includes \"cartography\" or the player's command includes \"map\" or the player's command includes \"maps\":\n\t\trun the cartography lesson;\n\totherwise if the player's command includes \"glyph\" or the player's command includes \"glyphs\" or the player's command includes \"signs\":\n\t\trun the glyph lesson;\n\totherwise if the player's command includes \"ancient\" or the player's command includes \"language\" or the player's command includes \"tongue\":\n\t\trun the ancient lesson;\n\totherwise if the player's command includes \"music\" or the player's command includes \"ocarina\" or the player's command includes \"pipe\" or the player's command includes \"flute\" or the player's command includes \"instrument\":\n\t\trun the music lesson;\n\totherwise:\n\t\tsay \"You could learn cartography, glyph reading, the ancient language or music, if the right person were willing to teach you.\"\n\nTo run the cartography lesson:\n\tif Mira is not in the location:\n\t\tsay \"Only Mira can teach you cartography, and she is not here.\";\n\totherwise if the attitude of Mira is not friendly:\n\t\tsay \"Mira will not teach you anything right now.\";\n\totherwise if the affection of Mira is less than 6:\n\t\tsay \"'Perhaps when we know each other better,' Mira says. She does not trust you with her craft yet.\";\n\totherwise if cartography-level is 0:\n\t\tnow cartography-level is 1;\n\t\tsay \"Mira unrolls a scrap of vellum and shows you how to read a coastline: scale, bearing, the way a shore lies against the sea. 'Now practice,' she says. 'Use DRAW MAP in places you have not charted. A good map shows what the eye misses.'\";\n\totherwise if cartography-level is 1:\n\t\tif rooms-charted is less than 4:\n\t\t\tsay \"'You need more practice before I show you more,' Mira says. 'Chart at least four places with DRAW MAP.' (Charted so far: [rooms-charted].)\";\n\t\totherwise:\n\t\t\tnow cartography-level is 2;\n\t\t\tsay \"Mira corrects your lines with a steady hand. 'Better,' she says. 'You are beginning to see the island as a whole.'\";\n\totherwise if cartography-level is 2:\n\t\tif rooms-charted is less than 8:\n\t\t\tsay \"'Not yet,' Mira says. 'Chart at least eight places before we continue.' (Charted so far: [rooms-charted].)\";\n\t\totherwise:\n\t\t\tnow cartography-level is 3;\n\t\t\tsay \"Mira smiles, truly smiles. 'There is nothing more I can teach you about maps. You see what I see.'\";\n\t\t\tsettle the ruins door;\n\totherwise:\n\t\tsay \"There is nothing left that Mira can teach you about maps.\"\n\nTo run the glyph lesson:\n\tif Mira is not in the location:\n\t\tsay \"Only Mira can teach you to read the old signs, and she is not here.\";\n\totherwise if the attitude of Mira is not friendly:\n\t\tsay \"Mira will not teach you anything right now.\";\n\totherwise if the affection of Mira is less than 6:\n\t\tsay \"'Perhaps when we know each other better,' Mira says. She does not trust you with her craft yet.\";\n\totherwise if glyph-level is 0:\n\t\tnow glyph-level is 1;\n\t\tsay \"Mira shows you how to read the carved signs: the spiral for beginnings, the wave for passage, the bar for warning. 'Use READ SIGNS where something has been carved,' she says. 'The old carvers loved to hide things in their marks.'\";\n\totherwise if glyph-level is 1:\n\t\tif glyphs-read is less than 2:\n\t\t\tsay \"'Read more carvings first,' Mira says. 'Two places at least.' (Read so far: [glyphs-read].)\";\n\t\totherwise:\n\t\t\tnow glyph-level is 2;\n\t\t\tsay \"Mira traces a faint pattern with one finger. 'Some marks only show themselves once you know how to look. Go back to the places you could not fully read.'\";\n\totherwise if glyph-level is 2:\n\t\tif glyphs-read is less than 4:\n\t\t\tsay \"'Read more carvings first,' Mira says. 'Four places at least.' (Read so far: [glyphs-read].)\";\n\t\totherwise:\n\t\t\tnow glyph-level is 3;\n\t\t\tsay \"Mira nods slowly. 'You read the old signs better than I do now. There is nothing left to teach.'\";\n\t\t\tsettle the ruins door;\n\totherwise:\n\t\tsay \"There is nothing left that Mira can teach you about the signs.\"\n\nTo run the ancient lesson:\n\tif Mira is not in the location:\n\t\tsay \"Only Mira can teach you the ancient language, and she is not here.\";\n\totherwise if the attitude of Mira is not friendly:\n\t\tsay \"Mira will not teach you anything right now.\";\n\totherwise if the affection of Mira is less than 6:\n\t\tsay \"'Perhaps when we know each other better,' Mira says. She does not trust you with her craft yet.\";\n\totherwise if manuscript-shown is false:\n\t\tsay \"'The old tongue is not something I can teach from memory,' Mira says. 'Show me something written in it first.'\";\n\totherwise if ancient-level is 0:\n\t\tnow ancient-level is 1;\n\t\tsay \"'This is the old tongue of the island's first keepers,' Mira says, holding the manuscript to the light. 'I knew it once. Let me teach you what I remember. Try reading the manuscript again, and anything else carved or written in it.'\";\n\totherwise if ancient-level is 1:\n\t\tif translations-done is less than 2:\n\t\t\tsay \"'Translate more of the old writing first,' Mira says. 'Two pieces at least.' (Translated so far: [translations-done].)\";\n\t\totherwise:\n\t\t\tnow ancient-level is 2;\n\t\t\tsay \"Mira hums as she corrects your pronunciation. 'Slowly. The old tongue is spoken from the chest, not from the mouth.'\";\n\totherwise if ancient-level is 2:\n\t\tif translations-done is less than 4:\n\t\t\tsay \"'Translate every piece of the old writing you can find,' Mira says. 'Four in all.' (Translated so far: [translations-done].)\";\n\t\totherwise:\n\t\t\tnow ancient-level is 3;\n\t\t\tsay \"'Perfect,' Mira breathes. 'You speak it as the keepers did.'\";\n\t\t\tsettle the ruins door;\n\totherwise:\n\t\tsay \"There is nothing left that Mira can teach you about the old tongue.\"\n\nTo run the music lesson:\n\tif Kael is not in the location:\n\t\tsay \"Only Kael can teach you to play, and he is not here.\";\n\totherwise if the attitude of Kael is not friendly:\n\t\tsay \"Kael will not teach you anything right now.\";\n\totherwise if the affection of Kael is less than 6:\n\t\tsay \"'Perhaps when we know each other better,' Kael says. 'I do not teach just anyone.'\";\n\totherwise if music-level is 0:\n\t\tif the player carries the clay ocarina:\n\t\t\tnow music-level is 1;\n\t\t\tsay \"Kael shows you where to rest your fingers on the clay ocarina. 'Breathe from the belly, not the chest,' he says, grinning when your first note cracks. 'For the small birds, like the songbird in the grove west of the shrine, play the bright, rising tune. That is tune 2.'\";\n\t\totherwise:\n\t\t\tsay \"'Bring me something to play on first,' Kael says. 'There should be a clay ocarina somewhere on this island. Try the old places.'\";\n\totherwise if music-level is 1:\n\t\tif the player carries the reed pipe:\n\t\t\tnow music-level is 2;\n\t\t\tsay \"He turns the reed pipe over, checking the bindings. 'This one speaks low and sad,' Kael says. 'The birds answer it with the soft, falling tune. That is tune 3.' It takes you an hour to stop it squeaking.\";\n\t\totherwise:\n\t\t\tsay \"'The next one is a reed pipe,' Kael says. 'Someone hid it well. Mira might know how to find hidden things, if she would teach you her craft.'\";\n\totherwise if music-level is 2:\n\t\tif the player carries the silver flute:\n\t\t\tnow music-level is 3;\n\t\t\tsay \"Kael hesitates before touching the silver flute, as if it were alive. 'The hardest of them all,' he says quietly. 'It wants the slow, rolling tune, tune 1, and a very steady breath.' By dusk you can hold a note without shaking.\";\n\t\totherwise:\n\t\t\tsay \"'The last one is a silver flute,' Kael says. 'It is hidden where only a reader of the old signs would look.'\";\n\totherwise:\n\t\tsay \"'You play better than I do now,' Kael says, grinning. 'There is nothing left to teach you.'\"\n\nTo settle the ruins door:\n\tif cartography-level is 3 and glyph-level is 3 and ancient-level is 3 and ruins-door-revealed is false:\n\t\tnow ruins-door-revealed is true;\n\t\tmove the stone door to the Ruins;\n\t\tsay \"[paragraph break]All at once, something Mira said slips into place. The broken walls east of the shrine have been hiding something, and now you know where to look.\"\n\nTo show the teaching hint for (P - a person):\n\tif P is Mira and the affection of Mira is at least 6:\n\t\tif cartography-level is less than 3 or glyph-level is less than 3:\n\t\t\tsay \" 'I could teach you my craft, if you like,' she adds. (Try LEARN CARTOGRAPHY or LEARN GLYPHS.)\";\n\t\tif manuscript-shown is true and ancient-level is less than 3:\n\t\t\tsay \" (She could also teach you the old tongue. Try LEARN ANCIENT LANGUAGE.)\";\n\totherwise if P is Kael and the affection of Kael is at least 6:\n\t\tif music-level is less than 3:\n\t\t\tsay \" 'If you want, I could teach you to play,' he adds. (Try LEARN MUSIC.)\";\n\t\tif Kael carries the glass bottle and the affection of Kael is at least 7:\n\t\t\tsay \" His hand rests on the glass bottle at his belt, as if he were deciding something.\"\n\nChecking skills is an action out of world.\nUnderstand \"skills\" as checking skills.\n\nCarry out checking skills:\n\tsay \"Cartography [cartography-level] of 3, glyph reading [glyph-level] of 3, ancient language [ancient-level] of 3, music [music-level] of 3.[line break]Charted [rooms-charted], read [glyphs-read], translated [translations-done].\"\n\nSection 14 - Practising the skills\n\nCharting is an action applying to nothing.\nUnderstand \"draw map\" or \"chart\" or \"chart area\" or \"map area\" as charting.\n\nCheck charting when cartography-level is 0:\n\tsay \"You have no idea how to chart a place properly. Perhaps someone could teach you.\" instead.\n\nCheck charting when the location is charted:\n\tsay \"You have already charted this place.\" instead.\n\nCarry out charting:\n\tnow the location is charted;\n\tincrease rooms-charted by 1;\n\tsay \"You sketch the shape of the place, noting the angle of the cliffs and the lie of the paths. (Places charted: [rooms-charted].)\";\n\tif the location is the Wreck and the reed pipe is off-stage:\n\t\tmove the reed pipe to the Wreck;\n\t\tsay \"[paragraph break]As you measure the line of the hull, the numbers do not add up. Beneath the keel, a hollow has been scooped out, and inside lies a reed pipe wrapped in oilcloth.\"\n\nDeciphering is an action applying to nothing.\nUnderstand \"read signs\" or \"read glyphs\" or \"read carvings\" or \"decipher\" or \"decipher signs\" as deciphering.\n\nCheck deciphering when glyph-level is 0:\n\tsay \"The carvings are only scratches to you. Perhaps someone could teach you to read them.\" instead.\n\nCheck deciphering when the location is bare:\n\tsay \"You see nothing carved here.\" instead.\n\nCheck deciphering when the location is deciphered:\n\tsay \"You have already read everything carved here.\" instead.\n\nCheck deciphering when the location is the Lighthouse and glyph-level is less than 2:\n\tsay \"The glyphs here are too faint. You can make out fragments, but nothing more. Perhaps with more skill.\" instead.\n\nCarry out deciphering:\n\tnow the location is deciphered;\n\tincrease glyphs-read by 1;\n\tif the location is the Cave:\n\t\tsay \"The spirals on the cave wall are simpler than they look: a wave, a spiral, a bar. Together they spell a single warning: do not forget. (Places read: [glyphs-read].)\";\n\totherwise if the location is the Shrine:\n\t\tsay \"Beneath the moss, the standing stones carry the same signs, arranged in a ring. They name this place a keeper's grave, and record his last wish: that someone remember his name. (Places read: [glyphs-read].)\";\n\totherwise if the location is the Wreck:\n\t\tsay \"Scratched into one of the ship's ribs are tally marks, hundreds of them, each stroke a day on the island. The last mark is unfinished. (Places read: [glyphs-read].)\";\n\totherwise if the location is the Lighthouse:\n\t\tsay \"Beneath the lamp mount, a line of glyphs marks one loose stone. Behind it, wrapped in cloth, lies a silver flute. (Places read: [glyphs-read].)\";\n\t\tif the silver flute is off-stage:\n\t\t\tmove the silver flute to the Lighthouse;\n\totherwise if the location is the Ruins:\n\t\tsay \"The carved lintel is eroded, but one line survives: the stone obeys only those who speak the old words. (Places read: [glyphs-read].)\"\n\nPlaying is an action applying to one thing.\nUnderstand \"play [something]\" as playing.\n\nCheck playing when the noun is not an instrument:\n\tsay \"You cannot play that.\" instead.\n\nCheck playing when the player does not carry the noun:\n\tsay \"You need to be holding it first.\" instead.\n\nCheck playing when the difficulty of the noun is greater than music-level:\n\tsay \"You blow into [the noun], but all you produce is a thin, tuneless squeal. You have not learned to play it properly yet.\" instead.\n\nCarry out playing:\n\tif the player is in the Grove:\n\t\tnow tune-menu-open is true;\n\t\tnow the tune instrument is the noun.\n\nReport playing:\n\tif the player is in the Grove:\n\t\tsay \"You raise [the noun] to your lips. On a branch above you, the songbird turns its head. Which tune?[paragraph break]1. A slow, rolling tune.[line break]2. A bright, rising tune.[line break]3. A soft, falling tune.\";\n\totherwise:\n\t\tsay \"You play a few notes on [the noun]. The wind carries them away over the island.\"\n\nCarry out picking when tune-menu-open is true:\n\tif the number understood is the correct tune of the tune instrument:\n\t\tsay \"The songbird lifts its head. A bright, liquid song spills from its throat and fills the grove, answering your tune note for note.\";\n\t\tif the tune instrument is the silver flute and dividers-delivered is false:\n\t\t\tnow dividers-delivered is true;\n\t\t\tmove the brass dividers to the Grove;\n\t\t\tsay \"[paragraph break]When the last note fades, the bird swoops down, drops something small and bright into the grass, and flits back to its branch.\";\n\totherwise:\n\t\tsay \"The songbird tilts its head and stays silent. Perhaps that was not the right tune.\"\n\nBefore going when tune-menu-open is true:\n\tnow tune-menu-open is false.\n\nSpeaking is an action applying to one topic.\nUnderstand \"say [text]\" as speaking.\nUnderstand \"speak [text]\" as speaking.\n\nCheck speaking when the player is not in the Ruins:\n\tsay \"Your voice echoes and fades.\" instead.\n\nCheck speaking when ruins-door-revealed is false:\n\tsay \"Your voice echoes and fades.\" instead.\n\nCheck speaking when vault-open is true:\n\tsay \"The stone door already stands open.\" instead.\n\nCheck speaking when the player's command does not include \"sael ruun varen\":\n\tsay \"Your words fade, unanswered.\" instead.\n\nCheck speaking when ancient-phrase-known is false:\n\tsay \"The words feel empty in your mouth, as if you were repeating a sound without understanding it.\" instead.\n\nCarry out speaking:\n\tnow vault-open is true.\n\nReport speaking:\n\tsay \"As the last syllable leaves your lips, the glyphs on the stone door flare a pale blue. With a long grinding sound the door slides aside, and cool air flows out of the dark beyond.\"\n\nSection 15 - Expansion: new places and things\n\nThe Shrine is carved. The Cave is carved. The Wreck is carved. The Lighthouse is carved. The Ruins are carved.\n\nThe Grove is west of the Shrine. \"Tall pines lean together over a carpet of needles. A small blue songbird watches you from a low branch.\"\nThe Ruins are east of the Shrine. \"Broken walls and fallen pillars lie scattered across the clearing.[if ruins-door-revealed is true] A great stone door stands in the one wall that remains whole[if vault-open is true], open to the dark[otherwise], sealed[end if].[otherwise] There is nothing here but rubble and the wind.[end if] A path leads back west to the shrine.\"\nThe Vault is east of the Ruins. \"A small dry chamber lined with shelves of dust. The cold air smells of ink and old stone. Whoever sealed this place meant it to be found only by the patient.\"\n\nBefore going east when the player is in the Ruins and vault-open is false:\n\tsay \"Only solid wall lies that way.\" instead.\n\nThe songbird is in the Grove. It is scenery.\nThe description of the songbird is \"A small blue bird with a bright chest and curious eyes. It watches your hands, as if waiting for a tune.\"\n\nThe stone door is a thing. It is scenery.\nThe description of the stone door is \"A great door of black stone covered in glyphs. [if vault-open is true]It stands open now, and cold air flows out of the dark beyond.[otherwise]There is no handle and no keyhole. It does not look like something that opens by force.[end if] The glyphs seem to watch you.\"\n\nInstead of opening the stone door when vault-open is false:\n\tsay \"The stone door will not budge, no matter how hard you push. There is no handle, and the glyphs seem to mock you.\"\n\nInstead of pushing the stone door when vault-open is false:\n\tsay \"You throw your weight against the stone door. It does not move at all.\"\n\nInstead of pulling the stone door when vault-open is false:\n\tsay \"There is nothing to grip. The stone door does not move.\"\n\nThe clay ocarina is an instrument in the Shrine. \"A clay ocarina rests on a flat stone.\"\nThe description of the clay ocarina is \"A palm-sized clay ocarina with four finger holes, glazed the color of the sea.\"\nThe difficulty of the clay ocarina is 1.\nThe correct tune of the clay ocarina is 2.\n\nThe reed pipe is an instrument.\nThe initial appearance of the reed pipe is \"A reed pipe lies wrapped in oilcloth beneath the keel.\"\nThe description of the reed pipe is \"A shepherd's reed pipe of seven hollow tubes, bound with waxed thread.\"\nThe difficulty of the reed pipe is 2.\nThe correct tune of the reed pipe is 3.\n\nThe silver flute is an instrument.\nThe initial appearance of the silver flute is \"A silver flute lies wrapped in cloth behind a loose stone.\"\nThe description of the silver flute is \"A slender silver flute, tarnished but sound. Delicate glyphs run along its length.\"\nThe difficulty of the silver flute is 3.\nThe correct tune of the silver flute is 1.\n\nThe brass dividers are a thing.\nThe initial appearance of the brass dividers is \"Something small and bright glints in the grass: a pair of brass dividers.\"\nThe description of the brass dividers is \"A cartographer's dividers, worn smooth where a hand once held them. A tiny letter M is scratched into one leg.\"\n\nThe worn songbook is in the Vault. \"A worn songbook lies on a stone shelf.\"\nThe description of the worn songbook is \"A small, hand-stitched songbook, water-stained at the edges. The first page bears a fisherman's mark, and the last song stops mid-line.\"\n\nThe glass bottle is a closed openable container. It is carried by Kael.\nThe description of the glass bottle is \"A small bottle of thick green glass, stoppered with wax.\"\nThe manuscript is in the glass bottle.\nThe description of the manuscript is \"A brittle sheet covered in dense, flowing script. It is clearly very old.\"\n\nCarry out taking the manuscript:\n\tnow manuscript-found is true.\n\nInstead of asking Kael for the glass bottle when Kael carries the glass bottle:\n\tif the attitude of Kael is not friendly:\n\t\tsay \"Kael will not even look at you.\";\n\totherwise if the affection of Kael is less than 7:\n\t\tsay \"Kael's hand closes over the bottle. 'That is private,' he says. 'Maybe when I know you better.'\";\n\totherwise:\n\t\tmove the glass bottle to the player;\n\t\tsay \"Kael hesitates, then unhooks the glass bottle from his belt. 'My father sealed this,' he says. 'I never learned to read what is inside, but I think you might.' He places it in your hands.\"\n\nInstead of showing the manuscript to Mira when the player carries the manuscript:\n\tif the attitude of Mira is not friendly:\n\t\tsay \"Mira will not even look at it.\";\n\totherwise if manuscript-shown is true:\n\t\tsay \"Mira has already studied the manuscript.\";\n\totherwise:\n\t\tnow manuscript-shown is true;\n\t\tsay \"Mira takes the manuscript with trembling fingers. 'I know this script,' she whispers. 'It is the old tongue of the island's first keepers. I can teach it to you, [address of Mira]. Ask me when you are ready: LEARN ANCIENT LANGUAGE.'\"\n\nReport examining the manuscript when ancient-level is 0:\n\tsay \"You cannot read a word of it. Perhaps Mira would recognize the script.\"\n\nReport examining the manuscript when ancient-level is at least 1:\n\tif manuscript-translated is false:\n\t\tnow manuscript-translated is true;\n\t\tincrease translations-done by 1;\n\tnow ancient-phrase-known is true;\n\tsay \"The old script resolves into words. It is a ritual instruction: 'Before the stone door in the ruins, speak these words: sael ruun varen.' You commit the phrase to memory.\"\n\nReport examining the stone tablet when ancient-level is at least 1 and tablet-translated is false:\n\tnow tablet-translated is true;\n\tincrease translations-done by 1;\n\tsay \"With the old tongue in your head, you read the faint lower lines at last: 'The sea road is guarded by speech, not by stone.'\"\n\nReport examining the logbook when ancient-level is at least 1 and logbook-translated is false:\n\tnow logbook-translated is true;\n\tincrease translations-done by 1;\n\tsay \"Between the entries you notice notes in the margin, written in the old tongue: a keeper copying the same carvings you saw in the cave, trying to remember something he had already forgotten.\"\n\nTo translate the cave wall:\n\tif ancient-level is at least 1 and wall-translated is false:\n\t\tnow wall-translated is true;\n\t\tincrease translations-done by 1;\n\t\tsay \"[paragraph break]Now that you know the old tongue, the lowest carvings are readable: 'We who stay become the island's memory. We who leave carry only names.'\"\n\nInstead of giving the brass dividers to Mira when the player carries the brass dividers and the attitude of Mira is friendly:\n\tmove the brass dividers to Mira;\n\tnow dividers-returned is true;\n\traise affection of Mira by 3;\n\tsay \"Mira takes the dividers as if they might break. 'I carried these across half the world,' she whispers. 'A little bird brought them to you?' She laughs, and her eyes shine. 'Thank you.'\";\n\tupdate familiarity of Mira.\n\nInstead of giving the worn songbook to Kael when the player carries the worn songbook and the attitude of Kael is friendly:\n\tmove the worn songbook to Kael;\n\tnow songbook-returned is true;\n\traise affection of Kael by 3;\n\tsay \"Kael opens the songbook with trembling hands. His eyes move down the page and stop. 'He wrote the ending after all,' he says, and his voice breaks. 'Thank you.'\";\n\tupdate familiarity of Kael.\n\nPart C - Debug and tests (remove before release)\n\nChecking mood is an action out of world.\nUnderstand \"mood\" as checking mood.\n\nCarry out checking mood:\n\tsay \"Mira: affection [affection of Mira], [attitude of Mira], progress [progress of Mira], romanced: [if Mira is romanced]yes[otherwise]no[end if].[line break]\";\n\tsay \"Kael: affection [affection of Kael], [attitude of Kael], progress [progress of Kael], romanced: [if Kael is romanced]yes[otherwise]no[end if].[line break]\";\n\tsay \"Tablet [if tablet-read is true]yes[otherwise]no[end if], logbook [if logbook-read is true]yes[otherwise]no[end if], cove [if cove-found is true]yes[otherwise]no[end if], compass [if compass-found is true]yes[otherwise]no[end if], page [if page-found is true]yes[otherwise]no[end if], collapse [if triangle-collapse is true]yes[otherwise]no[end if].\"\n\nTest mira-route with \"north / north / examine tablet / south / talk to mira / 2 / 1 / 1 / south / west / open chest / take key / east / east / unlock iron door with key / open iron door / north / take page / south / west / talk to kael / 2 / 1 / 2 / north / talk to mira / 1 / 2 / confess to mira / talk to mira / 1 / mood / south / east / down / sail away / yes\".\nTest kael-route with \"south / south / take compass / north / north / talk to kael / 2 / 1 / 1 / 1 / north / talk to mira / 2 / 1 / south / talk to kael / 2 / confess to kael / talk to kael / 1 / mood / east / down / sail away / yes\".\nTest triangle with \"take amulet / south / take shard / south / take compass / north / north / north / north / examine tablet / south / give amulet to mira / talk to mira / 2 / 1 / 1 / south / give shard to kael / talk to kael / 2 / 1 / 1 / 1 / 2 / west / open chest / take key / east / east / unlock iron door with key / open iron door / north / take page / south / west / north / talk to mira / 1 / 2 / mood / confess to mira / south / east / down / sail away / yes\".\nTest alone with \"talk to kael / 3 / 3 / 1 / east / down / sail away / yes\".\nTest lore-alone with \"north / north / examine tablet / south / examine wall / south / east / down / sail away / yes\".\nTest logbook-route with \"west / open chest / take key / east / east / unlock iron door with key / open iron door / north / examine logbook / south / down / sail away / yes\".\nTest hidden-cove with \"east / down / sail away / mood\".\nTest no-return with \"north / north / examine tablet / south / examine wall / south / east / down / sail away / no / mood / up / west\".\nTest gated with \"north / talk to mira / 2 / 1 / talk to mira / mood\".\nTest too-soon with \"north / talk to mira / 2 / confess to mira / mood\".\nTest bad-choices with \"north / talk to mira / 3 / 3 / mood\".\nTest nickname with \"north / talk to mira / 2 / 1 / mood\".\nTest ruins-route with \"south / take shard / north / give shard to kael / talk to kael / 2 / 1 / 1 / ask kael for bottle / open bottle / take manuscript / take amulet / north / give amulet to mira / talk to mira / 2 / 1 / show manuscript to mira / learn cartography / learn glyphs / learn ancient language / examine manuscript / examine wall / read signs / draw map / north / take ocarina / examine tablet / read signs / draw map / south / learn glyphs / learn ancient language / south / draw map / west / draw map / take pipe / read signs / open chest / take key / east / east / draw map / unlock iron door with key / open iron door / north / draw map / read signs / take flute / examine logbook / south / down / draw map / up / west / south / draw map / north / learn music / learn music / learn music / north / learn cartography / learn cartography / learn glyphs / learn ancient language / skills / north / west / play ocarina / 2 / play pipe / 3 / play flute / 1 / take dividers / east / east / examine door / say sael ruun varen / east / take songbook / west / west / south / give dividers to mira / south / give songbook to kael / mood / east / down / sail away / yes\".\nTest lesson-locked with \"north / talk to mira / 2 / 1 / learn cartography / skills\".\nTest hidden-things with \"learn cartography / draw map / play ocarina / say sael ruun varen\".","attribution":"Past chat","category":"memory","retrieval_origin":"pca","type":"grouped_webpages"}}],"model_slug":"gpt-6","parent_id":"8e2839fd-fc7f-46ae-b55f-d07e6a69f129"}
```

## assistant — 2026-12-14T23:37:06Z

- Message ID: `77face29-e65f-44e4-8dd0-a621fd92471a`
- Node ID: `77face29-e65f-44e4-8dd0-a621fd92471a`
- Parent: `6b668367-4a28-4267-ba33-e45c291def2d`
- Children: `86c0e46b-b27e-4309-94a9-32dfe3ceca38`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"thoughts","thoughts":[{"summary":"Identified Lost Island artifacts and clarified connections","content":"","chunks":[],"finished":true}],"source_analysis_msg_id":"57ccf229-20d6-4302-a651-7e67b3dc4329"}
```

### Other original content fields

```json
{"content_type":"thoughts","thoughts":[{"summary":"Identified Lost Island artifacts and clarified connections","content":"","chunks":[],"finished":true}],"source_analysis_msg_id":"57ccf229-20d6-4302-a651-7e67b3dc4329"}
```

### Original message metadata

```json
{"tool_icons":["/images/ecosystem/apps/personal_context/icon.png"],"resolved_model_slug":"gpt-6","model_slug":"gpt-6","parent_id":"6b668367-4a28-4267-ba33-e45c291def2d"}
```

## assistant — 2026-12-14T23:37:06Z

- Message ID: `86c0e46b-b27e-4309-94a9-32dfe3ceca38`
- Node ID: `86c0e46b-b27e-4309-94a9-32dfe3ceca38`
- Parent: `77face29-e65f-44e4-8dd0-a621fd92471a`
- Children: `08aebe6c-614a-4833-b53d-5226ed39439e`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"reasoning_recap","content":"Worked for 8s"}
```

### Other original content fields

```json
{"content_type":"reasoning_recap","content":"Worked for 8s"}
```

### Original message metadata

```json
{"resolved_model_slug":"gpt-6","model_slug":"gpt-6","parent_id":"77face29-e65f-44e4-8dd0-a621fd92471a"}
```

## assistant — 2026-12-14T23:37:06Z

- Message ID: `08aebe6c-614a-4833-b53d-5226ed39439e`
- Node ID: `08aebe6c-614a-4833-b53d-5226ed39439e`
- Parent: `86c0e46b-b27e-4309-94a9-32dfe3ceca38`
- Children: `bbb21805-9b98-46af-97c9-d023cd461d41`

### Original author object

```json
{"role":"assistant","name":null}
```

### Content part 1

```text
Amulet i zielone szkło również powinny mieć znaczenie. Właściwie proponuję, żebyśmy potraktowali wszystkie cztery przedmioty jako **cztery fragmenty utraconej pamięci – po dwa dla każdego NPC**.

W obecnym kodzie:
- Silver Amulet jest na Beach i jest ulubionym prezentem Miry.
- Green Sea Glass znajduje się w Tidepools i jest ulubionym prezentem Kaela.
- Żaden z nich nie odblokowuje obecnie wspomnień.

## Proponowany podział wspomnień

<box gap={3}>
  <row align=start gap={3}>
    <AsyncImage query="antique silver pendant amulet engraved mysterious ancient symbols" aspectRatio="1:1" maxWidth="104px"/>
    <box flex="1" gap={1}>
      **Mira – Silver Amulet**

      <badge color="info">Pierwsze wspomnienie</badge>

      Po otrzymaniu amuletu Mira przypomina sobie, że nosiła podobny przedmiot jako dziecko. Pamięta kobietę, która zawiesiła go jej na szyi, ale nie potrafi przypomnieć sobie jej twarzy.

      To może być pierwsza wskazówka dotycząca jej matki.
    </box>
  </row>
  <divider color="subtle"/>
  <row align=start gap={3}>
    <AsyncImage query="translucent green sea glass shard smooth weathered ocean glass" aspectRatio="1:1" maxWidth="104px"/>
    <box flex="1" gap={1}>
      **Kael – Green Sea Glass**

      <badge color="info">Pierwsze wspomnienie</badge>

      Kael przypomina sobie, że jako dziecko zbierał podobne kawałki szkła z kimś bliskim. Pamięta małą dziewczynkę, która zawsze wybierała zielone fragmenty.

      Nie rozpoznaje jeszcze, że chodzi o Mirę.
    </box>
  </row>
  <divider color="subtle"/>
  <row align=start gap={3}>
    <AsyncImage query="antique brass drafting dividers compass instrument" aspectRatio="1:1" maxWidth="104px"/>
    <box flex="1" gap={1}>
      **Mira – Brass Dividers**

      <badge color="success">Drugie wspomnienie</badge>

      Przypomina sobie ojca uczącego ją rysowania map. Pamięta jego głos i charakterystyczne zdanie o odkrywaniu świata.
    </box>
  </row>
  <divider color="subtle"/>
  <row align=start gap={3}>
    <AsyncImage query="antique worn leather bound handwritten musical songbook sheet music" aspectRatio="1:1" maxWidth="104px"/>
    <box flex="1" gap={1}>
      **Kael – Worn Songbook**

      <badge color="success">Drugie wspomnienie</badge>

      Przypomina sobie ojca grającego melodię z książki. Mira siedziała obok niego. Kael zaczyna rozumieć, że ich wspomnienia mogą dotyczyć tej samej rodziny.
    </box>
  </row>
</box>

## Co z lokalizacjami?

Nie przenosiłbym wszystkich przedmiotów w przypadkowe miejsca. Każdy powinien mieć logiczne pochodzenie.

| Przedmiot | Obecna lokalizacja | Proponowana zmiana |
|---|---|---|
| Silver Amulet | Beach | Shrine |
| Green Sea Glass | Tidepools | Zostawić, ale lepiej ukryć |
| Brass Dividers | Songbird | Lighthouse |
| Worn Songbook | Vault | Ruins |

W przypadku amuletu Shrine wydaje mi się szczególnie dobrym miejscem ze względu na wygrawerowane symbole jaskini. Zielone szkło może pozostać w Tidepools – jego obecność tam jest naturalna, a trudność powinna wynikać z tego, że jest ukryte w trudno dostępnym miejscu, a nie z absurdalnego przenoszenia go gdzie indziej.

## Ważna zasada fabularna

Chciałbym zachować stopniowe odkrywanie prawdy:

- Silver Amulet i Green Sea Glass przywołują wspomnienia z dzieciństwa.
- Brass Dividers i Worn Songbook przywołują wspomnienia ojca.
- Grób i kompletna fotografia potwierdzają prawdę o rodzinie.

W ten sposób gracz może zauważyć podobieństwa między wspomnieniami, zanim pozna ich prawdziwe znaczenie.

**Mam jeszcze jedną sugestię:** niech wspomnienia będą odblokowywane niezależnie od kolejności prezentów. Gracz nie powinien być zmuszony do zdobywania przedmiotów w określonym porządku. Każdy prezent odkrywa osobny fragment historii.

To daje nam cztery niezależne flagi pamięci, które później możemy wykorzystać jako warunki ostatecznego zakończenia. <MemoryCite />
```

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"content_references":[{"type":"hidden"}],"view_state":{},"resolved_model_slug":"gpt-6","conversation_context_citation_metadata":[{"citation_uuid":"ffa23036-0ca4-4a79-95c1-2176bccbfa02","feedback":null,"deleted":false,"retrieval_origin":"pca","citation":{"matched_text":"","start_idx":0,"end_idx":0,"alt":"","refs":[],"prompt_text":null,"title":"Audyt kodu Inform 7","url":"https://chatgpt.com/c/6b2079be-a2d8-83eb-90bd-f54903f92aab","pub_date":1797290468.327931,"snippet":"\"The Lost Island\" by Your Name\n\n[ =====================================================\n  PART A - GENERIC RULES (work for ANY person)\n  PART B - CONTENT (world and per-character texts)\n  PART C - DEBUG AND TESTS\n\n  HOW RELATIONSHIPS WORK\n  - Each character has six dialogue tiers. A tier opens only when its\n    condition is met (see \"tier is open for\" in Part A).\n  - Affection goes from 0 to 10. When one character passes 6 and then 8,\n    the other character loses 1 point each time (rivalry).\n  - Confession needs affection 8. The rival then becomes indifferent\n    (affection below 6) or hostile (affection 6 or more).\n  - If BOTH characters reach 10 before any confession, the love triangle\n    collapses: both turn hostile, no romance and no final tier are possible,\n    and the only ending left is the lonely one.\n  ===================================================== ]\n\nPart A - Generic rules\n\nSection 1 - Relationship data\n\nAttitude is a kind of value. The attitudes are friendly, indifferent and hostile.\n\nA person has an attitude.\nA person can be romanced or unromanced. A person is usually unromanced.\nA person can be familiar or unfamiliar. A person is usually unfamiliar.\nA person can be warned or unwarned. A person is usually unwarned.\nA person can be fulfilled or unfulfilled. A person is usually unfulfilled.\nA person has a number called affection.\nA person has a number called talk stage.\nA person has a number called progress.\nA person has a number called last stage.\nA person has a number called drain level.\nA person has a thing called favorite gift.\nA person has some text called nickname.\nA person has some text called affectionate nickname.\n\nThe talk partner is a person that varies. The talk partner is Mira.\n\nTablet-read is a truth state that varies. Tablet-read is false.\nLogbook-read is a truth state that varies. Logbook-read is false.\nCove-found is a truth state that varies. Cove-found is false.\nCompass-found is a truth state that varies. Compass-found is false.\nPage-found is a truth state that varies. Page-found is false.\nTriangle-collapse is a truth state that varies. Triangle-collapse is false.\nFinal-warning-given is a truth state that varies. Final-warning-given is false.\n\nCartography-level is a number that varies. Cartography-level is 0.\nGlyph-level is a number that varies. Glyph-level is 0.\nAncient-level is a number that varies. Ancient-level is 0.\nMusic-level is a number that varies. Music-level is 0.\nRooms-charted is a number that varies. Rooms-charted is 0.\nGlyphs-read is a number that varies. Glyphs-read is 0.\nTranslations-done is a number that varies. Translations-done is 0.\n\nManuscript-found is a truth state that varies. Manuscript-found is false.\nManuscript-shown is a truth state that varies. Manuscript-shown is false.\nAncient-phrase-known is a truth state that varies. Ancient-phrase-known is false.\nRuins-door-revealed is a truth state that varies. Ruins-door-revealed is false.\nVault-open is a truth state that varies. Vault-open is false.\nTune-menu-open is a truth state that varies. Tune-menu-open is false.\nDividers-delivered is a truth state that varies. Dividers-delivered is false.\nDividers-returned is a truth state that varies. Dividers-returned is false.\nSongbook-returned is a truth state that varies. Songbook-returned is false.\nTablet-translated is a truth state that varies. Tablet-translated is false.\nWall-translated is a truth state that varies. Wall-translated is false.\nLogbook-translated is a truth state that varies. Logbook-translated is false.\nManuscript-translated is a truth state that varies. Manuscript-translated is false.\n\nAn instrument is a kind of thing.\nA thing has a number called difficulty.\nA thing has a number called correct tune.\nThe tune instrument is a thing that varies.\n\nA room can be charted or uncharted. A room is usually uncharted.\nA room can be carved or bare. A room is usually bare.\nA room can be deciphered or undeciphered. A room is usually undeciphered.\n\nTo decide which person is the rival of (P - a person):\n\tif P is Mira:\n\t\tdecide on Kael;\n\totherwise:\n\t\tdecide on Mira.\n\nTo reveal the hidden path:\n\tnow cove-found is true.\n\nSection 2 - Affection, rivalry and the love triangle\n\nTo raise affection of (P - a person) by (N - a number):\n\tlet R be the rival of P;\n\tincrease the affection of P by N;\n\tif the affection of P is greater than 10:\n\t\tnow the affection of P is 10;\n\tif P is unromanced:\n\t\tif the affection of P is at least 6 and the drain level of P is less than 1:\n\t\t\tnow the drain level of P is 1;\n\t\t\tdrain R because of P;\n\t\tif the affection of P is at least 8 and the drain level of P is less than 2:\n\t\t\tnow the drain level of P is 2;\n\t\t\tdrain R because of P;\n\tsettle the love triangle.\n\nTo drain (R - a person) because of (P - a person):\n\tif R is unromanced and the affection of R is greater than 0:\n\t\tdecrease the affection of R by 1;\n\t\tif R is unwarned:\n\t\t\tnow R is warned;\n\t\t\tsay \"[paragraph break][R] glances your way and says nothing. Something between you has cooled a little.\"\n\nTo settle the love triangle:\n\tif triangle-collapse is false and Mira is unromanced and Kael is unromanced:\n\t\tif the affection of Mira is at least 10 and the affection of Kael is at least 10:\n\t\t\tnow triangle-collapse is true;\n\t\t\tnow the attitude of Mira is hostile;\n\t\t\tnow the attitude of Kael is hostile;\n\t\t\tsay \"[paragraph break]Word travels fast on a small island. Mira and Kael have both come to understand how much the other means to you, and neither can forgive being only half of a choice. When you look for them again, both have turned away.\";\n\t\totherwise:\n\t\t\tlet H be the affection of Mira;\n\t\t\tif the affection of Kael is greater than H:\n\t\t\t\tnow H is the affection of Kael;\n\t\t\tif H is at least 8 and final-warning-given is false and Mira is familiar and Kael is familiar:\n\t\t\t\tnow final-warning-given is true;\n\t\t\t\tsay \"[paragraph break]The air between Mira and Kael has changed. You cannot give your heart to both of them, and the longer you wait, the less either will believe you. If you mean to choose, now is the time.\"\n\nTo update familiarity of (P - a person):\n\tif P is unfamiliar and the affection of P is at least 4 and the attitude of P is friendly:\n\t\tnow P is familiar;\n\t\tsay \"[paragraph break][italic type]From now on, [P] calls you [affectionate nickname of P].[roman type]\".\n\nTo say address of (P - a person):\n\tif P is familiar:\n\t\tsay \"[affectionate nickname of P]\";\n\totherwise:\n\t\tsay \"[nickname of P]\".\n\nSection 3 - Dialogue tiers and their unlock conditions\n\nTo decide whether tier (N - a number) is open for (P - a person):\n\tif the attitude of P is not friendly:\n\t\tdecide no;\n\tif N is greater than the last stage of P:\n\t\tdecide no;\n\tif P is Mira:\n\t\tif N is 3 and tablet-read is false:\n\t\t\tdecide no;\n\t\tif N is 4 and page-found is false:\n\t\t\tdecide no;\n\t\tif N is 5 and Kael is unfamiliar:\n\t\t\tdecide no;\n\t\tif N is 6 and Mira is unromanced:\n\t\t\tdecide no;\n\totherwise:\n\t\tif N is 4 and compass-found is false:\n\t\t\tdecide no;\n\t\tif N is 5 and Mira is unfamiliar:\n\t\t\tdecide no;\n\t\tif N is 6 and Kael is unromanced:\n\t\t\tdecide no;\n\tdecide yes.\n\nSection 4 - Talking (numbered choices, chained menus)\n\nChatting is an action applying to one thing.\nUnderstand \"talk to [someone]\" as chatting.\nUnderstand \"chat with [someone]\" as chatting.\nUnderstand \"speak to [someone]\" as chatting.\n\nPicking is an action applying to one number.\nUnderstand \"[number]\" as picking.\n\nCheck chatting when the noun is yourself:\n\tsay \"You mutter something to yourself. It does not help.\" instead.\n\nCheck chatting when the talk stage of the talk partner is not 0:\n\tsay \"[The talk partner] is waiting for your answer. Type the number of your choice.\" instead.\n\n[ A talk starts at the next unfinished tier if it is open. ]\nCarry out chatting:\n\tnow the talk partner is the noun;\n\tlet T be the progress of the noun plus 1;\n\tif tier T is open for the noun:\n\t\tnow the talk stage of the noun is T;\n\totherwise:\n\t\tnow the talk stage of the noun is 0.\n\nReport chatting:\n\tif the talk stage of the noun is not 0:\n\t\tshow the menu for the noun;\n\totherwise:\n\t\tshow the idle line for the noun.\n\nBefore going when the talk stage of the talk partner is not 0:\n\tsay \"You can't just walk away mid-conversation. Type the number of your choice.\" instead.\n\nCheck picking when the talk stage of the talk partner is 0 and tune-menu-open is false:\n\tsay \"There is nothing to choose right now.\" instead.\n\nCheck picking when the number understood is less than 1 or the number understood is greater than 3:\n\tsay \"Choose 1, 2 or 3.\" instead.\n\n[ Runs after the reaction text from part B. It records the finished tier and moves on\n  to the next one if its condition is met, otherwise it ends the conversation. ]\nTo finish the dialogue step:\n\tnow the progress of the talk partner is the talk stage of the talk partner;\n\tupdate familiarity of the talk partner;\n\tlet T be the progress of the talk partner plus 1;\n\tif tier T is open for the talk partner:\n\t\tnow the talk stage of the talk partner is T;\n\t\tsay \"[paragraph break]\";\n\t\tshow the menu for the talk partner;\n\totherwise:\n\t\tnow the talk stage of the talk partner is 0;\n\t\tsay \"[paragraph break]\";\n\t\tshow the farewell for the talk partner.\n\nLast carry out picking rule:\n\tif tune-menu-open is true:\n\t\tnow tune-menu-open is false;\n\totherwise:\n\t\tfinish the dialogue step.\n\nSection 5 - Gifts\n\nInstead of giving something to someone when the attitude of the second noun is not friendly:\n\tsay \"[The second noun] does not seem interested in anything you have to offer.\" instead.\n\nInstead of giving something to someone when the player carries the noun and the attitude of the second noun is friendly and the favorite gift of the second noun is the noun:\n\tmove the noun to the second noun;\n\traise affection of the second noun by 2;\n\tshow the gift reaction for the second noun;\n\tupdate familiarity of the second noun.\n\nSection 6 - Confession (the point of no return)\n\nConfessing is an action applying to one thing.\nUnderstand \"confess to [someone]\" as confessing.\nUnderstand \"confess my love to [someone]\" as confessing.\n\nCheck confessing when the noun is yourself:\n\tsay \"That would be a very short conversation.\" instead.\n\nCheck confessing when the noun is romanced:\n\tsay \"You have already told [the noun] how you feel.\" instead.\n\nCheck confessing when the attitude of the noun is not friendly:\n\tsay \"[The noun] will not even look at you.\" instead.\n\nCheck confessing when the affection of the noun is less than 8:\n\tsay \"It is too soon. [The noun] would not understand.\" instead.\n\n[ The rival reacts: hostile if they were already close, indifferent otherwise. ]\nCarry out confessing:\n\tnow the noun is romanced;\n\tlet R be the rival of the noun;\n\tif the affection of R is at least 6:\n\t\tnow the attitude of R is hostile;\n\totherwise:\n\t\tnow the attitude of R is indifferent.\n\nSection 7 - Leaving the island (the player chooses when)\n\nDeparting is an action applying to nothing.\nUnderstand \"sail away\" or \"sail\" or \"row away\" or \"depart\" or \"leave the island\" as departing.\n\nCheck departing when the player is not in the Cove:\n\tsay \"You would need a boat for that. Perhaps there is one somewhere along the coast.\" instead.\n\nCheck departing when the talk stage of the talk partner is not 0:\n\tsay \"Finish the conversation first. Type the number of your choice.\" instead.\n\nCarry out departing:\n\tsay \"This is it. Once you sail, you will not come back. Leave the island for good? \";\n\tif the player consents:\n\t\tconclude the story;\n\totherwise:\n\t\tsay \"You step back from the boat. There is still time.\"\n\nTo conclude the story:\n\tif triangle-collapse is true:\n\t\tend the story saying \"At the cove, you wait for someone to come, and no one does. Mira and Kael have each learned what the other meant to you, and neither forgives it. You row away alone, and the island's silence follows you across the water.\";\n\totherwise if Mira is romanced:\n\t\tif Mira is fulfilled:\n\t\t\tend the story finally saying \"Mirabel stands beside you in the boat, the sailcloth map folded against her heart.[if dividers-returned is true] Her old brass dividers hang at her belt.[end if] Behind you, the island's forgetting loosens its grip, and for the first time in years she remembers every name she ever knew.\";\n\t\totherwise:\n\t\t\tend the story finally saying \"You and Mira sail away together. Behind you, the curse fades, though some of what she lost will never come back.\";\n\totherwise if Kael is romanced:\n\t\tif Kael is fulfilled:\n\t\t\tend the story finally saying \"Kael plays the finished song as the cove slips away behind you.[if songbook-returned is true] The songbook lies open on his knee, its last page finally complete.[end if] By the time the shore is a thin line, he has stopped trying to remember the missing verse, because you have given it a new ending.\";\n\t\totherwise:\n\t\t\tend the story finally saying \"You and Kael sail away at dawn, his music carrying across the water.\";\n\totherwise:\n\t\tif tablet-read is true or logbook-read is true:\n\t\t\tend the story saying \"You leave the island alone, carrying its warning. You will never forget it.\";\n\t\totherwise:\n\t\t\tend the story saying \"You leave the island alone, and forget it by morning.\"\n\nPart B - Content\n\nSection 8 - World\n\nThe Beach is a room. \"You stand on a cold, pebbly beach. A dark cave opens to the north, a path climbs to the east, rocky tidepools lie to the south, and the broken ribs of a shipwreck jut from the sand to the west.\"\nThe Cave is north of the Beach. \"The cave smells of damp stone. Strange symbols cover the walls. A narrow passage leads further north.\"\nThe Shrine is north of the Cave. \"Moss covers a ring of standing stones. A stone tablet leans against the largest one. Paths lead west into a grove and east toward broken walls.\"\nThe Cliff is east of the Beach. \"Wind howls at the edge of the cliff.[if cove-found is true] A steep path leads down to a hidden cove.[end if] A crumbling lighthouse stands to the north, its iron door shut.\"\nThe Cove is below the Cliff. \"A small wooden boat rests on the sand, its oars neatly stowed. Whenever you are ready, you could SAIL AWAY.\"\nThe Tidepools are south of the Beach. \"Shallow pools glitter between black rocks. A narrow channel winds on to the south.\"\nThe Spring is south of the Tidepools. \"A clear freshwater pool lies among the rocks, fed by a tide channel that comes and goes with the sea.\"\nThe Wreck is west of the Beach. \"The hull of an old ship lies on its side, half-buried in sand. A rusted chest is wedged beneath the deck.\"\nThe Lighthouse is a room. \"The keeper left in a hurry. A spiral staircase climbs into darkness, and a writing desk stands beneath the single window.\"\n\nThe iron door is north of the Cliff and south of the Lighthouse. It is a door. It is closed, locked and lockable.\nThe brass key unlocks the iron door.\n\nInstead of going down when the player is in the Cliff and cove-found is false:\n\tsay \"The cliff drops away in sheer rock. You see no way down.\"\n\nThe silver amulet is in the Beach. \"A silver amulet glints between the pebbles.\"\nThe description of the silver amulet is \"A tarnished amulet engraved with the same symbols you saw in the cave.\"\n\nThe sea-glass shard is in the Tidepools. \"A shard of green sea-glass catches the light.\"\nThe description of the sea-glass shard is \"Smooth and green, worn round by the waves.\"\n\nThe weathered compass is in the Spring. \"A weathered compass lies half-buried in the sand beneath the water.\"\nThe description of the weathered compass is \"Scratched initials are worn into the brass back. The needle still swings toward the sea.\"\n\nCarry out taking the weathered compass:\n\tnow compass-found is true.\n\nThe rusted chest is a closed openable container in the Wreck. It is fixed in place.\nThe brass key is in the rusted chest.\nThe description of the brass key is \"A small brass key, green at the edges.\"\n\nThe writing desk is a supporter in the Lighthouse. It is fixed in place.\nThe torn journal page is on the writing desk. \"A torn journal page lies on the desk.\"\nThe description of the torn journal page is \"A page torn from a keeper's log, covered in a neat, anxious hand. Half of it is a map of the coast.\"\n\nCarry out taking the torn journal page:\n\tnow page-found is true.\n\nThe logbook is on the writing desk. It is fixed in place.\nThe description of the logbook is \"The last entries are written in a failing hand. 'Day forty. I forgot my daughter's name today.' Further down: 'There is a boat in the cove beneath the cliff. The path starts where the wind goes quiet. I will not leave while there is still someone to warn.'\"\n\nCarry out examining the logbook:\n\tnow logbook-read is true;\n\treveal the hidden path.\n\nThe stone tablet is in the Shrine. It is fixed in place.\nThe description of the stone tablet is \"You brush off the moss. The symbols spell out a warning: those who stay on the island forget themselves, and those who leave carry its secret.\"\n\nCarry out examining the stone tablet:\n\tnow tablet-read is true.\n\nThe cave wall is in the Cave. It is scenery.\nUnderstand \"symbols\" or \"carvings\" or \"wall\" or \"walls\" as the cave wall.\n\nInstead of examining the cave wall:\n\tif tablet-read is true:\n\t\tif cove-found is false:\n\t\t\treveal the hidden path;\n\t\t\tsay \"With the tablet's warning fresh in your mind, the spirals finally make sense. They wind inward toward the east, where a line of wave marks ends at the cliff. There must be a hidden path down to the sea.\";\n\t\totherwise:\n\t\t\tsay \"The spiral still points east, toward the cliff and the hidden path below it.\";\n\totherwise:\n\t\tsay \"Spirals and wavy lines wind across the stone. They mean nothing to you yet.\";\n\ttranslate the cave wall.\n\nThe wooden boat is in the Cove. It is scenery.\nThe description of the wooden boat is \"A small wooden boat, patched but sound. Its oars are neatly stowed.\"\n\nInstead of giving the weathered compass to Kael:\n\tsay \"Better to tell Kael where you found it first. Try talking to him.\"\n\nInstead of giving the torn journal page to Mira:\n\tsay \"Mira should hear where you found it first. Try talking to her.\"\n\nMira is a woman in the Cave.\nThe description of Mira is \"A white-haired woman with ink-stained fingers. She studies the cave wall as if it might answer back.\"\n\nKael is a man in the Beach.\nThe description of Kael is \"A black-haired man with golden eyes and tanned skin. He wears a shell necklace and carries a staff in one hand and an instrument in the other. A small glass bottle hangs at his belt, stoppered with wax.\"\n\nWhen play begins:\n\tnow the favorite gift of Mira is the silver amulet;\n\tnow the favorite gift of Kael is the sea-glass shard;\n\tnow the last stage of Mira is 6;\n\tnow the last stage of Kael is 6;\n\tnow the nickname of Mira is \"stranger\";\n\tnow the affectionate nickname of Mira is \"wanderer\";\n\tnow the nickname of Kael is \"castaway\";\n\tnow the affectionate nickname of Kael is \"little tide\";\n\tsay \"You wake up on a beach with no memory of how you got here.[paragraph break]\".\n\nSection 9 - Menus (one phrase for all characters)\n\nTo show the menu for (P - a person):\n\tif P is Mira:\n\t\tif the talk stage of Mira is 1:\n\t\t\tsay \"Mira looks up. 'You're finally awake, [address of Mira].'[paragraph break]1. Ask about the island.[line break]2. Compliment her work.[line break]3. Stay silent.\";\n\t\totherwise if the talk stage of Mira is 2:\n\t\t\tsay \"Mira turns back to the wall and traces a symbol with one finger. 'Strange. I have not talked to anyone in a long while.'[paragraph break]1. Offer to help her decipher the wall.[line break]2. Ask about her past.[line break]3. Tease her about the curse.\";\n\t\totherwise if the talk stage of Mira is 3:\n\t\t\tsay \"Mira looks up from the wall as you approach. 'You have been to the shrine, [address of Mira]. What did the tablet say?'[paragraph break]1. Tell her the whole warning.[line break]2. Say it was only moss and cracks.[line break]3. Suggest she read it herself.\";\n\t\totherwise if the talk stage of Mira is 4:\n\t\t\tsay \"Mira kneels and spreads a scrap of sailcloth across the floor. 'You found something in the lighthouse,' she says, studying you. 'I have been copying these symbols for weeks. Tell me about it.'[paragraph break]1. Tell her about the lighthouse.[line break]2. Ask her to read the page with you.[line break]3. Keep the page to yourself.\";\n\t\totherwise if the talk stage of Mira is 5:\n\t\t\tsay \"Mira keeps her eyes on the sailcloth. 'You have been spending time with the musician on the beach.'[paragraph break]1. Say he is only a friend.[line break]2. Ask what she remembers of her past.[line break]3. Say it is none of her business.\";\n\t\totherwise if the talk stage of Mira is 6:\n\t\t\tsay \"Mira takes your hands in front of the wall. 'I remembered something this morning,' she says, breathless. 'My name. It is Mirabel.'[paragraph break]1. Say her name back to her.[line break]2. Tell her you will go wherever the boat goes.[line break]3. Say you need a little more time.\";\n\totherwise if P is Kael:\n\t\tif the talk stage of Kael is 1:\n\t\t\tsay \"Kael plucks a string on his instrument. 'So, [address of Kael]. What brings you to my beach?'[paragraph break]1. Admit you remember nothing.[line break]2. Praise his music.[line break]3. Ask him to leave you alone.\";\n\t\totherwise if the talk stage of Kael is 2:\n\t\t\tsay \"Kael sits on a rock, tuning his instrument. 'You look like someone with questions.'[paragraph break]1. Ask him to teach you a song.[line break]2. Ask about his staff.[line break]3. Accuse him of knowing about the curse.\";\n\t\totherwise if the talk stage of Kael is 3:\n\t\t\tsay \"Kael looks out at the sea. 'Sooner or later everyone wants off this island. Have you thought about leaving?'[paragraph break]1. Say you would leave with him.[line break]2. Say you are not ready to decide.[line break]3. Say you will go alone.\";\n\t\totherwise if the talk stage of Kael is 4:\n\t\t\tsay \"Kael stops playing. 'You have been to the tide channel,' he says slowly. 'Did you find a compass there? My father's?'[paragraph break]1. Give him the compass.[line break]2. Ask what it meant to his father.[line break]3. Say you want to keep it for now.\";\n\t\totherwise if the talk stage of Kael is 5:\n\t\t\tsay \"Kael watches the cave entrance. 'You have been to see the woman in the cave,' he says, lightly. Too lightly.[paragraph break]1. Say she is only a friend.[line break]2. Ask him to tell you about his father.[line break]3. Tell him he sounds jealous.\";\n\t\totherwise if the talk stage of Kael is 6:\n\t\t\tsay \"Kael sits with you on the sand at dusk, his instrument across his knees. 'My father wrote me a song before he left,' he says. 'I never learned the ending. I want you to hear what I remember.'[paragraph break]1. Ask him to play it.[line break]2. Offer to hum along.[line break]3. Say you need a little more time.\"\n\nSection 10 - Idle lines, farewells, hints and reactions to gifts\n\nTo show the idle line for (P - a person):\n\tif the attitude of P is hostile:\n\t\tshow the cold shoulder for P;\n\totherwise if the attitude of P is indifferent:\n\t\tshow the distant line for P;\n\totherwise if P is Mira:\n\t\tif Mira is fulfilled:\n\t\t\tsay \"Mira squeezes your hand. 'Whenever you are ready, [address of Mira].'\";\n\t\totherwise:\n\t\t\tsay \"Mira smiles. 'I think we've said everything for now.'\";\n\t\t\tshow the waiting hint for Mira;\n\t\t\tif the affection of Mira is at least 8 and Mira is unromanced:\n\t\t\t\tsay \" Maybe it is time to tell her how you feel. (Try CONFESS TO MIRA.)\";\n\t\tshow the teaching hint for Mira;\n\totherwise if P is Kael:\n\t\tif Kael is fulfilled:\n\t\t\tsay \"Kael smiles at you over his instrument. 'Whenever you are ready, [address of Kael].'\";\n\t\totherwise:\n\t\t\tsay \"Kael grins. 'Come find me when you have a new story, [address of Kael].'\";\n\t\t\tshow the waiting hint for Kael;\n\t\t\tif the affection of Kael is at least 8 and Kael is unromanced:\n\t\t\t\tsay \" Maybe it is time to tell him how you feel. (Try CONFESS TO KAEL.)\";\n\t\tshow the teaching hint for Kael.\n\nTo show the cold shoulder for (P - a person):\n\tif P is Mira:\n\t\tsay \"Mira does not look up from the wall. 'We have nothing more to say to each other.'\";\n\totherwise if P is Kael:\n\t\tsay \"Kael turns his back and plays a harsh, broken chord.\"\n\nTo show the distant line for (P - a person):\n\tif P is Mira:\n\t\tsay \"Mira glances up politely. 'Good to see you,' she says, in the tone of someone greeting a stranger.\";\n\totherwise if P is Kael:\n\t\tsay \"Kael nods without breaking his melody. 'Castaway,' he says, and nothing more.\"\n\nTo show the farewell for (P - a person):\n\tif the attitude of P is hostile:\n\t\tshow the cold shoulder for P;\n\totherwise if the attitude of P is indifferent:\n\t\tshow the distant line for P;\n\totherwise if P is Mira:\n\t\tif the affection of Mira is at least 4:\n\t\t\tsay \"Mira turns back to the wall, tracing the symbols once more. The silence between you is comfortable.\";\n\t\totherwise:\n\t\t\tsay \"Mira turns back to the wall and does not look at you again.\";\n\t\tshow the waiting hint for Mira;\n\totherwise if P is Kael:\n\t\tsay \"Kael returns to his instrument, and a soft melody drifts across the beach.\";\n\t\tshow the waiting hint for Kael.\n\n[ Tells the player what a locked tier is waiting for. ]\nTo show the waiting hint for (P - a person):\n\tlet T be the progress of P plus 1;\n\tif P is Mira:\n\t\tif T is 3:\n\t\t\tsay \" 'I wonder what is written on that tablet in the shrine,' she murmurs.\";\n\t\totherwise if T is 4:\n\t\t\tsay \" 'There is a page missing from this record,' she mutters. 'Perhaps the old keeper took it up to the lighthouse.'\";\n\t\totherwise if T is 5:\n\t\t\tsay \" She glances toward the beach. 'The musician plays beautifully. Have you spoken with him?'\";\n\totherwise if P is Kael:\n\t\tif T is 4:\n\t\t\tsay \" 'I keep thinking about my father's compass,' he says. 'It was lost near the tide channel to the south.'\";\n\t\totherwise if T is 5:\n\t\t\tsay \" He looks toward the cave. 'The woman in there keeps to herself. Have you spoken with her?'\"\n\nTo show the gift reaction for (P - a person):\n\tif P is Mira:\n\t\tsay \"Mira takes the silver amulet, turning it over in careful hands. 'I have not seen one of these in years,' she says softly. 'Thank you.'\";\n\totherwise if P is Kael:\n\t\tsay \"Kael takes the sea-glass shard and holds it up to the light. 'The sea gives and takes,' he says, smiling. 'Thank you for this.'\"\n\nTo show the rival reaction for (P - a person):\n\tlet R be the rival of P;\n\tif the attitude of R is hostile:\n\t\tsay \"[paragraph break][R] hears of it before the day is out. When your eyes meet, the warmth drains from [R] and something cold and hurt takes its place.\";\n\totherwise:\n\t\tsay \"[paragraph break][R] hears of it before the day is out, and only nods, distant, as if you had become a stranger again.\"\n\nSection 11 - Mira's reactions\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 1:\n\tif the number understood is 1:\n\t\tsay \"'This island is cursed,' she says quietly. 'Everyone who stays forgets who they were.'\";\n\t\traise affection of Mira by 1;\n\totherwise if the number understood is 2:\n\t\tsay \"She smiles, caught off guard. 'Nobody ever notices.'\";\n\t\traise affection of Mira by 2;\n\totherwise:\n\t\tsay \"She shrugs and turns back to the wall.\";\n\t\tdecrease the affection of Mira by 1.\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 2:\n\tif the number understood is 1:\n\t\tsay \"'Really?' She hands you a piece of charcoal. 'Start with the left column.'\";\n\t\traise affection of Mira by 2;\n\totherwise if the number understood is 2:\n\t\tsay \"'I was a cartographer,' she says. 'I think. It is hard to remember.'\";\n\t\traise affection of Mira by 1;\n\totherwise:\n\t\tsay \"'Funny,' she says flatly.\";\n\t\tdecrease the affection of Mira by 1.\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 3:\n\tif the number understood is 1:\n\t\tsay \"She listens without interrupting, then lets out a slow breath. 'Those who stay forget themselves. So I am running out of time.' She looks at you differently now.\";\n\t\traise affection of Mira by 2;\n\totherwise if the number understood is 2:\n\t\tsay \"She raises an eyebrow. 'Cracks do not make a person go pale.' You have lost a little of her trust.\";\n\t\tdecrease the affection of Mira by 1;\n\totherwise:\n\t\tsay \"'I would rather hear it from you,' she says, a little shyly. 'I trust your eyes more than mine.'\";\n\t\traise affection of Mira by 1.\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 4:\n\tif the number understood is 1:\n\t\tsay \"'A lighthouse,' she breathes. She presses the page against her sailcloth, and the missing line of the map snaps into place. 'The spiral ends in a cove below the Cliff. A hidden path starts at the edge, where the wind goes quiet.'\";\n\t\traise affection of Mira by 3;\n\t\treveal the hidden path;\n\totherwise if the number understood is 2:\n\t\tsay \"'Read it with me,' she says, and together you piece it out: the keeper hid a boat in a cove below the Cliff, reached by a path that starts where the wind goes quiet.\";\n\t\traise affection of Mira by 2;\n\t\treveal the hidden path;\n\totherwise:\n\t\tsay \"Her face closes like a door. 'Then keep your secrets.'\";\n\t\tdecrease the affection of Mira by 2.\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 5:\n\tif the number understood is 1:\n\t\tsay \"'Only a friend,' she repeats, and something in her shoulders eases. 'Good. I did not like how that felt.'\";\n\t\traise affection of Mira by 2;\n\totherwise if the number understood is 2:\n\t\tsay \"She hesitates. 'I was a cartographer. I mapped these coasts. I remember the ink, but not my own face.' She smiles faintly. 'It helps to say it out loud.'\";\n\t\traise affection of Mira by 3;\n\totherwise:\n\t\tsay \"'Of course,' she says coldly. 'It is none of my business.'\";\n\t\tdecrease the affection of Mira by 2.\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 6:\n\tif the number understood is 1:\n\t\tsay \"'Mirabel,' you say. She laughs, shakily, and tears spill over. 'Nobody has said it in so long.'\";\n\t\tnow Mira is fulfilled;\n\totherwise if the number understood is 2:\n\t\tsay \"'Then we go together,' she whispers, resting her forehead against yours. 'Wherever the boat goes.'\";\n\t\tnow Mira is fulfilled;\n\totherwise:\n\t\tsay \"She nods, though something dims behind her eyes. 'I understand. I will wait.'\"\n\nReport confessing when the noun is Mira:\n\tsay \"Mira takes your hand. 'I feel the same, [address of Mira],' she says.\";\n\tshow the rival reaction for Mira.\n\nSection 12 - Kael's reactions\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 1:\n\tif the number understood is 1:\n\t\tsay \"'Then we have something in common,' he says, and the grin softens.\";\n\t\traise affection of Kael by 1;\n\totherwise if the number understood is 2:\n\t\tsay \"He laughs, surprised and pleased. 'Most people just ask me to stop.'\";\n\t\traise affection of Kael by 2;\n\totherwise:\n\t\tsay \"He shrugs and strums something low and mournful.\";\n\t\tdecrease the affection of Kael by 1.\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 2:\n\tif the number understood is 1:\n\t\tsay \"He places your fingers on the strings. 'Slowly. Let the sound find you.'\";\n\t\traise affection of Kael by 2;\n\totherwise if the number understood is 2:\n\t\tsay \"'It was my father's,' he says. 'It points to the sea when I am lost.'\";\n\t\traise affection of Kael by 1;\n\totherwise:\n\t\tsay \"His golden eyes narrow. 'Careful what you say on my beach.'\";\n\t\tdecrease the affection of Kael by 1.\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 3:\n\tif the number understood is 1:\n\t\tsay \"He stops playing. 'Then listen,' he says in a low voice. 'There is a boat hidden in a cove below the Cliff. The path starts behind the rocks at the edge. Not many people know.'\";\n\t\traise affection of Kael by 2;\n\t\treveal the hidden path;\n\totherwise if the number understood is 2:\n\t\tsay \"'Fair enough,' he says. 'The tide will wait.'\";\n\t\traise affection of Kael by 1;\n\totherwise:\n\t\tsay \"He nods slowly, hiding something behind the smile. 'Of course.'\";\n\t\tdecrease the affection of Kael by 2.\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 4:\n\tif the number understood is 1:\n\t\tif the player carries the weathered compass:\n\t\t\tmove the weathered compass to Kael;\n\t\t\tsay \"Kael takes the compass as if it might break. His thumb finds the scratched initials on its back. 'The sea gives and takes,' he whispers. 'Thank you.'\";\n\t\t\traise affection of Kael by 3;\n\t\totherwise:\n\t\t\tsay \"'Under the sand of the tide channel,' you tell him. He closes his eyes. 'Then it is still there. Thank you.'\";\n\t\t\traise affection of Kael by 1;\n\totherwise if the number understood is 2:\n\t\tsay \"'He said a compass does not tell you where to go,' Kael says. 'Only where you are. He never knew the difference.'\";\n\t\traise affection of Kael by 2;\n\totherwise:\n\t\tsay \"His smile goes thin. 'Keep it, then,' he says, and plays a sharp, bitter chord.\";\n\t\tdecrease the affection of Kael by 2.\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 5:\n\tif the number understood is 1:\n\t\tsay \"'A friend,' he says. The tension leaves his shoulders. 'Good. Then I have no reason to be foolish.'\";\n\t\traise affection of Kael by 2;\n\totherwise if the number understood is 2:\n\t\tsay \"He sets the instrument down. 'He was a fisherman. He sang while he mended nets, and he stopped when he started forgetting my name.' His voice cracks on the last word.\";\n\t\traise affection of Kael by 3;\n\totherwise:\n\t\tsay \"His smile slips. 'Jealous? Of a woman who talks to walls?' But his playing falters, and you know you struck true.\";\n\t\tdecrease the affection of Kael by 1.\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 6:\n\tif the number understood is 1:\n\t\tsay \"He plays the melody slowly, stopping where his memory fails. You listen until the last note fades, and he does not look away.\";\n\t\tnow Kael is fulfilled;\n\totherwise if the number understood is 2:\n\t\tsay \"You hum what you heard, and Kael's eyes widen. He finds the missing phrase beneath your voice. 'There it is,' he breathes.\";\n\t\tnow Kael is fulfilled;\n\totherwise:\n\t\tsay \"He nods slowly. 'Of course. The tide will wait.' But the song stays unfinished.\"\n\nReport confessing when the noun is Kael:\n\tsay \"Kael sets down his instrument and takes your hand. 'I hoped you would say that, [address of Kael],' he says.\";\n\tshow the rival reaction for Kael.\n\nSection 13 - Lessons, skills and practice\n\n[ Skills are taught once affection reaches 6.\n  Mira teaches cartography, glyph reading and the ancient language.\n  Kael teaches music (clay ocarina, reed pipe, silver flute).\n  Mastering all three of Mira's skills reveals the stone door in the Ruins. ]\n\nLearning is an action applying to one topic.\nUnderstand \"learn [text]\" as learning.\nUnderstand \"study [text]\" as learning.\n\nCarry out learning:\n\tif the player's command includes \"cartography\" or the player's command includes \"map\" or the player's command includes \"maps\":\n\t\trun the cartography lesson;\n\totherwise if the player's command includes \"glyph\" or the player's command includes \"glyphs\" or the player's command includes \"signs\":\n\t\trun the glyph lesson;\n\totherwise if the player's command includes \"ancient\" or the player's command includes \"language\" or the player's command includes \"tongue\":\n\t\trun the ancient lesson;\n\totherwise if the player's command includes \"music\" or the player's command includes \"ocarina\" or the player's command includes \"pipe\" or the player's command includes \"flute\" or the player's command includes \"instrument\":\n\t\trun the music lesson;\n\totherwise:\n\t\tsay \"You could learn cartography, glyph reading, the ancient language or music, if the right person were willing to teach you.\"\n\nTo run the cartography lesson:\n\tif Mira is not in the location:\n\t\tsay \"Only Mira can teach you cartography, and she is not here.\";\n\totherwise if the attitude of Mira is not friendly:\n\t\tsay \"Mira will not teach you anything right now.\";\n\totherwise if the affection of Mira is less than 6:\n\t\tsay \"'Perhaps when we know each other better,' Mira says. She does not trust you with her craft yet.\";\n\totherwise if cartography-level is 0:\n\t\tnow cartography-level is 1;\n\t\tsay \"Mira unrolls a scrap of vellum and shows you how to read a coastline: scale, bearing, the way a shore lies against the sea. 'Now practice,' she says. 'Use DRAW MAP in places you have not charted. A good map shows what the eye misses.'\";\n\totherwise if cartography-level is 1:\n\t\tif rooms-charted is less than 4:\n\t\t\tsay \"'You need more practice before I show you more,' Mira says. 'Chart at least four places with DRAW MAP.' (Charted so far: [rooms-charted].)\";\n\t\totherwise:\n\t\t\tnow cartography-level is 2;\n\t\t\tsay \"Mira corrects your lines with a steady hand. 'Better,' she says. 'You are beginning to see the island as a whole.'\";\n\totherwise if cartography-level is 2:\n\t\tif rooms-charted is less than 8:\n\t\t\tsay \"'Not yet,' Mira says. 'Chart at least eight places before we continue.' (Charted so far: [rooms-charted].)\";\n\t\totherwise:\n\t\t\tnow cartography-level is 3;\n\t\t\tsay \"Mira smiles, truly smiles. 'There is nothing more I can teach you about maps. You see what I see.'\";\n\t\t\tsettle the ruins door;\n\totherwise:\n\t\tsay \"There is nothing left that Mira can teach you about maps.\"\n\nTo run the glyph lesson:\n\tif Mira is not in the location:\n\t\tsay \"Only Mira can teach you to read the old signs, and she is not here.\";\n\totherwise if the attitude of Mira is not friendly:\n\t\tsay \"Mira will not teach you anything right now.\";\n\totherwise if the affection of Mira is less than 6:\n\t\tsay \"'Perhaps when we know each other better,' Mira says. She does not trust you with her craft yet.\";\n\totherwise if glyph-level is 0:\n\t\tnow glyph-level is 1;\n\t\tsay \"Mira shows you how to read the carved signs: the spiral for beginnings, the wave for passage, the bar for warning. 'Use READ SIGNS where something has been carved,' she says. 'The old carvers loved to hide things in their marks.'\";\n\totherwise if glyph-level is 1:\n\t\tif glyphs-read is less than 2:\n\t\t\tsay \"'Read more carvings first,' Mira says. 'Two places at least.' (Read so far: [glyphs-read].)\";\n\t\totherwise:\n\t\t\tnow glyph-level is 2;\n\t\t\tsay \"Mira traces a faint pattern with one finger. 'Some marks only show themselves once you know how to look. Go back to the places you could not fully read.'\";\n\totherwise if glyph-level is 2:\n\t\tif glyphs-read is less than 4:\n\t\t\tsay \"'Read more carvings first,' Mira says. 'Four places at least.' (Read so far: [glyphs-read].)\";\n\t\totherwise:\n\t\t\tnow glyph-level is 3;\n\t\t\tsay \"Mira nods slowly. 'You read the old signs better than I do now. There is nothing left to teach.'\";\n\t\t\tsettle the ruins door;\n\totherwise:\n\t\tsay \"There is nothing left that Mira can teach you about the signs.\"\n\nTo run the ancient lesson:\n\tif Mira is not in the location:\n\t\tsay \"Only Mira can teach you the ancient language, and she is not here.\";\n\totherwise if the attitude of Mira is not friendly:\n\t\tsay \"Mira will not teach you anything right now.\";\n\totherwise if the affection of Mira is less than 6:\n\t\tsay \"'Perhaps when we know each other better,' Mira says. She does not trust you with her craft yet.\";\n\totherwise if manuscript-shown is false:\n\t\tsay \"'The old tongue is not something I can teach from memory,' Mira says. 'Show me something written in it first.'\";\n\totherwise if ancient-level is 0:\n\t\tnow ancient-level is 1;\n\t\tsay \"'This is the old tongue of the island's first keepers,' Mira says, holding the manuscript to the light. 'I knew it once. Let me teach you what I remember. Try reading the manuscript again, and anything else carved or written in it.'\";\n\totherwise if ancient-level is 1:\n\t\tif translations-done is less than 2:\n\t\t\tsay \"'Translate more of the old writing first,' Mira says. 'Two pieces at least.' (Translated so far: [translations-done].)\";\n\t\totherwise:\n\t\t\tnow ancient-level is 2;\n\t\t\tsay \"Mira hums as she corrects your pronunciation. 'Slowly. The old tongue is spoken from the chest, not from the mouth.'\";\n\totherwise if ancient-level is 2:\n\t\tif translations-done is less than 4:\n\t\t\tsay \"'Translate every piece of the old writing you can find,' Mira says. 'Four in all.' (Translated so far: [translations-done].)\";\n\t\totherwise:\n\t\t\tnow ancient-level is 3;\n\t\t\tsay \"'Perfect,' Mira breathes. 'You speak it as the keepers did.'\";\n\t\t\tsettle the ruins door;\n\totherwise:\n\t\tsay \"There is nothing left that Mira can teach you about the old tongue.\"\n\nTo run the music lesson:\n\tif Kael is not in the location:\n\t\tsay \"Only Kael can teach you to play, and he is not here.\";\n\totherwise if the attitude of Kael is not friendly:\n\t\tsay \"Kael will not teach you anything right now.\";\n\totherwise if the affection of Kael is less than 6:\n\t\tsay \"'Perhaps when we know each other better,' Kael says. 'I do not teach just anyone.'\";\n\totherwise if music-level is 0:\n\t\tif the player carries the clay ocarina:\n\t\t\tnow music-level is 1;\n\t\t\tsay \"Kael shows you where to rest your fingers on the clay ocarina. 'Breathe from the belly, not the chest,' he says, grinning when your first note cracks. 'For the small birds, like the songbird in the grove west of the shrine, play the bright, rising tune. That is tune 2.'\";\n\t\totherwise:\n\t\t\tsay \"'Bring me something to play on first,' Kael says. 'There should be a clay ocarina somewhere on this island. Try the old places.'\";\n\totherwise if music-level is 1:\n\t\tif the player carries the reed pipe:\n\t\t\tnow music-level is 2;\n\t\t\tsay \"He turns the reed pipe over, checking the bindings. 'This one speaks low and sad,' Kael says. 'The birds answer it with the soft, falling tune. That is tune 3.' It takes you an hour to stop it squeaking.\";\n\t\totherwise:\n\t\t\tsay \"'The next one is a reed pipe,' Kael says. 'Someone hid it well. Mira might know how to find hidden things, if she would teach you her craft.'\";\n\totherwise if music-level is 2:\n\t\tif the player carries the silver flute:\n\t\t\tnow music-level is 3;\n\t\t\tsay \"Kael hesitates before touching the silver flute, as if it were alive. 'The hardest of them all,' he says quietly. 'It wants the slow, rolling tune, tune 1, and a very steady breath.' By dusk you can hold a note without shaking.\";\n\t\totherwise:\n\t\t\tsay \"'The last one is a silver flute,' Kael says. 'It is hidden where only a reader of the old signs would look.'\";\n\totherwise:\n\t\tsay \"'You play better than I do now,' Kael says, grinning. 'There is nothing left to teach you.'\"\n\nTo settle the ruins door:\n\tif cartography-level is 3 and glyph-level is 3 and ancient-level is 3 and ruins-door-revealed is false:\n\t\tnow ruins-door-revealed is true;\n\t\tmove the stone door to the Ruins;\n\t\tsay \"[paragraph break]All at once, something Mira said slips into place. The broken walls east of the shrine have been hiding something, and now you know where to look.\"\n\nTo show the teaching hint for (P - a person):\n\tif P is Mira and the affection of Mira is at least 6:\n\t\tif cartography-level is less than 3 or glyph-level is less than 3:\n\t\t\tsay \" 'I could teach you my craft, if you like,' she adds. (Try LEARN CARTOGRAPHY or LEARN GLYPHS.)\";\n\t\tif manuscript-shown is true and ancient-level is less than 3:\n\t\t\tsay \" (She could also teach you the old tongue. Try LEARN ANCIENT LANGUAGE.)\";\n\totherwise if P is Kael and the affection of Kael is at least 6:\n\t\tif music-level is less than 3:\n\t\t\tsay \" 'If you want, I could teach you to play,' he adds. (Try LEARN MUSIC.)\";\n\t\tif Kael carries the glass bottle and the affection of Kael is at least 7:\n\t\t\tsay \" His hand rests on the glass bottle at his belt, as if he were deciding something.\"\n\nChecking skills is an action out of world.\nUnderstand \"skills\" as checking skills.\n\nCarry out checking skills:\n\tsay \"Cartography [cartography-level] of 3, glyph reading [glyph-level] of 3, ancient language [ancient-level] of 3, music [music-level] of 3.[line break]Charted [rooms-charted], read [glyphs-read], translated [translations-done].\"\n\nSection 14 - Practising the skills\n\nCharting is an action applying to nothing.\nUnderstand \"draw map\" or \"chart\" or \"chart area\" or \"map area\" as charting.\n\nCheck charting when cartography-level is 0:\n\tsay \"You have no idea how to chart a place properly. Perhaps someone could teach you.\" instead.\n\nCheck charting when the location is charted:\n\tsay \"You have already charted this place.\" instead.\n\nCarry out charting:\n\tnow the location is charted;\n\tincrease rooms-charted by 1;\n\tsay \"You sketch the shape of the place, noting the angle of the cliffs and the lie of the paths. (Places charted: [rooms-charted].)\";\n\tif the location is the Wreck and the reed pipe is off-stage:\n\t\tmove the reed pipe to the Wreck;\n\t\tsay \"[paragraph break]As you measure the line of the hull, the numbers do not add up. Beneath the keel, a hollow has been scooped out, and inside lies a reed pipe wrapped in oilcloth.\"\n\nDeciphering is an action applying to nothing.\nUnderstand \"read signs\" or \"read glyphs\" or \"read carvings\" or \"decipher\" or \"decipher signs\" as deciphering.\n\nCheck deciphering when glyph-level is 0:\n\tsay \"The carvings are only scratches to you. Perhaps someone could teach you to read them.\" instead.\n\nCheck deciphering when the location is bare:\n\tsay \"You see nothing carved here.\" instead.\n\nCheck deciphering when the location is deciphered:\n\tsay \"You have already read everything carved here.\" instead.\n\nCheck deciphering when the location is the Lighthouse and glyph-level is less than 2:\n\tsay \"The glyphs here are too faint. You can make out fragments, but nothing more. Perhaps with more skill.\" instead.\n\nCarry out deciphering:\n\tnow the location is deciphered;\n\tincrease glyphs-read by 1;\n\tif the location is the Cave:\n\t\tsay \"The spirals on the cave wall are simpler than they look: a wave, a spiral, a bar. Together they spell a single warning: do not forget. (Places read: [glyphs-read].)\";\n\totherwise if the location is the Shrine:\n\t\tsay \"Beneath the moss, the standing stones carry the same signs, arranged in a ring. They name this place a keeper's grave, and record his last wish: that someone remember his name. (Places read: [glyphs-read].)\";\n\totherwise if the location is the Wreck:\n\t\tsay \"Scratched into one of the ship's ribs are tally marks, hundreds of them, each stroke a day on the island. The last mark is unfinished. (Places read: [glyphs-read].)\";\n\totherwise if the location is the Lighthouse:\n\t\tsay \"Beneath the lamp mount, a line of glyphs marks one loose stone. Behind it, wrapped in cloth, lies a silver flute. (Places read: [glyphs-read].)\";\n\t\tif the silver flute is off-stage:\n\t\t\tmove the silver flute to the Lighthouse;\n\totherwise if the location is the Ruins:\n\t\tsay \"The carved lintel is eroded, but one line survives: the stone obeys only those who speak the old words. (Places read: [glyphs-read].)\"\n\nPlaying is an action applying to one thing.\nUnderstand \"play [something]\" as playing.\n\nCheck playing when the noun is not an instrument:\n\tsay \"You cannot play that.\" instead.\n\nCheck playing when the player does not carry the noun:\n\tsay \"You need to be holding it first.\" instead.\n\nCheck playing when the difficulty of the noun is greater than music-level:\n\tsay \"You blow into [the noun], but all you produce is a thin, tuneless squeal. You have not learned to play it properly yet.\" instead.\n\nCarry out playing:\n\tif the player is in the Grove:\n\t\tnow tune-menu-open is true;\n\t\tnow the tune instrument is the noun.\n\nReport playing:\n\tif the player is in the Grove:\n\t\tsay \"You raise [the noun] to your lips. On a branch above you, the songbird turns its head. Which tune?[paragraph break]1. A slow, rolling tune.[line break]2. A bright, rising tune.[line break]3. A soft, falling tune.\";\n\totherwise:\n\t\tsay \"You play a few notes on [the noun]. The wind carries them away over the island.\"\n\nCarry out picking when tune-menu-open is true:\n\tif the number understood is the correct tune of the tune instrument:\n\t\tsay \"The songbird lifts its head. A bright, liquid song spills from its throat and fills the grove, answering your tune note for note.\";\n\t\tif the tune instrument is the silver flute and dividers-delivered is false:\n\t\t\tnow dividers-delivered is true;\n\t\t\tmove the brass dividers to the Grove;\n\t\t\tsay \"[paragraph break]When the last note fades, the bird swoops down, drops something small and bright into the grass, and flits back to its branch.\";\n\totherwise:\n\t\tsay \"The songbird tilts its head and stays silent. Perhaps that was not the right tune.\"\n\nBefore going when tune-menu-open is true:\n\tnow tune-menu-open is false.\n\nSpeaking is an action applying to one topic.\nUnderstand \"say [text]\" as speaking.\nUnderstand \"speak [text]\" as speaking.\n\nCheck speaking when the player is not in the Ruins:\n\tsay \"Your voice echoes and fades.\" instead.\n\nCheck speaking when ruins-door-revealed is false:\n\tsay \"Your voice echoes and fades.\" instead.\n\nCheck speaking when vault-open is true:\n\tsay \"The stone door already stands open.\" instead.\n\nCheck speaking when the player's command does not include \"sael ruun varen\":\n\tsay \"Your words fade, unanswered.\" instead.\n\nCheck speaking when ancient-phrase-known is false:\n\tsay \"The words feel empty in your mouth, as if you were repeating a sound without understanding it.\" instead.\n\nCarry out speaking:\n\tnow vault-open is true.\n\nReport speaking:\n\tsay \"As the last syllable leaves your lips, the glyphs on the stone door flare a pale blue. With a long grinding sound the door slides aside, and cool air flows out of the dark beyond.\"\n\nSection 15 - Expansion: new places and things\n\nThe Shrine is carved. The Cave is carved. The Wreck is carved. The Lighthouse is carved. The Ruins are carved.\n\nThe Grove is west of the Shrine. \"Tall pines lean together over a carpet of needles. A small blue songbird watches you from a low branch.\"\nThe Ruins are east of the Shrine. \"Broken walls and fallen pillars lie scattered across the clearing.[if ruins-door-revealed is true] A great stone door stands in the one wall that remains whole[if vault-open is true], open to the dark[otherwise], sealed[end if].[otherwise] There is nothing here but rubble and the wind.[end if] A path leads back west to the shrine.\"\nThe Vault is east of the Ruins. \"A small dry chamber lined with shelves of dust. The cold air smells of ink and old stone. Whoever sealed this place meant it to be found only by the patient.\"\n\nBefore going east when the player is in the Ruins and vault-open is false:\n\tsay \"Only solid wall lies that way.\" instead.\n\nThe songbird is in the Grove. It is scenery.\nThe description of the songbird is \"A small blue bird with a bright chest and curious eyes. It watches your hands, as if waiting for a tune.\"\n\nThe stone door is a thing. It is scenery.\nThe description of the stone door is \"A great door of black stone covered in glyphs. [if vault-open is true]It stands open now, and cold air flows out of the dark beyond.[otherwise]There is no handle and no keyhole. It does not look like something that opens by force.[end if] The glyphs seem to watch you.\"\n\nInstead of opening the stone door when vault-open is false:\n\tsay \"The stone door will not budge, no matter how hard you push. There is no handle, and the glyphs seem to mock you.\"\n\nInstead of pushing the stone door when vault-open is false:\n\tsay \"You throw your weight against the stone door. It does not move at all.\"\n\nInstead of pulling the stone door when vault-open is false:\n\tsay \"There is nothing to grip. The stone door does not move.\"\n\nThe clay ocarina is an instrument in the Shrine. \"A clay ocarina rests on a flat stone.\"\nThe description of the clay ocarina is \"A palm-sized clay ocarina with four finger holes, glazed the color of the sea.\"\nThe difficulty of the clay ocarina is 1.\nThe correct tune of the clay ocarina is 2.\n\nThe reed pipe is an instrument.\nThe initial appearance of the reed pipe is \"A reed pipe lies wrapped in oilcloth beneath the keel.\"\nThe description of the reed pipe is \"A shepherd's reed pipe of seven hollow tubes, bound with waxed thread.\"\nThe difficulty of the reed pipe is 2.\nThe correct tune of the reed pipe is 3.\n\nThe silver flute is an instrument.\nThe initial appearance of the silver flute is \"A silver flute lies wrapped in cloth behind a loose stone.\"\nThe description of the silver flute is \"A slender silver flute, tarnished but sound. Delicate glyphs run along its length.\"\nThe difficulty of the silver flute is 3.\nThe correct tune of the silver flute is 1.\n\nThe brass dividers are a thing.\nThe initial appearance of the brass dividers is \"Something small and bright glints in the grass: a pair of brass dividers.\"\nThe description of the brass dividers is \"A cartographer's dividers, worn smooth where a hand once held them. A tiny letter M is scratched into one leg.\"\n\nThe worn songbook is in the Vault. \"A worn songbook lies on a stone shelf.\"\nThe description of the worn songbook is \"A small, hand-stitched songbook, water-stained at the edges. The first page bears a fisherman's mark, and the last song stops mid-line.\"\n\nThe glass bottle is a closed openable container. It is carried by Kael.\nThe description of the glass bottle is \"A small bottle of thick green glass, stoppered with wax.\"\nThe manuscript is in the glass bottle.\nThe description of the manuscript is \"A brittle sheet covered in dense, flowing script. It is clearly very old.\"\n\nCarry out taking the manuscript:\n\tnow manuscript-found is true.\n\nInstead of asking Kael for the glass bottle when Kael carries the glass bottle:\n\tif the attitude of Kael is not friendly:\n\t\tsay \"Kael will not even look at you.\";\n\totherwise if the affection of Kael is less than 7:\n\t\tsay \"Kael's hand closes over the bottle. 'That is private,' he says. 'Maybe when I know you better.'\";\n\totherwise:\n\t\tmove the glass bottle to the player;\n\t\tsay \"Kael hesitates, then unhooks the glass bottle from his belt. 'My father sealed this,' he says. 'I never learned to read what is inside, but I think you might.' He places it in your hands.\"\n\nInstead of showing the manuscript to Mira when the player carries the manuscript:\n\tif the attitude of Mira is not friendly:\n\t\tsay \"Mira will not even look at it.\";\n\totherwise if manuscript-shown is true:\n\t\tsay \"Mira has already studied the manuscript.\";\n\totherwise:\n\t\tnow manuscript-shown is true;\n\t\tsay \"Mira takes the manuscript with trembling fingers. 'I know this script,' she whispers. 'It is the old tongue of the island's first keepers. I can teach it to you, [address of Mira]. Ask me when you are ready: LEARN ANCIENT LANGUAGE.'\"\n\nReport examining the manuscript when ancient-level is 0:\n\tsay \"You cannot read a word of it. Perhaps Mira would recognize the script.\"\n\nReport examining the manuscript when ancient-level is at least 1:\n\tif manuscript-translated is false:\n\t\tnow manuscript-translated is true;\n\t\tincrease translations-done by 1;\n\tnow ancient-phrase-known is true;\n\tsay \"The old script resolves into words. It is a ritual instruction: 'Before the stone door in the ruins, speak these words: sael ruun varen.' You commit the phrase to memory.\"\n\nReport examining the stone tablet when ancient-level is at least 1 and tablet-translated is false:\n\tnow tablet-translated is true;\n\tincrease translations-done by 1;\n\tsay \"With the old tongue in your head, you read the faint lower lines at last: 'The sea road is guarded by speech, not by stone.'\"\n\nReport examining the logbook when ancient-level is at least 1 and logbook-translated is false:\n\tnow logbook-translated is true;\n\tincrease translations-done by 1;\n\tsay \"Between the entries you notice notes in the margin, written in the old tongue: a keeper copying the same carvings you saw in the cave, trying to remember something he had already forgotten.\"\n\nTo translate the cave wall:\n\tif ancient-level is at least 1 and wall-translated is false:\n\t\tnow wall-translated is true;\n\t\tincrease translations-done by 1;\n\t\tsay \"[paragraph break]Now that you know the old tongue, the lowest carvings are readable: 'We who stay become the island's memory. We who leave carry only names.'\"\n\nInstead of giving the brass dividers to Mira when the player carries the brass dividers and the attitude of Mira is friendly:\n\tmove the brass dividers to Mira;\n\tnow dividers-returned is true;\n\traise affection of Mira by 3;\n\tsay \"Mira takes the dividers as if they might break. 'I carried these across half the world,' she whispers. 'A little bird brought them to you?' She laughs, and her eyes shine. 'Thank you.'\";\n\tupdate familiarity of Mira.\n\nInstead of giving the worn songbook to Kael when the player carries the worn songbook and the attitude of Kael is friendly:\n\tmove the worn songbook to Kael;\n\tnow songbook-returned is true;\n\traise affection of Kael by 3;\n\tsay \"Kael opens the songbook with trembling hands. His eyes move down the page and stop. 'He wrote the ending after all,' he says, and his voice breaks. 'Thank you.'\";\n\tupdate familiarity of Kael.\n\nPart C - Debug and tests (remove before release)\n\nChecking mood is an action out of world.\nUnderstand \"mood\" as checking mood.\n\nCarry out checking mood:\n\tsay \"Mira: affection [affection of Mira], [attitude of Mira], progress [progress of Mira], romanced: [if Mira is romanced]yes[otherwise]no[end if].[line break]\";\n\tsay \"Kael: affection [affection of Kael], [attitude of Kael], progress [progress of Kael], romanced: [if Kael is romanced]yes[otherwise]no[end if].[line break]\";\n\tsay \"Tablet [if tablet-read is true]yes[otherwise]no[end if], logbook [if logbook-read is true]yes[otherwise]no[end if], cove [if cove-found is true]yes[otherwise]no[end if], compass [if compass-found is true]yes[otherwise]no[end if], page [if page-found is true]yes[otherwise]no[end if], collapse [if triangle-collapse is true]yes[otherwise]no[end if].\"\n\nTest mira-route with \"north / north / examine tablet / south / talk to mira / 2 / 1 / 1 / south / west / open chest / take key / east / east / unlock iron door with key / open iron door / north / take page / south / west / talk to kael / 2 / 1 / 2 / north / talk to mira / 1 / 2 / confess to mira / talk to mira / 1 / mood / south / east / down / sail away / yes\".\nTest kael-route with \"south / south / take compass / north / north / talk to kael / 2 / 1 / 1 / 1 / north / talk to mira / 2 / 1 / south / talk to kael / 2 / confess to kael / talk to kael / 1 / mood / east / down / sail away / yes\".\nTest triangle with \"take amulet / south / take shard / south / take compass / north / north / north / north / examine tablet / south / give amulet to mira / talk to mira / 2 / 1 / 1 / south / give shard to kael / talk to kael / 2 / 1 / 1 / 1 / 2 / west / open chest / take key / east / east / unlock iron door with key / open iron door / north / take page / south / west / north / talk to mira / 1 / 2 / mood / confess to mira / south / east / down / sail away / yes\".\nTest alone with \"talk to kael / 3 / 3 / 1 / east / down / sail away / yes\".\nTest lore-alone with \"north / north / examine tablet / south / examine wall / south / east / down / sail away / yes\".\nTest logbook-route with \"west / open chest / take key / east / east / unlock iron door with key / open iron door / north / examine logbook / south / down / sail away / yes\".\nTest hidden-cove with \"east / down / sail away / mood\".\nTest no-return with \"north / north / examine tablet / south / examine wall / south / east / down / sail away / no / mood / up / west\".\nTest gated with \"north / talk to mira / 2 / 1 / talk to mira / mood\".\nTest too-soon with \"north / talk to mira / 2 / confess to mira / mood\".\nTest bad-choices with \"north / talk to mira / 3 / 3 / mood\".\nTest nickname with \"north / talk to mira / 2 / 1 / mood\".\nTest ruins-route with \"south / take shard / north / give shard to kael / talk to kael / 2 / 1 / 1 / ask kael for bottle / open bottle / take manuscript / take amulet / north / give amulet to mira / talk to mira / 2 / 1 / show manuscript to mira / learn cartography / learn glyphs / learn ancient language / examine manuscript / examine wall / read signs / draw map / north / take ocarina / examine tablet / read signs / draw map / south / learn glyphs / learn ancient language / south / draw map / west / draw map / take pipe / read signs / open chest / take key / east / east / draw map / unlock iron door with key / open iron door / north / draw map / read signs / take flute / examine logbook / south / down / draw map / up / west / south / draw map / north / learn music / learn music / learn music / north / learn cartography / learn cartography / learn glyphs / learn ancient language / skills / north / west / play ocarina / 2 / play pipe / 3 / play flute / 1 / take dividers / east / east / examine door / say sael ruun varen / east / take songbook / west / west / south / give dividers to mira / south / give songbook to kael / mood / east / down / sail away / yes\".\nTest lesson-locked with \"north / talk to mira / 2 / 1 / learn cartography / skills\".\nTest hidden-things with \"learn cartography / draw map / play ocarina / say sael ruun varen\".","attribution":"Past chat","category":"memory","retrieval_origin":"pca","type":"grouped_webpages"}}],"model_slug":"gpt-6","parent_id":"86c0e46b-b27e-4309-94a9-32dfe3ceca38"}
```

## user — 2026-12-14T23:39:30Z

- Message ID: `bbb21805-9b98-46af-97c9-d023cd461d41`
- Node ID: `bbb21805-9b98-46af-97c9-d023cd461d41`
- Parent: `08aebe6c-614a-4833-b53d-5226ed39439e`
- Children: `2f105303-076a-4ff9-bb3c-9032600bdcaa`

### Original author object

```json
{"role":"user","name":null}
```

### Content part 1

```text
Zróbmy to. Nie zmieniajmy za bardzo linii dialogowych o ojcu u obu npc. To ma być duży zwrot fabularny, że rybak o którym opowiada Kael i latarnik o którym opowiada Mira to jest ta sama osoba. Nie możemy się domyśleć tego przypadkowo.
```

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"model_slug":"auto","image_results":[]}
```

## assistant — 2026-12-14T23:39:35Z

- Message ID: `2f105303-076a-4ff9-bb3c-9032600bdcaa`
- Node ID: `2f105303-076a-4ff9-bb3c-9032600bdcaa`
- Parent: `bbb21805-9b98-46af-97c9-d023cd461d41`
- Children: `83974ed9-3ced-4624-8ca0-adff343ba3b4`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"thoughts","thoughts":[{"summary":"Ustalając scenę","content":"Zachowuję dialogi o ojcu, ale usuwam z przedmiotów wspomnienia, które zbyt wcześnie łączą Kaela i Mirę. Przedmioty wywołują tylko niejednoznaczne, osobne obrazy; prawdę potwierdzają dopiero grób i fotografie.","chunks":[],"finished":true}],"source_analysis_msg_id":"b49714d1-c8b7-44b8-9f69-7fb44c31496d"}
```

### Other original content fields

```json
{"content_type":"thoughts","thoughts":[{"summary":"Ustalając scenę","content":"Zachowuję dialogi o ojcu, ale usuwam z przedmiotów wspomnienia, które zbyt wcześnie łączą Kaela i Mirę. Przedmioty wywołują tylko niejednoznaczne, osobne obrazy; prawdę potwierdzają dopiero grób i fotografie.","chunks":[],"finished":true}],"source_analysis_msg_id":"b49714d1-c8b7-44b8-9f69-7fb44c31496d"}
```

### Original message metadata

```json
{"tool_icons":[],"content_references":[],"resolved_model_slug":"gpt-6-mini","model_slug":"gpt-6-mini","parent_id":"b49714d1-c8b7-44b8-9f69-7fb44c31496d"}
```

## assistant — 2026-12-14T23:39:36Z

- Message ID: `83974ed9-3ced-4624-8ca0-adff343ba3b4`
- Node ID: `83974ed9-3ced-4624-8ca0-adff343ba3b4`
- Parent: `2f105303-076a-4ff9-bb3c-9032600bdcaa`
- Children: `d386ef56-0637-49c9-9990-f26b9e28b75e`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"reasoning_recap","content":"Worked for 5s"}
```

### Other original content fields

```json
{"content_type":"reasoning_recap","content":"Worked for 5s"}
```

### Original message metadata

```json
{"resolved_model_slug":"gpt-6-mini","model_slug":"gpt-6-mini","parent_id":"2f105303-076a-4ff9-bb3c-9032600bdcaa"}
```

## assistant — 2026-12-14T23:39:36Z

- Message ID: `d386ef56-0637-49c9-9990-f26b9e28b75e`
- Node ID: `d386ef56-0637-49c9-9990-f26b9e28b75e`
- Parent: `83974ed9-3ced-4624-8ca0-adff343ba3b4`
- Children: `bbb211cb-7134-4f3c-80d0-7483ea31171e`

### Original author object

```json
{"role":"assistant","name":null}
```

### Content part 1

```text
W takim razie zmieniamy podejście do wspomnień. **Odkrycie, że rybak z opowieści Kaela i latarnik z opowieści Miry to ta sama osoba, ma być prawdziwym zwrotem akcji, a nie zagadką, której rozwiązanie gracz odgadnie po kilku prezentach.**

To oznacza, że musimy uważać nawet na pozornie niewinne szczegóły w nowych scenach.

## 1. Najważniejsza zasada: nie zdradzamy tożsamości ojca

Zachowujemy dotychczasowe dialogi o ojcu:

- Kael opowiada o rybaku.
- Mira opowiada o latarniku.
- Każde z nich ma własną historię i własne wspomnienia.
- Żadne z nich nie podejrzewa, że chodzi o tę samą osobę.

Nie zmieniamy tych opowieści ani nie dodajemy do nich wskazówek, które pozwoliłyby połączyć obie postacie.

Dopiero grób z imieniem oraz kompletna fotografia stanowią dowód.

## 2. Cztery prezenty – cztery wspomnienia

Zmieniłbym też moje wcześniejsze propozycje scen. Wspomnienia nie powinny bezpośrednio odnosić się do ojca.

| Przedmiot | NPC | Odzyskane wspomnienie |
|---|---|---|
| Silver Amulet | Mira | Kobieta zawieszająca jej amulet na szyi |
| Brass Dividers | Mira | Dziecięca nauka rysowania map |
| Green Sea Glass | Kael | Zbieranie kolorowych kawałków szkła |
| Worn Songbook | Kael | Melodia, którą pamięta z dzieciństwa |

Każda scena powinna być osobista i emocjonalna, ale nie może ujawniać, kim są osoby ze wspomnień.

Przykładowo:

**Mira – Brass Dividers**

Mira rozpoznaje przedmiot. Przypomina sobie, jak używała go jako dziecko do rysowania map. Pamięta uczucie cierpliwego tłumaczenia czegoś, ale nie twarz nauczyciela.

**Kael – Worn Songbook**

Kael rozpoznaje melodię. Przypomina sobie, że często ją słyszał w dzieciństwie. Nie pamięta, kto ją grał ani gdzie dokładnie się znajdował.

Nie używamy w tych scenach określeń takich jak „father”, „fisherman”, „lighthouse keeper” ani charakterystycznych zdań, które mogłyby naprowadzić gracza na rozwiązanie.

## 3. Nowy układ przedmiotów

<box border radius="lg" padding={3} gap={3}>
  <row align=center gap={3}>
    <AsyncImage query="antique silver pendant amulet" aspectRatio="1:1" maxWidth="64px"/>
    <box flex="1" gap={1}>
      **Silver Amulet**

      <text color="secondary" size="sm">Mira · Shrine</text>
    </box>
  </row>
  <divider color="subtle"/>
  <row align=center gap={3}>
    <AsyncImage query="green translucent sea glass piece" aspectRatio="1:1" maxWidth="64px"/>
    <box flex="1" gap={1}>
      **Green Sea Glass**

      <text color="secondary" size="sm">Kael · Tidepools</text>
    </box>
  </row>
  <divider color="subtle"/>
  <row align=center gap={3}>
    <AsyncImage query="antique brass drawing dividers compass" aspectRatio="1:1" maxWidth="64px"/>
    <box flex="1" gap={1}>
      **Brass Dividers**

      <text color="secondary" size="sm">Mira · Lighthouse</text>
    </box>
  </row>
  <divider color="subtle"/>
  <row align=center gap={3}>
    <AsyncImage query="old leather bound worn songbook sheet music" aspectRatio="1:1" maxWidth="64px"/>
    <box flex="1" gap={1}>
      **Worn Songbook**

      <text color="secondary" size="sm">Kael · Ruins</text>
    </box>
  </row>
</box>

## 4. Jak zachować tajemnicę do samego końca?

Proponuję trzy poziomy informacji:

1. **Prezenty:** osobiste wspomnienia, bez wskazywania wspólnej tożsamości kogokolwiek.
2. **Ostatnia lokacja:** odkrycie grobu i znalezienie fragmentów fotografii. Nadal nie podajemy graczowi odpowiedzi wprost.
3. **Połączenie fotografii:** pełne zdjęcie przedstawia rodzinę. Gracz rozpoznaje, że rybak i latarnik to ten sam człowiek. Dopiero wtedy Mira i Kael mogą odzyskać prawdę o swoim pochodzeniu.

Nie dodawałbym też żadnej specjalnej reakcji NPC na to, że gracz ma oba wspomnienia. Nie mogą przypadkowo wypowiedzieć kwestii, która zdradzi rozwiązanie.

## 5. Co zachowujemy w kodzie?

- Dotychczasowe dialogi o rybaku i latarniku.
- Dotychczasowe wartości zażyłości i nagrody za prezenty.
- Dotychczasowe warunki romansów i przyjaźni.
- Nowe flagi dla czterech wspomnień.
- Nowe lokalizacje przedmiotów.
- Osobny mechanizm drugiego przejścia i ostatecznego zakończenia.

**Kolejność prac:** najpierw przeniesiemy cztery przedmioty i dodamy wspomnienia. Następnie zajmiemy się mechaniką drugiego przejścia. Na końcu dodamy grób, fotografie i wspólne zakończenie.

W ten sposób nie naruszymy istniejących ścieżek fabularnych, a duży zwrot akcji pozostanie niespodzianką.
```

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"content_references":[{"type":"hidden"}],"view_state":{},"resolved_model_slug":"gpt-6-mini","model_slug":"gpt-6-mini","parent_id":"83974ed9-3ced-4624-8ca0-adff343ba3b4"}
```

## user — 2026-12-14T23:41:06Z

- Message ID: `bbb211cb-7134-4f3c-80d0-7483ea31171e`
- Node ID: `bbb211cb-7134-4f3c-80d0-7483ea31171e`
- Parent: `d386ef56-0637-49c9-9990-f26b9e28b75e`
- Children: `be946442-23e1-4eb8-89f8-3b8be06136f5`

### Original author object

```json
{"role":"user","name":null}
```

### Content part 1

```text
Zróbmy tak
```

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"model_slug":"auto","image_results":[]}
```

## assistant — 2026-12-14T23:41:17Z

- Message ID: `be946442-23e1-4eb8-89f8-3b8be06136f5`
- Node ID: `be946442-23e1-4eb8-89f8-3b8be06136f5`
- Parent: `bbb211cb-7134-4f3c-80d0-7483ea31171e`
- Children: `9db2b8d6-7380-4077-ad8c-def9eb50cb35`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"thoughts","thoughts":[{"summary":"Reviewed Lost Island sources, object definitions, item changes, and character twist","content":"","chunks":[],"finished":true}],"source_analysis_msg_id":"12d784dc-4e9f-49cb-93e1-833093ae2d66"}
```

### Other original content fields

```json
{"content_type":"thoughts","thoughts":[{"summary":"Reviewed Lost Island sources, object definitions, item changes, and character twist","content":"","chunks":[],"finished":true}],"source_analysis_msg_id":"12d784dc-4e9f-49cb-93e1-833093ae2d66"}
```

### Original message metadata

```json
{"tool_icons":["/images/ecosystem/apps/personal_context/icon.png"],"resolved_model_slug":"gpt-6-mini","model_slug":"gpt-6-mini","parent_id":"f5fe91a7-9f98-48ba-a3c0-761f274c4551"}
```

## assistant — 2026-12-14T23:41:17Z

- Message ID: `9db2b8d6-7380-4077-ad8c-def9eb50cb35`
- Node ID: `9db2b8d6-7380-4077-ad8c-def9eb50cb35`
- Parent: `be946442-23e1-4eb8-89f8-3b8be06136f5`
- Children: `aa91a587-150b-49e0-aabd-6dfd5180c4c0`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"reasoning_recap","content":"Worked for 10s"}
```

### Other original content fields

```json
{"content_type":"reasoning_recap","content":"Worked for 10s"}
```

### Original message metadata

```json
{"resolved_model_slug":"gpt-6-mini","model_slug":"gpt-6-mini","parent_id":"be946442-23e1-4eb8-89f8-3b8be06136f5"}
```

## assistant — 2026-12-14T23:41:17Z

- Message ID: `aa91a587-150b-49e0-aabd-6dfd5180c4c0`
- Node ID: `aa91a587-150b-49e0-aabd-6dfd5180c4c0`
- Parent: `9db2b8d6-7380-4077-ad8c-def9eb50cb35`
- Children: `bbb2170a-dabc-484f-a354-852d2a926bc1`

### Original author object

```json
{"role":"assistant","name":null}
```

### Content part 1

```text
Zaczynamy. Przyjmujemy ten układ jako docelowy i będziemy modyfikować istniejący kod, zachowując dotychczasowe mechaniki i dialogi.

### Ustalone zmiany

| Przedmiot | Lokalizacja | Nowa funkcja |
|---|---|---|
| Silver Amulet | Shrine | Wspomnienie Miry |
| Green Sea Glass | Tidepools | Wspomnienie Kaela |
| Brass Dividers | Lighthouse | Wspomnienie Miry |
| Worn Songbook | Ruins | Wspomnienie Kaela |

Każdy przedmiot:
- Zachowuje dotychczasową nagrodę do zażyłości.
- Po podarowaniu odblokowuje osobne wspomnienie.
- Nie ujawnia tożsamości ojca.
- Nie może zostać wykorzystany ponownie do odblokowania tej samej sceny.

**Nie zmieniamy dialogów o rybaku i latarniku.** Tożsamość obu postaci pozostaje tajemnicą aż do odkrycia grobu i połączenia wszystkich fragmentów fotografii.

### Pierwszy etap: modyfikacja przedmiotów i wspomnień

Potrzebuję teraz ponownie pełnego źródła Inform 7. Mam zachowane informacje o jego strukturze i mechanikach, ale nie mam dostępnej treści kodu, żeby bezpiecznie wykonać precyzyjne zmiany.

Wklej proszę kod `The Lost Island` (może być w kilku częściach). Zacznę od przeniesienia czterech przedmiotów i dodania czterech scen wspomnień. Nie będę przy okazji przebudowywać pozostałych systemów.

<MementoCite />
```

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"content_references":[],"view_state":{},"resolved_model_slug":"gpt-6-mini","conversation_context_citation_metadata":[{"citation_uuid":"34f8edc7-c647-4d7e-af1c-9e653e44f6f0","feedback":null,"deleted":false,"retrieval_origin":"pca","citation":{"matched_text":"","start_idx":0,"end_idx":0,"alt":"","refs":[],"prompt_text":null,"title":"Audyt kodu Inform 7","url":"https://chatgpt.com/c/6b2079be-a2d8-83eb-90bd-f54903f92aab","pub_date":1797290468.327931,"snippet":"\"The Lost Island\" by Your Name\n\n[ =====================================================\n  PART A - GENERIC RULES (work for ANY person)\n  PART B - CONTENT (world and per-character texts)\n  PART C - DEBUG AND TESTS\n\n  HOW RELATIONSHIPS WORK\n  - Each character has six dialogue tiers. A tier opens only when its\n    condition is met (see \"tier is open for\" in Part A).\n  - Affection goes from 0 to 10. When one character passes 6 and then 8,\n    the other character loses 1 point each time (rivalry).\n  - Confession needs affection 8. The rival then becomes indifferent\n    (affection below 6) or hostile (affection 6 or more).\n  - If BOTH characters reach 10 before any confession, the love triangle\n    collapses: both turn hostile, no romance and no final tier are possible,\n    and the only ending left is the lonely one.\n  ===================================================== ]\n\nPart A - Generic rules\n\nSection 1 - Relationship data\n\nAttitude is a kind of value. The attitudes are friendly, indifferent and hostile.\n\nA person has an attitude.\nA person can be romanced or unromanced. A person is usually unromanced.\nA person can be familiar or unfamiliar. A person is usually unfamiliar.\nA person can be warned or unwarned. A person is usually unwarned.\nA person can be fulfilled or unfulfilled. A person is usually unfulfilled.\nA person has a number called affection.\nA person has a number called talk stage.\nA person has a number called progress.\nA person has a number called last stage.\nA person has a number called drain level.\nA person has a thing called favorite gift.\nA person has some text called nickname.\nA person has some text called affectionate nickname.\n\nThe talk partner is a person that varies. The talk partner is Mira.\n\nTablet-read is a truth state that varies. Tablet-read is false.\nLogbook-read is a truth state that varies. Logbook-read is false.\nCove-found is a truth state that varies. Cove-found is false.\nCompass-found is a truth state that varies. Compass-found is false.\nPage-found is a truth state that varies. Page-found is false.\nTriangle-collapse is a truth state that varies. Triangle-collapse is false.\nFinal-warning-given is a truth state that varies. Final-warning-given is false.\n\nCartography-level is a number that varies. Cartography-level is 0.\nGlyph-level is a number that varies. Glyph-level is 0.\nAncient-level is a number that varies. Ancient-level is 0.\nMusic-level is a number that varies. Music-level is 0.\nRooms-charted is a number that varies. Rooms-charted is 0.\nGlyphs-read is a number that varies. Glyphs-read is 0.\nTranslations-done is a number that varies. Translations-done is 0.\n\nManuscript-found is a truth state that varies. Manuscript-found is false.\nManuscript-shown is a truth state that varies. Manuscript-shown is false.\nAncient-phrase-known is a truth state that varies. Ancient-phrase-known is false.\nRuins-door-revealed is a truth state that varies. Ruins-door-revealed is false.\nVault-open is a truth state that varies. Vault-open is false.\nTune-menu-open is a truth state that varies. Tune-menu-open is false.\nDividers-delivered is a truth state that varies. Dividers-delivered is false.\nDividers-returned is a truth state that varies. Dividers-returned is false.\nSongbook-returned is a truth state that varies. Songbook-returned is false.\nTablet-translated is a truth state that varies. Tablet-translated is false.\nWall-translated is a truth state that varies. Wall-translated is false.\nLogbook-translated is a truth state that varies. Logbook-translated is false.\nManuscript-translated is a truth state that varies. Manuscript-translated is false.\n\nAn instrument is a kind of thing.\nA thing has a number called difficulty.\nA thing has a number called correct tune.\nThe tune instrument is a thing that varies.\n\nA room can be charted or uncharted. A room is usually uncharted.\nA room can be carved or bare. A room is usually bare.\nA room can be deciphered or undeciphered. A room is usually undeciphered.\n\nTo decide which person is the rival of (P - a person):\n\tif P is Mira:\n\t\tdecide on Kael;\n\totherwise:\n\t\tdecide on Mira.\n\nTo reveal the hidden path:\n\tnow cove-found is true.\n\nSection 2 - Affection, rivalry and the love triangle\n\nTo raise affection of (P - a person) by (N - a number):\n\tlet R be the rival of P;\n\tincrease the affection of P by N;\n\tif the affection of P is greater than 10:\n\t\tnow the affection of P is 10;\n\tif P is unromanced:\n\t\tif the affection of P is at least 6 and the drain level of P is less than 1:\n\t\t\tnow the drain level of P is 1;\n\t\t\tdrain R because of P;\n\t\tif the affection of P is at least 8 and the drain level of P is less than 2:\n\t\t\tnow the drain level of P is 2;\n\t\t\tdrain R because of P;\n\tsettle the love triangle.\n\nTo drain (R - a person) because of (P - a person):\n\tif R is unromanced and the affection of R is greater than 0:\n\t\tdecrease the affection of R by 1;\n\t\tif R is unwarned:\n\t\t\tnow R is warned;\n\t\t\tsay \"[paragraph break][R] glances your way and says nothing. Something between you has cooled a little.\"\n\nTo settle the love triangle:\n\tif triangle-collapse is false and Mira is unromanced and Kael is unromanced:\n\t\tif the affection of Mira is at least 10 and the affection of Kael is at least 10:\n\t\t\tnow triangle-collapse is true;\n\t\t\tnow the attitude of Mira is hostile;\n\t\t\tnow the attitude of Kael is hostile;\n\t\t\tsay \"[paragraph break]Word travels fast on a small island. Mira and Kael have both come to understand how much the other means to you, and neither can forgive being only half of a choice. When you look for them again, both have turned away.\";\n\t\totherwise:\n\t\t\tlet H be the affection of Mira;\n\t\t\tif the affection of Kael is greater than H:\n\t\t\t\tnow H is the affection of Kael;\n\t\t\tif H is at least 8 and final-warning-given is false and Mira is familiar and Kael is familiar:\n\t\t\t\tnow final-warning-given is true;\n\t\t\t\tsay \"[paragraph break]The air between Mira and Kael has changed. You cannot give your heart to both of them, and the longer you wait, the less either will believe you. If you mean to choose, now is the time.\"\n\nTo update familiarity of (P - a person):\n\tif P is unfamiliar and the affection of P is at least 4 and the attitude of P is friendly:\n\t\tnow P is familiar;\n\t\tsay \"[paragraph break][italic type]From now on, [P] calls you [affectionate nickname of P].[roman type]\".\n\nTo say address of (P - a person):\n\tif P is familiar:\n\t\tsay \"[affectionate nickname of P]\";\n\totherwise:\n\t\tsay \"[nickname of P]\".\n\nSection 3 - Dialogue tiers and their unlock conditions\n\nTo decide whether tier (N - a number) is open for (P - a person):\n\tif the attitude of P is not friendly:\n\t\tdecide no;\n\tif N is greater than the last stage of P:\n\t\tdecide no;\n\tif P is Mira:\n\t\tif N is 3 and tablet-read is false:\n\t\t\tdecide no;\n\t\tif N is 4 and page-found is false:\n\t\t\tdecide no;\n\t\tif N is 5 and Kael is unfamiliar:\n\t\t\tdecide no;\n\t\tif N is 6 and Mira is unromanced:\n\t\t\tdecide no;\n\totherwise:\n\t\tif N is 4 and compass-found is false:\n\t\t\tdecide no;\n\t\tif N is 5 and Mira is unfamiliar:\n\t\t\tdecide no;\n\t\tif N is 6 and Kael is unromanced:\n\t\t\tdecide no;\n\tdecide yes.\n\nSection 4 - Talking (numbered choices, chained menus)\n\nChatting is an action applying to one thing.\nUnderstand \"talk to [someone]\" as chatting.\nUnderstand \"chat with [someone]\" as chatting.\nUnderstand \"speak to [someone]\" as chatting.\n\nPicking is an action applying to one number.\nUnderstand \"[number]\" as picking.\n\nCheck chatting when the noun is yourself:\n\tsay \"You mutter something to yourself. It does not help.\" instead.\n\nCheck chatting when the talk stage of the talk partner is not 0:\n\tsay \"[The talk partner] is waiting for your answer. Type the number of your choice.\" instead.\n\n[ A talk starts at the next unfinished tier if it is open. ]\nCarry out chatting:\n\tnow the talk partner is the noun;\n\tlet T be the progress of the noun plus 1;\n\tif tier T is open for the noun:\n\t\tnow the talk stage of the noun is T;\n\totherwise:\n\t\tnow the talk stage of the noun is 0.\n\nReport chatting:\n\tif the talk stage of the noun is not 0:\n\t\tshow the menu for the noun;\n\totherwise:\n\t\tshow the idle line for the noun.\n\nBefore going when the talk stage of the talk partner is not 0:\n\tsay \"You can't just walk away mid-conversation. Type the number of your choice.\" instead.\n\nCheck picking when the talk stage of the talk partner is 0 and tune-menu-open is false:\n\tsay \"There is nothing to choose right now.\" instead.\n\nCheck picking when the number understood is less than 1 or the number understood is greater than 3:\n\tsay \"Choose 1, 2 or 3.\" instead.\n\n[ Runs after the reaction text from part B. It records the finished tier and moves on\n  to the next one if its condition is met, otherwise it ends the conversation. ]\nTo finish the dialogue step:\n\tnow the progress of the talk partner is the talk stage of the talk partner;\n\tupdate familiarity of the talk partner;\n\tlet T be the progress of the talk partner plus 1;\n\tif tier T is open for the talk partner:\n\t\tnow the talk stage of the talk partner is T;\n\t\tsay \"[paragraph break]\";\n\t\tshow the menu for the talk partner;\n\totherwise:\n\t\tnow the talk stage of the talk partner is 0;\n\t\tsay \"[paragraph break]\";\n\t\tshow the farewell for the talk partner.\n\nLast carry out picking rule:\n\tif tune-menu-open is true:\n\t\tnow tune-menu-open is false;\n\totherwise:\n\t\tfinish the dialogue step.\n\nSection 5 - Gifts\n\nInstead of giving something to someone when the attitude of the second noun is not friendly:\n\tsay \"[The second noun] does not seem interested in anything you have to offer.\" instead.\n\nInstead of giving something to someone when the player carries the noun and the attitude of the second noun is friendly and the favorite gift of the second noun is the noun:\n\tmove the noun to the second noun;\n\traise affection of the second noun by 2;\n\tshow the gift reaction for the second noun;\n\tupdate familiarity of the second noun.\n\nSection 6 - Confession (the point of no return)\n\nConfessing is an action applying to one thing.\nUnderstand \"confess to [someone]\" as confessing.\nUnderstand \"confess my love to [someone]\" as confessing.\n\nCheck confessing when the noun is yourself:\n\tsay \"That would be a very short conversation.\" instead.\n\nCheck confessing when the noun is romanced:\n\tsay \"You have already told [the noun] how you feel.\" instead.\n\nCheck confessing when the attitude of the noun is not friendly:\n\tsay \"[The noun] will not even look at you.\" instead.\n\nCheck confessing when the affection of the noun is less than 8:\n\tsay \"It is too soon. [The noun] would not understand.\" instead.\n\n[ The rival reacts: hostile if they were already close, indifferent otherwise. ]\nCarry out confessing:\n\tnow the noun is romanced;\n\tlet R be the rival of the noun;\n\tif the affection of R is at least 6:\n\t\tnow the attitude of R is hostile;\n\totherwise:\n\t\tnow the attitude of R is indifferent.\n\nSection 7 - Leaving the island (the player chooses when)\n\nDeparting is an action applying to nothing.\nUnderstand \"sail away\" or \"sail\" or \"row away\" or \"depart\" or \"leave the island\" as departing.\n\nCheck departing when the player is not in the Cove:\n\tsay \"You would need a boat for that. Perhaps there is one somewhere along the coast.\" instead.\n\nCheck departing when the talk stage of the talk partner is not 0:\n\tsay \"Finish the conversation first. Type the number of your choice.\" instead.\n\nCarry out departing:\n\tsay \"This is it. Once you sail, you will not come back. Leave the island for good? \";\n\tif the player consents:\n\t\tconclude the story;\n\totherwise:\n\t\tsay \"You step back from the boat. There is still time.\"\n\nTo conclude the story:\n\tif triangle-collapse is true:\n\t\tend the story saying \"At the cove, you wait for someone to come, and no one does. Mira and Kael have each learned what the other meant to you, and neither forgives it. You row away alone, and the island's silence follows you across the water.\";\n\totherwise if Mira is romanced:\n\t\tif Mira is fulfilled:\n\t\t\tend the story finally saying \"Mirabel stands beside you in the boat, the sailcloth map folded against her heart.[if dividers-returned is true] Her old brass dividers hang at her belt.[end if] Behind you, the island's forgetting loosens its grip, and for the first time in years she remembers every name she ever knew.\";\n\t\totherwise:\n\t\t\tend the story finally saying \"You and Mira sail away together. Behind you, the curse fades, though some of what she lost will never come back.\";\n\totherwise if Kael is romanced:\n\t\tif Kael is fulfilled:\n\t\t\tend the story finally saying \"Kael plays the finished song as the cove slips away behind you.[if songbook-returned is true] The songbook lies open on his knee, its last page finally complete.[end if] By the time the shore is a thin line, he has stopped trying to remember the missing verse, because you have given it a new ending.\";\n\t\totherwise:\n\t\t\tend the story finally saying \"You and Kael sail away at dawn, his music carrying across the water.\";\n\totherwise:\n\t\tif tablet-read is true or logbook-read is true:\n\t\t\tend the story saying \"You leave the island alone, carrying its warning. You will never forget it.\";\n\t\totherwise:\n\t\t\tend the story saying \"You leave the island alone, and forget it by morning.\"\n\nPart B - Content\n\nSection 8 - World\n\nThe Beach is a room. \"You stand on a cold, pebbly beach. A dark cave opens to the north, a path climbs to the east, rocky tidepools lie to the south, and the broken ribs of a shipwreck jut from the sand to the west.\"\nThe Cave is north of the Beach. \"The cave smells of damp stone. Strange symbols cover the walls. A narrow passage leads further north.\"\nThe Shrine is north of the Cave. \"Moss covers a ring of standing stones. A stone tablet leans against the largest one. Paths lead west into a grove and east toward broken walls.\"\nThe Cliff is east of the Beach. \"Wind howls at the edge of the cliff.[if cove-found is true] A steep path leads down to a hidden cove.[end if] A crumbling lighthouse stands to the north, its iron door shut.\"\nThe Cove is below the Cliff. \"A small wooden boat rests on the sand, its oars neatly stowed. Whenever you are ready, you could SAIL AWAY.\"\nThe Tidepools are south of the Beach. \"Shallow pools glitter between black rocks. A narrow channel winds on to the south.\"\nThe Spring is south of the Tidepools. \"A clear freshwater pool lies among the rocks, fed by a tide channel that comes and goes with the sea.\"\nThe Wreck is west of the Beach. \"The hull of an old ship lies on its side, half-buried in sand. A rusted chest is wedged beneath the deck.\"\nThe Lighthouse is a room. \"The keeper left in a hurry. A spiral staircase climbs into darkness, and a writing desk stands beneath the single window.\"\n\nThe iron door is north of the Cliff and south of the Lighthouse. It is a door. It is closed, locked and lockable.\nThe brass key unlocks the iron door.\n\nInstead of going down when the player is in the Cliff and cove-found is false:\n\tsay \"The cliff drops away in sheer rock. You see no way down.\"\n\nThe silver amulet is in the Beach. \"A silver amulet glints between the pebbles.\"\nThe description of the silver amulet is \"A tarnished amulet engraved with the same symbols you saw in the cave.\"\n\nThe sea-glass shard is in the Tidepools. \"A shard of green sea-glass catches the light.\"\nThe description of the sea-glass shard is \"Smooth and green, worn round by the waves.\"\n\nThe weathered compass is in the Spring. \"A weathered compass lies half-buried in the sand beneath the water.\"\nThe description of the weathered compass is \"Scratched initials are worn into the brass back. The needle still swings toward the sea.\"\n\nCarry out taking the weathered compass:\n\tnow compass-found is true.\n\nThe rusted chest is a closed openable container in the Wreck. It is fixed in place.\nThe brass key is in the rusted chest.\nThe description of the brass key is \"A small brass key, green at the edges.\"\n\nThe writing desk is a supporter in the Lighthouse. It is fixed in place.\nThe torn journal page is on the writing desk. \"A torn journal page lies on the desk.\"\nThe description of the torn journal page is \"A page torn from a keeper's log, covered in a neat, anxious hand. Half of it is a map of the coast.\"\n\nCarry out taking the torn journal page:\n\tnow page-found is true.\n\nThe logbook is on the writing desk. It is fixed in place.\nThe description of the logbook is \"The last entries are written in a failing hand. 'Day forty. I forgot my daughter's name today.' Further down: 'There is a boat in the cove beneath the cliff. The path starts where the wind goes quiet. I will not leave while there is still someone to warn.'\"\n\nCarry out examining the logbook:\n\tnow logbook-read is true;\n\treveal the hidden path.\n\nThe stone tablet is in the Shrine. It is fixed in place.\nThe description of the stone tablet is \"You brush off the moss. The symbols spell out a warning: those who stay on the island forget themselves, and those who leave carry its secret.\"\n\nCarry out examining the stone tablet:\n\tnow tablet-read is true.\n\nThe cave wall is in the Cave. It is scenery.\nUnderstand \"symbols\" or \"carvings\" or \"wall\" or \"walls\" as the cave wall.\n\nInstead of examining the cave wall:\n\tif tablet-read is true:\n\t\tif cove-found is false:\n\t\t\treveal the hidden path;\n\t\t\tsay \"With the tablet's warning fresh in your mind, the spirals finally make sense. They wind inward toward the east, where a line of wave marks ends at the cliff. There must be a hidden path down to the sea.\";\n\t\totherwise:\n\t\t\tsay \"The spiral still points east, toward the cliff and the hidden path below it.\";\n\totherwise:\n\t\tsay \"Spirals and wavy lines wind across the stone. They mean nothing to you yet.\";\n\ttranslate the cave wall.\n\nThe wooden boat is in the Cove. It is scenery.\nThe description of the wooden boat is \"A small wooden boat, patched but sound. Its oars are neatly stowed.\"\n\nInstead of giving the weathered compass to Kael:\n\tsay \"Better to tell Kael where you found it first. Try talking to him.\"\n\nInstead of giving the torn journal page to Mira:\n\tsay \"Mira should hear where you found it first. Try talking to her.\"\n\nMira is a woman in the Cave.\nThe description of Mira is \"A white-haired woman with ink-stained fingers. She studies the cave wall as if it might answer back.\"\n\nKael is a man in the Beach.\nThe description of Kael is \"A black-haired man with golden eyes and tanned skin. He wears a shell necklace and carries a staff in one hand and an instrument in the other. A small glass bottle hangs at his belt, stoppered with wax.\"\n\nWhen play begins:\n\tnow the favorite gift of Mira is the silver amulet;\n\tnow the favorite gift of Kael is the sea-glass shard;\n\tnow the last stage of Mira is 6;\n\tnow the last stage of Kael is 6;\n\tnow the nickname of Mira is \"stranger\";\n\tnow the affectionate nickname of Mira is \"wanderer\";\n\tnow the nickname of Kael is \"castaway\";\n\tnow the affectionate nickname of Kael is \"little tide\";\n\tsay \"You wake up on a beach with no memory of how you got here.[paragraph break]\".\n\nSection 9 - Menus (one phrase for all characters)\n\nTo show the menu for (P - a person):\n\tif P is Mira:\n\t\tif the talk stage of Mira is 1:\n\t\t\tsay \"Mira looks up. 'You're finally awake, [address of Mira].'[paragraph break]1. Ask about the island.[line break]2. Compliment her work.[line break]3. Stay silent.\";\n\t\totherwise if the talk stage of Mira is 2:\n\t\t\tsay \"Mira turns back to the wall and traces a symbol with one finger. 'Strange. I have not talked to anyone in a long while.'[paragraph break]1. Offer to help her decipher the wall.[line break]2. Ask about her past.[line break]3. Tease her about the curse.\";\n\t\totherwise if the talk stage of Mira is 3:\n\t\t\tsay \"Mira looks up from the wall as you approach. 'You have been to the shrine, [address of Mira]. What did the tablet say?'[paragraph break]1. Tell her the whole warning.[line break]2. Say it was only moss and cracks.[line break]3. Suggest she read it herself.\";\n\t\totherwise if the talk stage of Mira is 4:\n\t\t\tsay \"Mira kneels and spreads a scrap of sailcloth across the floor. 'You found something in the lighthouse,' she says, studying you. 'I have been copying these symbols for weeks. Tell me about it.'[paragraph break]1. Tell her about the lighthouse.[line break]2. Ask her to read the page with you.[line break]3. Keep the page to yourself.\";\n\t\totherwise if the talk stage of Mira is 5:\n\t\t\tsay \"Mira keeps her eyes on the sailcloth. 'You have been spending time with the musician on the beach.'[paragraph break]1. Say he is only a friend.[line break]2. Ask what she remembers of her past.[line break]3. Say it is none of her business.\";\n\t\totherwise if the talk stage of Mira is 6:\n\t\t\tsay \"Mira takes your hands in front of the wall. 'I remembered something this morning,' she says, breathless. 'My name. It is Mirabel.'[paragraph break]1. Say her name back to her.[line break]2. Tell her you will go wherever the boat goes.[line break]3. Say you need a little more time.\";\n\totherwise if P is Kael:\n\t\tif the talk stage of Kael is 1:\n\t\t\tsay \"Kael plucks a string on his instrument. 'So, [address of Kael]. What brings you to my beach?'[paragraph break]1. Admit you remember nothing.[line break]2. Praise his music.[line break]3. Ask him to leave you alone.\";\n\t\totherwise if the talk stage of Kael is 2:\n\t\t\tsay \"Kael sits on a rock, tuning his instrument. 'You look like someone with questions.'[paragraph break]1. Ask him to teach you a song.[line break]2. Ask about his staff.[line break]3. Accuse him of knowing about the curse.\";\n\t\totherwise if the talk stage of Kael is 3:\n\t\t\tsay \"Kael looks out at the sea. 'Sooner or later everyone wants off this island. Have you thought about leaving?'[paragraph break]1. Say you would leave with him.[line break]2. Say you are not ready to decide.[line break]3. Say you will go alone.\";\n\t\totherwise if the talk stage of Kael is 4:\n\t\t\tsay \"Kael stops playing. 'You have been to the tide channel,' he says slowly. 'Did you find a compass there? My father's?'[paragraph break]1. Give him the compass.[line break]2. Ask what it meant to his father.[line break]3. Say you want to keep it for now.\";\n\t\totherwise if the talk stage of Kael is 5:\n\t\t\tsay \"Kael watches the cave entrance. 'You have been to see the woman in the cave,' he says, lightly. Too lightly.[paragraph break]1. Say she is only a friend.[line break]2. Ask him to tell you about his father.[line break]3. Tell him he sounds jealous.\";\n\t\totherwise if the talk stage of Kael is 6:\n\t\t\tsay \"Kael sits with you on the sand at dusk, his instrument across his knees. 'My father wrote me a song before he left,' he says. 'I never learned the ending. I want you to hear what I remember.'[paragraph break]1. Ask him to play it.[line break]2. Offer to hum along.[line break]3. Say you need a little more time.\"\n\nSection 10 - Idle lines, farewells, hints and reactions to gifts\n\nTo show the idle line for (P - a person):\n\tif the attitude of P is hostile:\n\t\tshow the cold shoulder for P;\n\totherwise if the attitude of P is indifferent:\n\t\tshow the distant line for P;\n\totherwise if P is Mira:\n\t\tif Mira is fulfilled:\n\t\t\tsay \"Mira squeezes your hand. 'Whenever you are ready, [address of Mira].'\";\n\t\totherwise:\n\t\t\tsay \"Mira smiles. 'I think we've said everything for now.'\";\n\t\t\tshow the waiting hint for Mira;\n\t\t\tif the affection of Mira is at least 8 and Mira is unromanced:\n\t\t\t\tsay \" Maybe it is time to tell her how you feel. (Try CONFESS TO MIRA.)\";\n\t\tshow the teaching hint for Mira;\n\totherwise if P is Kael:\n\t\tif Kael is fulfilled:\n\t\t\tsay \"Kael smiles at you over his instrument. 'Whenever you are ready, [address of Kael].'\";\n\t\totherwise:\n\t\t\tsay \"Kael grins. 'Come find me when you have a new story, [address of Kael].'\";\n\t\t\tshow the waiting hint for Kael;\n\t\t\tif the affection of Kael is at least 8 and Kael is unromanced:\n\t\t\t\tsay \" Maybe it is time to tell him how you feel. (Try CONFESS TO KAEL.)\";\n\t\tshow the teaching hint for Kael.\n\nTo show the cold shoulder for (P - a person):\n\tif P is Mira:\n\t\tsay \"Mira does not look up from the wall. 'We have nothing more to say to each other.'\";\n\totherwise if P is Kael:\n\t\tsay \"Kael turns his back and plays a harsh, broken chord.\"\n\nTo show the distant line for (P - a person):\n\tif P is Mira:\n\t\tsay \"Mira glances up politely. 'Good to see you,' she says, in the tone of someone greeting a stranger.\";\n\totherwise if P is Kael:\n\t\tsay \"Kael nods without breaking his melody. 'Castaway,' he says, and nothing more.\"\n\nTo show the farewell for (P - a person):\n\tif the attitude of P is hostile:\n\t\tshow the cold shoulder for P;\n\totherwise if the attitude of P is indifferent:\n\t\tshow the distant line for P;\n\totherwise if P is Mira:\n\t\tif the affection of Mira is at least 4:\n\t\t\tsay \"Mira turns back to the wall, tracing the symbols once more. The silence between you is comfortable.\";\n\t\totherwise:\n\t\t\tsay \"Mira turns back to the wall and does not look at you again.\";\n\t\tshow the waiting hint for Mira;\n\totherwise if P is Kael:\n\t\tsay \"Kael returns to his instrument, and a soft melody drifts across the beach.\";\n\t\tshow the waiting hint for Kael.\n\n[ Tells the player what a locked tier is waiting for. ]\nTo show the waiting hint for (P - a person):\n\tlet T be the progress of P plus 1;\n\tif P is Mira:\n\t\tif T is 3:\n\t\t\tsay \" 'I wonder what is written on that tablet in the shrine,' she murmurs.\";\n\t\totherwise if T is 4:\n\t\t\tsay \" 'There is a page missing from this record,' she mutters. 'Perhaps the old keeper took it up to the lighthouse.'\";\n\t\totherwise if T is 5:\n\t\t\tsay \" She glances toward the beach. 'The musician plays beautifully. Have you spoken with him?'\";\n\totherwise if P is Kael:\n\t\tif T is 4:\n\t\t\tsay \" 'I keep thinking about my father's compass,' he says. 'It was lost near the tide channel to the south.'\";\n\t\totherwise if T is 5:\n\t\t\tsay \" He looks toward the cave. 'The woman in there keeps to herself. Have you spoken with her?'\"\n\nTo show the gift reaction for (P - a person):\n\tif P is Mira:\n\t\tsay \"Mira takes the silver amulet, turning it over in careful hands. 'I have not seen one of these in years,' she says softly. 'Thank you.'\";\n\totherwise if P is Kael:\n\t\tsay \"Kael takes the sea-glass shard and holds it up to the light. 'The sea gives and takes,' he says, smiling. 'Thank you for this.'\"\n\nTo show the rival reaction for (P - a person):\n\tlet R be the rival of P;\n\tif the attitude of R is hostile:\n\t\tsay \"[paragraph break][R] hears of it before the day is out. When your eyes meet, the warmth drains from [R] and something cold and hurt takes its place.\";\n\totherwise:\n\t\tsay \"[paragraph break][R] hears of it before the day is out, and only nods, distant, as if you had become a stranger again.\"\n\nSection 11 - Mira's reactions\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 1:\n\tif the number understood is 1:\n\t\tsay \"'This island is cursed,' she says quietly. 'Everyone who stays forgets who they were.'\";\n\t\traise affection of Mira by 1;\n\totherwise if the number understood is 2:\n\t\tsay \"She smiles, caught off guard. 'Nobody ever notices.'\";\n\t\traise affection of Mira by 2;\n\totherwise:\n\t\tsay \"She shrugs and turns back to the wall.\";\n\t\tdecrease the affection of Mira by 1.\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 2:\n\tif the number understood is 1:\n\t\tsay \"'Really?' She hands you a piece of charcoal. 'Start with the left column.'\";\n\t\traise affection of Mira by 2;\n\totherwise if the number understood is 2:\n\t\tsay \"'I was a cartographer,' she says. 'I think. It is hard to remember.'\";\n\t\traise affection of Mira by 1;\n\totherwise:\n\t\tsay \"'Funny,' she says flatly.\";\n\t\tdecrease the affection of Mira by 1.\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 3:\n\tif the number understood is 1:\n\t\tsay \"She listens without interrupting, then lets out a slow breath. 'Those who stay forget themselves. So I am running out of time.' She looks at you differently now.\";\n\t\traise affection of Mira by 2;\n\totherwise if the number understood is 2:\n\t\tsay \"She raises an eyebrow. 'Cracks do not make a person go pale.' You have lost a little of her trust.\";\n\t\tdecrease the affection of Mira by 1;\n\totherwise:\n\t\tsay \"'I would rather hear it from you,' she says, a little shyly. 'I trust your eyes more than mine.'\";\n\t\traise affection of Mira by 1.\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 4:\n\tif the number understood is 1:\n\t\tsay \"'A lighthouse,' she breathes. She presses the page against her sailcloth, and the missing line of the map snaps into place. 'The spiral ends in a cove below the Cliff. A hidden path starts at the edge, where the wind goes quiet.'\";\n\t\traise affection of Mira by 3;\n\t\treveal the hidden path;\n\totherwise if the number understood is 2:\n\t\tsay \"'Read it with me,' she says, and together you piece it out: the keeper hid a boat in a cove below the Cliff, reached by a path that starts where the wind goes quiet.\";\n\t\traise affection of Mira by 2;\n\t\treveal the hidden path;\n\totherwise:\n\t\tsay \"Her face closes like a door. 'Then keep your secrets.'\";\n\t\tdecrease the affection of Mira by 2.\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 5:\n\tif the number understood is 1:\n\t\tsay \"'Only a friend,' she repeats, and something in her shoulders eases. 'Good. I did not like how that felt.'\";\n\t\traise affection of Mira by 2;\n\totherwise if the number understood is 2:\n\t\tsay \"She hesitates. 'I was a cartographer. I mapped these coasts. I remember the ink, but not my own face.' She smiles faintly. 'It helps to say it out loud.'\";\n\t\traise affection of Mira by 3;\n\totherwise:\n\t\tsay \"'Of course,' she says coldly. 'It is none of my business.'\";\n\t\tdecrease the affection of Mira by 2.\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 6:\n\tif the number understood is 1:\n\t\tsay \"'Mirabel,' you say. She laughs, shakily, and tears spill over. 'Nobody has said it in so long.'\";\n\t\tnow Mira is fulfilled;\n\totherwise if the number understood is 2:\n\t\tsay \"'Then we go together,' she whispers, resting her forehead against yours. 'Wherever the boat goes.'\";\n\t\tnow Mira is fulfilled;\n\totherwise:\n\t\tsay \"She nods, though something dims behind her eyes. 'I understand. I will wait.'\"\n\nReport confessing when the noun is Mira:\n\tsay \"Mira takes your hand. 'I feel the same, [address of Mira],' she says.\";\n\tshow the rival reaction for Mira.\n\nSection 12 - Kael's reactions\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 1:\n\tif the number understood is 1:\n\t\tsay \"'Then we have something in common,' he says, and the grin softens.\";\n\t\traise affection of Kael by 1;\n\totherwise if the number understood is 2:\n\t\tsay \"He laughs, surprised and pleased. 'Most people just ask me to stop.'\";\n\t\traise affection of Kael by 2;\n\totherwise:\n\t\tsay \"He shrugs and strums something low and mournful.\";\n\t\tdecrease the affection of Kael by 1.\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 2:\n\tif the number understood is 1:\n\t\tsay \"He places your fingers on the strings. 'Slowly. Let the sound find you.'\";\n\t\traise affection of Kael by 2;\n\totherwise if the number understood is 2:\n\t\tsay \"'It was my father's,' he says. 'It points to the sea when I am lost.'\";\n\t\traise affection of Kael by 1;\n\totherwise:\n\t\tsay \"His golden eyes narrow. 'Careful what you say on my beach.'\";\n\t\tdecrease the affection of Kael by 1.\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 3:\n\tif the number understood is 1:\n\t\tsay \"He stops playing. 'Then listen,' he says in a low voice. 'There is a boat hidden in a cove below the Cliff. The path starts behind the rocks at the edge. Not many people know.'\";\n\t\traise affection of Kael by 2;\n\t\treveal the hidden path;\n\totherwise if the number understood is 2:\n\t\tsay \"'Fair enough,' he says. 'The tide will wait.'\";\n\t\traise affection of Kael by 1;\n\totherwise:\n\t\tsay \"He nods slowly, hiding something behind the smile. 'Of course.'\";\n\t\tdecrease the affection of Kael by 2.\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 4:\n\tif the number understood is 1:\n\t\tif the player carries the weathered compass:\n\t\t\tmove the weathered compass to Kael;\n\t\t\tsay \"Kael takes the compass as if it might break. His thumb finds the scratched initials on its back. 'The sea gives and takes,' he whispers. 'Thank you.'\";\n\t\t\traise affection of Kael by 3;\n\t\totherwise:\n\t\t\tsay \"'Under the sand of the tide channel,' you tell him. He closes his eyes. 'Then it is still there. Thank you.'\";\n\t\t\traise affection of Kael by 1;\n\totherwise if the number understood is 2:\n\t\tsay \"'He said a compass does not tell you where to go,' Kael says. 'Only where you are. He never knew the difference.'\";\n\t\traise affection of Kael by 2;\n\totherwise:\n\t\tsay \"His smile goes thin. 'Keep it, then,' he says, and plays a sharp, bitter chord.\";\n\t\tdecrease the affection of Kael by 2.\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 5:\n\tif the number understood is 1:\n\t\tsay \"'A friend,' he says. The tension leaves his shoulders. 'Good. Then I have no reason to be foolish.'\";\n\t\traise affection of Kael by 2;\n\totherwise if the number understood is 2:\n\t\tsay \"He sets the instrument down. 'He was a fisherman. He sang while he mended nets, and he stopped when he started forgetting my name.' His voice cracks on the last word.\";\n\t\traise affection of Kael by 3;\n\totherwise:\n\t\tsay \"His smile slips. 'Jealous? Of a woman who talks to walls?' But his playing falters, and you know you struck true.\";\n\t\tdecrease the affection of Kael by 1.\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 6:\n\tif the number understood is 1:\n\t\tsay \"He plays the melody slowly, stopping where his memory fails. You listen until the last note fades, and he does not look away.\";\n\t\tnow Kael is fulfilled;\n\totherwise if the number understood is 2:\n\t\tsay \"You hum what you heard, and Kael's eyes widen. He finds the missing phrase beneath your voice. 'There it is,' he breathes.\";\n\t\tnow Kael is fulfilled;\n\totherwise:\n\t\tsay \"He nods slowly. 'Of course. The tide will wait.' But the song stays unfinished.\"\n\nReport confessing when the noun is Kael:\n\tsay \"Kael sets down his instrument and takes your hand. 'I hoped you would say that, [address of Kael],' he says.\";\n\tshow the rival reaction for Kael.\n\nSection 13 - Lessons, skills and practice\n\n[ Skills are taught once affection reaches 6.\n  Mira teaches cartography, glyph reading and the ancient language.\n  Kael teaches music (clay ocarina, reed pipe, silver flute).\n  Mastering all three of Mira's skills reveals the stone door in the Ruins. ]\n\nLearning is an action applying to one topic.\nUnderstand \"learn [text]\" as learning.\nUnderstand \"study [text]\" as learning.\n\nCarry out learning:\n\tif the player's command includes \"cartography\" or the player's command includes \"map\" or the player's command includes \"maps\":\n\t\trun the cartography lesson;\n\totherwise if the player's command includes \"glyph\" or the player's command includes \"glyphs\" or the player's command includes \"signs\":\n\t\trun the glyph lesson;\n\totherwise if the player's command includes \"ancient\" or the player's command includes \"language\" or the player's command includes \"tongue\":\n\t\trun the ancient lesson;\n\totherwise if the player's command includes \"music\" or the player's command includes \"ocarina\" or the player's command includes \"pipe\" or the player's command includes \"flute\" or the player's command includes \"instrument\":\n\t\trun the music lesson;\n\totherwise:\n\t\tsay \"You could learn cartography, glyph reading, the ancient language or music, if the right person were willing to teach you.\"\n\nTo run the cartography lesson:\n\tif Mira is not in the location:\n\t\tsay \"Only Mira can teach you cartography, and she is not here.\";\n\totherwise if the attitude of Mira is not friendly:\n\t\tsay \"Mira will not teach you anything right now.\";\n\totherwise if the affection of Mira is less than 6:\n\t\tsay \"'Perhaps when we know each other better,' Mira says. She does not trust you with her craft yet.\";\n\totherwise if cartography-level is 0:\n\t\tnow cartography-level is 1;\n\t\tsay \"Mira unrolls a scrap of vellum and shows you how to read a coastline: scale, bearing, the way a shore lies against the sea. 'Now practice,' she says. 'Use DRAW MAP in places you have not charted. A good map shows what the eye misses.'\";\n\totherwise if cartography-level is 1:\n\t\tif rooms-charted is less than 4:\n\t\t\tsay \"'You need more practice before I show you more,' Mira says. 'Chart at least four places with DRAW MAP.' (Charted so far: [rooms-charted].)\";\n\t\totherwise:\n\t\t\tnow cartography-level is 2;\n\t\t\tsay \"Mira corrects your lines with a steady hand. 'Better,' she says. 'You are beginning to see the island as a whole.'\";\n\totherwise if cartography-level is 2:\n\t\tif rooms-charted is less than 8:\n\t\t\tsay \"'Not yet,' Mira says. 'Chart at least eight places before we continue.' (Charted so far: [rooms-charted].)\";\n\t\totherwise:\n\t\t\tnow cartography-level is 3;\n\t\t\tsay \"Mira smiles, truly smiles. 'There is nothing more I can teach you about maps. You see what I see.'\";\n\t\t\tsettle the ruins door;\n\totherwise:\n\t\tsay \"There is nothing left that Mira can teach you about maps.\"\n\nTo run the glyph lesson:\n\tif Mira is not in the location:\n\t\tsay \"Only Mira can teach you to read the old signs, and she is not here.\";\n\totherwise if the attitude of Mira is not friendly:\n\t\tsay \"Mira will not teach you anything right now.\";\n\totherwise if the affection of Mira is less than 6:\n\t\tsay \"'Perhaps when we know each other better,' Mira says. She does not trust you with her craft yet.\";\n\totherwise if glyph-level is 0:\n\t\tnow glyph-level is 1;\n\t\tsay \"Mira shows you how to read the carved signs: the spiral for beginnings, the wave for passage, the bar for warning. 'Use READ SIGNS where something has been carved,' she says. 'The old carvers loved to hide things in their marks.'\";\n\totherwise if glyph-level is 1:\n\t\tif glyphs-read is less than 2:\n\t\t\tsay \"'Read more carvings first,' Mira says. 'Two places at least.' (Read so far: [glyphs-read].)\";\n\t\totherwise:\n\t\t\tnow glyph-level is 2;\n\t\t\tsay \"Mira traces a faint pattern with one finger. 'Some marks only show themselves once you know how to look. Go back to the places you could not fully read.'\";\n\totherwise if glyph-level is 2:\n\t\tif glyphs-read is less than 4:\n\t\t\tsay \"'Read more carvings first,' Mira says. 'Four places at least.' (Read so far: [glyphs-read].)\";\n\t\totherwise:\n\t\t\tnow glyph-level is 3;\n\t\t\tsay \"Mira nods slowly. 'You read the old signs better than I do now. There is nothing left to teach.'\";\n\t\t\tsettle the ruins door;\n\totherwise:\n\t\tsay \"There is nothing left that Mira can teach you about the signs.\"\n\nTo run the ancient lesson:\n\tif Mira is not in the location:\n\t\tsay \"Only Mira can teach you the ancient language, and she is not here.\";\n\totherwise if the attitude of Mira is not friendly:\n\t\tsay \"Mira will not teach you anything right now.\";\n\totherwise if the affection of Mira is less than 6:\n\t\tsay \"'Perhaps when we know each other better,' Mira says. She does not trust you with her craft yet.\";\n\totherwise if manuscript-shown is false:\n\t\tsay \"'The old tongue is not something I can teach from memory,' Mira says. 'Show me something written in it first.'\";\n\totherwise if ancient-level is 0:\n\t\tnow ancient-level is 1;\n\t\tsay \"'This is the old tongue of the island's first keepers,' Mira says, holding the manuscript to the light. 'I knew it once. Let me teach you what I remember. Try reading the manuscript again, and anything else carved or written in it.'\";\n\totherwise if ancient-level is 1:\n\t\tif translations-done is less than 2:\n\t\t\tsay \"'Translate more of the old writing first,' Mira says. 'Two pieces at least.' (Translated so far: [translations-done].)\";\n\t\totherwise:\n\t\t\tnow ancient-level is 2;\n\t\t\tsay \"Mira hums as she corrects your pronunciation. 'Slowly. The old tongue is spoken from the chest, not from the mouth.'\";\n\totherwise if ancient-level is 2:\n\t\tif translations-done is less than 4:\n\t\t\tsay \"'Translate every piece of the old writing you can find,' Mira says. 'Four in all.' (Translated so far: [translations-done].)\";\n\t\totherwise:\n\t\t\tnow ancient-level is 3;\n\t\t\tsay \"'Perfect,' Mira breathes. 'You speak it as the keepers did.'\";\n\t\t\tsettle the ruins door;\n\totherwise:\n\t\tsay \"There is nothing left that Mira can teach you about the old tongue.\"\n\nTo run the music lesson:\n\tif Kael is not in the location:\n\t\tsay \"Only Kael can teach you to play, and he is not here.\";\n\totherwise if the attitude of Kael is not friendly:\n\t\tsay \"Kael will not teach you anything right now.\";\n\totherwise if the affection of Kael is less than 6:\n\t\tsay \"'Perhaps when we know each other better,' Kael says. 'I do not teach just anyone.'\";\n\totherwise if music-level is 0:\n\t\tif the player carries the clay ocarina:\n\t\t\tnow music-level is 1;\n\t\t\tsay \"Kael shows you where to rest your fingers on the clay ocarina. 'Breathe from the belly, not the chest,' he says, grinning when your first note cracks. 'For the small birds, like the songbird in the grove west of the shrine, play the bright, rising tune. That is tune 2.'\";\n\t\totherwise:\n\t\t\tsay \"'Bring me something to play on first,' Kael says. 'There should be a clay ocarina somewhere on this island. Try the old places.'\";\n\totherwise if music-level is 1:\n\t\tif the player carries the reed pipe:\n\t\t\tnow music-level is 2;\n\t\t\tsay \"He turns the reed pipe over, checking the bindings. 'This one speaks low and sad,' Kael says. 'The birds answer it with the soft, falling tune. That is tune 3.' It takes you an hour to stop it squeaking.\";\n\t\totherwise:\n\t\t\tsay \"'The next one is a reed pipe,' Kael says. 'Someone hid it well. Mira might know how to find hidden things, if she would teach you her craft.'\";\n\totherwise if music-level is 2:\n\t\tif the player carries the silver flute:\n\t\t\tnow music-level is 3;\n\t\t\tsay \"Kael hesitates before touching the silver flute, as if it were alive. 'The hardest of them all,' he says quietly. 'It wants the slow, rolling tune, tune 1, and a very steady breath.' By dusk you can hold a note without shaking.\";\n\t\totherwise:\n\t\t\tsay \"'The last one is a silver flute,' Kael says. 'It is hidden where only a reader of the old signs would look.'\";\n\totherwise:\n\t\tsay \"'You play better than I do now,' Kael says, grinning. 'There is nothing left to teach you.'\"\n\nTo settle the ruins door:\n\tif cartography-level is 3 and glyph-level is 3 and ancient-level is 3 and ruins-door-revealed is false:\n\t\tnow ruins-door-revealed is true;\n\t\tmove the stone door to the Ruins;\n\t\tsay \"[paragraph break]All at once, something Mira said slips into place. The broken walls east of the shrine have been hiding something, and now you know where to look.\"\n\nTo show the teaching hint for (P - a person):\n\tif P is Mira and the affection of Mira is at least 6:\n\t\tif cartography-level is less than 3 or glyph-level is less than 3:\n\t\t\tsay \" 'I could teach you my craft, if you like,' she adds. (Try LEARN CARTOGRAPHY or LEARN GLYPHS.)\";\n\t\tif manuscript-shown is true and ancient-level is less than 3:\n\t\t\tsay \" (She could also teach you the old tongue. Try LEARN ANCIENT LANGUAGE.)\";\n\totherwise if P is Kael and the affection of Kael is at least 6:\n\t\tif music-level is less than 3:\n\t\t\tsay \" 'If you want, I could teach you to play,' he adds. (Try LEARN MUSIC.)\";\n\t\tif Kael carries the glass bottle and the affection of Kael is at least 7:\n\t\t\tsay \" His hand rests on the glass bottle at his belt, as if he were deciding something.\"\n\nChecking skills is an action out of world.\nUnderstand \"skills\" as checking skills.\n\nCarry out checking skills:\n\tsay \"Cartography [cartography-level] of 3, glyph reading [glyph-level] of 3, ancient language [ancient-level] of 3, music [music-level] of 3.[line break]Charted [rooms-charted], read [glyphs-read], translated [translations-done].\"\n\nSection 14 - Practising the skills\n\nCharting is an action applying to nothing.\nUnderstand \"draw map\" or \"chart\" or \"chart area\" or \"map area\" as charting.\n\nCheck charting when cartography-level is 0:\n\tsay \"You have no idea how to chart a place properly. Perhaps someone could teach you.\" instead.\n\nCheck charting when the location is charted:\n\tsay \"You have already charted this place.\" instead.\n\nCarry out charting:\n\tnow the location is charted;\n\tincrease rooms-charted by 1;\n\tsay \"You sketch the shape of the place, noting the angle of the cliffs and the lie of the paths. (Places charted: [rooms-charted].)\";\n\tif the location is the Wreck and the reed pipe is off-stage:\n\t\tmove the reed pipe to the Wreck;\n\t\tsay \"[paragraph break]As you measure the line of the hull, the numbers do not add up. Beneath the keel, a hollow has been scooped out, and inside lies a reed pipe wrapped in oilcloth.\"\n\nDeciphering is an action applying to nothing.\nUnderstand \"read signs\" or \"read glyphs\" or \"read carvings\" or \"decipher\" or \"decipher signs\" as deciphering.\n\nCheck deciphering when glyph-level is 0:\n\tsay \"The carvings are only scratches to you. Perhaps someone could teach you to read them.\" instead.\n\nCheck deciphering when the location is bare:\n\tsay \"You see nothing carved here.\" instead.\n\nCheck deciphering when the location is deciphered:\n\tsay \"You have already read everything carved here.\" instead.\n\nCheck deciphering when the location is the Lighthouse and glyph-level is less than 2:\n\tsay \"The glyphs here are too faint. You can make out fragments, but nothing more. Perhaps with more skill.\" instead.\n\nCarry out deciphering:\n\tnow the location is deciphered;\n\tincrease glyphs-read by 1;\n\tif the location is the Cave:\n\t\tsay \"The spirals on the cave wall are simpler than they look: a wave, a spiral, a bar. Together they spell a single warning: do not forget. (Places read: [glyphs-read].)\";\n\totherwise if the location is the Shrine:\n\t\tsay \"Beneath the moss, the standing stones carry the same signs, arranged in a ring. They name this place a keeper's grave, and record his last wish: that someone remember his name. (Places read: [glyphs-read].)\";\n\totherwise if the location is the Wreck:\n\t\tsay \"Scratched into one of the ship's ribs are tally marks, hundreds of them, each stroke a day on the island. The last mark is unfinished. (Places read: [glyphs-read].)\";\n\totherwise if the location is the Lighthouse:\n\t\tsay \"Beneath the lamp mount, a line of glyphs marks one loose stone. Behind it, wrapped in cloth, lies a silver flute. (Places read: [glyphs-read].)\";\n\t\tif the silver flute is off-stage:\n\t\t\tmove the silver flute to the Lighthouse;\n\totherwise if the location is the Ruins:\n\t\tsay \"The carved lintel is eroded, but one line survives: the stone obeys only those who speak the old words. (Places read: [glyphs-read].)\"\n\nPlaying is an action applying to one thing.\nUnderstand \"play [something]\" as playing.\n\nCheck playing when the noun is not an instrument:\n\tsay \"You cannot play that.\" instead.\n\nCheck playing when the player does not carry the noun:\n\tsay \"You need to be holding it first.\" instead.\n\nCheck playing when the difficulty of the noun is greater than music-level:\n\tsay \"You blow into [the noun], but all you produce is a thin, tuneless squeal. You have not learned to play it properly yet.\" instead.\n\nCarry out playing:\n\tif the player is in the Grove:\n\t\tnow tune-menu-open is true;\n\t\tnow the tune instrument is the noun.\n\nReport playing:\n\tif the player is in the Grove:\n\t\tsay \"You raise [the noun] to your lips. On a branch above you, the songbird turns its head. Which tune?[paragraph break]1. A slow, rolling tune.[line break]2. A bright, rising tune.[line break]3. A soft, falling tune.\";\n\totherwise:\n\t\tsay \"You play a few notes on [the noun]. The wind carries them away over the island.\"\n\nCarry out picking when tune-menu-open is true:\n\tif the number understood is the correct tune of the tune instrument:\n\t\tsay \"The songbird lifts its head. A bright, liquid song spills from its throat and fills the grove, answering your tune note for note.\";\n\t\tif the tune instrument is the silver flute and dividers-delivered is false:\n\t\t\tnow dividers-delivered is true;\n\t\t\tmove the brass dividers to the Grove;\n\t\t\tsay \"[paragraph break]When the last note fades, the bird swoops down, drops something small and bright into the grass, and flits back to its branch.\";\n\totherwise:\n\t\tsay \"The songbird tilts its head and stays silent. Perhaps that was not the right tune.\"\n\nBefore going when tune-menu-open is true:\n\tnow tune-menu-open is false.\n\nSpeaking is an action applying to one topic.\nUnderstand \"say [text]\" as speaking.\nUnderstand \"speak [text]\" as speaking.\n\nCheck speaking when the player is not in the Ruins:\n\tsay \"Your voice echoes and fades.\" instead.\n\nCheck speaking when ruins-door-revealed is false:\n\tsay \"Your voice echoes and fades.\" instead.\n\nCheck speaking when vault-open is true:\n\tsay \"The stone door already stands open.\" instead.\n\nCheck speaking when the player's command does not include \"sael ruun varen\":\n\tsay \"Your words fade, unanswered.\" instead.\n\nCheck speaking when ancient-phrase-known is false:\n\tsay \"The words feel empty in your mouth, as if you were repeating a sound without understanding it.\" instead.\n\nCarry out speaking:\n\tnow vault-open is true.\n\nReport speaking:\n\tsay \"As the last syllable leaves your lips, the glyphs on the stone door flare a pale blue. With a long grinding sound the door slides aside, and cool air flows out of the dark beyond.\"\n\nSection 15 - Expansion: new places and things\n\nThe Shrine is carved. The Cave is carved. The Wreck is carved. The Lighthouse is carved. The Ruins are carved.\n\nThe Grove is west of the Shrine. \"Tall pines lean together over a carpet of needles. A small blue songbird watches you from a low branch.\"\nThe Ruins are east of the Shrine. \"Broken walls and fallen pillars lie scattered across the clearing.[if ruins-door-revealed is true] A great stone door stands in the one wall that remains whole[if vault-open is true], open to the dark[otherwise], sealed[end if].[otherwise] There is nothing here but rubble and the wind.[end if] A path leads back west to the shrine.\"\nThe Vault is east of the Ruins. \"A small dry chamber lined with shelves of dust. The cold air smells of ink and old stone. Whoever sealed this place meant it to be found only by the patient.\"\n\nBefore going east when the player is in the Ruins and vault-open is false:\n\tsay \"Only solid wall lies that way.\" instead.\n\nThe songbird is in the Grove. It is scenery.\nThe description of the songbird is \"A small blue bird with a bright chest and curious eyes. It watches your hands, as if waiting for a tune.\"\n\nThe stone door is a thing. It is scenery.\nThe description of the stone door is \"A great door of black stone covered in glyphs. [if vault-open is true]It stands open now, and cold air flows out of the dark beyond.[otherwise]There is no handle and no keyhole. It does not look like something that opens by force.[end if] The glyphs seem to watch you.\"\n\nInstead of opening the stone door when vault-open is false:\n\tsay \"The stone door will not budge, no matter how hard you push. There is no handle, and the glyphs seem to mock you.\"\n\nInstead of pushing the stone door when vault-open is false:\n\tsay \"You throw your weight against the stone door. It does not move at all.\"\n\nInstead of pulling the stone door when vault-open is false:\n\tsay \"There is nothing to grip. The stone door does not move.\"\n\nThe clay ocarina is an instrument in the Shrine. \"A clay ocarina rests on a flat stone.\"\nThe description of the clay ocarina is \"A palm-sized clay ocarina with four finger holes, glazed the color of the sea.\"\nThe difficulty of the clay ocarina is 1.\nThe correct tune of the clay ocarina is 2.\n\nThe reed pipe is an instrument.\nThe initial appearance of the reed pipe is \"A reed pipe lies wrapped in oilcloth beneath the keel.\"\nThe description of the reed pipe is \"A shepherd's reed pipe of seven hollow tubes, bound with waxed thread.\"\nThe difficulty of the reed pipe is 2.\nThe correct tune of the reed pipe is 3.\n\nThe silver flute is an instrument.\nThe initial appearance of the silver flute is \"A silver flute lies wrapped in cloth behind a loose stone.\"\nThe description of the silver flute is \"A slender silver flute, tarnished but sound. Delicate glyphs run along its length.\"\nThe difficulty of the silver flute is 3.\nThe correct tune of the silver flute is 1.\n\nThe brass dividers are a thing.\nThe initial appearance of the brass dividers is \"Something small and bright glints in the grass: a pair of brass dividers.\"\nThe description of the brass dividers is \"A cartographer's dividers, worn smooth where a hand once held them. A tiny letter M is scratched into one leg.\"\n\nThe worn songbook is in the Vault. \"A worn songbook lies on a stone shelf.\"\nThe description of the worn songbook is \"A small, hand-stitched songbook, water-stained at the edges. The first page bears a fisherman's mark, and the last song stops mid-line.\"\n\nThe glass bottle is a closed openable container. It is carried by Kael.\nThe description of the glass bottle is \"A small bottle of thick green glass, stoppered with wax.\"\nThe manuscript is in the glass bottle.\nThe description of the manuscript is \"A brittle sheet covered in dense, flowing script. It is clearly very old.\"\n\nCarry out taking the manuscript:\n\tnow manuscript-found is true.\n\nInstead of asking Kael for the glass bottle when Kael carries the glass bottle:\n\tif the attitude of Kael is not friendly:\n\t\tsay \"Kael will not even look at you.\";\n\totherwise if the affection of Kael is less than 7:\n\t\tsay \"Kael's hand closes over the bottle. 'That is private,' he says. 'Maybe when I know you better.'\";\n\totherwise:\n\t\tmove the glass bottle to the player;\n\t\tsay \"Kael hesitates, then unhooks the glass bottle from his belt. 'My father sealed this,' he says. 'I never learned to read what is inside, but I think you might.' He places it in your hands.\"\n\nInstead of showing the manuscript to Mira when the player carries the manuscript:\n\tif the attitude of Mira is not friendly:\n\t\tsay \"Mira will not even look at it.\";\n\totherwise if manuscript-shown is true:\n\t\tsay \"Mira has already studied the manuscript.\";\n\totherwise:\n\t\tnow manuscript-shown is true;\n\t\tsay \"Mira takes the manuscript with trembling fingers. 'I know this script,' she whispers. 'It is the old tongue of the island's first keepers. I can teach it to you, [address of Mira]. Ask me when you are ready: LEARN ANCIENT LANGUAGE.'\"\n\nReport examining the manuscript when ancient-level is 0:\n\tsay \"You cannot read a word of it. Perhaps Mira would recognize the script.\"\n\nReport examining the manuscript when ancient-level is at least 1:\n\tif manuscript-translated is false:\n\t\tnow manuscript-translated is true;\n\t\tincrease translations-done by 1;\n\tnow ancient-phrase-known is true;\n\tsay \"The old script resolves into words. It is a ritual instruction: 'Before the stone door in the ruins, speak these words: sael ruun varen.' You commit the phrase to memory.\"\n\nReport examining the stone tablet when ancient-level is at least 1 and tablet-translated is false:\n\tnow tablet-translated is true;\n\tincrease translations-done by 1;\n\tsay \"With the old tongue in your head, you read the faint lower lines at last: 'The sea road is guarded by speech, not by stone.'\"\n\nReport examining the logbook when ancient-level is at least 1 and logbook-translated is false:\n\tnow logbook-translated is true;\n\tincrease translations-done by 1;\n\tsay \"Between the entries you notice notes in the margin, written in the old tongue: a keeper copying the same carvings you saw in the cave, trying to remember something he had already forgotten.\"\n\nTo translate the cave wall:\n\tif ancient-level is at least 1 and wall-translated is false:\n\t\tnow wall-translated is true;\n\t\tincrease translations-done by 1;\n\t\tsay \"[paragraph break]Now that you know the old tongue, the lowest carvings are readable: 'We who stay become the island's memory. We who leave carry only names.'\"\n\nInstead of giving the brass dividers to Mira when the player carries the brass dividers and the attitude of Mira is friendly:\n\tmove the brass dividers to Mira;\n\tnow dividers-returned is true;\n\traise affection of Mira by 3;\n\tsay \"Mira takes the dividers as if they might break. 'I carried these across half the world,' she whispers. 'A little bird brought them to you?' She laughs, and her eyes shine. 'Thank you.'\";\n\tupdate familiarity of Mira.\n\nInstead of giving the worn songbook to Kael when the player carries the worn songbook and the attitude of Kael is friendly:\n\tmove the worn songbook to Kael;\n\tnow songbook-returned is true;\n\traise affection of Kael by 3;\n\tsay \"Kael opens the songbook with trembling hands. His eyes move down the page and stop. 'He wrote the ending after all,' he says, and his voice breaks. 'Thank you.'\";\n\tupdate familiarity of Kael.\n\nPart C - Debug and tests (remove before release)\n\nChecking mood is an action out of world.\nUnderstand \"mood\" as checking mood.\n\nCarry out checking mood:\n\tsay \"Mira: affection [affection of Mira], [attitude of Mira], progress [progress of Mira], romanced: [if Mira is romanced]yes[otherwise]no[end if].[line break]\";\n\tsay \"Kael: affection [affection of Kael], [attitude of Kael], progress [progress of Kael], romanced: [if Kael is romanced]yes[otherwise]no[end if].[line break]\";\n\tsay \"Tablet [if tablet-read is true]yes[otherwise]no[end if], logbook [if logbook-read is true]yes[otherwise]no[end if], cove [if cove-found is true]yes[otherwise]no[end if], compass [if compass-found is true]yes[otherwise]no[end if], page [if page-found is true]yes[otherwise]no[end if], collapse [if triangle-collapse is true]yes[otherwise]no[end if].\"\n\nTest mira-route with \"north / north / examine tablet / south / talk to mira / 2 / 1 / 1 / south / west / open chest / take key / east / east / unlock iron door with key / open iron door / north / take page / south / west / talk to kael / 2 / 1 / 2 / north / talk to mira / 1 / 2 / confess to mira / talk to mira / 1 / mood / south / east / down / sail away / yes\".\nTest kael-route with \"south / south / take compass / north / north / talk to kael / 2 / 1 / 1 / 1 / north / talk to mira / 2 / 1 / south / talk to kael / 2 / confess to kael / talk to kael / 1 / mood / east / down / sail away / yes\".\nTest triangle with \"take amulet / south / take shard / south / take compass / north / north / north / north / examine tablet / south / give amulet to mira / talk to mira / 2 / 1 / 1 / south / give shard to kael / talk to kael / 2 / 1 / 1 / 1 / 2 / west / open chest / take key / east / east / unlock iron door with key / open iron door / north / take page / south / west / north / talk to mira / 1 / 2 / mood / confess to mira / south / east / down / sail away / yes\".\nTest alone with \"talk to kael / 3 / 3 / 1 / east / down / sail away / yes\".\nTest lore-alone with \"north / north / examine tablet / south / examine wall / south / east / down / sail away / yes\".\nTest logbook-route with \"west / open chest / take key / east / east / unlock iron door with key / open iron door / north / examine logbook / south / down / sail away / yes\".\nTest hidden-cove with \"east / down / sail away / mood\".\nTest no-return with \"north / north / examine tablet / south / examine wall / south / east / down / sail away / no / mood / up / west\".\nTest gated with \"north / talk to mira / 2 / 1 / talk to mira / mood\".\nTest too-soon with \"north / talk to mira / 2 / confess to mira / mood\".\nTest bad-choices with \"north / talk to mira / 3 / 3 / mood\".\nTest nickname with \"north / talk to mira / 2 / 1 / mood\".\nTest ruins-route with \"south / take shard / north / give shard to kael / talk to kael / 2 / 1 / 1 / ask kael for bottle / open bottle / take manuscript / take amulet / north / give amulet to mira / talk to mira / 2 / 1 / show manuscript to mira / learn cartography / learn glyphs / learn ancient language / examine manuscript / examine wall / read signs / draw map / north / take ocarina / examine tablet / read signs / draw map / south / learn glyphs / learn ancient language / south / draw map / west / draw map / take pipe / read signs / open chest / take key / east / east / draw map / unlock iron door with key / open iron door / north / draw map / read signs / take flute / examine logbook / south / down / draw map / up / west / south / draw map / north / learn music / learn music / learn music / north / learn cartography / learn cartography / learn glyphs / learn ancient language / skills / north / west / play ocarina / 2 / play pipe / 3 / play flute / 1 / take dividers / east / east / examine door / say sael ruun varen / east / take songbook / west / west / south / give dividers to mira / south / give songbook to kael / mood / east / down / sail away / yes\".\nTest lesson-locked with \"north / talk to mira / 2 / 1 / learn cartography / skills\".\nTest hidden-things with \"learn cartography / draw map / play ocarina / say sael ruun varen\".","attribution":"Past chat","category":"memory","retrieval_origin":"pca","type":"grouped_webpages"}}],"model_slug":"gpt-6-mini","parent_id":"9db2b8d6-7380-4077-ad8c-def9eb50cb35"}
```

## user — 2026-12-14T23:42:44Z

- Message ID: `bbb2170a-dabc-484f-a354-852d2a926bc1`
- Node ID: `bbb2170a-dabc-484f-a354-852d2a926bc1`
- Parent: `aa91a587-150b-49e0-aabd-6dfd5180c4c0`
- Children: `cdf8d635-efbb-4a03-b0bd-ee63ba086adb`

### Original author object

```json
{"role":"user","name":null}
```

### Content part 1

```text
Dlaczego nie mogę wkleić całego kodu na raz?
```

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"model_slug":"auto","image_results":[]}
```

## assistant — 2026-12-14T23:42:45Z

- Message ID: `cdf8d635-efbb-4a03-b0bd-ee63ba086adb`
- Node ID: `cdf8d635-efbb-4a03-b0bd-ee63ba086adb`
- Parent: `bbb2170a-dabc-484f-a354-852d2a926bc1`
- Children: `bbb21353-776b-4f99-b9d2-a4fbbe31416f`

### Original author object

```json
{"role":"assistant","name":null}
```

### Content part 1

```text
Najprawdopodobniej kod przekracza limit długości pojedynczej wiadomości albo aplikacja Android ma problem z obsługą bardzo dużego schowka.

Możemy to obejść na kilka sposobów:

1. **Podziel kod na części** – np. Part A, Part B, Part C. Wysyłaj je kolejno.
2. **Wyślij plik `.txt` lub `.ni`** – to najlepsze rozwiązanie przy dużym projekcie Inform 7.
3. **Wyślij plik `.zip`** – jeśli masz projekt zapisany w folderze.

**Polecam plik `.ni`** (źródło Inform 7). Dzięki temu zachowamy formatowanie i nie zgubimy fragmentów kodu.

Po otrzymaniu wszystkich części nie zacznę zmian, dopóki nie potwierdzę, że mam kompletny kod.
```

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"content_references":[],"view_state":{},"resolved_model_slug":"gpt-6-mini","model_slug":"gpt-6-mini","parent_id":"8f1a0698-292c-4782-a279-d3b56274182a"}
```

## user — 2026-12-14T23:43:27Z

- Message ID: `bbb21353-776b-4f99-b9d2-a4fbbe31416f`
- Node ID: `bbb21353-776b-4f99-b9d2-a4fbbe31416f`
- Parent: `cdf8d635-efbb-4a03-b0bd-ee63ba086adb`
- Children: `d7b3287b-bf01-426b-a621-bebbdd394ce6`

### Original author object

```json
{"role":"user","name":null}
```

### Content part 1

```text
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

Cartography-level is a number that varies. Cartography-level is 0.
Glyph-level is a number that varies. Glyph-level is 0.
Ancient-level is a number that varies. Ancient-level is 0.
Music-level is a number that varies. Music-level is 0.
Rooms-charted is a number that varies. Rooms-charted is 0.
Glyphs-read is a number that varies. Glyphs-read is 0.
Translations-done is a number that varies. Translations-done is 0.

Manuscript-found is a truth state that varies. Manuscript-found is false.
Manuscript-shown is a truth state that varies. Manuscript-shown is false.
Ancient-phrase-known is a truth state that varies. Ancient-phrase-known is false.
Ruins-door-revealed is a truth state that varies. Ruins-door-revealed is false.
Vault-open is a truth state that varies. Vault-open is false.
Tune-menu-open is a truth state that varies. Tune-menu-open is false.
Dividers-delivered is a truth state that varies. Dividers-delivered is false.
Dividers-returned is a truth state that varies. Dividers-returned is false.
Songbook-returned is a truth state that varies. Songbook-returned is false.
Tablet-translated is a truth state that varies. Tablet-translated is false.
Wall-translated is a truth state that varies. Wall-translated is false.
Logbook-translated is a truth state that varies. Logbook-translated is false.
Manuscript-translated is a truth state that varies. Manuscript-translated is false.

An instrument is a kind of thing.
A thing has a number called difficulty.
A thing has a number called correct tune.
The tune instrument is a thing that varies.

A room can be charted or uncharted. A room is usually uncharted.
A room can be carved or bare. A room is usually bare.
A room can be deciphered or undeciphered. A room is usually undeciphered.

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

Check picking when the talk stage of the talk partner is 0 and tune-menu-open is false:
	say "There is nothing to choose right now." instead.

Check picking when the number understood is less than 1 or the number understood is greater than 3:
	say "Choose 1, 2 or 3." instead.

[ Runs after the reaction text from part B. It records the finished tier and moves on
  to the next one if its condition is met, otherwise it ends the conversation. ]
To finish the dialogue step:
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

Last carry out picking rule:
	if tune-menu-open is true:
		now tune-menu-open is false;
	otherwise:
		finish the dialogue step.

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
			end the story finally saying "Mirabel stands beside you in the boat, the sailcloth map folded against her heart.[if dividers-returned is true] Her old brass dividers hang at her belt.[end if] Behind you, the island's forgetting loosens its grip, and for the first time in years she remembers every name she ever knew.";
		otherwise:
			end the story finally saying "You and Mira sail away together. Behind you, the curse fades, though some of what she lost will never come back.";
	otherwise if Kael is romanced:
		if Kael is fulfilled:
			end the story finally saying "Kael plays the finished song as the cove slips away behind you.[if songbook-returned is true] The songbook lies open on his knee, its last page finally complete.[end if] By the time the shore is a thin line, he has stopped trying to remember the missing verse, because you have given it a new ending.";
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
The Shrine is north of the Cave. "Moss covers a ring of standing stones. A stone tablet leans against the largest one. Paths lead west into a grove and east toward broken walls."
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
		say "Spirals and wavy lines wind across the stone. They mean nothing to you yet.";
	translate the cave wall.

The wooden boat is in the Cove. It is scenery.
The description of the wooden boat is "A small wooden boat, patched but sound. Its oars are neatly stowed."

Instead of giving the weathered compass to Kael:
	say "Better to tell Kael where you found it first. Try talking to him."

Instead of giving the torn journal page to Mira:
	say "Mira should hear where you found it first. Try talking to her."

Mira is a woman in the Cave.
The description of Mira is "A white-haired woman with ink-stained fingers. She studies the cave wall as if it might answer back."

Kael is a man in the Beach.
The description of Kael is "A black-haired man with golden eyes and tanned skin. He wears a shell necklace and carries a staff in one hand and an instrument in the other. A small glass bottle hangs at his belt, stoppered with wax."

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
			say "Mira kneels and spreads a scrap of sailcloth across the floor. 'You found something in the lighthouse,' she says, studying you. 'I have been copying these symbols for weeks. Tell me abo
```

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"model_slug":"auto","image_results":[]}
```

## assistant — 2026-12-14T23:43:30Z

- Message ID: `d7b3287b-bf01-426b-a621-bebbdd394ce6`
- Node ID: `d7b3287b-bf01-426b-a621-bebbdd394ce6`
- Parent: `bbb21353-776b-4f99-b9d2-a4fbbe31416f`
- Children: `c0a4501f-f9ad-4d43-8d66-f16ee42b8b68`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"reasoning_recap","content":"Worked for a couple of seconds"}
```

### Other original content fields

```json
{"content_type":"reasoning_recap","content":"Worked for a couple of seconds"}
```

### Original message metadata

```json
{"resolved_model_slug":"gpt-6-mini","model_slug":"gpt-6-mini","parent_id":"d700ac3e-03fb-4006-87b5-69890d5ec31b"}
```

## assistant — 2026-12-14T23:43:30Z

- Message ID: `c0a4501f-f9ad-4d43-8d66-f16ee42b8b68`
- Node ID: `c0a4501f-f9ad-4d43-8d66-f16ee42b8b68`
- Parent: `d7b3287b-bf01-426b-a621-bebbdd394ce6`
- Children: `bbb215f2-ac5a-426c-b1ea-982ca8c79b04`

### Original author object

```json
{"role":"assistant","name":null}
```

### Content part 1

````text
Otrzymałem początek kodu `The Lost Island`. Niestety wiadomość została ucięta w środku sekcji 9 – przy dialogu Miry:

```inform7
'You found something in the lighthouse,' she says, studying you. 'I have been copying these symbols for weeks. Tell me abo
```

Nie mam jeszcze całego źródła, więc nie będę wprowadzał zmian na podstawie niekompletnego kodu.

**Kontynuuj wklejanie od miejsca, w którym wiadomość się urwała.** Możesz wysłać kilka kolejnych części. Poczekam na wszystkie, a po ostatniej napisz `KONIEC KODU`.

Wtedy najpierw sprawdzę kompletność i zależności między przedmiotami, dialogami oraz zakończeniami, a dopiero później przygotuję zmiany.
````

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"content_references":[{"type":"client_defined_widget","alt":null,"prompt_text":null}],"view_state":{},"resolved_model_slug":"gpt-6-mini","code_blocks":{"0":{"id":"az0n0a","edited":false,"previewable":false,"preview_language":null}},"model_slug":"gpt-6-mini","parent_id":"d7b3287b-bf01-426b-a621-bebbdd394ce6"}
```

## user — 2026-12-14T23:45:08Z

- Message ID: `bbb215f2-ac5a-426c-b1ea-982ca8c79b04`
- Node ID: `bbb215f2-ac5a-426c-b1ea-982ca8c79b04`
- Parent: `c0a4501f-f9ad-4d43-8d66-f16ee42b8b68`
- Children: `252a6e2f-a0ff-4e9e-84b7-0c395e4b9523`

### Original author object

```json
{"role":"user","name":null}
```

### Content part 1

```text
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
		show the teaching hint for Mira;
	otherwise if P is Kael:
		if Kael is fulfilled:
			say "Kael smiles at you over his instrument. 'Whenever you are ready, [address of Kael].'";
		otherwise:
			say "Kael grins. 'Come find me when you have a new story, [address of Kael].'";
			show the waiting hint for Kael;
			if the affection of Kael is at least 8 and Kael is unromanced:
				say " Maybe it is time to tell him how you feel. (Try CONFESS TO KAEL.)";
		show the teaching hint for Kael.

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

Section 13 - Lessons, skills and practice

[ Skills are taught once affection reaches 6.
  Mira teaches cartography, glyph reading and the ancient language.
  Kael teaches music (clay ocarina, reed pipe, silver flute).
  Mastering all three of Mira's skills reveals the stone door in the Ruins. ]

Learning is an action applying to one topic.
Understand "learn [text]" as learning.
Understand "study [text]" as learning.

Carry out learning:
	if the player's command includes "cartography" or the player's command includes "map" or the player's command includes "maps":
		run the cartography lesson;
	otherwise if the player's command includes "glyph" or the player's command includes "glyphs" or the player's command includes "signs":
		run the glyph lesson;
	otherwise if the player's command includes "ancient" or the player's command includes "language" or the player's command includes "tongue":
		run the ancient lesson;
	otherwise if the player's command includes "music" or the player's command includes "ocarina" or the player's command includes "pipe" or the player's command includes "flute" or the player's command includes "instrument":
		run the music lesson;
	otherwise:
		say "You could learn cartography, glyph reading, the ancient language or music, if the right person were willing to teach you."

To run the cartography lesson:
	if Mira is not in the location:
		say "Only Mira can teach you cartography, and she is not here.";
	otherwise if the attitude of Mira is not friendly:
		say "Mira will not teach you anything right now.";
	otherwise if the affection of Mira is less than 6:
		say "'Perhaps when we know each other better,' Mira says. She does not trust you with her craft yet.";
	otherwise if cartography-level is 0:
		now cartography-level is 1;
		say "Mira unrolls a scrap of vellum and shows you how to read a coastline: scale, bearing, the way a shore lies against the sea. 'Now practice,' she says. 'Use DRAW MAP in places you have not charted. A good map shows what the eye misses.'";
	otherwise if cartography-level is 1:
		if rooms-charted is less than 4:
			say "'You need more practice before I show you more,' Mira says. 'Chart at least four places with DRAW MAP.' (Charted so far: [rooms-charted].)";
		otherwise:
			now cartography-level is 2;
			say "Mira corrects your lines with a steady hand. 'Better,' she says. 'You are beginning to see the island as a whole.'";
	otherwise if cartography-level is 2:
		if rooms-charted is less than 8:
			say "'Not yet,' Mira says. 'Chart at least eight places before we continue.' (Charted so far: [rooms-charted].)";
		otherwise:
			now cartography-level is 3;
			say "Mira smiles, truly smiles. 'There is nothing more I can teach you about maps. You see what I see.'";
			settle the ruins door;
	otherwise:
		say "There is nothing left that Mira can teach you about maps."

To run the glyph lesson:
	if Mira is not in the location:
		say "Only Mira can teach you to read the old signs, and she is not here.";
	otherwise if the attitude of Mira is not friendly:
		say "Mira will not teach you anything right now.";
	otherwise if the affection of Mira is less than 6:
		say "'Perhaps when we know each other better,' Mira says. She does not trust you with her craft yet.";
	otherwise if glyph-level is 0:
		now glyph-level is 1;
		say "Mira shows you how to read the carved signs: the spiral for beginnings, the wave for passage, the bar for warning. 'Use READ SIGNS where something has been carved,' she says. 'The old carvers loved to hide things in their marks.'";
	otherwise if glyph-level is 1:
		if glyphs-read is less than 2:
			say "'Read more carvings first,' Mira says. 'Two places at least.' (Read so far: [glyphs-read].)";
		otherwise:
			now glyph-level is 2;
			say "Mira traces a faint pattern with one finger. 'Some marks only show themselves once you know how to look. Go back to the places you could not fully read.'";
	otherwise if glyph-level is 2:
		if glyphs-read is less than 4:
			say "'Read more carvings first,' Mira says. 'Four places at least.' (Read so far: [glyphs-read].)";
		otherwise:
			now glyph-level is 3;
			say "Mira nods slowly. 'You read the old signs better than I do now. There is nothing left to teach.'";
			settle the ruins door;
	otherwise:
		say "There is nothing left that Mira can teach you about the signs."

To run the ancient lesson:
	if Mira is not in the location:
		say "Only Mira can teach you the ancient language, and she is not here.";
	otherwise if the attitude of Mira is not friendly:
		say "Mira will not teach you anything right now.";
	otherwise if the affection of Mira is less than 6:
		say "'Perhaps when we know each other better,' Mira says. She d
```

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"model_slug":"auto","image_results":[]}
```

## assistant — 2026-12-14T23:45:09Z

- Message ID: `252a6e2f-a0ff-4e9e-84b7-0c395e4b9523`
- Node ID: `252a6e2f-a0ff-4e9e-84b7-0c395e4b9523`
- Parent: `bbb215f2-ac5a-426c-b1ea-982ca8c79b04`
- Children: `7b27ac0f-2b04-4390-8105-c500cef7d086`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"reasoning_recap","content":"Worked for a couple of seconds"}
```

### Other original content fields

```json
{"content_type":"reasoning_recap","content":"Worked for a couple of seconds"}
```

### Original message metadata

```json
{"resolved_model_slug":"gpt-6-mini","model_slug":"gpt-6-mini","parent_id":"1e36b98f-bf6c-4152-9063-606da6cccc2e"}
```

## assistant — 2026-12-14T23:45:09Z

- Message ID: `7b27ac0f-2b04-4390-8105-c500cef7d086`
- Node ID: `7b27ac0f-2b04-4390-8105-c500cef7d086`
- Parent: `252a6e2f-a0ff-4e9e-84b7-0c395e4b9523`
- Children: ``
- Current node: `true`

### Original author object

```json
{"role":"assistant","name":null}
```

### Content part 1

````text
Otrzymałem kolejną część. Sekcje 9–12 są kompletne, a sekcja 13 została ponownie ucięta w trakcie `run the ancient lesson`:

```inform7
otherwise if the affection of Mira is less than 6:
    say "'Perhaps when we know each other better,' Mira says. She d
```

Wklej następną część, zaczynając dokładnie od tego miejsca.

Mam już ważną informację dotyczącą fabuły: dialog Kaela o rybaku i Miry o latarniku pozostawimy bez zmian. Nie będę ich modyfikował podczas dodawania wspomnień.

Czekam na dalszy ciąg.
````

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"content_references":[{"type":"client_defined_widget","alt":null,"prompt_text":null}],"view_state":{},"resolved_model_slug":"gpt-6-mini","code_blocks":{"0":{"id":"8laxmv","edited":false,"previewable":false,"preview_language":null}},"model_slug":"gpt-6-mini","parent_id":"252a6e2f-a0ff-4e9e-84b7-0c395e4b9523"}
```


