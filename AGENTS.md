# AGENTS.md
# Project Instructions — The Lost Island

## 1. Project Overview

This repository contains the Inform 7 project **The Lost Island**.

The project is developed with assistance from multiple AI tools, including Claude and OpenAI Codex. GitHub is the shared source of truth for the project's version history and shared files.

The active Inform 7 source code is located at:

`The lost Island - Git.inform/Source/story.ni`

The repository also contains historical source versions and supporting documentation.

## 2. General Working Principles

Follow these principles in every task:

1. Understand the current project state before making recommendations or changes.
2. Never assume that an older source version represents the current implementation.
3. Inspect the actual current files before analysing or modifying code.
4. Preserve existing functionality unless the user explicitly requests a change.
5. Avoid unnecessary refactoring, restructuring, renaming, or formatting changes.
6. Make the smallest changes necessary to accomplish the requested task.
7. Clearly distinguish between verified facts, assumptions, potential problems, and recommendations.
8. Explain potential consequences before implementing changes that could affect existing gameplay.
9. Do not silently introduce new mechanics, dialogue, characters, items, or story content.

## 3. Authorization Before Changes

Unless the user explicitly authorizes modifications:

- Work in read-only mode.
- You may inspect files, analyse code, identify bugs, explain behaviour, and propose solutions.
- Do not create, modify, rename, move, or delete files.
- Do not apply patches.
- Do not execute commands that modify the repository.

A request to analyse, inspect, review, audit, or explain something is NOT permission to modify files.

When the user requests a proposed solution, present the proposed changes before applying them if their scope or consequences are significant.

Never interpret a general request to help with the project as permission to modify the active source code.

## 4. Protected Original Project

The original Inform 7 project is located outside this repository:

`C:\Users\Adrian\Documents\Inform\Projects\The lost Island.inform`

This original project must remain untouched.

All authorised development work must take place inside the Git repository:

`C:\Users\Adrian\Documents\Inform\Projects\The lost Island - Git`

Never use the original project as a working directory.

## 5. Claude Historical Archive

The directory `Archive/Claude/` contains historical source files supplied by Claude.

Its structure includes:

- `Archive/Claude/Versions/v1.ni` through `v9.ni`
- `Archive/Claude/Stage 2/stage2_fix.ni`
- `Archive/Claude/Stage 2/stage2_second_playthrough.ni`

These files are historical reference material.

Rules:

1. Treat the entire `Archive/Claude/` directory as read-only.
2. Never modify, rename, move, overwrite, or delete archived files.
3. Never treat an archived version as the active source unless the user explicitly requests a comparison or restoration.
4. When comparing historical implementations, identify the exact version and file being referenced.
5. Do not assume that the latest archived version is identical to the current active source.

## 6. Inform 7 Development Rules

The project is written in Inform 7.

When analysing or modifying Inform 7 code:

1. Preserve Inform 7 syntax and established project conventions.
2. Inspect related rules, phrases, tables, variables, kinds, scenes, and activities before changing anything.

## 7. Dialogue Authoring

Dialogue openings are in `Table of Dialogue Openings`; choice labels, replies and outcomes are in `Table of Dialogue Choices` (Section 3A of `The lost Island - Git.inform/Source/story.ni`). Read `Documentation/DIALOGUE_AUTHORING.md` before changing dialogue. Do not restore per-character dialogue reaction rules: edit the tables and the generic rules in Section 4.

For spreadsheet editing, read `Documentation/DIALOGUE_WORKBOOK.md` and open `Dialogue/dialogue_workbook.xlsx`. The workbook is not a second source of truth: validate and apply it with `Tools/dialogue_workbook.py`; the readable export is `Dialogue/dialogue_overview.md`.
