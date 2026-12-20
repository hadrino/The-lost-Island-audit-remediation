# The Lost Island - Dialogue Overview

A read-only reading copy of the numbered dialogue. Edit Dialogue/dialogue_workbook.xlsx instead, then regenerate this file with python Tools/dialogue_workbook.py export.

Answers with a negative affection change are optional: they are marked (optional), can still be chosen, but do not have to be chosen to finish the tier. Every dialogue menu in the game also offers 0. Leave the conversation.; a later TALK TO resumes the same tier. Tier 6 stays single-choice.

## Tier index

| Speaker | Tier | Options | Finishes when |
|---|---:|---:|---|
| Mira | 1 | 4 | all required answers are chosen (3 required, 1 optional) |
| Mira | 2 | 3 | all required answers are chosen (2 required, 1 optional) |
| Mira | 3 | 3 | all required answers are chosen (2 required, 1 optional) |
| Mira | 4 | 3 | all required answers are chosen (2 required, 1 optional) |
| Mira | 5 | 3 | all required answers are chosen (2 required, 1 optional) |
| Mira | 6 | 3 | one answer is chosen |
| Kael | 1 | 4 | all required answers are chosen (3 required, 1 optional) |
| Kael | 2 | 3 | all required answers are chosen (2 required, 1 optional) |
| Kael | 3 | 3 | all required answers are chosen (2 required, 1 optional) |
| Kael | 4 | 3 | all required answers are chosen (2 required, 1 optional) |
| Kael | 5 | 3 | all required answers are chosen (2 required, 1 optional) |
| Kael | 6 | 3 | one answer is chosen |

---

## Mira

### Mira - Tier 1

> **Opening**
> Mira looks up. 'You're finally awake, [address of Mira].'

*Tier rule: all required answers must be chosen to finish this tier (3 required, 1 optional). Optional answers are marked (optional) and may be skipped.*

#### 1. Ask about the island.

> 'This island is cursed,' she says quietly. 'Everyone who stays forgets who they were.'

*Outcome:* Affection +1.

#### 2. Compliment her work.

> She smiles, caught off guard. 'Nobody ever notices.'

*Outcome:* Affection +2.

#### 3. Who are you?

> 'Mira,' she replies. 'At least, that's what people call me. I cannot remember whether it was ever longer than that.'

*Outcome:* no state change.

#### 4. Stay silent. (optional)

> She shrugs and turns back to the wall.

*Outcome:* Affection -1.

### Mira - Tier 2

> **Opening**
> Mira turns back to the wall and traces a symbol with one finger. 'Strange. I have not talked to anyone in a long while.'

*Tier rule: all required answers must be chosen to finish this tier (2 required, 1 optional). Optional answers are marked (optional) and may be skipped.*

#### 1. Offer to help her decipher the wall.

> 'Really?' She hands you a piece of charcoal. 'Start with the left column.'

*Outcome:* Affection +2.

#### 2. Ask about her past.

> 'I was a cartographer,' she says. 'I think. It is hard to remember.'

*Outcome:* Affection +1.

#### 3. Tease her about the curse. (optional)

> 'Funny,' she says flatly.

*Outcome:* Affection -1.

### Mira - Tier 3

> **Opening**
> Mira looks up from the wall as you approach. 'You have been to the shrine, [address of Mira]. What did the tablet say?'

*Tier rule: all required answers must be chosen to finish this tier (2 required, 1 optional). Optional answers are marked (optional) and may be skipped.*

#### 1. Tell her the whole warning.

> She listens without interrupting, then lets out a slow breath. 'Those who stay forget themselves. So I am running out of time.' She looks at you differently now.

*Outcome:* Affection +2.

#### 2. Say it was only moss and cracks. (optional)

> She raises an eyebrow. 'Cracks do not make a person go pale.' You have lost a little of her trust.

*Outcome:* Affection -1.

#### 3. Suggest she read it herself.

> 'I would rather hear it from you,' she says, a little shyly. 'I trust your eyes more than mine.'

*Outcome:* Affection +1.

### Mira - Tier 4

> **Opening**
> Mira kneels and spreads a scrap of sailcloth across the floor. 'You found something in the lighthouse,' she says, studying you. 'I have been copying these symbols for weeks. Tell me about it.'

*Tier rule: all required answers must be chosen to finish this tier (2 required, 1 optional). Optional answers are marked (optional) and may be skipped.*

#### 1. Tell her about the lighthouse.

> 'A lighthouse,' she breathes. She presses the page against her sailcloth, and the missing line of the map snaps into place. 'The spiral ends in a cove below the Cliff. A hidden path starts at the edge, where the wind goes quiet.'

*Outcome:* Affection +3; reveals the cove.

#### 2. Ask her to read the page with you.

> 'Read it with me,' she says, and together you piece it out: the keeper hid a boat in a cove below the Cliff, reached by a path that starts where the wind goes quiet.

*Outcome:* Affection +2; reveals the cove.

#### 3. Keep the page to yourself. (optional)

> Her face closes like a door. 'Then keep your secrets.'

*Outcome:* Affection -2.

### Mira - Tier 5

> **Opening**
> Mira keeps her eyes on the sailcloth. 'You have been spending time with the musician on the beach.'

*Tier rule: all required answers must be chosen to finish this tier (2 required, 1 optional). Optional answers are marked (optional) and may be skipped.*

#### 1. Say he is only a friend.

> 'Only a friend,' she repeats, and something in her shoulders eases. 'Good. I did not like how that felt.'

*Outcome:* Affection +2.

#### 2. Ask what she remembers of her past.

> She hesitates. 'I was a cartographer. I mapped these coasts. I remember the ink, but not my own face.' She smiles faintly. 'It helps to say it out loud.'

*Outcome:* Affection +3.

#### 3. Say it is none of her business. (optional)

> 'Of course,' she says coldly. 'It is none of my business.'

*Outcome:* Affection -2.

### Mira - Tier 6

> **Opening**
> Mira takes your hands in front of the wall. 'I remembered something this morning,' she says, breathless. 'My name. It is Mirabel.'

*Tier rule: one answer ends this tier.*

#### 1. Say her name back to her.

> 'Mirabel,' you say. She laughs, shakily, and tears spill over. 'Nobody has said it in so long.'

*Outcome:* fulfils Mira.

#### 2. Tell her you will go wherever the boat goes.

> 'Then we go together,' she whispers, resting her forehead against yours. 'Wherever the boat goes.'

*Outcome:* fulfils Mira.

#### 3. Say you need a little more time.

> She nods, though something dims behind her eyes. 'I understand. I will wait.'

*Outcome:* no state change.

---

## Kael

### Kael - Tier 1

> **Opening**
> The man plucks a string on his instrument. 'So, stranger. What brings you to my beach?'

*Tier rule: all required answers must be chosen to finish this tier (3 required, 1 optional). Optional answers are marked (optional) and may be skipped.*

#### 1. Admit you remember nothing.

> 'Then we have something in common,' he says, and the grin softens.

*Outcome:* Affection +1.

#### 2. Praise his music.

> He laughs, surprised and pleased. 'Most people just ask me to stop.'

*Outcome:* Affection +2.

#### 3. Who are you?

> 'Kael,' he replies with a friendly grin. 'Just Kael.'

*Outcome:* no state change.

#### 4. Ask him to leave you alone. (optional)

> He shrugs and strums something low and mournful.

*Outcome:* Affection -1.

### Kael - Tier 2

> **Opening**
> The man sits on a rock, tuning his instrument. 'You look like someone with questions.'

*Tier rule: all required answers must be chosen to finish this tier (2 required, 1 optional). Optional answers are marked (optional) and may be skipped.*

#### 1. Ask him to teach you a song.

> He places your fingers on the strings. 'Slowly. Let the sound find you.'

*Outcome:* Affection +2.

#### 2. Ask about his staff.

> 'It was my father's,' he says. 'It points to the sea when I am lost.'

*Outcome:* Affection +1.

#### 3. Ask why he lives on the island. (optional)

> He shrugs. 'The island is home. That's reason enough.'

*Outcome:* Affection -1.

### Kael - Tier 3

> **Opening**
> Kael looks out at the sea. 'Sooner or later everyone wants off this island. Have you thought about leaving?'

*Tier rule: all required answers must be chosen to finish this tier (2 required, 1 optional). Optional answers are marked (optional) and may be skipped.*

#### 1. Say you would leave with him.

> He stops playing. 'Then listen,' he says in a low voice. 'There is a boat hidden in a cove below the Cliff. The path starts behind the rocks at the edge. Not many people know.'

*Outcome:* Affection +2; reveals the cove.

#### 2. Say you are not ready to decide.

> 'Fair enough,' he says. 'The tide will wait.'

*Outcome:* Affection +1.

#### 3. Say you will go alone. (optional)

> He nods slowly, hiding something behind the smile. 'Of course.'

*Outcome:* Affection -2.

### Kael - Tier 4

> **Opening**
> Kael stops playing. 'You have been to the tide channel,' he says slowly. 'Did you find a compass there? My father's?'

*Tier rule: all required answers must be chosen to finish this tier (2 required, 1 optional). Optional answers are marked (optional) and may be skipped.*

#### 1. Give him the compass.

> 'Under the sand of the tide channel,' you tell him. He closes his eyes. 'Then it is still there. Thank you.'

*Outcome:* Affection +1.

**With the weathered compass:** Kael takes the compass as if it might break. His thumb finds the scratched initials on its back. 'The sea gives and takes,' he whispers. 'Thank you.'

*Outcome with the compass:* the weathered compass moves to Kael; Affection +3.
*Without the compass:* the reply above and its outcome apply, with Affection +1.

#### 2. Ask what it meant to his father.

> 'He said a compass does not tell you where to go,' Kael says. 'Only where you are. He never knew the difference.'

*Outcome:* Affection +2.

#### 3. Say you want to keep it for now. (optional)

> His smile goes thin. 'Keep it, then,' he says, and plays a sharp, bitter chord.

*Outcome:* Affection -2.

### Kael - Tier 5

> **Opening**
> Kael watches the cave entrance. 'You have been to see the woman in the cave,' he says, lightly. Too lightly.

*Tier rule: all required answers must be chosen to finish this tier (2 required, 1 optional). Optional answers are marked (optional) and may be skipped.*

#### 1. Say she is only a friend.

> 'A friend,' he says. The tension leaves his shoulders. 'Good. Then I have no reason to be foolish.'

*Outcome:* Affection +2.

#### 2. Ask him to tell you about his father.

> He sets the instrument down. 'He was a fisherman. He sang while he mended nets, and he stopped when he started forgetting my name.' His voice cracks on the last word.

*Outcome:* Affection +3.

#### 3. Tell him he sounds jealous. (optional)

> His smile slips. 'Jealous? Of a woman who talks to walls?' But his playing falters, and you know you struck true.

*Outcome:* Affection -1.

### Kael - Tier 6

> **Opening**
> Kael sits with you on the sand at dusk, his instrument across his knees. 'My father wrote me a song before he left,' he says. 'I never learned the ending. I want you to hear what I remember.'

*Tier rule: one answer ends this tier.*

#### 1. Ask him to play it.

> He plays the melody slowly, stopping where his memory fails. You listen until the last note fades, and he does not look away.

*Outcome:* fulfils Kael.

#### 2. Offer to hum along.

> You hum what you heard, and Kael's eyes widen. He finds the missing phrase beneath your voice. 'There it is,' he breathes.

*Outcome:* fulfils Kael.

#### 3. Say you need a little more time.

> He nods slowly. 'Of course. The tide will wait.' But the song stays unfinished.

*Outcome:* no state change.
