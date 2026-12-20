# Character Systems

## Scope and source of truth

This document describes the relationship and dialogue systems implemented in `The lost Island - Git.inform/Source/story.ni` on `main` at commit `34a115d58c4a73e505b7b64a4367f3768a756fdc`.

The source file is authoritative for runtime behaviour. Dialogue content is authored in the two tables in Section 3A of `story.ni`. The supporting editor files are:

- `Dialogue/dialogue_workbook.xlsx` — editable dialogue workbook.
- `Dialogue/dialogue_overview.md` — readable export of the dialogue.
- `Tools/dialogue_workbook.py` — validation and import/export utility.
- `Documentation/DIALOGUE_AUTHORING.md` — instructions for editing dialogue content.
- `Documentation/DIALOGUE_WORKBOOK.md` — workbook workflow and safeguards.

The workbook and Markdown overview are derived editing/reading aids. They are not independent runtime sources of truth.

## Character state

The generic `person` model defines these relationship and conversation properties:

- **Affection** — numeric relationship score.
- **Attitude** — friendly, indifferent, or hostile.
- **Romance state** — romanced or unromanced.
- **Familiarity** — familiar or unfamiliar.
- **Warning state** — warned or unwarned.
- **Fulfilment state** — fulfilled or unfulfilled.
- **Dialogue state** — current talk stage, completed progress, maximum stage, and rivalry drain level.
- **Forms of address** — ordinary nickname and affectionate nickname.

Mira and Kael both have six configured dialogue tiers. Their maximum tier is set to 6 in `When play begins`.

## Affection — current implementation, not a fixed design rule

The current source starts the relationship values at Inform's default numeric value (0), raises affection through dialogue and other interactions, and caps increases at 10. The current thresholds are 4, 6, 8, and 10.

The 0–10 range is **not an immutable design requirement**. The scale, thresholds, and progression model may be changed if another arrangement produces better gameplay. Do not preserve current numbers merely for compatibility with this document.

Current source behaviour:

- Positive affection changes are applied through `raise affection of P by N`; values above 10 are clamped to 10.
- Negative dialogue outcomes decrease affection directly.
- When an unromanced character first reaches at least 6 affection, their rival loses 1 affection point. A second 1-point drain occurs when the character first reaches at least 8. The per-character `drain level` prevents either threshold from triggering repeatedly.
- At affection 4 or higher, a friendly unfamiliar character becomes familiar.
- Confession is available only when the target is friendly and has at least 8 affection.
- After confession, the rival becomes hostile if their affection is at least 6; otherwise the rival becomes indifferent.
- If both characters reach at least 10 while neither is romanced, the love triangle collapses: both become hostile and `triangle-collapse` becomes true.

These are descriptions of the current code, not a statement that the balance or thresholds are final.

## Familiarity and forms of address

Familiarity is independent of romance. In the current implementation, a character becomes familiar when all of the following are true:

1. Their affection is at least 4.
2. Their attitude is friendly.
3. They are currently unfamiliar.

The character then uses their affectionate nickname instead of their ordinary nickname. Current values:

| Character | Ordinary address | Familiar address |
|---|---|---|
| Mira | stranger | wanderer |
| Kael | castaway | little tide |

The familiarity update is called when a dialogue tier finishes and in relevant gift interactions. Confession is not the trigger for familiarity.

## Rivalry and the love triangle

The current rivalry system is threshold-based rather than a continuous transfer of affection:

- Crossing 6 affection while unromanced can drain 1 point from the rival.
- Crossing 8 affection while unromanced can drain another 1 point from the rival.
- A warning message is shown the first time a character is affected by a rivalry drain.
- If both characters reach 10 before either is romanced, both become hostile and the triangle collapses.
- If the player confesses to one character, the rival's attitude is set according to the rival's affection at that moment: hostile at 6 or more, indifferent below 6.

The current source also has a warning when both characters are familiar and the higher affection value reaches at least 8. The warning is a prompt to choose, not itself a relationship-state change.

The priority between triangle collapse and the second-playthrough transition remains a design issue requiring an explicit decision. Do not change the order of ending/transition checks as part of a documentation update. See [KNOWN_ISSUES.md](KNOWN_ISSUES.md).

## Dialogue architecture — current implementation

Dialogue content is data-driven. The active source contains two tables in Section 3A:

### `Table of Dialogue Openings`

One row per speaker and tier. Its columns are:

- `opening speaker`
- `opening tier`
- `opening text`
- `single choice tier`

The last column controls whether one selected option completes the tier immediately. In the current content, tiers 1–5 require all their required available answers and tier 6 is single-choice for each character. Since v1.8.0 an answer whose `affection change` is negative is optional and is not required for completion.

### `Table of Dialogue Choices`

Each row represents one numbered option. Its columns are:

- `dialogue person`
- `tier number`
- `choice number`
- `choice text`
- `reply text`
- `affection change`
- `reveals cove`
- `fulfils speaker`
- `special effect`
- `special reply text`
- `choice available`
- `choice chosen`

The current source contains 12 opening rows (six tiers for each of two characters) and 38 choice rows (19 per character).

A generic `Carry out picking` rule reads the selected row, prints the appropriate reply, and applies its outcome. Dialogue options do not use separate per-character `Carry out picking` rules.

The current special effect is `compass-gift` on Kael's tier 4, choice 1:

- If the player carries the weathered compass, it is moved to Kael, the special reply is printed, and affection is raised by the row's normal change plus 2.
- If the player does not carry the compass, the ordinary reply and normal affection change apply.

### Availability, completion, and progression

- `choice available` determines whether an option is displayed and counted toward tier completion.
- `choice chosen` records whether the player has selected that option.
- The source includes `unlock dialogue choice N for P at tier T`, which can make a previously unavailable row available.
- For a tier marked `single choice tier` = `false` (tiers 1–5), the tier finishes when every required available answer is chosen. Optional (negative-affection) answers do not block completion.
- A single-choice tier (tier 6) finishes after one valid option is selected.
- Every dialogue menu offers `0. Leave the conversation.`. Leaving clears the talk stage but keeps chosen answers and progress; a later `TALK TO` resumes the same tier (and its gate still has to be open).
- Progression checks the next tier and its gate conditions before showing the next menu.

The availability mechanism supports hiding and later unlocking individual options. It does not by itself constitute a fully implemented branching dialogue graph.

## Current tier gates

All tiers require the character to be friendly and the tier number not to exceed that character's configured `last stage`.

Additional current conditions in `tier N is open for P`:

| Character | Tier | Additional condition |
|---|---:|---|
| Mira | 3 | The tablet has been read. |
| Mira | 4 | The journal page has been found. |
| Mira | 5 | Kael is familiar. |
| Mira | 6 | Mira is romanced. |
| Kael | 4 | The compass has been found. |
| Kael | 5 | Mira is familiar. |
| Kael | 6 | Kael is romanced. |

These are code-level gates, not permanent narrative requirements. If the dialogue structure changes, update the gate logic and its documentation together.

## NG+ relationship reset

The current `reset relationships of P` routine resets the NPC's relationship and dialogue progress:

- affection to 0;
- attitude to friendly;
- romance to unromanced;
- familiarity to unfamiliar;
- warning and fulfilment states to their initial states;
- talk stage, progress, and drain level to 0;
- every `choice chosen` entry for that character to false.

The second-playthrough routine calls this reset for Mira and Kael. It also resets `triangle-collapse`, `final-warning-given`, and `manuscript-shown`, and closes the tune menu. The source comments state that the player's inventory, items held by NPCs, memory flags, skill levels, practice counters, translated texts, and knowledge of the island are retained.

This section distinguishes what the source is written to reset or preserve from behaviour verified in a complete playthrough. The documentation must not imply that every NG+ persistence case has been exhaustively runtime-tested. See [NEW_GAME_PLUS.md](NEW_GAME_PLUS.md) and [KNOWN_ISSUES.md](KNOWN_ISSUES.md).

## Design flexibility and future expansion

The current six-tier structure and 0–10 affection scale are implementation choices, not constraints on the game's future design. The user has explicitly left room for:

- a different affection scale or relationship model;
- more dialogue tiers;
- non-linear dialogue progression;
- branches and mutually exclusive choices;
- optional dialogue unlocked by items, skills, relationship states, or earlier choices;
- revisitable conversations that do not repeat completed content;
- different reset and persistence rules in NG+.

These are design directions, not claims that a general branching dialogue system is already implemented. Before expanding the system, evaluate whether the existing table model—with its tier gates, option availability, and completion tracking—can express the desired structure cleanly or whether a more explicit dialogue graph is needed.

## Verification status

This document was checked against the source text on `main` at commit `34a115d58c4a73e505b7b64a4367f3768a756fdc`. This was a source inspection, not a fresh Inform 7 compilation or a new runtime test pass.

The separate dialogue-authoring documentation reports compilation and regression checks for the dialogue-table refactor. Those reported checks are not a substitute for testing the complete current game after subsequent changes. Earlier project test results and unresolved cases should be recorded in [KNOWN_ISSUES.md](KNOWN_ISSUES.md), with test failures kept distinct from confirmed defects.
