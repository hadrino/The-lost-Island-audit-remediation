# Known Issues, Validation Tasks, and Open Questions

This register separates confirmed defects, historical test failures, items needing verification, design decisions, and future development. An item listed here is not automatically a confirmed code defect.

## Evidence baseline

- Repository: `hadrino/The-lost-Island---Git`
- Branch: `main`
- Commit inspected: `34a115d58c4a73e505b7b64a4367f3768a756fdc`
- Active source: `The lost Island - Git.inform/Source/story.ni`
- Dialogue authoring reference: [DIALOGUE_AUTHORING.md](DIALOGUE_AUTHORING.md)
- NG+ reference: [NEW_GAME_PLUS.md](NEW_GAME_PLUS.md)

The findings below are based on source inspection and the historical scenario audit described below. No fresh compilation or playthrough of the current `main` was performed during this documentation update.

## Historical test audit — 43 scenarios

Before `feature/dialogue-authoring` was merged, 43 scenarios were exercised against copies of both `main` and `feature/dialogue-authoring`.

| Result | Each compared version |
|---|---:|
| PASS | 30 |
| FAIL | 13 |
| Total | 43 |

The audit reported no differences in dialogue behaviour or printed text between the two compared versions for the scenarios exercised. The same 13 failures occurred in both versions, so the audit did not attribute them to the dialogue-table refactor.

Recorded failing scenario names/groups:

| Scenario | Historical observation | Classification now |
|---|---|---|
| `second-cycle-ends` | Second departure did not behave as an expected terminal ending. | TEST FAILURE — reproduce and clarify intended ending behaviour. |
| `mira-route` | Script did not reach its expected route goal. | TEST FAILURE — inspect script assumptions and route prerequisites. |
| `kael-route` | Script did not reach its expected route goal. | TEST FAILURE — inspect script assumptions and route prerequisites. |
| `triangle` | Script did not reach its expected route goal. | TEST FAILURE / DESIGN DECISION — check both progression and triangle-collapse expectations. |
| `alone` | Expected objective was not reached. | TEST FAILURE — inspect starting state, route and expected result. |
| `nickname` | Expected objective was not reached. | TEST FAILURE — verify the familiarity threshold and test sequence. |
| `ruins-route` | Expected objective was not reached. | TEST FAILURE — verify prerequisites, item locations, skill progression and test sequence. |
| `mira-tier6-wait-revisit` | Choosing “need more time” and revisiting the final tier did not match the expected behaviour. | NEEDS VERIFICATION / DESIGN DECISION. |
| `kael-tier6-wait-revisit` | Choosing “need more time” and revisiting the final tier did not match the expected behaviour. | NEEDS VERIFICATION / DESIGN DECISION. |

The available audit summary names these failing scenarios/groups but does not preserve the complete 43-case manifest, the full PASS list, or detailed transcripts for every case. Some FAIL assessments were reconstructed from scenario names and intended progression where the expected result was not stated unambiguously. Do not invent the missing cases or mark all 13 failures as confirmed defects.

The historical PASS/FAIL counts are not a current-main certification. The audit predates merge commit `34a115d58c4a73e505b7b64a4367f3768a756fdc`; rerun the scenarios that remain relevant against the current source.

## NEEDS VERIFICATION

### Current source: duplicate conclusion phrase definitions

The inspected `story.ni` contains an earlier `To conclude the story` definition in Section 7 and another definition in the later Section 16 NG+ block.

Verify:
- whether Inform 7 6M62 accepts the source as written;
- which definition is effective at runtime, if both are accepted;
- whether the ending/NG+ transition priority matches the intended design.

Do not remove or reorder either definition without first establishing the actual compiler/runtime behaviour and obtaining a design decision where needed.

### NG+ persistence and reset

The source contains an explicit reset routine and comments describing retained state. The historical audit includes NG+ failures, and current-main behaviour has not been freshly validated.

Use [NEW_GAME_PLUS.md](NEW_GAME_PLUS.md) as the test checklist. In particular, verify:
- relationship and dialogue-choice reset;
- player inventory and NPC-held items;
- four memory flags;
- all four skill levels and their counters;
- translated texts and learned phrases;
- world flags, discovered areas, doors, and object locations;
- NPC starting locations;
- the second departure and repeatability.

### Dialogue tier 6 “need more time” revisit

Both characters have a tier 6 with a “need more time” option that does not fulfil the speaker. The historical revisit scenarios failed to match the expected behaviour.

Determine the intended design:
- Is tier 6 a one-time decision point even when the player chooses to wait?
- Should the player be able to revisit the tier later?
- If revisit is allowed, should the previous “need more time” option remain marked as chosen, or should the player receive a different follow-up?

Do not change the dialogue table or progression rules until this behaviour is decided.

### Route scripts and test assumptions

The historical failures for `mira-route`, `kael-route`, `triangle`, `alone`, `nickname`, and `ruins-route` need to be separated into:
- a genuine implementation failure;
- a test script that no longer matches the current route;
- an unmet prerequisite;
- an unclear or outdated expected result.

Update or replace a test only after recording the intended gameplay outcome.

## TEST FAILURE — historical, not yet reproduced on current main

The nine named cases above are historical failure records. They have not all been rerun against the current merged `main`. Keep their status as historical test failures until reproduced or explicitly reclassified.

The dialogue-authoring documentation reports its own branch-level checks: compilation, transcript comparisons, table edits, workbook round trips, and validation checks. Those are evidence for the dialogue refactor, not proof that every full-game route and NG+ case passes on current `main`.

## DESIGN DECISION

### Triangle-collapse versus NG+ priority

The current source's later NG+ conclusion phrase checks `triangle-collapse` before the first-playthrough NG+ condition. The user has not approved the desired priority.

Prepare a focused comparison of:
1. Current priority: triangle collapse takes precedence over NG+.
2. Alternative priority: first-playthrough NG+ check takes precedence.
3. A separately designed outcome in which triangle collapse has its own explicit terminal or non-terminal consequence.

Explain narrative meaning, replay incentives, whether the player can recover from a collapsed triangle, and how each option interacts with the second-playthrough premise. Do not implement an alternative without approval.

### Tier 6 revisit behaviour

See the NEEDS VERIFICATION section. The expected player experience must be decided before code changes.

## CONFIRMED BUGS

No new defect was independently reproduced during this documentation update. Do not promote historical FAIL labels to this category without a reproducible current-main case and a clear expected result.

## FUTURE DEVELOPMENT — not current defects

The following are design directions, not implemented general systems:

- Expand dialogue beyond the current six tiers and consider non-linear branches.
- Reconsider the affection range and thresholds if playtesting suggests a better model.
- Expand item interactions, including potentially exclusive, consumable, or destructible items.
- Add skills and/or progression levels.
- Revisit dialogue authoring architecture if a true branching graph outgrows the current table model.

These ideas should remain separate from the current bug and validation register.
