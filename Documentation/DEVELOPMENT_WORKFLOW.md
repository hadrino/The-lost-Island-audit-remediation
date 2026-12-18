# Development Workflow

## Shared source of truth

GitHub repository: `hadrino/The-lost-Island---Git`

The active source file is:

`The lost Island - Git.inform/Source/story.ni`

Always inspect the current repository state, branch, and commit before analysing or modifying code. Do not assume a local copy, previous chat attachment, or AI-generated version is current.

## Roles and collaboration

The project may be assisted by ChatGPT, Claude, and OpenAI Codex. These tools do not share an automatically synchronised working directory. GitHub is the shared hand-off point.

- Codex may work with the local Git working copy.
- Claude may work through its own GitHub-connected environment.
- ChatGPT may analyse, design, document, and audit; when connected to GitHub, it must still inspect the current repository state before making claims about the active source.

Avoid concurrent edits to the same file. Before handing work to another tool, identify the exact branch and commit being reviewed. Do not assume that one tool's local changes are visible to another until they are committed/pushed or otherwise explicitly shared.

## Authorization

Unless the user explicitly authorises changes, work in read-only mode:

- Inspect and analyse.
- Identify bugs and risks.
- Explain current behaviour.
- Propose changes.

Do not create, edit, move, rename, delete, patch, commit, or push project files without explicit authorisation.

A request for an audit, explanation, review, or recommendation is not permission to modify files. Authorisation to update documentation does not authorise changes to the active game source or historical archive.

## Required workflow

Use this sequence:

1. **INSPECT** — Read current `AGENTS.md`, identify the active branch and commit, and inspect relevant source files.
2. **ANALYSE** — Trace related Inform 7 rules, phrases, variables, tables, scenes, actions, and dependencies.
3. **EXPLAIN** — Describe verified behaviour and distinguish it from assumptions.
4. **PROPOSE** — Specify the intended scope, affected files, gameplay consequences, and tests.
5. **WAIT FOR APPROVAL** — Obtain explicit approval before implementation when approval is required.
6. **IMPLEMENT** — Make only the authorised changes.
7. **REVIEW** — Inspect the complete diff and confirm that no unrelated files or functionality changed.
8. **TEST** — Compile with Inform 7 and run relevant gameplay/test scenarios. Report exact results; never claim success without running the tests.

## Inform 7 safeguards

- Preserve Inform 7 syntax and established project conventions.
- Inspect related rules, phrases, variables, tables, kinds, scenes, and activities before changing anything.
- Keep changes minimal.
- Do not silently add story, dialogue, characters, items, or mechanics.
- Explain gameplay consequences before changing relationship, dialogue, item, skill, ending, or NG+ logic.
- Do not modify the original project outside the Git repository.

## Dialogue authoring workflow

Before editing dialogue, read:

- [DIALOGUE_AUTHORING.md](DIALOGUE_AUTHORING.md)
- [DIALOGUE_WORKBOOK.md](DIALOGUE_WORKBOOK.md)

The active source `story.ni` is authoritative. Edit openings in `Table of Dialogue Openings` and labels, replies, and outcomes in `Table of Dialogue Choices` (Section 3A). The generic dialogue rules in Section 4 read those tables. Do not reintroduce separate per-character `Carry out picking` rules for individual dialogue options.

The repository provides:

- `Dialogue/dialogue_workbook.xlsx` — editable workbook.
- `Dialogue/dialogue_overview.md` — readable export.
- `Tools/dialogue_workbook.py` — validation and synchronisation utility.
- `Tools/requirements-dialogue.txt` — Python dependency declaration.

Run these commands from the repository root, using a Python environment with the declared dependency installed:

1. **Validate the workbook**
   `python Tools/dialogue_workbook.py check`

2. **Preview the proposed source change (dry run)**
   `python Tools/dialogue_workbook.py import`

3. **Apply the accepted workbook changes to the two dialogue tables**
   `python Tools/dialogue_workbook.py import --write`

4. **Refresh the workbook and Markdown overview from the source**
   `python Tools/dialogue_workbook.py export`

**Important:** `export` overwrites both `Dialogue/dialogue_workbook.xlsx` and `Dialogue/dialogue_overview.md` from `story.ni`. Do not run it while the workbook contains edits that have not been imported; those edits would be lost.

The safe round trip is: edit workbook → save → `check` → `import` (dry run) → review diff → obtain/confirm approval → `import --write` → inspect diff → compile → test affected dialogue → commit. Do not use the workbook as an independent source of truth.

## Historical archive

`Archive/Claude/` is read-only. Its versions and Stage 2 files are historical evidence, not active code. Do not edit them or treat the latest archived file as authoritative.

## Testing and version alignment

Before testing:

- Confirm that the local working copy matches the intended GitHub commit.
- Record the exact commit SHA used for the test pass.
- Record the Inform 7 compiler version and compilation result.
- Run relevant built-in tests and additional manual scenarios.
- Restart between test scripts when they are stateful and are not intended to share a session.
- Record failures and unexpected behaviour without silently changing the source.

A historical audit compared 43 scenarios on pre-merge copies of `main` and `feature/dialogue-authoring`; each recorded 30 PASS and 13 FAIL, with no dialogue differences reported. This does not certify the current merged `main`. Re-run relevant cases against the current commit and retain exact transcripts/results. See [KNOWN_ISSUES.md](KNOWN_ISSUES.md) and [NEW_GAME_PLUS.md](NEW_GAME_PLUS.md).

## Documentation maintenance

When mechanics or project decisions change, update the relevant document(s) in the same authorised documentation task. Keep these labels distinct:

- `DECISION` — an explicit design decision.
- `IMPLEMENTED` — behaviour visible in the active source.
- `FUTURE DIRECTION` — an idea or direction not yet implemented.
- `UNRESOLVED` — a question awaiting a decision.
- `TEST FAILURE` — a test did not meet its recorded expected result.
- `NEEDS VERIFICATION` — evidence is insufficient to classify the behaviour.
- `CONFIRMED BUG` — a reproducible defect with a clear expected result.
- `TESTING REQUIRED` — implemented or intended behaviour that has not been validated.

Do not upgrade a proposal to a decision, a test failure to a confirmed bug, or source-level intent to verified runtime behaviour without evidence.
