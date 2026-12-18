# Known Issues, Validation Tasks, and Open Questions

This register separates confirmed defects, historical test failures, items needing verification, design decisions, and future development. An item listed here is not automatically a confirmed code defect.

## Historical evidence baseline

- Repository: `hadrino/The-lost-Island---Git`
- Branch: `main`
- Commit inspected: `34a115d58c4a73e505b7b64a4367f3768a756fdc`
- Active source: `The lost Island - Git.inform/Source/story.ni`
- Dialogue authoring reference: [DIALOGUE_AUTHORING.md](DIALOGUE_AUTHORING.md)
- NG+ reference: [NEW_GAME_PLUS.md](NEW_GAME_PLUS.md)

The historical findings below describe the earlier source inspection and scenario comparison. See the latest audit for runtime evidence at b6d0dc7.

## Latest audit

[Technical audit at b6d0dc7](TECHNICAL_AUDIT_B6D0DC7.md) records the current runtime observations. [Issue work list and chat prompts](ISSUE_WORK_PROMPTS.md) provides the follow-up order.

| Status | IDs | Summary |
|---|---|---|
| Confirmed, critical/high | END-01–03 | Final departures leave the game running. Romantic departures print solo text. Two conclusion definitions exist. |
| Confirmed, medium | MUS-01, PAR-01 | Tune selection gives no feedback. The unaddressed Vault phrase is parsed as a reply. |
| Confirmed, low | REL-01 | Affection can fall below zero. |
| Design decision | DLG-01–03 | Tier-6 waiting cannot be revisited. Ordinary tiers require every option. An active conversation can continue after collapse. |

The audit used the existing compiled binary in Quixe. Reproduce against a fresh build before implementation. The priority of triangle collapse over NG+ remains an author decision.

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

These historical PASS/FAIL counts do not certify the current commit. A fresh audit of b6d0dc7 is recorded above.


## Open design decisions

- **Triangle collapse and NG+.** Current behaviour gives collapse priority. Keeping it makes the failed relationship outcome distinct and can deny access to the second cycle. Giving NG+ priority lets the player rebuild after collapse. A separate collapse outcome could explicitly end the story or offer a recovery path. The author should choose the intended experience before implementation.
- **Tier 6 waiting.** Decide whether waiting consumes the final choice or permits a later return. If a return is allowed, decide which choices remain available.
- **Ordinary dialogue and collapse.** Decide whether every answer must be discussed and whether an active conversation should close immediately when collapse occurs.

## Future development

Possible future work includes more dialogue branches, expanded item interactions and additional skills or levels. These are design directions outside the confirmed issue list.
