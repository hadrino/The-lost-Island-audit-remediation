# Dialogue Authoring Guide

Status: merged into `main` through pull request #1 on 18 December 2026. The current repository baseline for the documentation refresh is commit `34a115d58c4a73e505b7b64a4367f3768a756fdc`.  
Scope: numbered dialogue choices for Mira and Kael in *The Lost Island*. The refactor moves existing dialogue text and outcomes only; it does not change the story, characters, affection values, gates, skills, or endings.

> **v1.8.0 (DLG-02 update):** an available answer with a negative `affection change` is optional; every other available answer is still required. An all-answers tier finishes when all its required answers are chosen, so a negative reply never has to be selected. Every dialogue menu also offers `0. Leave the conversation.`: leave at any time, keep your chosen answers and resume the same tier later with `TALK TO`. The v1.7.0 experiment that made every tier single-choice was withdrawn.

For the spreadsheet editor and round-trip workflow, see [DIALOGUE_WORKBOOK.md](DIALOGUE_WORKBOOK.md).

## In one minute

All 38 dialogue options (19 per speaker) now live in two tables in `The lost Island - Git.inform/Source/story.ni`, Section 3A:

1. `Table of Dialogue Openings` — the paragraph that opens each character's tier, and whether one answer ends the tier.
2. `Table of Dialogue Choices` — the label on the menu, the reply, and the outcome of every numbered option.

A single, generic `Carry out picking` rule in Section 4 reads those rows and prints the reply and applies the outcome. There are no longer any separate `Carry out picking when the talk partner is Mira/Kael ...` rules in Sections 11–12.

To change dialogue wording, edit the relevant table row. To add an option, add a row. To remove an option, delete its row. No matching menu text or reaction rule needs to be edited.

## Where the dialogue data lives

```text
Table of Dialogue Openings   (speaker + tier)
    opening text
    single choice tier?
             |
             v
Table of Dialogue Choices   (speaker + tier + choice number)
    choice text -> reply text -> affection change / reveals cove / fulfils speaker / special effect
```

### `Table of Dialogue Openings`

| Column | Meaning |
|---|---|
| `opening speaker` | A person: `Mira` or `Kael`. |
| `opening tier` | Number of the dialogue tier (currently 1–6). |
| `opening text` | The paragraph printed before the numbered options. Keep it in double quotes; I7 substitutions such as `[address of Mira]` still work. |
| `single choice tier` | `true` means one selected option ends the tier (tier 6 for both characters). `false` means the tier ends only when all required available options are chosen (tiers 1–5). A required answer is any available answer whose `affection change` is not negative; answers with a negative change are optional and never block completion. |

### `Table of Dialogue Choices`

| Column | Meaning |
|---|---|
| `dialogue person` | The speaker: `Mira` or `Kael`. |
| `tier number` | The tier this option belongs to. |
| `choice number` | The number the player types. Keep it unique and positive for this speaker and tier. Numbering from 1 without gaps is recommended; gaps are accepted with a warning. |
| `choice text` | The menu label. It is printed as `[choice number]. [choice text]`; the current rows include their final full stop. |
| `reply text` | The complete reply printed when the option is selected. It is a quoted I7 text, so `[address of Mira]` and other substitutions still work. A literal double quotation mark in visible text is written `[quotation mark]`; the workbook tool converts ordinary double quotes to that substitution. |
| `affection change` | Signed number. A positive value calls `raise affection of P by N` (normal cap and rivalry rules). A negative value calls `decrease the affection of P by abs(N)`. `0` does nothing. |
| `reveals cove` | `true` calls `reveal the hidden path` after the reply/affection step. |
| `fulfils speaker` | `true` sets the speaker (`P`) to `fulfilled` after the reply/affection step. |
| `special effect` | `ordinary` for every normal option. The only special value is `compass-gift` on Kael's tier 4, choice 1. |
| `special reply text` | Text used instead of `reply text` when a `compass-gift` option is selected while the player carries the weathered compass. `""` for every other row. |
| `choice available` | `true` means the option is listed and can be selected. `false` hides it until `unlock dialogue choice ...` is called. Every current row is `true`. A listed answer is required unless its `affection change` is negative (optional). |
| `choice chosen` | Starts `false`; the engine sets it to `true` after selection. `reset relationships of P` clears these on NG+. |

Keep columns tab-separated. In particular, editing the table in a plain-text editor must use real tab characters, not spaces. Do not put a blank line inside a table.

## Recipes

### Change existing wording

- Opening paragraph: edit `opening text` in `Table of Dialogue Openings`.
- Menu label: edit `choice text` in `Table of Dialogue Choices`.
- Reply: edit `reply text` (and, for Kael's compass option only, also `special reply text`).
- Outcome: edit `affection change`, `reveals cove`, or `fulfils speaker` in the same row.

For example, the existing Mira tier 1, choice 2 row is:

```text
Mira	1	2	"Compliment her work."	"She smiles, caught off guard. 'Nobody ever notices.'"	2	false	false	ordinary	""	true	false
```

### Add an option to an existing tier

1. Choose the next unused `choice number` for that speaker and tier. Five-option tiers are supported; there is no longer a hard-coded maximum of four.
2. Add one complete tab-separated row to `Table of Dialogue Choices`.
3. Use `ordinary` and `""` when no special effect is needed.

Example only (this row is not in the game):

```text
Kael	2	4	"Ask about the weather."	"Kael looks at the clouds and smiles."	1	false	false	ordinary	""	true	false
```

The menu, selection checks and progression all read the table, so no other edit is needed. An available answer with a negative affection change is optional; all other available answers are required. An all-answers tier ends when every required answer is chosen; a `single choice tier` ends after any one answer.

### Remove an option

Delete its complete row. The menu and all counts recalculate from the remaining rows. Do not leave a tier with zero available choices, because it cannot finish. The removed option will then show the normal `That dialogue option is not available.` response if selected. If you remove a middle option, renumber the remaining options from 1 for a tidy menu; a gap still runs but is reported as a warning by the workbook check.

### Hide an option until later

Set its `choice available` to `false`, then call `unlock dialogue choice N for P at tier T` from the rule that should reveal it. The option is hidden until unlocked; once unlocked it is selectable and, when its affection change is not negative, counts as a required answer. No current row starts hidden. The old unused `extra choice` column and `show extra dialogue choices` phrase were removed.

### Add or remove a whole tier

1. Add or remove its row in `Table of Dialogue Openings` (speaker, tier, opening text, `single choice tier`).
2. Add or remove that speaker's rows for the tier in `Table of Dialogue Choices`.
3. For a new highest tier, raise `last stage of Mira` / `last stage of Kael` in `When play begins` (currently 6).
4. Review `To decide whether tier (N - a number) is open for (P - a person)` in Section 3. Gate conditions are still deliberate game logic there, not table data. Add a condition for the new tier where needed.
5. Tiers must remain contiguous starting at 1. Renumber later tiers consistently in both tables and any gate conditions if you insert a tier in the middle.

A new highest tier with no extra gate needs only the two table rows and the higher `last stage`. `next dialogue tier` then offers it after the previous tier finishes.

### The one special case: Kael's compass

Kael tier 4, choice 1 (`Give him the compass.`) keeps its original conditional behaviour:

- Carrying `the weathered compass`: `compass-gift` moves the compass to Kael, prints `special reply text`, and raises affection by the normal `affection change` (1) plus 2 = 3.
- Not carrying it: the ordinary `reply text` is printed and `affection change` (1) applies.

This logic is the `special effect` branch of the generic `Carry out picking` rule in Section 4. A new special effect therefore needs a new value in the `dialogue outcome` kind and a branch there; ordinary options never need code.

## Engine summary (for reviewers)

- `next dialogue tier for P` returns the earliest tier up to `progress of P` that still has an unchosen required available option; otherwise it returns `progress + 1`. Optional (negative-affection) unchosen answers never hold a tier open.
- `tier T is open for P` is unchanged: friendly attitude, not past `last stage`, plus the existing per-tier conditions.
- Selecting an available, unchosen number calls the single `Carry out picking` rule, which reads its row, prints the reply and applies its outcome.
- `Last carry out picking rule` marks the row `choice chosen`. A single-choice tier finishes at once; otherwise it finishes when all required available answers are chosen. Optional answers may be skipped. Choice `0` is special: it does not touch the table, clears the talk stage and tells the player that `TALK TO` can resume the tier. Previously chosen answers and `progress` are kept.
- The menu labels negative-affection answers `(optional)`, appends `0. Leave the conversation.` and counts only required answers in `n/total - Tier progress.`
- `reset relationships of P` still clears `choice chosen` for every row of that speaker. Because it is table-driven, new rows reset automatically.
- The tune menu (`tune-menu-open`) is separate and unchanged. The old 1–4 boundary message for music is preserved; dialogue numbers above 4 are accepted only when the table contains a row with that number.

## Verification performed for the dialogue refactor (historical)

These notes describe the original dialogue-table refactor and its then all-answers verification. They are not acceptance evidence for later versions; the current evidence is in `Tests/audit_remediation/` and [AUDIT_REMEDIATION.md](AUDIT_REMEDIATION.md).

- Before merge, Inform 7 build 6M62 (`ni.exe`) and Inform 6.33N in Glulx mode (`inform6.exe -G`) compiled the refactored source and produced `output.ulx`. These branch-level checks are historical verification of the refactor, not a fresh compile of every later change on current `main`.
- Baseline and refactored binaries produced identical transcripts (after removing the runner's `Running <file>` banner) for these cases:
  - Mira tier 1 all four options.
  - Full Mira route through tiers 1–6, including every option in tiers 1–5 and each of the three tier-6 options in separate runs.
  - Full Kael route through tiers 1–6, including all options, the carried-compass reply, and each of the three tier-6 options in separate runs.
  - Kael tier 4 without carrying the compass (ordinary reply path).
  - Invalid numbered input (`0`, `5`, a repeated option) to confirm the old messages remain.
  - Re-talking after tier 6 to confirm the fulfilled-specific idle line appears for choices 1 and 2 and the unfulfilled line for choice 3, for both characters.
- A temporary copy of the project was compiled after adding a fifth option to Mira tier 1 and deleting Mira tier 2, choice 3. It compiled, showed five options and the fifth reply, counted 1/5, then showed the reduced two-option tier and reached tier 3 normally. The temporary copy was not committed.
- The pre-existing `Test ... with` definitions in Part C were not rewritten. The legacy `mira-route` script fails against unmodified `main` as well as this refactor, so those definitions must not be treated as a passing regression suite.
- The spreadsheet round trip (export, validation, dry run, import --write, compile and play) was additionally exercised with edited text, quotes, a fifth option, an option removal and a rejected duplicate. See [DIALOGUE_WORKBOOK.md](DIALOGUE_WORKBOOK.md).

## Sharing this with ChatGPT, Claude, or Gemini

Copy this prompt into the other AI conversation and attach or point it at the current branch/commit:

```text
You are working on The Lost Island, an Inform 7 (build 6M62) game in GitHub repository hadrino/The-lost-Island---Git. Read AGENTS.md and Documentation/DIALOGUE_AUTHORING.md first, then read Section 3A and Section 4 of The lost Island - Git.inform/Source/story.ni. Our scope is dialogue mechanics only: do not rewrite story text, other game systems, or plot.

Dialogue openings, labels, replies and outcomes are in Table of Dialogue Openings and Table of Dialogue Choices. Do not reintroduce per-character Carry out picking reactions. For a dialogue content edit, name the exact table rows to add, change or remove and show the full rows. For a mechanics change, name the rule and explain its effect on progress, availability, outcome and NG+ reset. After any change, compile with Inform 7 6M62 and check that existing dialogue output still matches, unless the content change is intentional. Return the diff, compile result and checks you ran. Do not edit or push anything until I approve.
```

The useful hand-off is therefore: repository + branch/commit + this guide + a small, explicit question. For a plain-text dialogue overview to attach to a chat, use Dialogue/dialogue_overview.md as described in [DIALOGUE_WORKBOOK.md](DIALOGUE_WORKBOOK.md).
