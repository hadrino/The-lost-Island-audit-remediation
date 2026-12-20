# Audit remediation — plan, decisions and report

This document is the working plan and the final report for the remediation of the
findings in [TECHNICAL_AUDIT_B6D0DC7.md](TECHNICAL_AUDIT_B6D0DC7.md) and
[ISSUE_WORK_PROMPTS.md](ISSUE_WORK_PROMPTS.md). It was produced on a separate
branch of a separate working copy; `main` was not changed.

> **v1.8.0 update — DLG-02 final design.** After the first publication the author
> clarified that only some answers should be optional. v1.7.0 wrongly made
> every tier single-choice and is withdrawn. v1.8.0 makes negative-affection
> answers optional, keeps the other available answers required until they are
> analysed, adds `0. Leave the conversation.` to every dialogue menu (the tier
> can be resumed later), and advances to the next tier once all required answers
> are chosen and its gate is open even if optional answers were skipped. The
> v1.7.0 section below is kept as superseded history.

## Baseline and working copy

- Audit baseline: `b6d0dc74830b3361b15a06a034b9fc784a540c93` (`main`).
- Remediation baseline: `6b56dbcbdd9afe44a7b05d3866317a8ef9c8883d` (`main`).
  The active source is identical to the audit baseline; the later commits only
  add documentation, validation material and audit files.
- During the work `origin/main` advanced independently from `6b56dbc` to
  `89fa144` ("validator"), touching only the documentation validator files. The
  remediation branch merged that commit as `v1.6.2` after the gameplay tests;
  `story.ni` is unchanged by it and the validator exits 0. Our work never
  committed to `main`.
- Working branch: `fix/audit-remediation-b6d0dc7`, created from `main` and never
  committed to `main`.
- Active source changed: `The lost Island - Git.inform/Source/story.ni` only.
  The historical archive, original Inform project, images, dialogue workbook and
  dialogue content were not changed.
- The local `Build/output.ulx` inherited with the copies was 599,040 bytes and
  was built from older source. It was not trusted. Every result below was
  produced from a fresh Inform 7 6M62 run followed by `inform6.exe -G` on the
  generated `Build/auto.inf`. The freshly compiled baseline is 646,400 bytes.
- Interpreter: Voxam 2.8.0, Glulx 3.1.2 checksum verified. Each scenario runs in
  a fresh process. The GUI Inform preview was not part of this test run.

## Plan and decisions

The issue work list asks for author decisions on some items. This task instructed
that the changes be implemented in order, so the following choices were adopted
and are recorded here for review before merging to `main`. They are supported by
the recovered decision history where it speaks: triangle collapse leaves the
lonely ending, and requiring every ordinary answer was an explicit earlier
decision. No dialogue text, option, outcome or gate was edited.

| ID | Decision and rationale |
|---|---|
| END-01–03 | Keep triangle collapse ahead of NG+ and make it terminal. A first solo departure (not romanced, not collapsed) begins NG+ once. The two romantic outcomes are terminal. A later solo departure ends the story with the full lore or no-lore text from Section 7. |
| MUS-01 | A valid tune number must produce the bird reply and close the tune menu. No dialogue change. |
| PAR-01 | Accept both `SAY SAEL RUUN VAREN` and `SAY SAEL RUUN VAREN TO STONE DOOR` (and `SPEAK`), after the same prerequisites. |
| DLG-01 | Choosing “need a little more time” does not consume tier 6: the farewell is shown, the tier remains one step away, and a later `TALK TO` reopens it. Choice 1 or 2 then fulfils the speaker and finishes the tier normally. Choice 3 stays marked as discussed. |
| DLG-02 | v1.5.0 kept all-answers. v1.7.0 (withdrawn) made every tier single-choice. **v1.8.0:** available answers with a negative affection change are optional, all other available answers stay required; every dialogue menu offers 0 to leave and return; a tier completes after all required answers even if optional answers were not chosen. |
| DLG-03 | Triangle collapse ends an active conversation immediately: both talk stages clear, the tune menu closes, the collapsing reply is followed by the hostile goodbye, and numbers are no longer accepted. |
| REL-01 | Affection is clamped to 0–10. All negative changes go through one lower-bound phrase; raises keep their existing cap at 10. |

## Versions and changes

| Version | Issue(s) | Commit | Change |
|---|---|---|---|
| `v1.0.0` | END-01–03 | `cc2e5ae` | One `To conclude the story` in Section 7; old later duplicate removed. Branch order: collapse → terminal; Mira → terminal; Kael → terminal; `second-playthrough is false` → `begin the second playthrough`; otherwise the full Section 7 solo texts with `end the story`. |
| `v1.1.0` | MUS-01 | `0887317` | Replaced the dialogue `Check picking:` with `Check picking when tune-menu-open is false:` and removed the `rule succeeds` bypass. A check rule that succeeds ends the action, so the tune carry-out never ran. Tune carry-out now prints its reply and `Last carry out picking rule` clears the menu flag. |
| `v1.2.0` | PAR-01 | `356bb65` | Added `Understand the commands "say" and "speak" as something new.` before the existing speaking declarations. Standard Rules had mapped SAY and SPEAK onto ANSWER, so the unaddressed phrase produced “There is no reply.” The game now declares only its `say [text]` / `speak [text]` grammar for those two words. `ANSWER` and `SHOUT` keep their Standard Rules behaviour. The addressed phrase still travels through the same text topic and passes the same phrase check. |
| `v1.3.0` | DLG-01 | `03a6f2e` | In `finish the dialogue step`, when a single-choice tier finishes with the speaker unfulfilled (the tier-6 “need more time” reply), progress is set to one below that tier and the farewell is shown. The tier gate (romanced, friendly) still decides whether a later `TALK TO` reopens it. A fulfilling reply completes the tier and advances progress as before. |
| `v1.4.0` | DLG-03 | `7e6c714` | `settle the love triangle` now clears both talk stages and the tune-menu flag when collapse triggers. `Last carry out picking rule` checks `triangle-collapse` before its normal menu/progress path and shows the cold shoulder instead of the menu. The choosing reply's text and effects still happen; the tier is not advanced. |
| `v1.5.0` | REL-01 | `29c3cff` | Added `To lower affection of (P - a person) by (N - a number)` which decreases and then sets 0 if negative. The negative dialogue outcome uses it. `raise affection` still caps at 10 and `drain` still requires the rival to be above 0. |
| `v1.6.0` | regression and report | this commit | Added the acceptance suite, its runner, transcripts, results and this report. No gameplay change. |
| `v1.6.1` | publication record | this commit | Records the branch/tag push and the public fork snapshot (`fork: false`) after the tests passed. No game change. |
| `v1.6.2` | integration/documentation | this commit | Merges the concurrent `origin/main` validator commit `89fa144` into the branch; `story.ni` is byte-identical to `v1.5.0`, validator exits 0, and the publication record above is corrected. No gameplay change. |
| `v1.6.3` | discoverability | this commit | Adds the top-level README pointer to this report and sets the public snapshot's default branch to the remediation branch. No gameplay change. |
| `v1.7.0` | DLG-02 (withdrawn) | this commit | Made all 12 `Table of Dialogue Openings` rows single-choice. Superseded by v1.8.0 after the author clarified the intended scope. |
| `v1.8.0` | DLG-02, final design | this commit | Restores all-answers tiers 1–5 and tier-6 single-choice. Negative-affection answers are optional (excluded from required counts, still selectable, marked `(optional)`); all other available answers stay required. Adds `0. Leave the conversation.` to every dialogue menu; leaving keeps chosen answers and progress, and `TALK TO` resumes the same tier. Workbook and overview regenerated; documentation updated. |
| `v1.8.1` | review follow-up | this commit | Generator/overview: required vs optional counts, optional labels in the overview, updated workbook Start-here text, regenerated overview and workbook, new overview generator unit tests, and a clarified report description of the single v1.8.0 test route. No gameplay change. |

Each version is an annotated Git tag on the working branch. Every version's
commit message also contains its version string. Up to `v1.6.1` the branch
history is linear: each later version contains the previous fixes. `v1.6.2`
is a merge of `origin/main` (`89fa144`) and only adds its validator files.

### Files that changed

- `The lost Island - Git.inform/Source/story.ni` — the only gameplay file.
- `Tests/audit_remediation/` — `scenarios.json`, `run_scenarios.py`, `README.md`,
  `results.json` and `transcripts/`.
- `Documentation/AUDIT_REMEDIATION.md` — this plan and report.

## Functional verification

### Acceptance suite

[Tests/audit_remediation/README.md](../Tests/audit_remediation/README.md) explains
how to rebuild the Glulx story and rerun the suite. The suite runs 29 scenarios in
fresh Voxam processes and checks expected text, forbidden text and exact counts
after whitespace normalisation. Eleven static source checks cover the five
earlier checks (conclusion phrase, lower-bound phrase, removed unguarded
decrement, cleared command synonyms, 22 legacy test definitions), that only the
two tier-6 openings are single-choice, that tiers 1–5 are not single-choice
rows, that the required-answer counts exclude negative-affection answers, the
`(optional)` menu label, the `0. Leave the conversation.` line and the dedicated
leave branch.

Result on the `v1.8.0` build: **29/29 scenarios passed and 11/11 source checks
passed**. The withdrawn v1.7.0 suite passed 26/26 (8 checks) but tested the
wrong rule; its single-choice routes were re-authored for v1.8.0. Exact outputs
are in `Tests/audit_remediation/transcripts/`; the machine-readable verdicts
are in `Tests/audit_remediation/results.json`.

| Evidence | Scenario ids |
|---|---|
| Romantic ending text for each character, fulfilled and unfulfilled, ends in the final question | `end-mira-fulfilled`, `end-mira-unfulfilled`, `end-kael-fulfilled`, `end-kael-unfulfilled` |
| Collapse ends the story, takes priority over NG+, and closes the active conversation | `end-collapse-terminal-with-dlg03` |
| First solo departure enters NG+ once; a later solo departure ends with the full lore or no-lore text | `end-solo-first-ngplus-once`, `end-second-cycle-ends-legacy-script` |
| NG+ resets relationships and dialogue but keeps skills, counters, known world state and unlocked memory | `end-ngplus-preserves-knowledge`, `ngplus-memory-persists` |
| Tune replies and menu closure for ocarina, reed pipe and flute (correct and incorrect) | `mus-all-instruments`, `mus-tune-menu-closes` |
| Unaddressed, addressed and SPEAK Vault forms; early and wrong-phrase gates; already-open reply | `par-unaddressed-say`, `par-addressed-say`, `par-speak`, `par-early-sealed`, `par-wrong-phrase` |
| Need-more-time revisit for both characters, re-choosing 3, later fulfilling answer and its ending | `dlg01-mira-revisit`, `dlg01-kael-revisit` |
| Negative answers are optional and can be skipped; all required answers still complete the tier; an optional negative answer stays selectable | `dlg02-negative-answer-optional`, `dlg02-negative-still-selectable` |
| Every dialogue menu offers 0; leave and resume the same tier with its chosen answers; leaving before any answer works | `dlg02-leave-and-return`, `dlg02-leave-without-answer` |
| Required-only completion respects the extra gate; tablet unlock reopens tier 3 | `dlg02-gate-conditioned-next-tier` |
| Negative answer at 0 keeps 0, then later answers can raise it; the v1.8.0 `mus-all-instruments` route (no negative answers chosen) reaches the expected state Mira 6 / Kael 9 | `rel01-mira-negative-at-zero`, `rel01-kael-negative-at-zero`, `mus-all-instruments` |
| Four memory gifts unlock their flags | `memory-amulet`, `memory-shard`, `memory-dividers`, `memory-songbook` |

### Reproduced on the fresh baseline before fixing

- `v1.0.0` parent: the second departure printed its text and `LOOK`, `MOOD` and
  movement were still accepted; a Mira romance departure printed the solo text.
- `v1.1.0` parent: a valid ocarina tune printed nothing, the tune menu stayed
  open, and an out-of-range number still got the tune-menu message. The same was
  reproduced for reed pipe and flute in the full route.
- `v1.2.0` parent: `SAY SAEL RUUN VAREN` produced `There is no reply.` while the
  addressed form opened the Vault.
- `v1.3.0` parent: after “need more time” the next `TALK TO` gave the idle line
  and `progress` was already 6 for both characters.
- `v1.4.0` parent: after collapse the remaining menu was shown and the next
  number was accepted.
- `v1.5.0` parent: `NORTH / TALK TO MIRA / 4 / MOOD` printed affection −1.

### Historical `Test ... with` definitions

The 22 scripts in Part C were not edited and are not treated as passing
assertions. They were written around the old repeated-choice dialogue flow;
enough of them repeat a discussed answer or leave a conversation early. They
were replayed through v1.5.0, where the all-options rule (DLG-02) was still in
place. After v1.7.0 their paths differ again, so they must not be used as
pass/fail verdicts. `second-cycle-ends` remains asserted separately by
`end-second-cycle-ends-legacy-script`. The suite in `Tests/audit_remediation/`
is the acceptance evidence for the fixes.

## v1.7.0 — DLG-02 single-choice experiment (withdrawn)

This section records a withdrawn interpretation. v1.7.0 was replaced by v1.8.0.

After the first publication the author reviewed DLG-02 and decided the
all-answers requirement is wrong because it forces the player to choose a
negative reply. The replacement rule is the existing single-choice tier
behaviour, applied to every tier: choose one answer and the tier ends; the
other answers are optional.

### Implemented

- All 12 rows of `Table of Dialogue Openings` now have `single choice tier` =
  `true` (10 rows flipped; the two tier-6 rows already had it).
- The DLG-01 waiting guard now also requires `the talk stage ... is the last
  stage`. Without that restriction it would match every newly single-choice
  tier and stop unfulfilled ordinary tiers from advancing.
- `Dialogue/dialogue_workbook.xlsx` and `Dialogue/dialogue_overview.md` were
  regenerated from the source with `Tools/dialogue_workbook.py export`.
- `DIALOGUE_AUTHORING.md`, `DIALOGUE_WORKBOOK.md` and `CHARACTER_SYSTEMS.md`
  now describe the single-choice rule; the earlier all-answers statements are
  superseded.
- No dialogue wording, reply, affection outcome, reveal, fulfilment flag, tier
  gate or ending was changed.

### Verified

- `dlg02-one-answer-completes-tier`: one answer to Mira at tier 1 immediately
  shows the tier-2 menu; `mood` is affection 2, progress 1.
- `dlg02-negative-choice-not-required`: choosing only `4` (Stay silent, −1 → 0)
  ends tier 1 and shows tier 2; the negative answer was not needed.
- All older routes were re-authored for one answer per tier and pass again:
  both romances (fulfilled/unfulfilled), collapse, solo NG+ once, knowledge
  persistence, DLG-01 revisit, all three instruments, all Vault forms, both
  memory checks and all four memory gifts.
- Full single-choice route: all four skills reach level 3, counters are
  Charted 8 / Read 5 / Translated 4, and the ending is still reachable; the
  route's final affection is Mira 9 / Kael 7, not the old 7 / 9.
- The acceptance suite is **26/26 scenarios and 8/8 source checks** on the
  `v1.7.0` build. Transcripts and `results.json` were replaced by that run.

### Consequences

- A player can select the positive reply and move on without selecting any
  negative reply. Menu text says “Choose one option to conclude this
  conversation.” and the old `n/total` / “Already discussed” progress lines no
  longer appear for current tiers.
- Each tier grants at most the affection of the single chosen answer. The
  maximum is still enough for both romances (Mira 2+2+2+3+3, Kael 2+2+2+3+3);
  the detailed totals and drains differ from all-options play and the old
  single-choice routes in the v1.5.0 tests no longer apply.
- Answers not chosen are not revisited: the tier is complete after the first
  answer. The dormant all-answers code path remains in the source for a row
  with `single choice tier` = `false`, but no current row uses it.

## v1.8.0 — DLG-02 final design: optional negatives and leaving dialogue

After the revocation above the author clarified the rule: initially **only
negative-affection answers are optional**; all other available answers remain
required and will be classified later (critical versus skippable). Every
dialogue gets an option to leave and come back. When all required answers are
chosen and the extra gate is open, the game advances even if optional answers
were skipped. Chapters for the story are a planned later addition and were not
implemented in this version.

### Implemented

- Tiers 1–5 are all-answers tiers again and tier 6 remains single-choice.
- A required answer is an available answer whose `affection change` is not
  negative. An available answer with a negative change is optional: it stays
  selectable, still lowers affection (floored at 0), is labelled `(optional)`
  in the menu and is excluded from the required counts. It never keeps a tier
  unfinished; choosing it after or before required answers just records it.
- `has unfinished dialogue choices`, `all required dialogue choices are
  complete`, the progress count and `next dialogue tier` all use the required
  subset. After all required answers are chosen the tier finishes and the next
  open tier is offered. If its gate is still closed, the normal farewell and
  hint are shown; after satisfying the condition, `TALK TO` opens it.
- Every dialogue menu ends with `0. Leave the conversation.`. `0` is accepted
  only in a dialogue (never by the tune menu). Leaving clears the talk stage,
  prints that `TALK TO` can resume it and keeps `choice chosen` and `progress`.
  A later `TALK TO` reopens the same tier with its required progress and
  already discussed answers intact.
- The DLG-01 waiting guard still applies only to the last stage; with tiers
  1–5 back on the all-answers path this remains necessary only for tier 6.
- Dialogue workbook and overview were regenerated; DIALOGUE_AUTHORING.md,
  DIALOGUE_WORKBOOK.md and CHARACTER_SYSTEMS.md were updated. No wording,
  reply, affection outcome, gate or ending was changed.

### Verified

- `dlg02-negative-answer-optional`: choosing only 1, 2 and 3 at Mira tier 1
  (not negative 4) completes the tier and shows tier 2; `mood` gives affection
  3, progress 1. The menu shows `4. Stay silent. (optional)`, `0. Leave the
  conversation.` and `0/2 - Tier progress.` for tier 2.
- `dlg02-negative-still-selectable`: choosing 4 first at affection 0 clamps to
  0 and leaves progress 0; then 1, 2, 3 complete the tier at affection 3,
  progress 1. The menu lists `Already discussed: 4`.
- `dlg02-leave-and-return`: choose 1, type 0, read the leave message, walk
  south, return and `TALK TO`; the same tier shows 1/3 and `Already discussed:
  1`. Choosing 2 and 3 completes it at affection 3, progress 1.
- `dlg02-leave-without-answer`: 0 immediately leaves; `TALK TO` shows the
  untouched tier again.
- `dlg02-gate-conditioned-next-tier`: after required answers for tier 2 (1, 2,
  not optional 3) the tablet gate still keeps tier 3 closed; after examining
  the tablet, `TALK TO` shows the tier-3 menu with 0/2 required answers.
- One continuous v1.8.0 test route (`mus-all-instruments`) chooses no negative
  answer. It completes Kael tiers 1–4 and Mira tiers 1–2 (required answers
  only), leaves the Mira tier-3 menu with `0`, and from that state reaches all
  four skills at level 3 and all three instruments; its derived scenarios also
  open the Vault and enter NG+. The state after the route is Mira 6 / Kael 9
  (progress 2 and 4), collapse false. It is not a route through every dialogue
  tier. Both endings, both romances, collapse, DLG-01, music, Vault forms,
  memory flags and NG+ are re-tested in 29 scenarios.
- The acceptance suite is **29/29 scenarios and 11/11 source checks** on the
  `v1.8.0` build; transcripts and `results.json` were replaced by that run.

### Consequences and open analysis

- Skipping every optional negative answer raises total affection a lot: in the
  old all-options route removing all negatives produced triangle collapse
  before the later skills could be taught. The v1.8.0 `mus-all-instruments`
  route is the same route described in Verified above: it stops after Mira
  tier 2 and Kael tier 4 (after Mira tier 2 it leaves the tier-3 menu with 0)
  rather than completing every tier, and still reaches all skills, instruments,
  Vault and NG+. This is not a second, contradictory route; the wording “full”
  means that the run covers all skill and instrument checks, not all tiers.
  Optional answers can be chosen when wanted.
- Only negative-affection answers are optional in this version. All remaining
  non-negative answers (including purely informational ones) stay required.
  Identifying which of those are critical and which may be skipped is still a
  pending analysis; an authority column or explicit optional flag is not yet
  introduced.
- Preliminary screening for that later analysis (no behaviour change): the
  current rows with structural flags are cove reveals Mira 4.1, Mira 4.2 and
  Kael 3.1; fulfilment Mira 6.1/6.2 and Kael 6.1/6.2; and the Kael 4.1
  compass-gift. Those are the first candidates for “critical”. Every other
  currently required answer only changes reply text or affection, so making any
  of them optional must also re-check the threshold sums: affection 4 for
  familiarity, 6 for lessons, 8 for confession, 10 for collapse, and the two
  rivalry drain levels. That per-tier classification is still to be decided.
- Story chapters are a future plan only; this version adds no chapters.

## v1.8.1 — review follow-up

Two review findings were fixed; there is no gameplay change.

- `Tools/dialogue_workbook.py::render_overview` now applies the same rule as
  the game: an available answer with a negative affection change is optional.
  The tier index and the per-tier rule show the required and optional counts
  (for example `3 required, 1 optional`), optional answers get `(optional)` in
  their heading, and the legend says that each menu offers option 0 to leave
  the conversation. The workbook Start-here sheet no longer says that tiers
  1-5 require every available option. The workbook and overview were
  regenerated from source.
- `Tools/test_dialogue_workbook_overview.py` guards the wording: the old
  all-answers sentence is gone, every negative-affection choice is marked
  optional (10 of them), and the committed overview equals generator output.
- The report now names one v1.8.0 route explicitly. `mus-all-instruments`
  completes Kael tiers 1–4 and Mira tiers 1–2 only, then leaves the Mira
  tier-3 menu with 0. From that state it reaches all four skills at level 3
  and all three instruments; the derived scenarios open the Vault and enter
  NG+. Its state is Mira 6 / Kael 9 (progress 2 and 4), collapse false. It is
  not a run through every dialogue tier. The two earlier statements are now
  one consistent description.

## Publication

- The private source repository now has branch `fix/audit-remediation-b6d0dc7`
  and tags `v1.0.0` through `v1.8.0` (the v1.8.0 branch tip and tag were pushed
  after the final DLG-02 change). We did not commit to `main`; it advanced
  independently to `89fa144` (validator) and our branch merged that commit as
  `v1.6.2`.
- GitHub does not allow a public fork of a private upstream: a fork would
  inherit private visibility, and a personal account cannot create a second
  fork of its own repository without an organization. No organization is
  available here, and making the upstream repository public was not requested
  and was not done.
- Therefore the public publication is a standalone **public fork snapshot**:
  <https://github.com/hadrino/The-lost-Island-audit-remediation>. It contains
  `main` (now at `89fa144`), the remediation branch, every version tag and a
  GitHub Release for each version. GitHub reports its `fork` field as `false`:
  it is a public derivative copy, not a fork in GitHub's fork network.
- The public snapshot's default branch is `fix/audit-remediation-b6d0dc7`, so the
  published remediation state opens first; its `main` is the same `89fa144` as
  the private upstream's main.
- Each fixed problem has its own version tag and release: `v1.3.0` is DLG-01,
  `v1.4.0` is DLG-03, `v1.7.0` was the withdrawn DLG-02 experiment and `v1.8.0`
  is the final DLG-02 design (DLG-02 was a documented no-change decision at
  v1.5.0 and was revised after author review). Multiple separate GitHub fork
  networks were not available for this
  private, personally owned upstream; the versions are the requested
  per-problem forks of the code.
## Consequences and limits

- Collapse remains a dead end by design: because both characters are hostile,
  there is no later tier and the collapse ending is the only way out. This is
  the recorded priority decision; it can be revisited separately if the author
  prefers NG+ after collapse.
- After collapse the remaining part of the unfinished tier is abandoned and the
  collapsing choice is not counted as discussed. Dialogue progress before the
  collapse is retained in the state; it has no further effect because the tier
  gate requires a friendly attitude.
- The SAY/SPEAK change means those two words no longer invoke the Standard Rules
  ANSWER shortcut (which produced only “There is no reply.” in this game). They
  now always go through the game's speaking action; `ANSWER` and `SHOUT` remain
  unchanged. The addressed Vault phrase still works through the same text topic.
- No save-file format was added or changed and no new state variables were
  introduced. Correctness was checked in Voxam only; the native IDE preview and
  a second interpreter were not exercised.
- v1.8.0 replaces the withdrawn v1.7.0 rule: required non-negative answers must
  still all be chosen, while negative-affection answers are optional. The 0
  leave option allows pausing a tier; its chosen answers and progress survive.
- The separate uncommitted documentation-validator work seen in the source
  snapshot was not part of this remediation and is not included in these tags.
