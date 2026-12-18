# New Game Plus (NG+)

## Status and evidence

The [audit of b6d0dc7](TECHNICAL_AUDIT_B6D0DC7.md) exercised the existing Glulx build in Quixe. The first eligible solo departure entered NG+. Observed relationship progress reset, while skills, counters, memory flags, carried items and discovered world state persisted. An opened Vault remained open.

The second departure printed solo text and returned to the prompt. Romantic departures also printed solo text. See END-01–03 in [the issue register](KNOWN_ISSUES.md). A fresh compile and independent interpreter check remain useful before code changes.

The historical 43-scenario audit recorded 30 PASS and 13 FAIL per version before the dialogue branch merge. Its counts remain historical and are separate from the new runtime observations.

## Intended high-level behaviour

The second playthrough is intended to reset the NPCs' relationship progress and their memory/familiarity of the player while preserving the player's accumulated knowledge and selected progression.

The active source comment says the following are retained:

- Player inventory.
- Items held by NPCs.
- Memory flags.
- Skill levels.
- Practice counters.
- Translated texts.
- Everything the player knows about the island.

The intended narrative premise is that the player remembers the previous playthrough, while Mira and Kael initially do not recognise the player and must rebuild their relationships.

## What the current reset phrase changes

For each of Mira and Kael, `reset relationships of (P - a person)`:

- Sets all `choice chosen` entries for that character in `Table of Dialogue Choices` to false.
- Sets affection to 0.
- Sets attitude to friendly.
- Sets romance state to unromanced.
- Sets familiarity to unfamiliar.
- Resets warning and fulfilment states.
- Resets talk stage and dialogue progress to 0.
- Resets rivalry drain level to 0.

The NG+ transition routine also:

- Sets `first-playthrough-complete` and `second-playthrough` to true.
- Resets relationships for Mira and Kael.
- Clears `triangle-collapse` and `final-warning-given`.
- Sets `manuscript-shown` to false.
- Closes the tune menu.
- Sets Mira as the current talk partner.
- Moves Mira to the Cave, Kael to the Beach, and the player to the Beach.
- Prints the second-playthrough introduction and performs a room look.

The reset routine does not explicitly reset the player's inventory, items held by NPCs, skill levels, practice counters, translation flags, learned phrases, or the four memory-unlock flags. Persistence of the four memory flags, skill levels, practice counters and carried items was observed in the audit. Individual internal flags and NPC inventories still merit targeted checks.

## Transition and ending logic

The source contains an earlier `To conclude the story` phrase in Section 7 and another definition in the later Section 16 NG+ block. The later definition checks, in this order:

1. `triangle-collapse`.
2. If `second-playthrough` is false and both characters are unromanced, begin the second playthrough.
3. Otherwise, use the lore-alone text if the tablet or logbook was read.
4. Otherwise, use the ordinary alone text.

Observed departures followed the later definition. The romantic ending text and terminal calls in the earlier definition were not observed. Preserve both definitions until an ending design and implementation are approved.

The priority between triangle collapse and the NG+ transition remains an explicit design decision. The user wants an analysis of the alternatives and their gameplay consequences before choosing. See [KNOWN_ISSUES.md](KNOWN_ISSUES.md).

## Historical 43-scenario audit

The earlier audit compared copies of `main` and `feature/dialogue-authoring` before the feature branch was merged:

| Result | Per version |
|---|---:|
| PASS | 30 |
| FAIL | 13 |
| Total | 43 |

The audit reported identical gameplay text and behaviour between the two compared versions for the scenarios exercised. The 13 failures occurred in both versions, so they were not introduced by the dialogue refactor.

The recorded failing scenario names/groups include:

- `second-cycle-ends` — the second departure did not behave as an expected terminal ending.
- `mira-route`, `kael-route`, `triangle` — route scripts did not reach their expected goals.
- `alone`, `nickname`, `ruins-route` — expected objectives or progression were not reached.
- `mira-tier6-wait-revisit`, `kael-tier6-wait-revisit` — the tier-6 “need more time” choice and later revisit require a design/behaviour decision.

The available audit summary does not preserve the complete 43-case manifest, the full PASS list, or detailed per-case transcripts. Some FAIL assessments were based on the scenario name and intended progression rather than an unambiguous assertion of expected output. Therefore:

- Do not label all 13 failures as confirmed bugs.
- Treat them as historical test failures requiring review of the test assumptions and desired design.
- Do not assume that the historical 30 PASS cases remain passing on the current merged `main`.
- Re-run the relevant scenarios against the current commit and retain exact transcripts/results.

## Validation checklist for future changes

Repeat these checks after changes. Some were exercised in the b6d0dc7 audit, while internal state and restart behaviour still need targeted verification.

1. **Entry conditions:** which first-playthrough outcomes enter NG+ and which end the game.
2. **Relationship reset:** affection, attitude, familiarity, romance, warning/fulfilment, talk stage, progress, and drain state for both NPCs.
3. **Dialogue reset:** all relevant `choice chosen` entries are cleared and tiers can be played again.
4. **Inventory persistence:** all relevant player-held items remain available.
5. **NPC item persistence:** gifts and returned personal items remain with the correct NPC.
6. **Memory persistence:** all four unlocked memories remain unlocked and their narrative recall remains available.
7. **Skill persistence:** Cartography, Glyph reading, Ancient Language, and Music retain their earned levels.
8. **Practice and knowledge persistence:** charting, glyph-reading, translation counters, translated-state flags, and learned phrases behave as intended.
9. **World state:** discovered areas, doors, object locations, and other exploration flags have the intended second-playthrough state.
10. **NPC placement:** Mira, Kael, and the player begin in the intended locations.
11. **Second departure:** the second departure reaches the intended final state and cannot accidentally start another NG+ cycle.
12. **Triangle-collapse interaction:** test only after the priority decision has been made.
13. **Repeatability:** state does not leak incorrectly across a fresh restart or another playthrough.

The source contains test definitions named `second-cycle`, `second-cycle-ends`, and `second-cycle-items`. Their presence is not proof that they pass. Run each from a clean restart where required; stateful test scripts must not be chained in one session unless the test explicitly expects shared state.

## Open design decision

Do not change triangle-collapse priority merely to make NG+ reachable. First compare the available behaviours, their narrative implications, and their gameplay consequences. Wait for the user's decision before changing ending or transition logic.
