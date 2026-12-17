# Audyt kodu Inform 7 (10)

- Conversation ID: `6b2174c2-b780-83ed-b71f-7c88a6ca7c31`
- Source file: `conversations-002.json`
- Created (UTC): `2026-12-15T17:11:31Z`
- Updated (UTC): `2026-12-15T20:42:25Z`
- Current node: `f1c2c306-dbaf-4baf-9bda-b27463b7b070`
- Category: `PEWNA`

Węzły są wypisane w kolejności z mapowania źródłowego. Relacje `parent`/`children` zachowują rozgałęzienia; pustych węzłów nie pominięto.

## Węzeł strukturalny `4652f166-7395-4506-83eb-34c006a87308` (bez wiadomości)

- Parent: ``
- Children: `05d914db-aeb9-4740-85ac-eb27bd46ea57`

## assistant — 2026-12-15T17:11:17Z

- Message ID: `05d914db-aeb9-4740-85ac-eb27bd46ea57`
- Node ID: `05d914db-aeb9-4740-85ac-eb27bd46ea57`
- Parent: `4652f166-7395-4506-83eb-34c006a87308`
- Children: `d9e52ff3-89a6-467d-8b2b-366b2db6a317`

### Original author object

```json
{"role":"assistant","name":null}
```

### Content part 1

```text
Otrzymałem również **v7**. Aktualna lista archiwum wygląda teraz tak:

<badge color="success">7 wersji zebranych</badge>

| Wersja | Status |
|---|---|
| v1 | Otrzymana |
| v2 | Otrzymana |
| v3 | Otrzymana |
| v4 | Otrzymana |
| v5 | Otrzymana |
| v6 | Otrzymana |
| v7 | Otrzymana |

V7 jest istotnym etapem rozwoju gry. Zawiera m.in.:
- sześć poziomów dialogów z warunkami odblokowania;
- system rywalizacji między Mirą i Kaelem;
- znajomość postaci i przydomki;
- ukryty Cove, Lighthouse i dodatkowe przedmioty;
- rozbudowane zakończenia zależne od relacji.

**Nie zmieniamy treści żadnej wersji.** Wszystkie siedem zapisujemy jako historyczne kopie w `Archive\Claude\Versions`, poza aktywnym projektem Inform 7.

Na razie mamy komplet v1–v7 w rozmowie, ale pliki nie zostały jeszcze utworzone ani dodane do Git.
```

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"content_references":[],"view_state":{},"resolved_model_slug":"gpt-6-mini","model_slug":"gpt-6-mini","branching_from_conversation_title":"Audyt kodu Inform 7 (9)"}
```

## user — 2026-12-15T17:11:34Z

- Message ID: `d9e52ff3-89a6-467d-8b2b-366b2db6a317`
- Node ID: `d9e52ff3-89a6-467d-8b2b-366b2db6a317`
- Parent: `05d914db-aeb9-4740-85ac-eb27bd46ea57`
- Children: `a4e93556-14ed-4f32-a60d-af2aae892470`

### Original author object

```json
{"role":"user","name":null}
```

### Content part 1

```text
v8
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

## assistant — 2026-12-15T17:11:41Z

- Message ID: `a4e93556-14ed-4f32-a60d-af2aae892470`
- Node ID: `a4e93556-14ed-4f32-a60d-af2aae892470`
- Parent: `d9e52ff3-89a6-467d-8b2b-366b2db6a317`
- Children: `58f8aa2d-3971-4642-88bd-32a67012d1c9`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"thoughts","thoughts":[{"summary":"Updating archive","content":"I’m adding version 8 to the archive. I’m still noticing the earlier gap around version 3, so I’ll preserve the versions currently available without inventing anything missing or altering the pasted code.","chunks":[],"finished":true},{"summary":"Updated archive","content":"","chunks":[],"finished":true}],"source_analysis_msg_id":"25fe370f-1e62-4699-96ae-d54d60e6b215"}
```

### Other original content fields

```json
{"content_type":"thoughts","thoughts":[{"summary":"Updating archive","content":"I’m adding version 8 to the archive. I’m still noticing the earlier gap around version 3, so I’ll preserve the versions currently available without inventing anything missing or altering the pasted code.","chunks":[],"finished":true},{"summary":"Updated archive","content":"","chunks":[],"finished":true}],"source_analysis_msg_id":"25fe370f-1e62-4699-96ae-d54d60e6b215"}
```

### Original message metadata

```json
{"tool_icons":[],"content_references":[],"resolved_model_slug":"gpt-6-mini","model_slug":"gpt-6-mini","parent_id":"25fe370f-1e62-4699-96ae-d54d60e6b215"}
```

## assistant — 2026-12-15T17:11:43Z

- Message ID: `58f8aa2d-3971-4642-88bd-32a67012d1c9`
- Node ID: `58f8aa2d-3971-4642-88bd-32a67012d1c9`
- Parent: `a4e93556-14ed-4f32-a60d-af2aae892470`
- Children: `4646c7d0-c532-4d49-9a3f-2b43485b19ff`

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
{"resolved_model_slug":"gpt-6-mini","model_slug":"gpt-6-mini","parent_id":"a4e93556-14ed-4f32-a60d-af2aae892470"}
```

## assistant — 2026-12-15T17:11:43Z

- Message ID: `4646c7d0-c532-4d49-9a3f-2b43485b19ff`
- Node ID: `4646c7d0-c532-4d49-9a3f-2b43485b19ff`
- Parent: `58f8aa2d-3971-4642-88bd-32a67012d1c9`
- Children: `4bb17ef4-fe9d-468b-afbb-b45f7cf3b551`

### Original author object

```json
{"role":"assistant","name":null}
```

### Content part 1

```text
**v8 otrzymana w całości.** Dopisuję ją do listy historycznych wersji kodu „The Lost Island”.

Aktualna lista wersji do archiwizacji:

- v1
- v2
- v3 — brak
- v4
- v5
- v6
- v7
- v8

Wersje zachowujemy jako osobne pliki `.ni`, bez poprawiania kodu i bez umieszczania ich wewnątrz aktywnego projektu `.inform`.

**Jedna kwestia pozostaje otwarta: czy masz jeszcze v3, czy archiwizujemy wersje bez niej?**
```

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"content_references":[],"view_state":{},"resolved_model_slug":"gpt-6-mini","model_slug":"gpt-6-mini","parent_id":"58f8aa2d-3971-4642-88bd-32a67012d1c9"}
```

## user — 2026-12-15T17:11:57Z

- Message ID: `4bb17ef4-fe9d-468b-afbb-b45f7cf3b551`
- Node ID: `4bb17ef4-fe9d-468b-afbb-b45f7cf3b551`
- Parent: `4646c7d0-c532-4d49-9a3f-2b43485b19ff`
- Children: `4ff54c54-0dfd-49e6-9c6a-7f3c13174b14`

### Original author object

```json
{"role":"user","name":null}
```

### Content part 1

```text
v9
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

[ Memory flags: unlocked once, never reset between playthroughs. ]
The amulet-memory-unlocked is a truth state that varies.
The sea-glass-memory-unlocked is a truth state that varies.
The dividers-memory-unlocked is a truth state that varies.
The songbook-memory-unlocked is a truth state that varies.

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

The silver amulet is in the Shrine. "A silver amulet glints in the moss at the foot of the largest stone."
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

[ One-time memories unlocked by gifts. ]
To recall the amulet memory:
	if amulet-memory-unlocked is false:
		now amulet-memory-unlocked is true;
		say "[paragraph break]Mira turns the silver amulet over in her fingers. For a moment, her expression changes. 'Someone once fastened something like this around my neck,' she says quietly. 'I remember the warmth of their hands. Not the face, though. That part is gone.'"

To recall the sea-glass memory:
	if sea-glass-memory-unlocked is false:
		now sea-glass-memory-unlocked is true;
		say "[paragraph break]Kael rolls the green shard between his fingers. His gaze drifts towards the sea. 'I used to collect pieces like this with someone,' he says. 'There was a little girl who always chose the green ones. I can almost hear her laughing.' He shakes his head. 'Strange. I cannot remember her face.'"

To recall the dividers memory:
	if dividers-memory-unlocked is false:
		now dividers-memory-unlocked is true;
		say "[paragraph break]Mira studies the brass dividers. 'I remember learning to draw maps when I was very young,' she says. 'Someone showed me how to measure distances and draw coastlines. I can still remember the feeling of trying to make every line perfect.' She pauses, then smiles faintly. 'I wish I could remember more.'"

To recall the songbook memory:
	if songbook-memory-unlocked is false:
		now songbook-memory-unlocked is true;
		say "[paragraph break]Kael turns the pages slowly. A few notes escape his lips before he realises he is humming. 'I know this melody,' he whispers. 'I heard it when I was little. Someone used to play it...' He falls silent, trying to catch the memory. 'I cannot remember who, or where.'"

To show the gift reaction for (P - a person):
	if P is Mira:
		say "Mira takes the silver amulet, turning it over in careful hands. 'I have not seen one of these in years,' she says softly. 'Thank you.'";
		recall the amulet memory;
	otherwise if P is Kael:
		say "Kael takes the sea-glass shard and holds it up to the light. 'The sea gives and takes,' he says, smiling. 'Thank you for this.'";
		recall the sea-glass memory.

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

The brass dividers are in the Lighthouse.
The initial appearance of the brass dividers is "A pair of brass dividers lies in the dust beneath the window."
The description of the brass dividers is "A cartographer's dividers, worn smooth where a hand once held them. A tiny letter M is scratched into one leg."

The worn songbook is in the Ruins. "A worn songbook lies half-buried in the rubble, its pages stiff with damp."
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
	say "Mira takes the dividers as if they might break. 'I carried these across half the world,' she whispers. 'Where did you find these?' She laughs, and her eyes shine. 'Thank you.'";
	recall the dividers memory;
	update familiarity of Mira.

Instead of giving the worn songbook to Kael when the player carries the worn songbook and the attitude of Kael is friendly:
	move the worn songbook to Kael;
	now songbook-returned is true;
	raise affection of Kael by 3;
	say "Kael opens the songbook with trembling hands. His eyes move down the page and stop. 'He wrote the ending after all,' he says, and his voice breaks. 'Thank you.'";
	recall the songbook memory;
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
Test triangle with "south / take shard / south / take compass / north / north / north / north / take amulet / examine tablet / south / give amulet to mira / talk to mira / 2 / 1 / 1 / south / give shard to kael / talk to kael / 2 / 1 / 1 / 1 / 2 / west / open chest / take key / east / east / unlock iron door with key / open iron door / north / take page / south / west / north / talk to mira / 1 / 2 / mood / confess to mira / south / east / down / sail away / yes".
Test alone with "talk to kael / 3 / 3 / 1 / east / down / sail away / yes".
Test lore-alone with "north / north / examine tablet / south / examine wall / south / east / down / sail away / yes".
Test logbook-route with "west / open chest / take key / east / east / unlock iron door with key / open iron door / north / examine logbook / south / down / sail away / yes".
Test hidden-cove with "east / down / sail away / mood".
Test no-return with "north / north / examine tablet / south / examine wall / south / east / down / sail away / no / mood / up / west".
Test gated with "north / talk to mira / 2 / 1 / talk to mira / mood".
Test too-soon with "north / talk to mira / 2 / confess to mira / mood".
Test bad-choices with "north / talk to mira / 3 / 3 / mood".
Test nickname with "north / talk to mira / 2 / 1 / mood".
Test ruins-route with "south / take shard / north / give shard to kael / talk to kael / 2 / 1 / 1 / ask kael for bottle / open bottle / take manuscript / north / north / take amulet / take ocarina / south / give amulet to mira / talk to mira / 2 / 1 / show manuscript to mira / learn cartography / learn glyphs / learn ancient language / examine manuscript / examine wall / read signs / draw map / north / examine tablet / read signs / draw map / south / learn glyphs / learn ancient language / south / draw map / west / draw map / take pipe / read signs / open chest / take key / east / east / draw map / unlock iron door with key / open iron door / north / draw map / read signs / take flute / take dividers / examine logbook / south / down / draw map / up / west / south / draw map / north / learn music / learn music / learn music / north / learn cartography / learn cartography / learn glyphs / learn ancient language / skills / north / west / play ocarina / 2 / play pipe / 3 / play flute / 1 / east / east / take songbook / examine door / say sael ruun varen / east / west / west / south / give dividers to mira / south / give songbook to kael / mood / east / down / sail away / yes".
Test lesson-locked with "north / talk to mira / 2 / 1 / learn cartography / skills".
Test hidden-things with "learn cartography / draw map / play ocarina / say sael ruun varen".

Checking memories is an action out of world.
Understand "memories" as checking memories.

Carry out checking memories:
	say "Amulet memory: [if amulet-memory-unlocked is true]unlocked[otherwise]locked[end if]. Sea-glass memory: [if sea-glass-memory-unlocked is true]unlocked[otherwise]locked[end if]. Dividers memory: [if dividers-memory-unlocked is true]unlocked[otherwise]locked[end if]. Songbook memory: [if songbook-memory-unlocked is true]unlocked[otherwise]locked[end if]."

Test memory-amulet with "north / north / take amulet / south / give amulet to mira / memories / mood".
Test memory-shard with "south / take shard / north / give shard to kael / memories / mood".
Test memory-dividers with "west / open chest / take key / east / east / unlock iron door with key / open iron door / north / take dividers / south / west / north / give dividers to mira / memories / mood".
Test memory-songbook with "north / north / east / take songbook / west / south / south / give songbook to kael / memories / mood".
```

### Other original content fields

```json
{"content_type":"text"}
```

## user — 2026-12-15T17:12:35Z

- Message ID: `4ff54c54-0dfd-49e6-9c6a-7f3c13174b14`
- Node ID: `4ff54c54-0dfd-49e6-9c6a-7f3c13174b14`
- Parent: `4bb17ef4-fe9d-468b-afbb-b45f7cf3b551`
- Children: `5e86c9cb-61d4-4ea3-927b-e391d458c803`

### Original author object

```json
{"role":"user","name":null}
```

### Content part 1

```text
mam v3
```

### Other original content fields

```json
{"content_type":"text"}
```

## assistant — 2026-12-15T17:12:36Z

- Message ID: `5e86c9cb-61d4-4ea3-927b-e391d458c803`
- Node ID: `5e86c9cb-61d4-4ea3-927b-e391d458c803`
- Parent: `4ff54c54-0dfd-49e6-9c6a-7f3c13174b14`
- Children: `6aa5a6aa-ccac-4aca-b295-b444306da3da`

### Original author object

```json
{"role":"assistant","name":null}
```

### Content part 1

```text
Świetnie. W takim razie mamy już komplet wersji od **v1 do v9**, z jednym wyjątkiem: musimy jeszcze otrzymać samą treść v3.

Wklej tutaj v3 lub prześlij ją jako plik. Zachowam ją bez zmian jako `v3.ni`, tak samo jak pozostałe wersje.

Aktualna lista archiwum:

- v1, v2
- **v3 — czekam na kod**
- v4, v5, v6, v7, v8, v9

Wszystkie wersje będą osobnymi plikami w `Archive/Claude/Versions/`, poza aktywnym projektem `.inform`. Nie będę ich poprawiać ani ujednolicać.
```

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"content_references":[],"view_state":{},"resolved_model_slug":"gpt-6-mini","model_slug":"gpt-6-mini","parent_id":"0f3e0150-4fe3-44e4-8abd-65bb546937c3"}
```

## user — 2026-12-15T17:12:53Z

- Message ID: `6aa5a6aa-ccac-4aca-b295-b444306da3da`
- Node ID: `6aa5a6aa-ccac-4aca-b295-b444306da3da`
- Parent: `5e86c9cb-61d4-4ea3-927b-e391d458c803`
- Children: `8f7a1bac-e7c5-47a1-8b3b-b4d57f343a86`

### Original author object

```json
{"role":"user","name":null}
```

### Content part 1

```text
v3
"The Lost Island" by Your Name

[ =====================================================
  PART A - GENERIC RULES (work for ANY person)
  PART B - CONTENT (world and per-character texts)
  PART C - DEBUG AND TESTS
  The game no longer ends on its own. The player decides
  when to leave by typing SAIL AWAY in the Cove.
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

Section 2 - Talking (numbered choices)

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

[ Each character has three menus (chat 1, 2, 3). Later chats show a short line. ]
Carry out chatting:
	now the talk partner is the noun;
	increase the chat count of the noun by 1;
	if the chat count of the noun is less than 4:
		now the talk stage of the noun is the chat count of the noun;
	otherwise:
		now the talk stage of the noun is 0.

Before going when the talk stage of the talk partner is not 0:
	say "You can't just walk away mid-conversation. Type the number of your choice." instead.

Check picking when the talk stage of the talk partner is 0:
	say "There is nothing to choose right now." instead.

Check picking when the number understood is less than 1 or the number understood is greater than 3:
	say "Choose 1, 2 or 3." instead.

Last carry out picking rule:
	now the talk stage of the talk partner is 0.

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

Section 7 - Mira's dialogue

Report chatting when the noun is Mira:
	if the talk stage of Mira is 1:
		say "Mira looks up. 'You're finally awake.'[paragraph break]1. Ask about the island.[line break]2. Compliment her work.[line break]3. Stay silent.";
	otherwise if the talk stage of Mira is 2:
		say "'Back again?' Mira says, not unkindly.[paragraph break]1. Offer to help her decipher the wall.[line break]2. Ask about her past.[line break]3. Tease her about the curse.";
	otherwise if the talk stage of Mira is 3:
		say "Mira studies you for a long moment. 'I think the symbols form a map. Do you want to see?'[paragraph break]1. Say you would follow her anywhere.[line break]2. Ask her to explain it first.[line break]3. Say it is a waste of time.";
	otherwise:
		say "Mira smiles. 'I think we've said everything for now.'";
		if the affection of Mira is at least 6:
			say " Maybe it is time to tell her how you feel. (Try CONFESS TO MIRA.)"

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

Section 8 - Kael's dialogue

Report chatting when the noun is Kael:
	if the talk stage of Kael is 1:
		say "Kael plucks a string on his instrument. 'So, castaway. What brings you to my beach?'[paragraph break]1. Admit you remember nothing.[line break]2. Praise his music.[line break]3. Ask him to leave you alone.";
	otherwise if the talk stage of Kael is 2:
		say "Kael sits on a rock, tuning his instrument. 'You look like someone with questions.'[paragraph break]1. Ask him to teach you a song.[line break]2. Ask about his staff.[line break]3. Accuse him of knowing about the curse.";
	otherwise if the talk stage of Kael is 3:
		say "Kael looks out at the sea. 'The boat in the cove is the only way off. Have you thought about leaving?'[paragraph break]1. Say you would sail with him.[line break]2. Say you are not ready to decide.[line break]3. Say you will go alone.";
	otherwise:
		say "Kael grins. 'Come find me when you have a new story.'";
		if the affection of Kael is at least 6:
			say " Maybe it is time to tell him how you feel. (Try CONFESS TO KAEL.)"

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
	say "Mira: affection [affection of Mira], chats [chat count of Mira], romanced: [if Mira is romanced]yes[otherwise]no[end if].[line break]";
	say "Kael: affection [affection of Kael], chats [chat count of Kael], romanced: [if Kael is romanced]yes[otherwise]no[end if].[line break]";
	say "Tablet read: [if tablet-read is true]yes[otherwise]no[end if]."

Test mira-route with "take amulet / north / talk to mira / 2 / talk to mira / 1 / talk to mira / 1 / give amulet to mira / mood / confess to mira / south / east / down / sail away / yes".
Test kael-route with "south / take glass / north / talk to kael / 2 / talk to kael / 1 / talk to kael / 1 / give glass to kael / mood / confess to kael / east / down / sail away / yes".
Test both-bad with "take amulet / north / talk to mira / 2 / talk to mira / 1 / talk to mira / 1 / give amulet to mira / confess to mira / south / south / take glass / north / talk to kael / 2 / talk to kael / 1 / talk to kael / 1 / give glass to kael / confess to kael / east / down / sail away / yes".
Test alone with "east / down / sail away / yes".
Test lore-alone with "north / north / examine tablet / south / south / east / down / sail away / yes".
Test no-return with "east / down / sail away / no / mood / up / west".
Test too-soon with "north / talk to mira / 2 / confess to mira / mood".
Test bad-choices with "north / talk to mira / 3 / talk to mira / 3 / talk to mira / 3 / mood".
```

### Other original content fields

```json
{"content_type":"text"}
```

## assistant — 2026-12-15T17:12:54Z

- Message ID: `8f7a1bac-e7c5-47a1-8b3b-b4d57f343a86`
- Node ID: `8f7a1bac-e7c5-47a1-8b3b-b4d57f343a86`
- Parent: `6aa5a6aa-ccac-4aca-b295-b444306da3da`
- Children: `be493cb2-d68f-4254-8c4c-3337d916b44a`

### Original author object

```json
{"role":"assistant","name":null}
```

### Content part 1

````text
v3 otrzymana w całości. Mamy teraz wszystkie wersje od **v1 do v9**.

Kompletne archiwum będzie zawierało:

```text
Archive/
└── Claude/
    └── Versions/
        ├── v1.ni
        ├── v2.ni
        ├── v3.ni
        ├── v4.ni
        ├── v5.ni
        ├── v6.ni
        ├── v7.ni
        ├── v8.ni
        └── v9.ni
```

**Zasady archiwizacji:**
- Każda wersja pozostaje osobnym plikiem.
- Kod zachowujemy dokładnie w postaci przesłanej przez Ciebie — bez poprawek i formatowania.
- Archiwum znajduje się poza aktywnym folderem `.inform`.
- Żadna wersja historyczna nie zastępuje aktualnego `story.ni`.

Ważne: na razie mamy komplet treści w rozmowie, ale pliki nie zostały jeszcze utworzone w Twoim repozytorium Git. Następnym krokiem będzie przygotowanie tych dziewięciu plików i dodanie ich do repozytorium jako osobnego commita.
````

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"content_references":[{"type":"client_defined_widget","alt":null,"prompt_text":null}],"view_state":{},"resolved_model_slug":"gpt-6-mini","code_blocks":{"0":{"id":"08hbdt","edited":false,"previewable":false,"preview_language":null}},"model_slug":"gpt-6-mini","parent_id":"9775b619-8c4d-4718-95c5-75c5d5c73d33"}
```

## user — 2026-12-15T17:13:43Z

- Message ID: `be493cb2-d68f-4254-8c4c-3337d916b44a`
- Node ID: `be493cb2-d68f-4254-8c4c-3337d916b44a`
- Parent: `8f7a1bac-e7c5-47a1-8b3b-b4d57f343a86`
- Children: `f1c2c306-dbaf-4baf-9bda-b27463b7b070`

### Original author object

```json
{"role":"user","name":null}
```

### Content part 1

```text
utwórz podsumowanie do nowego czatu bo ten osiągnął swój limit
```

### Other original content fields

```json
{"content_type":"text"}
```

## assistant — 2026-12-15T17:13:44Z

- Message ID: `f1c2c306-dbaf-4baf-9bda-b27463b7b070`
- Node ID: `f1c2c306-dbaf-4baf-9bda-b27463b7b070`
- Parent: `be493cb2-d68f-4254-8c4c-3337d916b44a`
- Children: ``
- Current node: `true`

### Original author object

```json
{"role":"assistant","name":null}
```

### Content part 1

````text
Poniżej masz podsumowanie do wklejenia w nowym czacie. Zawiera aktualny stan projektu, konfigurację Git oraz zadanie, na którym skończyliśmy.

<WritingBlock id="73184" variant="document"># The Lost Island – przekazanie pracy do nowego czatu

## 1. Cel projektu

Tworzę grę tekstową **The Lost Island** w Inform 7. Głównym asystentem programistycznym jest Claude.ai, ale korzystam również z ChatGPT, kiedy Claude osiąga limit użycia.

Ważne jest zachowanie historii kodu i unikanie sytuacji, w której jeden AI nadpisuje zmiany drugiego na podstawie nieaktualnej wersji.

## 2. Konfiguracja Git i GitHub

System: Windows 11.

Zainstalowane:
- Git for Windows – działa poprawnie.
- GitHub Desktop.
- Repozytorium opublikowane na GitHub jako **Private**.

Lokalna ścieżka repozytorium:

`C:\Users\Adrian\Documents\Inform\Projects\The lost Island - Git\`

Oryginalny projekt pozostaje nietknięty:

`C:\Users\Adrian\Documents\Inform\Projects\The lost Island.inform`

W repozytorium znajduje się:
- `.git`
- `.gitignore`
- `README.md`
- `The lost Island - Git.inform`
- `The lost Island - Git.materials`

W aktywnym projekcie kod znajduje się w:

`The lost Island - Git.inform\Source\story.ni`

`.gitignore` wyklucza m.in. foldery `Build` i `Index` oraz pliki generowane przez Inform 7.

Pierwszy commit:
`Initial commit - The Lost Island project`

Drugi commit:
`Add project README and development guidelines`

Repozytorium zostało opublikowane na GitHub i użytkownik potwierdził, że README jest widoczny.

## 3. Zasady współpracy z AI i Git

GitHub jest wspólnym źródłem prawdy dla Claude i ChatGPT.

Obowiązujące zasady:
1. Przed rozpoczęciem pracy AI musi sprawdzić aktualną wersję repozytorium.
2. Nie wolno pracować na nieaktualnej kopii kodu.
3. Nie wolno dopuścić do równoczesnej edycji `story.ni` przez Claude i ChatGPT.
4. Po zmianach należy sprawdzić diff.
5. Zmiany trzeba skompilować i przetestować w Inform 7.
6. Dopiero po weryfikacji należy wykonać commit i push.
7. `commit` zapisuje stan lokalnie, `push` wysyła go na GitHub.

Claude.ai ma już istniejący Project połączony z repozytorium GitHub.

ChatGPT ma być alternatywnym asystentem, gdy Claude nie może kontynuować pracy.

## 4. Aktualne zadanie – archiwizacja starych wersji Claude

Chcę dodać historyczne wersje kodu Claude do kontroli wersji Git.

Docelowa struktura:

```text
The lost Island - Git
├── Archive
│   └── Claude
│       └── Versions
│           ├── v1.ni
│           ├── v2.ni
│           ├── v3.ni
│           ├── v4.ni
│           ├── v5.ni
│           ├── v6.ni
│           ├── v7.ni
│           ├── v8.ni
│           └── v9.ni
├── The lost Island - Git.inform
│   └── Source
│       └── story.ni
└── README.md
```

**Wszystkie dziewięć wersji zostało już przesłanych w poprzednim czacie.**

Komplet:
- v1 – otrzymana
- v2 – otrzymana
- v3 – otrzymana w ostatniej wiadomości poprzedniego czatu
- v4 – otrzymana
- v5 – otrzymana
- v6 – otrzymana
- v7 – otrzymana
- v8 – otrzymana
- v9 – otrzymana

### Bardzo ważne zasady archiwizacji

- Każda wersja musi być osobnym plikiem `.ni`.
- Kod musi pozostać dokładnie taki, jak został przesłany.
- Nie poprawiać błędów.
- Nie formatować ani nie ujednolicać kodu.
- Nie usuwać komentarzy ani testów.
- Nie zmieniać nazw zmiennych, sekcji ani reguł.
- Nie umieszczać plików archiwalnych wewnątrz aktywnego folderu `.inform`.
- Archiwum ma służyć wyłącznie do odtwarzania historii rozwoju projektu.

**Nie utworzono jeszcze fizycznych plików archiwum.** Dotychczas wszystkie wersje zostały przesłane jako tekst w poprzednim czacie.

Nie należy twierdzić, że pliki już istnieją w repozytorium.

## 5. Co zawierają poszczególne wersje

Orientacyjny rozwój projektu:

- **v1:** podstawowy prototyp z Mirą, relacją, rozmowami, prezentem i zakończeniem.
- **v2:** uogólnienie mechaniki dla postaci, dodanie Kaela, Tidepools, prezentów i rywalizacji.
- **v3:** trzy etapy rozmów, system prezentów, wyznanie miłości, decyzja gracza o opuszczeniu wyspy, tablet i zakończenia dla Miry, Kaela oraz samotnego odejścia.
- **v4:** rozbudowane menu, Shrine, tablet, Cove, zakończenia i testy.
- **v5:** odkrywanie ukrytej Cove przez mapę Miry, wskazówkę Kaela lub tablet i ścianę jaskini.
- **v6:** system znajomości, przydomków i familiar/unfamiliar.
- **v7:** rozbudowany sześciopoziomowy system relacji i dialogów, rywalizacja, bramki fabularne, ukryta Cove i Lighthouse, różne zakończenia.
- **v8:** pełny rozbudowany kod z sześcioma tierami, relacjami, przydomkami, umiejętnościami, nauką, muzyką, ruinami, skarbcem, manuskryptem i innymi elementami.
- **v9:** kolejna rozbudowana wersja z sześcioma tierami, systemem relacji, rywalizacją, umiejętnościami, muzyką, ruinami, skarbcem, przedmiotami i testami.

To tylko opis orientacyjny. Nie wolno na jego podstawie rekonstruować zawartości plików.

## 6. Dodatkowy kontekst – Second Playthrough / NG+

W osobnym zadaniu rozwijany był system drugiego przejścia gry.

Założenia:
- relacje z Mirą i Kaelem resetują się;
- NPC nie pamiętają gracza;
- gracz zachowuje wiedzę, przedmioty i umiejętności;
- NPC zachowują przedmioty otrzymane od gracza;
- niektóre odblokowane wspomnienia pozostają aktywne.

Claude przygotował Stage 2 Fix. Został zauważony potencjalny błąd kolejności warunków w `To conclude the story`: warunek `triangle-collapse` powinien być sprawdzany przed warunkiem uruchamiającym drugie przejście. W przeciwnym razie zakończenie trójkąta miłosnego może zostać przechwycone przez warunek NG+.

To zadanie jest oddzielne od aktualnej archiwizacji. Nie wracaj do niego, dopóki użytkownik o to nie poprosi.

## 7. Pierwsze zadanie w nowym czacie

Kontynuuj od archiwizacji.

Najpierw ustal, czy masz dostęp do treści dziewięciu wersji z poprzedniego czatu. Jeśli nie, nie próbuj ich odtwarzać na podstawie opisów. Trzeba będzie odzyskać treści z plików lub poprosić użytkownika o ich ponowne przesłanie.

Następnie:
1. Przygotuj dziewięć osobnych plików `v1.ni`–`v9.ni`.
2. Zachowaj oryginalną treść każdej wersji.
3. Udostępnij użytkownikowi pliki w sposób umożliwiający umieszczenie ich w lokalnym repozytorium.
4. Przeprowadź użytkownika krok po kroku przez dodanie folderu `Archive/Claude/Versions` do GitHub Desktop.
5. Użytkownik sprawdzi zmiany.
6. Wykona commit, np. `Archive Claude source versions v1-v9`.
7. Wykona push do GitHub.

Nie zmieniaj aktywnego `story.ni`.

## 8. Preferowany sposób prowadzenia pracy

- Rozmawiaj po polsku.
- Instrukcje podawaj krok po kroku.
- Przy pracy z kodem wskazuj dokładne miejsce zmian.
- Nie zakładaj, że użytkownik wykonał daną czynność, dopóki tego nie potwierdzi.
- Nie wykonuj niezamówionych zmian.
- Nie twierdź, że kod się kompiluje lub działa, jeśli nie został rzeczywiście przetestowany.
- Zachowuj ostrożność przy operacjach Git, aby nie utracić aktualnych zmian.
- Nie mieszaj wersji archiwalnych z aktywnym projektem.</WritingBlock>

W nowym czacie wklej powyższe podsumowanie. Najważniejsze: **nie zaczynaj odtwarzać plików v1–v9 z opisów** — ich oryginalna treść musi zostać zachowana.
````

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"content_references":[{"type":"client_defined_widget","alt":null,"prompt_text":null}],"view_state":{},"resolved_model_slug":"gpt-6-mini","code_blocks":{"0":{"id":"t4sxzz","edited":false,"previewable":false,"preview_language":null}},"model_slug":"gpt-6-mini","parent_id":"9882d125-f7e9-40e6-90ed-07fa7e65f16a"}
```


