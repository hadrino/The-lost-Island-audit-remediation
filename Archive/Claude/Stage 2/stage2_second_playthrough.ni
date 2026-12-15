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
	now the affection of P is 0;
	now the attitude of P is friendly;
	now P is unromanced;
	now P is unfamiliar;
	now P is unwarned;
	now P is unfulfilled;
	now the talk stage of P is 0;
	now the progress of P is 0;
	now the drain level of P is 0.

To begin the second playthrough:
	if triangle-collapse is true:
		say "At the cove, you wait for someone to come, and no one does. Mira and Kael have each learned what the other meant to you, and neither forgives it. You row away alone, and the island's silence follows you across the water.";
	otherwise if tablet-read is true or logbook-read is true:
		say "You leave the island alone, carrying its warning.";
	otherwise:
		say "You leave the island alone.";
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

[ ---------- BLOCK 2 ---------- ]

Checking cycle is an action out of world.
Understand "cycle" as checking cycle.

Carry out checking cycle:
	say "First playthrough complete: [if first-playthrough-complete is true]yes[otherwise]no[end if]. Second playthrough: [if second-playthrough is true]yes[otherwise]no[end if]."

Test second-cycle with "north / north / examine tablet / south / examine wall / south / east / down / sail away / yes / cycle / mood / memories / skills".
Test second-cycle-ends with "north / north / examine tablet / south / examine wall / south / east / down / sail away / yes / east / down / sail away / yes".
Test second-cycle-items with "south / take shard / north / give shard to kael / memories / north / north / examine tablet / south / examine wall / south / east / down / sail away / yes / memories / mood / talk to kael".
