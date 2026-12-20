# Audit remediation scenario suite

This directory holds the functional acceptance suite for the
[audit at b6d0dc7](../../Documentation/TECHNICAL_AUDIT_B6D0DC7.md) and the remediation
documented in [AUDIT_REMEDIATION.md](../../Documentation/AUDIT_REMEDIATION.md).

## Files

- `scenarios.json` — scenario ids, issue ids, version, full command lists and
  literal expectations (`expect`, `forbid`, `counts`) plus source-level checks.
- `run_scenarios.py` — runs every scenario in its own Voxam process, normalises
  whitespace, checks the assertions and writes `results.json`.
- `results.json` — result of the last complete run on the v1.8.0 build
  (29 scenarios and 11 source checks).
- `transcripts/` — the exact plain-text output of every scenario from that run.

## What is covered

| Area | Scenario ids |
|---|---|
| Ending text, terminal endings, NG+ once | `end-mira-fulfilled`, `end-mira-unfulfilled`, `end-kael-fulfilled`, `end-kael-unfulfilled`, `end-solo-first-ngplus-once`, `end-second-cycle-ends-legacy-script` |
| Collapse priority and closing the conversation | `end-collapse-terminal-with-dlg03` |
| NG+ knowledge persistence and one-cycle reset | `end-ngplus-preserves-knowledge`, `ngplus-memory-persists` |
| Music feedback and menu closure, all three instruments | `mus-all-instruments`, `mus-tune-menu-closes` |
| Vault phrase syntax, prerequisites and alternatives | `par-unaddressed-say`, `par-addressed-say`, `par-speak`, `par-early-sealed`, `par-wrong-phrase` |
| Tier-6 need-more-time revisit, both characters | `dlg01-mira-revisit`, `dlg01-kael-revisit` |
| Optional negative answers; required remainder; leave with 0 and resume; gate before next tier (DLG-02, v1.8.0) | `dlg02-negative-answer-optional`, `dlg02-negative-still-selectable`, `dlg02-leave-and-return`, `dlg02-leave-without-answer`, `dlg02-gate-conditioned-next-tier` |
| Affection lower bound, later progress | `rel01-mira-negative-at-zero`, `rel01-kael-negative-at-zero` |
| Four memory gifts and a memory surviving NG+ | `memory-amulet`, `memory-shard`, `memory-dividers`, `memory-songbook`, `ngplus-memory-persists` |

The five DLG-02 scenarios assert the v1.8.0 rule: negative-affection answers are
optional, all other available answers are still required until a later
analysis; the menu marks optional answers, offers `0. Leave the conversation.`
and a later `TALK TO` resumes the same tier with chosen answers intact;
required completion still respects the extra tier gate. The eleven source
checks include the five earlier checks (conclusion phrase, lower-bound phrase,
cleared SAY/SPEAK synonyms, removed unguarded decrement, 22 legacy test
definitions) plus: only tier 6 is single-choice, tiers 1–5 are not, the
required-answer checks exclude negative-affection entries, the `(optional)`
label exists, the leave line exists, and option 0 has its leave branch.

## Build the story under test

Run from the repository root. The project uses Inform 7 build 6M62. A release
build generates `Build/auto.inf`; `inform6.exe -G` turns that into the Glulx
story used by the scenarios:

```powershell
& 'C:\Program Files (x86)\Inform 7\Compilers\ni.exe' -release `
    -internal 'C:\Program Files (x86)\Inform 7\Internal' `
    -project "$PWD\The lost Island - Git.inform" -format=ulx

& 'C:\Program Files (x86)\Inform 7\Compilers\inform6.exe' -G `
    'The lost Island - Git.inform\Build\auto.inf' `
    'The lost Island - Git.inform\Build\output.ulx'
```

The Build directory is ignored by Git; the source and tags are the
deliverables. The baseline build used for comparison was produced the same
way from `6b56dbc`.

## Run the scenarios

Requires Python 3 and the `voxam` package (2.8.0 was used; local copy in
`scratch/pylibs` in this workspace). If voxam is not on `sys.path`, pass its
parent directory with `--pythonpath`:

```powershell
python Tests/audit_remediation/run_scenarios.py `
    --ulx 'The lost Island - Git.inform\Build\output.ulx' `
    --pythonpath '..\scratch\pylibs'
```

Useful options: `--only id,id`, `--timeout 180`, `--outdir transcripts`,
`--json-out results.json`. Without `--outdir` the checked-in transcript
files are replaced; the runner exits non-zero on any failed assertion.

## Interpretation

- Each scenario starts a new interpreter process, so state never leaks
  between scenarios.
- Assertions compare normalised whitespace, not line breaks or ANSI layout.
- The 22 `Test ... with` scripts in Part C are historical and are **not**
  acceptance assertions: they were written for the previous repeated-choice
  dialogue flow and were left untouched. After v1.8.0 restored the all-answers
  rule with optional negatives their paths differ again, so they must not be used
  as pass/fail verdicts. The scenarios in this directory are the acceptance
  evidence.
- `second-cycle-ends` is also replayed as
  `end-second-cycle-ends-legacy-script`: the one legacy sequence whose
  endpoint changes from a returned prompt to a terminal ending.
- No dialogue text, reply, outcome or tier gate changed in this remediation.
  v1.8.0 restores the tier flags (tiers 1–5 all-answers, tier 6 single-choice),
  adds optional-negative handling and the 0 leave option; the dialogue workbook
  and overview were regenerated from the source.
