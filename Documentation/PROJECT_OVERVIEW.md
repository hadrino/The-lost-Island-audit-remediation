# The Lost Island — Project Overview

## Purpose

**The Lost Island** is a text-adventure game written in Inform 7. The current game centres on exploration of an island, relationships with two principal characters (Mira and Kael), numbered dialogue, learnable skills, discoverable objects, memories, and multiple possible outcomes.

This document describes the repository state at the inspected `main` commit. It does not imply that every mechanic or numerical value is final.

## Source of truth

- Repository: `hadrino/The-lost-Island---Git`
- Branch: `main`
- Inspected commit: `34a115d58c4a73e505b7b64a4367f3768a756fdc`
- Active Inform 7 source: `The lost Island - Git.inform/Source/story.ni`

GitHub is the shared source of truth for project files and version history. Local working copies and historical AI-generated files must be checked against the repository before being treated as current.

## Repository layout

- `AGENTS.md` — shared instructions for AI-assisted development.
- `README.md` — repository introduction and basic workflow.
- `The lost Island - Git.inform/Source/story.ni` — active game source.
- `The lost Island - Git.inform/Skein.skein` — Inform 7 Skein gameplay history.
- `The lost Island - Git.materials/` — supporting project materials and assets.
- `Archive/Claude/Versions/` — read-only historical source versions `v1.ni` through `v9.ni`.
- `Archive/Claude/Stage 2/` — read-only historical NG+ implementation material.
- `Documentation/DIALOGUE_AUTHORING.md` — dialogue-table authoring guide.
- `Documentation/DIALOGUE_WORKBOOK.md` — workbook and import/export workflow.
- `Dialogue/dialogue_workbook.xlsx` — editable dialogue workbook.
- `Dialogue/dialogue_overview.md` — readable export of current dialogue content.
- `Tools/dialogue_workbook.py` — dialogue workbook validation and synchronisation utility.
- `Tools/requirements-dialogue.txt` — Python dependency declaration for the dialogue tool.

The original Inform 7 project outside the Git repository must remain untouched. All authorised development work belongs in the Git-backed project.

## Current high-level game systems

The active source contains:

1. A relationship system for Mira and Kael: affection, attitude, familiarity, romance state, rivalry, and love-triangle collapse.
2. Six configured dialogue tiers per character, with conditional tier gates and table-driven numbered choices.
3. Four skill tracks: Cartography, Glyph reading, Ancient Language, and Music. Each currently ranges from level 0 to level 3.
4. Exploration, item discovery, object interactions, translation, and musical instrument challenges.
5. Four memory-unlock flags associated with specific objects and character interactions.
6. A second-playthrough (NG+) transition that resets selected relationship and dialogue state while intending to preserve player knowledge and other progression.
7. Debug commands and Inform 7 test definitions in the source.

See [GAME_MECHANICS.md](GAME_MECHANICS.md), [CHARACTER_SYSTEMS.md](CHARACTER_SYSTEMS.md), and [NEW_GAME_PLUS.md](NEW_GAME_PLUS.md) for implementation details.

## Dialogue authoring architecture

The dialogue refactor has been merged into `main`. The current source stores openings in `Table of Dialogue Openings` and menu choices, replies, and outcomes in `Table of Dialogue Choices` (Section 3A). A generic rule in Section 4 reads the tables.

The associated workbook is an editor, not a second source of truth. Use `Tools/dialogue_workbook.py` to validate and import accepted workbook edits. The Markdown overview is a readable export. Read both dialogue guides before changing dialogue content.

## Design flexibility

Some numerical limits and structural choices in the current implementation are provisional design parameters, not immutable project rules.

- The affection range is currently 0–10, but may be changed if another scale produces better gameplay.
- Dialogue currently has six tiers per character. It may be expanded with branches and non-linear progression.
- The item set may be expanded with NPC-specific, shared, exclusive, consumable, or destructible items.
- The skill set and three-level progression may be expanded.

These are future design directions, not features that should be described as already implemented.

## Project status and confidence

A historical audit compared 43 scenarios on copies of `main` and `feature/dialogue-authoring` before the latter was merged. Both versions recorded 30 PASS and 13 FAIL, with no dialogue behaviour or text differences reported between the two versions. The audit is historical and does not certify the current merged `main`; the failures also require review of their test assumptions and intended outcomes.

The current commit was inspected for this documentation update, but it was not freshly compiled or play-tested as part of this documentation task. Do not treat the presence of Inform 7 test definitions as evidence that they pass. See [KNOWN_ISSUES.md](KNOWN_ISSUES.md).

## Related documents

- [GAME_MECHANICS.md](GAME_MECHANICS.md)
- [CHARACTER_SYSTEMS.md](CHARACTER_SYSTEMS.md)
- [NEW_GAME_PLUS.md](NEW_GAME_PLUS.md)
- [DEVELOPMENT_HISTORY.md](DEVELOPMENT_HISTORY.md)
- [KNOWN_ISSUES.md](KNOWN_ISSUES.md)
- [DEVELOPMENT_WORKFLOW.md](DEVELOPMENT_WORKFLOW.md)
- [DIALOGUE_AUTHORING.md](DIALOGUE_AUTHORING.md)
- [DIALOGUE_WORKBOOK.md](DIALOGUE_WORKBOOK.md)
