# Development History and Decision Register

## Purpose

This document separates confirmed project direction from current implementation, future ideas, and unresolved decisions. It is a concise decision register, not a complete transcript of the project's development conversations.

## Current evidence baseline

The documentation update is based on:

- Repository: `hadrino/The-lost-Island---Git`
- Branch: `main`
- Commit: `34a115d58c4a73e505b7b64a4367f3768a756fdc`
- Commit date: 18 December 2026
- Merge: pull request #1, merging `feature/dialogue-authoring` into `main`
- Active source: `The lost Island - Git.inform/Source/story.ni`

The previous documentation draft used commit `ee13fb8d19921b9446f4d95a9ae5fa758ce98657` as its baseline. That baseline is obsolete for current implementation documentation.

## Decision and status register

### DECISION — GitHub is the shared source of truth

GitHub is the authoritative shared location for current project files and version history. Local copies and AI-session copies must be aligned with the repository before work begins.

### DECISION — Preserve the original Inform 7 project

The original project outside the Git repository must not be modified. Authorised work takes place in the Git-backed working project.

### DECISION — Historical Claude sources are an archive

Versions `v1.ni` through `v9.ni`, and the two Stage 2 files, are historical references. They are read-only and must not be substituted for the active source without an explicit restoration request.

### IMPLEMENTED — Relationship and dialogue framework

The active source contains affection, attitudes, familiarity, romance, rivalry, six configured dialogue tiers per character, tier gates, and dialogue-choice tracking. See [CHARACTER_SYSTEMS.md](CHARACTER_SYSTEMS.md).

### IMPLEMENTED — Table-driven dialogue authoring

The dialogue refactor was merged into `main` on 18 December 2026 through pull request #1.

Current architecture:
- `Table of Dialogue Openings` stores tier opening text and single-choice tier behaviour.
- `Table of Dialogue Choices` stores numbered labels, replies, outcomes, availability, and chosen state.
- A generic rule in Section 4 reads the tables.
- `Dialogue/dialogue_workbook.xlsx` is the editable workbook.
- `Dialogue/dialogue_overview.md` is the readable export.
- `Tools/dialogue_workbook.py` validates and synchronises the workbook and source tables.
- `Documentation/DIALOGUE_AUTHORING.md` and `Documentation/DIALOGUE_WORKBOOK.md` describe the workflow.

The source file remains authoritative. The workbook is an editor, not a second runtime source of truth.

### IMPLEMENTED — Four skill tracks

The active source contains Cartography, Glyph reading, Ancient Language, and Music, each currently progressing from level 0 to level 3. See [GAME_MECHANICS.md](GAME_MECHANICS.md).

### IMPLEMENTED, TESTING REQUIRED — NG+ transition

The active source contains a second-playthrough transition and a selected relationship reset. Source comments describe the intended persistence of inventory, NPC-held items, memory flags, skills, counters, translations, and player knowledge. A complete current-main validation is still required; see [NEW_GAME_PLUS.md](NEW_GAME_PLUS.md).

### DECISION — Current numerical values are adjustable

The current affection range of 0–10 is not a rigid rule. Numerical thresholds and progression values may be revised if doing so improves gameplay.

### FUTURE DIRECTION — Dialogue may become more expansive and non-linear

The current six-tier dialogue structure may be expanded. The game is not required to remain linear. This is a future direction, not a claim that a complete non-linear dialogue tree has already been implemented.

### FUTURE DIRECTION — Expand item design

Potential future item mechanics include NPC-specific items, items relevant to more than one NPC, exclusive player choices, consumable items, and items that may be destroyed. These ideas are not yet a defined or implemented general system.

### FUTURE DIRECTION — Expand skills and progression

Additional skills and/or more skill levels may be introduced in the future. No specific additional skills or level counts have been decided.

### UNRESOLVED — Triangle-collapse priority and ending behaviour

The user wants an analysis of the current behaviour and alternatives before deciding. No final design decision is recorded here. See [KNOWN_ISSUES.md](KNOWN_ISSUES.md).

### UNRESOLVED — Tier 6 “need more time” revisit behaviour

Historical test scenarios for both characters did not match the expected revisit behaviour after selecting “need more time”. The intended experience must be decided before changing dialogue progression.

### TEST HISTORY — 43-scenario comparison before dialogue merge

A historical audit exercised 43 scenarios against copies of `main` and `feature/dialogue-authoring` before the merge. Each version recorded 30 PASS and 13 FAIL. The audit reported no dialogue text or behaviour differences between the two versions for the scenarios exercised. The same failures in both versions were therefore not attributed to the dialogue refactor.

The recorded failure names/groups include `second-cycle-ends`, `mira-route`, `kael-route`, `triangle`, `alone`, `nickname`, `ruins-route`, `mira-tier6-wait-revisit`, and `kael-tier6-wait-revisit`. The available summary does not preserve the complete 43-case manifest or every transcript, and some failure assessments depended on assumptions about the expected result. These are historical test failures, not automatically confirmed defects. The current merged `main` still requires a fresh relevant test pass.

### CONTEXT — Gemini-generated images

The user reports preparing images generated with Gemini. Exact filenames, final selection, intended scenes/characters, and integration status must be recorded from the actual assets and repository inventory rather than inferred.

## Historical implementation references

- `Archive/Claude/Versions/v1.ni` through `v9.ni`: historical source sequence.
- `Archive/Claude/Stage 2/stage2_second_playthrough.ni`: earlier NG+ implementation material.
- `Archive/Claude/Stage 2/stage2_fix.ni`: later alternative NG+/ending logic.

These files are useful for tracing implementation evolution, but the active source on `main` remains authoritative.
