# Audit remediation — plan, decisions and report

This document is the working plan and the final report for the remediation of the
findings in [TECHNICAL_AUDIT_B6D0DC7.md](TECHNICAL_AUDIT_B6D0DC7.md) and
[ISSUE_WORK_PROMPTS.md](ISSUE_WORK_PROMPTS.md). It was produced on a separate
branch of a separate working copy; `main` was not changed.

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
| DLG-02 | Keep the existing rule: every available answer in an ordinary tier must be chosen. This was an explicit historical decision; no code change. |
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
how to rebuild the Glulx story and rerun the suite. The suite runs 26 scenarios in
fresh Voxam processes and checks expected text, forbidden text and exact counts
after whitespace normalisation. Five static source checks cover the single
conclusion phrase, the single lower-bound phrase, the removed unguarded
decrement, the cleared command synonyms and the presence of the 22 historical
`Test ... with` definitions.

Result on the `v1.5.0` build: **26/26 scenarios passed and 5/5 source checks
passed**. Exact outputs are in `Tests/audit_remediation/transcripts/`; the
machine-readable verdicts are in `Tests/audit_remediation/results.json`.

| Evidence | Scenario ids |
|---|---|
| Romantic ending text for each character, fulfilled and unfulfilled, ends in the final question | `end-mira-fulfilled`, `end-mira-unfulfilled`, `end-kael-fulfilled`, `end-kael-unfulfilled` |
| Collapse ends the story, takes priority over NG+, and closes the active conversation | `end-collapse-terminal-with-dlg03` |
| First solo departure enters NG+ once; a later solo departure ends with the full lore or no-lore text | `end-solo-first-ngplus-once`, `end-second-cycle-ends-legacy-script` |
| NG+ resets relationships and dialogue but keeps skills, counters, known world state and unlocked memory | `end-ngplus-preserves-knowledge`, `ngplus-memory-persists` |
| Tune replies and menu closure for ocarina, reed pipe and flute (correct and incorrect) | `mus-all-instruments`, `mus-tune-menu-closes` |
| Unaddressed, addressed and SPEAK Vault forms; early and wrong-phrase gates; already-open reply | `par-unaddressed-say`, `par-addressed-say`, `par-speak`, `par-early-sealed`, `par-wrong-phrase` |
| Need-more-time revisit for both characters, re-choosing 3, later fulfilling answer and its ending | `dlg01-mira-revisit`, `dlg01-kael-revisit` |
| All-options rule retained: partial tier blocks movement; completing all four opens tier 2 | `dlg02-partial-tier-blocks`, `dlg02-all-options-complete-tier` |
| Negative answer at 0 keeps 0, then later answers can raise it; the full route shows the expected rivalry drains as Mira 7 / Kael 9 | `rel01-mira-negative-at-zero`, `rel01-kael-negative-at-zero`, `mus-all-instruments` |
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

The 22 scripts in Part C were replayed in fresh sessions before and after the
changes. They were not edited and are not treated as passing assertions: most
repeat an already-discussed choice or leave a conversation before its ordinary
tier is complete, so they stop at the all-options rule (DLG-02), which was kept
deliberately. Those are test-script assumptions, not gameplay regressions.
`second-cycle-ends` is the one legacy sequence whose observed endpoint changes:
it now reaches a terminal ending (also asserted by
`end-second-cycle-ends-legacy-script`). The suite in `Tests/audit_remediation/` is
the acceptance evidence for the fixes.

## Publication

- The private source repository now has branch `fix/audit-remediation-b6d0dc7`
  and tags `v1.0.0` through `v1.6.2`. We did not commit to `main`; it advanced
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
- Each fixed problem has its own version tag and release (the pair
  `v1.3.0`/`v1.4.0` are the two DLG decisions with code changes; DLG-02 is a
  documented no-change decision). Multiple separate GitHub fork networks were
  not available for this private, personally owned upstream; the versions are
  the requested per-problem forks of the code.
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
- The separate uncommitted documentation-validator work seen in the source
  snapshot was not part of this remediation and is not included in these tags.
