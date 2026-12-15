[ =====================================================
  STAGE 2 FIX
  Replace the WHOLE phrase "To conclude the story" (Section 7)
  and the WHOLE phrase "To begin the second playthrough" (Section 16)
  with the two phrases below. Nothing else changes.
  ===================================================== ]

To conclude the story:
	if second-playthrough is false and Mira is unromanced and Kael is unromanced:
		begin the second playthrough;
	otherwise if triangle-collapse is true:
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

To begin the second playthrough:
	if triangle-collapse is true:
		say "At the cove, you wait for someone to come, and no one does. Mira and Kael have each learned what the other meant to you, and neither forgives it. You row away alone, and the island's silence follows you across the water.";
	otherwise if tablet-read is true or logbook-read is true:
		say "You leave the island alone, carrying its warning.";
	otherwise:
		say "You leave the island alone.";
	say "[paragraph break]The boat should have carried you home. Instead, the water folds back on itself, the horizon slips sideways, and the oars turn heavy in your hands. When the dizziness passes, you are lying on cold pebbles, with gulls wheeling overhead and the same grey tide at your feet.[paragraph break]You remember everything. Every conversation, every gift, every lesson. But when you sit up and look along the beach, the man with the instrument glances at you the way one looks at a stranger, and from the cave comes the faint scratch of charcoal on stone. Neither of them knows your name. You will have to earn it again.[paragraph break]";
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
	move the player to the Beach.
