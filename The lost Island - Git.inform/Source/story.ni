"The Lost Island" by Adri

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

  DIALOGUE AUTHORING
  - Edit openings in Table of Dialogue Openings, and choice labels, replies
    and outcomes in Table of Dialogue Choices (Section 3A). The generic
    rules in Section 4 read those tables. See Documentation/DIALOGUE_AUTHORING.md.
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
First-playthrough-complete is a truth state that varies. First-playthrough-complete is false.
Second-playthrough is a truth state that varies. Second-playthrough is false.	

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

[ Audit remediation v1.5.0 (REL-01): the rule below is the single lower-bound
  path for affection. Positive changes still go through raise affection, which
  caps at 10; negative ones now stop at 0. ]
To lower affection of (P - a person) by (N - a number):
	decrease the affection of P by N;
	if the affection of P is less than 0:
		now the affection of P is 0.

To drain (R - a person) because of (P - a person):
	if R is unromanced and the affection of R is greater than 0:
		decrease the affection of R by 1;
		if R is unwarned:
			now R is warned;
			say "[paragraph break][R] glances your way and says nothing. Something between you has cooled a little."

To settle the love triangle:
	if triangle-collapse is false and Mira is unromanced and Kael is unromanced:
		if the affection of Mira is at least 10 and the affection of Kael is at least 10:
[ Audit remediation v1.4.0 (DLG-03): collapse turns both away, so it also
  closes any conversation that was in progress. No further numbered replies
  are accepted; the next TALK TO gets the hostile idle line. ]
			now triangle-collapse is true;
			now the attitude of Mira is hostile;
			now the attitude of Kael is hostile;
			now the talk stage of Mira is 0;
			now the talk stage of Kael is 0;
			now tune-menu-open is false;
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

Section 3A - Dialogue data, choices and tracking

[ DIALOGUE DATA IS EDITED HERE
  - Table of Dialogue Openings: the paragraph which opens each tier, plus
    whether one reply ends that tier.
  - Table of Dialogue Choices: option label, reply, affection change, and
    any cove reveal, fulfilment, or special effect for every numbered reply.
  A positive affection change raises affection through the normal capped
  rule; a negative one lowers it. The generic picking rule in Section 4
  reads these rows, so there are no separate per-choice reaction rules. ]

A dialogue outcome is a kind of value. The dialogue outcomes are ordinary and compass-gift.

[ DLG-02 v1.8.0: tiers 1-5 are all-answers tiers again and tier 6 stays
  single-choice. Inside a tier, an answer whose affection change is negative
  is optional; every other available answer is still required. Once all
  required answers are chosen the tier finishes even if no optional answer was
  taken. Any dialogue menu also offers option 0, which leaves the conversation
  without losing chosen answers or progress. ]

Table of Dialogue Openings
opening speaker (a person)	opening tier (a number)	opening text (text)	single choice tier (a truth state)
Mira	1	"Mira looks up. 'You're finally awake, [address of Mira].'"	false
Mira	2	"Mira turns back to the wall and traces a symbol with one finger. 'Strange. I have not talked to anyone in a long while.'"	false
Mira	3	"Mira looks up from the wall as you approach. 'You have been to the shrine, [address of Mira]. What did the tablet say?'"	false
Mira	4	"Mira kneels and spreads a scrap of sailcloth across the floor. 'You found something in the lighthouse,' she says, studying you. 'I have been copying these symbols for weeks. Tell me about it.'"	false
Mira	5	"Mira keeps her eyes on the sailcloth. 'You have been spending time with the musician on the beach.'"	false
Mira	6	"Mira takes your hands in front of the wall. 'I remembered something this morning,' she says, breathless. 'My name. It is Mirabel.'"	true
Kael	1	"The man plucks a string on his instrument. 'So, stranger. What brings you to my beach?'"	false
Kael	2	"The man sits on a rock, tuning his instrument. 'You look like someone with questions.'"	false
Kael	3	"Kael looks out at the sea. 'Sooner or later everyone wants off this island. Have you thought about leaving?'"	false
Kael	4	"Kael stops playing. 'You have been to the tide channel,' he says slowly. 'Did you find a compass there? My father's?'"	false
Kael	5	"Kael watches the cave entrance. 'You have been to see the woman in the cave,' he says, lightly. Too lightly."	false
Kael	6	"Kael sits with you on the sand at dusk, his instrument across his knees. 'My father wrote me a song before he left,' he says. 'I never learned the ending. I want you to hear what I remember.'"	true

Table of Dialogue Choices
dialogue person (a person)	tier number (a number)	choice number (a number)	choice text (text)	reply text (text)	affection change (a number)	reveals cove (a truth state)	fulfils speaker (a truth state)	special effect (a dialogue outcome)	special reply text (text)	choice available (a truth state)	choice chosen (a truth state)
Mira	1	1	"Ask about the island."	"'This island is cursed,' she says quietly. 'Everyone who stays forgets who they were.'"	1	false	false	ordinary	""	true	false
Mira	1	2	"Compliment her work."	"She smiles, caught off guard. 'Nobody ever notices.'"	2	false	false	ordinary	""	true	false
Mira	1	3	"Who are you?"	"'Mira,' she replies. 'At least, that's what people call me. I cannot remember whether it was ever longer than that.'"	0	false	false	ordinary	""	true	false
Mira	1	4	"Stay silent."	"She shrugs and turns back to the wall."	-1	false	false	ordinary	""	true	false
Mira	2	1	"Offer to help her decipher the wall."	"'Really?' She hands you a piece of charcoal. 'Start with the left column.'"	2	false	false	ordinary	""	true	false
Mira	2	2	"Ask about her past."	"'I was a cartographer,' she says. 'I think. It is hard to remember.'"	1	false	false	ordinary	""	true	false
Mira	2	3	"Tease her about the curse."	"'Funny,' she says flatly."	-1	false	false	ordinary	""	true	false
Mira	3	1	"Tell her the whole warning."	"She listens without interrupting, then lets out a slow breath. 'Those who stay forget themselves. So I am running out of time.' She looks at you differently now."	2	false	false	ordinary	""	true	false
Mira	3	2	"Say it was only moss and cracks."	"She raises an eyebrow. 'Cracks do not make a person go pale.' You have lost a little of her trust."	-1	false	false	ordinary	""	true	false
Mira	3	3	"Suggest she read it herself."	"'I would rather hear it from you,' she says, a little shyly. 'I trust your eyes more than mine.'"	1	false	false	ordinary	""	true	false
Mira	4	1	"Tell her about the lighthouse."	"'A lighthouse,' she breathes. She presses the page against her sailcloth, and the missing line of the map snaps into place. 'The spiral ends in a cove below the Cliff. A hidden path starts at the edge, where the wind goes quiet.'"	3	true	false	ordinary	""	true	false
Mira	4	2	"Ask her to read the page with you."	"'Read it with me,' she says, and together you piece it out: the keeper hid a boat in a cove below the Cliff, reached by a path that starts where the wind goes quiet."	2	true	false	ordinary	""	true	false
Mira	4	3	"Keep the page to yourself."	"Her face closes like a door. 'Then keep your secrets.'"	-2	false	false	ordinary	""	true	false
Mira	5	1	"Say he is only a friend."	"'Only a friend,' she repeats, and something in her shoulders eases. 'Good. I did not like how that felt.'"	2	false	false	ordinary	""	true	false
Mira	5	2	"Ask what she remembers of her past."	"She hesitates. 'I was a cartographer. I mapped these coasts. I remember the ink, but not my own face.' She smiles faintly. 'It helps to say it out loud.'"	3	false	false	ordinary	""	true	false
Mira	5	3	"Say it is none of her business."	"'Of course,' she says coldly. 'It is none of my business.'"	-2	false	false	ordinary	""	true	false
Mira	6	1	"Say her name back to her."	"'Mirabel,' you say. She laughs, shakily, and tears spill over. 'Nobody has said it in so long.'"	0	false	true	ordinary	""	true	false
Mira	6	2	"Tell her you will go wherever the boat goes."	"'Then we go together,' she whispers, resting her forehead against yours. 'Wherever the boat goes.'"	0	false	true	ordinary	""	true	false
Mira	6	3	"Say you need a little more time."	"She nods, though something dims behind her eyes. 'I understand. I will wait.'"	0	false	false	ordinary	""	true	false
Kael	1	1	"Admit you remember nothing."	"'Then we have something in common,' he says, and the grin softens."	1	false	false	ordinary	""	true	false
Kael	1	2	"Praise his music."	"He laughs, surprised and pleased. 'Most people just ask me to stop.'"	2	false	false	ordinary	""	true	false
Kael	1	3	"Who are you?"	"'Kael,' he replies with a friendly grin. 'Just Kael.'"	0	false	false	ordinary	""	true	false
Kael	1	4	"Ask him to leave you alone."	"He shrugs and strums something low and mournful."	-1	false	false	ordinary	""	true	false
Kael	2	1	"Ask him to teach you a song."	"He places your fingers on the strings. 'Slowly. Let the sound find you.'"	2	false	false	ordinary	""	true	false
Kael	2	2	"Ask about his staff."	"'It was my father's,' he says. 'It points to the sea when I am lost.'"	1	false	false	ordinary	""	true	false
Kael	2	3	"Ask why he lives on the island."	"He shrugs. 'The island is home. That's reason enough.'"	-1	false	false	ordinary	""	true	false
Kael	3	1	"Say you would leave with him."	"He stops playing. 'Then listen,' he says in a low voice. 'There is a boat hidden in a cove below the Cliff. The path starts behind the rocks at the edge. Not many people know.'"	2	true	false	ordinary	""	true	false
Kael	3	2	"Say you are not ready to decide."	"'Fair enough,' he says. 'The tide will wait.'"	1	false	false	ordinary	""	true	false
Kael	3	3	"Say you will go alone."	"He nods slowly, hiding something behind the smile. 'Of course.'"	-2	false	false	ordinary	""	true	false
Kael	4	1	"Give him the compass."	"'Under the sand of the tide channel,' you tell him. He closes his eyes. 'Then it is still there. Thank you.'"	1	false	false	compass-gift	"Kael takes the compass as if it might break. His thumb finds the scratched initials on its back. 'The sea gives and takes,' he whispers. 'Thank you.'"	true	false
Kael	4	2	"Ask what it meant to his father."	"'He said a compass does not tell you where to go,' Kael says. 'Only where you are. He never knew the difference.'"	2	false	false	ordinary	""	true	false
Kael	4	3	"Say you want to keep it for now."	"His smile goes thin. 'Keep it, then,' he says, and plays a sharp, bitter chord."	-2	false	false	ordinary	""	true	false
Kael	5	1	"Say she is only a friend."	"'A friend,' he says. The tension leaves his shoulders. 'Good. Then I have no reason to be foolish.'"	2	false	false	ordinary	""	true	false
Kael	5	2	"Ask him to tell you about his father."	"He sets the instrument down. 'He was a fisherman. He sang while he mended nets, and he stopped when he started forgetting my name.' His voice cracks on the last word."	3	false	false	ordinary	""	true	false
Kael	5	3	"Tell him he sounds jealous."	"His smile slips. 'Jealous? Of a woman who talks to walls?' But his playing falters, and you know you struck true."	-1	false	false	ordinary	""	true	false
Kael	6	1	"Ask him to play it."	"He plays the melody slowly, stopping where his memory fails. You listen until the last note fades, and he does not look away."	0	false	true	ordinary	""	true	false
Kael	6	2	"Offer to hum along."	"You hum what you heard, and Kael's eyes widen. He finds the missing phrase beneath your voice. 'There it is,' he breathes."	0	false	true	ordinary	""	true	false
Kael	6	3	"Say you need a little more time."	"He nods slowly. 'Of course. The tide will wait.' But the song stays unfinished."	0	false	false	ordinary	""	true	false

To decide whether tier (T - a number) is a single-choice tier for (P - a person):
	repeat through the Table of Dialogue Openings:
		if opening speaker entry is P and opening tier entry is T and single choice tier entry is true:
			decide yes;
	decide no.


To mark dialogue choice (N - a number) as chosen for (P - a person) at tier (T - a number):
	repeat through the Table of Dialogue Choices:
		if dialogue person entry is P and tier number entry is T and choice number entry is N:
			now choice chosen entry is true.


To decide what number is the number of required dialogue choices for (P - a person) at tier (T - a number):
	let total be 0;
	repeat through the Table of Dialogue Choices:
		if dialogue person entry is P and tier number entry is T and choice available entry is true and affection change entry is at least 0:
			increase total by 1;
	decide on total.


To decide what number is the number of chosen required dialogue choices for (P - a person) at tier (T - a number):
	let total be 0;
	repeat through the Table of Dialogue Choices:
		if dialogue person entry is P and tier number entry is T and choice available entry is true and choice chosen entry is true and affection change entry is at least 0:
			increase total by 1;
	decide on total.


To decide whether all required dialogue choices are complete for (P - a person) at tier (T - a number):
	let required count be the number of required dialogue choices for P at tier T;
	let chosen count be the number of chosen required dialogue choices for P at tier T;
	if required count is greater than 0 and chosen count is required count:
		decide yes;
	decide no.

To decide whether (P - a person) has unfinished dialogue choices at tier (T - a number):
	if tier T is a single-choice tier for P:
		decide no;
	repeat through the Table of Dialogue Choices:
		if dialogue person entry is P and tier number entry is T and choice available entry is true and choice chosen entry is false and affection change entry is at least 0:
			decide yes;
	decide no.

To decide what number is the next dialogue tier for (P - a person):
	let earlier tier be 0;
	repeat with N running from 1 to the progress of P:
		if earlier tier is 0:
			if P has unfinished dialogue choices at tier N:
				now earlier tier is N;
	if earlier tier is greater than 0:
		decide on earlier tier;
	decide on the progress of P plus 1.

To decide what number is the highest current dialogue choice number:
	let T be the talk stage of the talk partner;
	let highest be 0;
	repeat through the Table of Dialogue Choices:
		if dialogue person entry is the talk partner and tier number entry is T and choice number entry is greater than highest:
			now highest is choice number entry;
	decide on highest.

To unlock dialogue choice (N - a number) for (P - a person) at tier (T - a number):
	repeat through the Table of Dialogue Choices:
		if dialogue person entry is P and tier number entry is T and choice number entry is N:
			now choice available entry is true.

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
	say "[The talk partner] is waiting for your answer. Type the number of your choice, or 0 to leave the conversation." instead.

[ A talk starts at the next unfinished tier if it is open. ]
Carry out chatting:
	now the talk partner is the noun;
	let T be the next dialogue tier for the noun;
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
	say "You can't just walk away mid-conversation. Type the number of your choice, or 0 to leave it for now." instead.

Check picking when the talk stage of the talk partner is 0 and tune-menu-open is false:
	say "There is nothing to choose right now." instead.

Check picking when the number understood is less than 0:
	say "Choose a valid dialogue option." instead.

[ 0 is the leave-the-conversation option in a dialogue menu, never a tune. ]
Check picking when the number understood is 0 and tune-menu-open is true:
	say "Choose a valid dialogue option." instead.

[ Dialogue has no fixed four-option limit: every positive number is checked
  against the Table of Dialogue Choices. The tune menu keeps its old bounds. ]
Check picking when tune-menu-open is true and the number understood is greater than 4:
	say "Choose a valid dialogue option." instead.

[ With 1-4 the old bounds still apply. Above 4, accept a number only when a
  dialogue row with that number exists; otherwise report the old invalid-range text. ]
Check picking when tune-menu-open is false and the talk stage of the talk partner is not 0 and the number understood is greater than 4 and the number understood is greater than the highest current dialogue choice number:
	say "Choose a valid dialogue option." instead.

[ Runs after the reply and outcome have been read from Table of Dialogue Choices.
  It records the finished tier and moves on to the next one if its condition is
  met, otherwise it ends the conversation. ]
[ Audit remediation v1.3.0 (DLG-01): choosing the tier-6 "need more time" reply
  fulfils nothing. Do not consume that final tier: show the farewell, keep the
  tier open and let a later TALK TO reopen it. Once option 1 or 2 fulfils the
  speaker, the tier completes and the progress advances as before. ]
To finish the dialogue step:
	if the talk stage of the talk partner is greater than the progress of the talk partner:
		now the progress of the talk partner is the talk stage of the talk partner;
	update familiarity of the talk partner;
	if the talk partner is unfulfilled and the talk stage of the talk partner is the last stage of the talk partner and tier (talk stage of the talk partner) is a single-choice tier for the talk partner:
		now the progress of the talk partner is the talk stage of the talk partner minus 1;
		now the talk stage of the talk partner is 0;
		say "[paragraph break]";
		show the farewell for the talk partner;
	otherwise:
		let T be the next dialogue tier for the talk partner;
		if tier T is open for the talk partner:
			now the talk stage of the talk partner is T;
			say "[paragraph break]";
			show the menu for the talk partner;
		otherwise:
			now the talk stage of the talk partner is 0;
			say "[paragraph break]";
			show the farewell for the talk partner.

[ Audit remediation v1.1.0 (MUS-01): this dialogue check used to start with
	"if tune-menu-open is true: rule succeeds;". In a check rulebook a
	successful rule ends the action before its carry out rules run, so every
	valid tune number was swallowed. Restricting the whole check to dialogue
	lets tune picks reach their carry out rule, print feedback and reset the
	menu flag in the last carry out picking rule. ]
Check picking when tune-menu-open is false and the number understood is greater than 0:
	if the talk stage of the talk partner is 0:
		say "You are not currently in a conversation." instead;
	let current person be the talk partner;
	let current tier be the talk stage of the current person;
	let selected choice be the number understood;
	let choice is available be false;
	let choice was chosen be false;
	repeat through the Table of Dialogue Choices:
		if dialogue person entry is current person and tier number entry is current tier and choice number entry is selected choice:
			if choice available entry is true:
				now choice is available is true;
			if choice chosen entry is true:
				now choice was chosen is true;
	if choice is available is false:
		say "That dialogue option is not available." instead;
	if choice was chosen is true:
		say "You have already discussed that. Choose another option." instead.
Carry out picking when the talk stage of the talk partner is not 0 and tune-menu-open is false:
	let P be the talk partner;
	let T be the talk stage of P;
	repeat through the Table of Dialogue Choices:
		if dialogue person entry is P and tier number entry is T and choice number entry is the number understood:
			if special effect entry is compass-gift and the player carries the weathered compass:
				move the weathered compass to P;
				say "[special reply text entry][line break]";
				raise affection of P by (affection change entry plus 2);
			otherwise:
				say "[reply text entry][line break]";
				if affection change entry is greater than 0:
					raise affection of P by affection change entry;
				otherwise if affection change entry is less than 0:
					lower affection of P by (0 minus affection change entry);
			if reveals cove entry is true:
				reveal the hidden path;
			if fulfils speaker entry is true:
				now P is fulfilled.

Last carry out picking rule:
	if tune-menu-open is true:
		now tune-menu-open is false;
	otherwise if the number understood is 0:
		now the talk stage of the talk partner is 0;
		say "[paragraph break]You leave the conversation for now. You can return to it with TALK TO [the talk partner].";
	otherwise if triangle-collapse is true:
		say "[paragraph break]";
		show the cold shoulder for the talk partner;
	otherwise:
		let P be the talk partner;
		let T be the talk stage of P;
		mark dialogue choice number understood as chosen for P at tier T;
		if tier T is a single-choice tier for P:
			finish the dialogue step;
		otherwise if all required dialogue choices are complete for P at tier T:
			finish the dialogue step;
		otherwise:
			say "[paragraph break]";
			show the menu for P.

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
[ Audit remediation v1.0.0 (END-01..03). There is one conclusion phrase only.
  Collapse is terminal and takes priority over NG+. The two romantic outcomes
  are terminal. A first solo departure begins NG+ once; every later departure,
  solo or romantic, ends the story instead of returning to the prompt. ]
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
	otherwise if second-playthrough is false:
		begin the second playthrough;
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
Understand "woman" or "the woman" as Mira.
The description of Mira is "A white-haired woman with ink-stained fingers. She studies the cave wall as if it might answer back."

Kael is a man in the Beach.
Understand "man" or "the man" or "man with instrument" or "the man with the instrument" as Kael.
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
	The printed name of Mira is "the woman".
	The printed name of Kael is "the man with the instrument".

Section 9 - Menus (rendered from the dialogue tables)

To show the menu for (P - a person):
	let T be the talk stage of P;
	repeat through the Table of Dialogue Openings:
		if opening speaker entry is P and opening tier entry is T:
			say "[opening text entry][paragraph break]";
	let option list started be false;
	repeat through the Table of Dialogue Choices:
		if dialogue person entry is P and tier number entry is T and choice available entry is true:
			if option list started is true:
				say "[line break]";
			otherwise:
				now option list started is true;
			say "[choice number entry]. [choice text entry]";
			if affection change entry is less than 0:
				say " (optional)";
	if option list started is true:
		say "[line break]";
	say "0. Leave the conversation.";
	show dialogue progress for P at tier T.

To show dialogue progress for (P - a person) at tier (T - a number):
	if tier T is a single-choice tier for P:
		say "[paragraph break]Choose one option to conclude this conversation.";
	otherwise:
		let total be the number of required dialogue choices for P at tier T;
		let completed be the number of chosen required dialogue choices for P at tier T;
		say "[paragraph break][completed]/[total] - Tier progress.";
		let discussion-list-started be false;
		repeat through the Table of Dialogue Choices:
			if dialogue person entry is P and tier number entry is T and choice available entry is true and choice chosen entry is true:
				if discussion-list-started is true:
					say ", ";
				otherwise:
					say "[line break]Already discussed: ";
					now discussion-list-started is true;
				say "[choice number entry]";
		if discussion-list-started is false:
			say "[line break]Already discussed: none.";
			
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

Section 11 - Mira's confession reply

[ Choice replies and outcomes for Mira now live in the Table of Dialogue Choices. ]

Report confessing when the noun is Mira:
	say "Mira takes your hand. 'I feel the same, [address of Mira],' she says.";
	show the rival reaction for Mira.

Section 12 - Kael's confession reply

[ Choice replies and outcomes for Kael now live in the Table of Dialogue Choices. ]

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
		say "Beneath the moss, the standing stones carry the same signs, arranged in a ring. They describe an old rite performed by the island's first keepers, though much of the meaning has been worn away. (Places read: [glyphs-read].)";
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

[ Audit remediation v1.2.0 (PAR-01): Standard Rules map SAY, SHOUT and SPEAK
  onto ANSWER. That synonym won the unaddressed phrase before this action.
  Clear the SAY and SPEAK command words, then declare only the grammar this
  game needs. SHOUT and ANSWER keep their Standard Rules behaviour. ]
Understand the commands "say" and "speak" as something new.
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

Section 15 - Expansion new places and things

The Shrine is carved. The Cave is carved. The Wreck is carved. The Lighthouse is carved. The Ruins are carved.

The Grove is west of the Shrine. "Tall pines lean together over a carpet of needles. A small blue songbird watches you from a low branch."
To say vault door description:
	if vault-open is true:
		say ", open to the dark";
	otherwise:
		say ", sealed".
The Ruins are east of the Shrine. "Broken walls and fallen pillars lie scattered across the clearing.[if ruins-door-revealed is true] A great stone door stands in the one wall that remains whole[vault door description].[otherwise] There is nothing here but rubble and the wind.[end if] A path leads back west to the shrine."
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

[ =====================================================
  STAGE 2 - SECOND PLAYTHROUGH
  BLOCK 1: paste as a new section directly above "Part C - Debug and tests".
  BLOCK 2: paste at the very end of the file (debug and tests).
  The two flag lines and the change to "To conclude the story" are
  described in the chat message, not in this file.
  ===================================================== ]

[ ---------- BLOCK 1 ---------- ]

Section 16 - Second playthrough

[ What is reset: relationship progress and the NPCs' memory of the player.
  What is kept: inventory, items held by NPCs, memory flags, skill levels,
  practice counters, translated texts, and everything the player knows about the island. ]

To reset relationships of (P - a person):
	repeat through the Table of Dialogue Choices:
		if dialogue person entry is P:
			now choice chosen entry is false;
	now affection of P is 0;
	now attitude of P is friendly;
	now P is unromanced;
	now P is unfamiliar;
	now P is unwarned;
	now P is unfulfilled;
	now talk stage of P is 0;
	now progress of P is 0;
	now drain level of P is 0.

To begin the second playthrough:
	now first-playthrough-complete is true;
	now second-playthrough is true;
	reset relationships of Mira;
	reset relationships of Kael;
	now triangle-collapse is false;
	now final-warning-given is false;
	now manuscript-shown is false;
	now tune-menu-open is false;
	now the talk partner is Mira;
	move Mira to the Cave;
	move Kael to the Beach;
	move the player to the Beach;
	say "[paragraph break]The boat should have carried you home. Instead, the water folds back on itself, the horizon slips sideways, and the oars turn heavy in your hands. When the dizziness passes, you are lying on cold pebbles, with gulls wheeling overhead and the same grey tide at your feet.[paragraph break]You remember everything. Every conversation, every gift, every lesson. But when you sit up and look along the beach, the man with the instrument glances at you the way one looks at a stranger, and from the cave comes the faint scratch of charcoal on stone. Neither of them knows your name. You will have to earn it again.[paragraph break]";
	try looking.


[ The conclusion is defined once, in Section 7. A first solo departure
  calls the second-playthrough transition from there. ]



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
[ ---------- BLOCK 2 ---------- ]

Checking cycle is an action out of world.
Understand "cycle" as checking cycle.

Carry out checking cycle:
	say "First playthrough complete: [if first-playthrough-complete is true]yes[otherwise]no[end if]. Second playthrough: [if second-playthrough is true]yes[otherwise]no[end if]."

Test second-cycle with "north / north / examine tablet / south / examine wall / south / east / down / sail away / yes / cycle / mood / memories / skills".
Test second-cycle-ends with "north / north / examine tablet / south / examine wall / south / east / down / sail away / yes / east / down / sail away / yes".
Test second-cycle-items with "south / take shard / north / give shard to kael / memories / north / north / examine tablet / south / examine wall / south / east / down / sail away / yes / memories / mood / talk to kael".
