# Technical audit — main at b6d0dc7

## Scope and evidence

- Baseline `b6d0dc74830b3361b15a06a034b9fc784a540c93` on `main`.
- Active source `The lost Island - Git.inform/Source/story.ni`.
- The user reported a successful Inform 7 Release build. The audit used a copy of the existing `Build/output.ulx` with Quixe 0.3.3. The binary was not rebuilt or independently matched to the source by recompilation.
- All 22 `Test ... with` command sequences were replayed from fresh VM sessions. Additional exploratory sessions exercised complete routes, both romances, triangle collapse, skills, memories and NG+. There were 51 transcript files, including exploratory attempts.
- The source tests contain commands without explicit assertions. Results below describe observed outcomes. The historical 43-case audit is recorded separately in [KNOWN_ISSUES.md](KNOWN_ISSUES.md).
- No source, assets or historical archive were changed during the audit. The native interpreter did not return a usable transcript in the test environment. Results have not been independently reproduced with a second interpreter.

## Findings

| ID | Priority | Finding | Evidence |
|---|---|---|---|
| END-01 | Critical | Departures that should finish the story leave the game running. | After the second `SAIL AWAY / YES`, `LOOK` and movement still work. A collapsed triangle also prints its ending and permits movement. |
| END-02 | High | Romantic departures print the alone ending. | A Mira romance followed by her final choice and departure printed “You leave the island alone, carrying its warning.” The Kael route produced the same text. |
| END-03 | High | Two definitions of `To conclude the story` exist. | Section 7 contains ending text and `end the story` calls. Section 16 contains NG+ logic and prints text in the other branches. Observed departures follow the latter behaviour. Treat this as the likely source of END-01 and END-02. |
| DLG-01 | Design decision | The tier-6 “need more time” choice cannot be revisited. | Reproduced for both characters after confession. A subsequent `TALK TO` gives an idle line and a number gives “There is nothing to choose right now.” Romance remains set. |
| MUS-01 | Medium | Choosing a tune gives no bird response. | In Grove, after learning music and carrying each instrument, correct and incorrect choices produced only the prompt. A subsequent out-of-range choice was still treated as a tune choice. Inspect the picking rules and menu flag. |
| PAR-01 | Medium | The unaddressed spoken phrase does not open the Vault. | In Ruins, `SAY SAEL RUUN VAREN` returned “There is no reply.” `SAY SAEL RUUN VAREN TO STONE DOOR` opened the door and allowed entry. |
| REL-01 | Low | Affection can go below zero. | From a fresh game, `NORTH / TALK TO MIRA / 4 / MOOD` reported affection -1. Source comments describe a 0–10 range. |
| DLG-02 | Design decision | Ordinary tiers require every available answer, including negative ones. | The menu marks answers as discussed and repeats until all are chosen. Several source route scripts repeat an answer or leave before finishing. This can prevent movement until the remaining choices are selected. |
| DLG-03 | Design decision | A conversation already in progress can continue after triangle collapse. | Triggered collapse by raising both characters to 10 during Kael's tier 5. Remaining choices were still accepted. Both characters were hostile and confession was blocked. |

## Mechanics exercised

- The hidden Cove path can be revealed. Declining departure returns control to the player. The Wreck chest, key and Lighthouse door worked.
- All four memory gifts unlocked their respective flags. A full run preserved all four flags through NG+.
- Both characters could be romanced after completing the necessary dialogue and reaching the affection threshold. Early confession was rejected. Familiar nicknames appeared after the relevant threshold.
- All four skills reached level 3. A run recorded 10 charted locations, 4 glyph locations and 4 translations. These levels and counters survived NG+.
- The player retained carried items. The world retained discovered paths, charted and deciphered locations, and an opened Vault door. The second cycle reset observed affection, attitude, romance and dialogue progress. Dialogue could be started again at tier 1.
- The first unromanced departure entered NG+ when the triangle had not collapsed. Collapse took priority over NG+ in the tested case. Whether that priority is desired remains a design decision.

## Source scenario observations

| Scenarios | Observed result |
|---|---|
| `mira-route`, `kael-route`, `triangle`, `alone`, `ruins-route` | Did not reach the intended route goal. Incomplete dialogue or repeated choices blocked later commands. Complete routes were exercised separately. |
| `lore-alone`, `logbook-route` | Entered NG+ after departure. |
| `hidden-cove`, `no-return` | Hidden path blocked access before discovery. Declining departure worked. |
| `gated`, `too-soon`, `bad-choices`, `nickname` | Exercised menu gating or early choices. The nickname script stopped before tier completion. |
| `lesson-locked`, `hidden-things` | Early skill attempts were blocked. |
| `memory-amulet`, `memory-shard`, `memory-dividers`, `memory-songbook` | Each corresponding memory unlocked. |
| `second-cycle`, `second-cycle-items` | NG+ started and the observed state persisted. |
| `second-cycle-ends` | Second departure printed text and returned to the prompt, confirming END-01. |

## Follow-up

See [ISSUE_WORK_PROMPTS.md](ISSUE_WORK_PROMPTS.md) for prioritized work and self-contained prompts. Reproduce findings against a freshly compiled copy before changing code. Decisions about tier 6, triangle priority and world persistence require the project's intended experience to be confirmed.
