# Dialogue Workbook and External Editor Choice

Status: merged into `main` through pull request #1 on 18 December 2026. The workbook/tooling verification described below was performed before merge, on the dialogue-authoring branch.

## Decision: use LibreOffice Calc now

Use **LibreOffice Calc** with Dialogue/dialogue_workbook.xlsx for the current dialogue data. LibreOffice Calc is already installed on this computer (LibreOffice 26.8.3.1; Excel was not found in the Windows app lookup). It is free, works offline, opens and saves .xlsx files, and gives table filters, wrapped text and column validation.

The spreadsheet is only the editor. The reliable Inform 7 import/export is done by the project tool Tools/dialogue_workbook.py, which validates the workbook and writes the two story.ni tables. Do not expect Calc alone to understand Inform 7 source syntax.

The readable export is Dialogue/dialogue_overview.md: all tiers, openings, choices, replies and outcomes in one script-like document.

## What was added

- Dialogue/dialogue_workbook.xlsx - the editable master workbook. Sheets: Start here, Dialogue Openings, Dialogue Choices.
- Dialogue/dialogue_overview.md - generated, human-readable Markdown overview.
- Tools/dialogue_workbook.py - export, check and import commands (requires openpyxl).
- Tools/requirements-dialogue.txt - the Python dependency, if your python does not already have openpyxl.

The existing two-table design in story.ni remains the single source of truth for the game. The workbook is produced from it, and an accepted edit is written back into those same tables.

## Round-trip workflow

Run these from the repository root. Use a Python that has openpyxl installed (if needed: python -m pip install -r Tools/requirements-dialogue.txt).

1. Open Dialogue/dialogue_workbook.xlsx in LibreOffice Calc.
2. Edit the two data sheets. Save the file in its existing Excel .xlsx format.
3. Check the workbook and preview the difference:

    python Tools/dialogue_workbook.py check
    python Tools/dialogue_workbook.py import

   The check validates structure, keys, types, references and duplicate rows. Import without --write only prints a unified diff; it does not touch story.ni.
4. Apply the workbook to story.ni:

    python Tools/dialogue_workbook.py import --write

5. Review the change with git diff, compile in Inform 7 and play-test the affected tiers. Then commit.
6. Export again only when you want to refresh the workbook and overview from the source:

    python Tools/dialogue_workbook.py export

**Important:** export overwrites Dialogue/dialogue_workbook.xlsx and Dialogue/dialogue_overview.md from story.ni. Do not run export while the workbook has changes that you have not imported yet. Importing the workbook never touches any game logic outside the two dialogue tables.

If you change your mind after importing, normal Git diff/revert is the safety net. The importer only replaces the rows of Table of Dialogue Openings and Table of Dialogue Choices; it leaves the header lines and all other source text untouched.

## What is in the workbook

Start here gives the same short instructions inside the spreadsheet.

Dialogue Openings has one row per character and tier: opening speaker, opening tier, opening text, single choice tier.

Since v1.8.0 (DLG-02) an available answer with a negative `affection change` is optional: the menu marks it `(optional)`, it still changes affection if chosen, but it is excluded from the required count and never blocks the tier. All other available answers are required. Tier 6 stays a single-choice tier. Every dialogue menu also prints `0. Leave the conversation.`; this is not a workbook row, and a later `TALK TO` resumes the same tier.

Dialogue Choices has one row per numbered menu option, in the same column order as the Inform 7 table:

    dialogue person | tier number | choice number | choice text | reply text | affection change |
    reveals cove | fulfils speaker | special effect | special reply text | choice available | choice chosen

The workbook has dropdown validation on the boolean columns and on special effect (ordinary, compass-gift), whole-number validation on tier and choice numbers, a frozen header row, wrapped text, and AutoFilter so rows can be sorted or filtered in Calc.

The workbook uses plain header names (without the Inform 7 type annotations). The exporter/importer adds or preserves the type annotations in story.ni.

## Editing rules in practice

- Add an option: copy a complete existing row in Dialogue Choices, change dialogue person/tier/choice number and the text, then edit its outcome columns. Use ordinary and leave special reply text blank unless the option needs the compass-gift special effect. Keep choice chosen FALSE and choice available TRUE unless you deliberately want a hidden option.
- Remove an option: delete its row and run check. A numbering gap is accepted with a warning (the game can still run it); renumber the remaining options from 1 if you want a tidy menu.
- Change wording: edit choice text for the menu label, reply text for the answer, or opening text on Dialogue Openings for the tier opening. Keep Inform 7 text substitutions such as [address of Mira] intact.
- Double quotation marks: normal double quotes in a cell are accepted. The importer writes them as the Inform 7 [quotation mark] substitution and the exporter turns that substitution back into an ordinary quote. Do not use double quotation marks that you intend as Inform 7 quoted source syntax - this tool only writes the text content of a table cell.
- Newlines: keep a text cell on one line. Use Inform 7 markup such as [line break] if the printed answer needs a break. The check rejects literal line breaks and tabs because they would break the table syntax.
- Hidden options: choice available FALSE hides the row and removes it from the n/total count. Call unlock dialogue choice N for P at tier T from game code to set it TRUE. No current row starts hidden.
- choice chosen: this is runtime save state in the source table. Normal authoring should leave it FALSE; the game sets it when the player selects the option. The importer warns if a checked row starts TRUE.
- special effect: only ordinary and compass-gift exist. compass-gift is the Kael tier 4, choice 1 branch: when the compass is carried, its special reply text is printed, the compass moves to the speaker, and +2 is added to the normal affection change; otherwise the ordinary reply and change apply.
- Do not rename sheets, reorder or rename columns, or change the header row. Extra sheets are ignored. Extra columns in the two data sheets are rejected rather than silently dropped.
- Row order does not matter: import sorts by speaker, tier and choice number. A fully blank row is ignored.

## Why this app, and when to choose another

| App | Cost / availability here | Fit for the current dialogue | Inform 7 round trip | Verdict |
|---|---|---|---|---|
| LibreOffice Calc | Free and installed | Strong: two tables, filters, wrapping, data validation | Direct via the supplied workbook and script | Use now |
| Microsoft Excel | Commercial; not found installed | Equivalent .xlsx editing | Same supplied script | Fine if you already own it; not worth buying for this |
| Google Sheets | Free Google account; cloud | Good tabular editing and sharing; imports/exports .xlsx | Upload the workbook, edit, download as .xlsx, then run check/import | Good sharing alternative; keep a local master and avoid concurrent edits |
| articy:draft X | Commercial narrative design tool, with a free tier | Visual flow and dialogue-graph authoring, variables | No native Inform 7 import; would need a custom JSON/XML adapter and a mapping from nodes back to tiers/choices | Revisit only if dialogue becomes a real branching graph |
| Yarn Spinner | Free/open source, mainly VS Code editor plus game-engine runtimes | Good for branching Yarn scripts, variables and localisation | No Inform 7 runtime; would need a Yarn-to-table compiler and a policy for unsupported constructs | Not now; candidate later for branches |
| ink / Inky | Free/open source interactive narrative scripting | Strong branching and state scripting | Needs the ink runtime or a custom transpiler; not a table editor | Not now |
| Twine | Free/open source hypertext branching | Quick linked passages, not structured tier tables | A link graph does not map cleanly to these rows; would need a bespoke parser | Not recommended for this data |

The practical decision is a **table editor plus a small project-owned bridge**, not a specialist narrative engine. None of the narrative tools above can read or write story.ni out of the box, and adopting one now would mean maintaining a second data model for linear tiers that are already easy to validate as rows. LibreOffice Calc is installed, local and free, and the bridge is working and under version control.

Revisit the decision if one or more of these becomes true: dialogue is genuinely a graph of nodes and conditions rather than six tiers of choices; you need graph visualisation for many branches; you need localisation management or voice-over recording; or several people must edit the same dialogue with no Git workflow. At that point pilot **Yarn Spinner** for branching script authoring or **articy:draft X** for visual narrative design in a separate branch. Do not switch the game runtime just for the editor. Keep the .xlsx and script as the validated bridge unless you deliberately design and test a replacement.

## Working with ChatGPT, Claude or Gemini

Dialogue/dialogue_overview.md is the plain-text file to attach or paste for review and discussion. Ask the chat to return complete rows in the order listed above, not vague replacement prose. Then add or edit those rows in the workbook and run check and import.

The guide's existing hand-off prompt still applies. For binary workbook edits, the chat can propose table rows; the user or this repo's tool does the deterministic import.

## Verification performed before merge

- The exporter generated a workbook with three sheets and 12 opening rows plus 38 choice rows; check passed against the production story.ni without changing it.
- openpyxl read back the expected sheet names, headers, row counts, data validations, freeze panes and AutoFilter. LibreOffice Calc was confirmed installed by the Windows app lookup, and its executable reports LibreOffice 26.8.3.1. The workbook was not opened interactively in Calc during this run; opening it once in Calc is a sensible first-use sanity check.
- A temporary workbook changed Mira tier 1 choice 1: menu label, reply (including ordinary double quotes), and affection +1 to +2. check reported a valid two-line difference; a dry run did not alter the file; import --write changed the source; Inform 7 build 6M62 plus Inform 6.33N compiled; the game showed the new label and reply, and the source stores [quotation mark] where needed.
- A workbook-added fifth option for Mira tier 1 (choice 5, with an [address of Mira] substitution) passed check, imported, compiled and appeared as a selectable fifth menu item with the expected reply.
- Deleting Mira tier 2 choice 3 passed check and imported. Deleting the middle choice (leaving numbers 1 and 3) produced the intended numbering warning, still passed, compiled and completed the tier after options 1 and 3.
- A duplicate choice key was rejected by check with a non-zero exit code and a clear error. Unedited import reports "No changes".
