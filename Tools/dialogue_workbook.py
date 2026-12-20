#!/usr/bin/env python3
"""Export, validate, and re-import The Lost Island dialogue workbook.

The editable master is an .xlsx workbook with one row per option.  This tool
keeps the workbook and the two Inform 7 tables in story.ni in sync.

Commands:
    export  - read story.ni and write the workbook + readable Markdown export
    check   - validate the workbook and report whether it matches the source
    import  - validate the workbook and replace the table rows in story.ni
              (dry run by default; add --write to actually update the file)
"""

from __future__ import annotations

import argparse
import codecs
import math
import os
import sys
from collections import Counter, defaultdict
from dataclasses import dataclass
from difflib import unified_diff
from pathlib import Path
from typing import Any, Iterable, Sequence

try:
    from openpyxl import Workbook, load_workbook
    from openpyxl.styles import Alignment, Border, Font, PatternFill, Side
    from openpyxl.utils import get_column_letter
    from openpyxl.worksheet.datavalidation import DataValidation
except ModuleNotFoundError:
    raise SystemExit(
        "openpyxl is required. Run: python -m pip install -r Tools/requirements-dialogue.txt"
    )


REPO_ROOT = Path(__file__).resolve().parent.parent
DEFAULT_SOURCE = REPO_ROOT / "The lost Island - Git.inform" / "Source" / "story.ni"
DEFAULT_WORKBOOK = REPO_ROOT / "Dialogue" / "dialogue_workbook.xlsx"
DEFAULT_OVERVIEW = REPO_ROOT / "Dialogue" / "dialogue_overview.md"

OPENING_SHEET = "Dialogue Openings"
CHOICE_SHEET = "Dialogue Choices"
OPENING_TITLE = "Table of Dialogue Openings"
CHOICE_TITLE = "Table of Dialogue Choices"

OPENING_COLUMNS = [
    "opening speaker",
    "opening tier",
    "opening text",
    "single choice tier",
]
CHOICE_COLUMNS = [
    "dialogue person",
    "tier number",
    "choice number",
    "choice text",
    "reply text",
    "affection change",
    "reveals cove",
    "fulfils speaker",
    "special effect",
    "special reply text",
    "choice available",
    "choice chosen",
]
SPECIAL_EFFECTS = ("ordinary", "compass-gift")

NAVY = "1F3864"
WHITE = "FFFFFF"
BORDER_COLOUR = "B7C9E2"
BAND_FILL = "EEF4FB"


class DialogueError(Exception):
    """An invalid source table or workbook cell."""


@dataclass(frozen=True)
class Opening:
    speaker: str
    tier: int
    text: str
    single_choice: bool


@dataclass(frozen=True)
class Choice:
    speaker: str
    tier: int
    number: int
    text: str
    reply: str
    affection: int
    reveals_cove: bool
    fulfils: bool
    special: str
    special_reply: str
    available: bool
    chosen: bool


@dataclass
class SourceDocument:
    path: Path
    text: str          # normalised to LF line endings
    eol: str
    bom: bool
    opening_header: str
    choice_header: str
    openings: list[Opening]
    choices: list[Choice]


# ---------------------------------------------------------------------------
# Reading the two Inform 7 tables


def _strip_kind(header: str) -> str:
    """Turn 'opening text (text)' into 'opening text'."""
    return header.split(" (", 1)[0].strip()


def _decode_i7_text(cell: str, where: str) -> str:
    cell = cell.strip()
    if len(cell) < 2 or not (cell.startswith('"') and cell.endswith('"')):
        raise DialogueError(where + ": text cell is not a quoted Inform 7 string: " + repr(cell))
    return cell[1:-1].replace("[quotation mark]", '"')


def _parse_source_bool(cell: str, where: str) -> bool:
    if cell == "true":
        return True
    if cell == "false":
        return False
    raise DialogueError(where + ": boolean must be true or false, got " + repr(cell))


def _read_i7_table(
    lines: list[str], title: str, expected_columns: Sequence[str]
) -> tuple[int, int, str, list[tuple[int, list[str]]]]:
    hits = [i for i, line in enumerate(lines) if line.strip() == title]
    if len(hits) != 1:
        raise DialogueError("Source: expected exactly one " + title + " heading, found " + str(len(hits)))
    start = hits[0]
    if start + 1 >= len(lines):
        raise DialogueError("Source: " + title + " has no column header")
    header_line = lines[start + 1]
    header_columns = [_strip_kind(x) for x in header_line.split("\t")]
    if header_columns != list(expected_columns):
        raise DialogueError(
            "Source: unexpected columns in " + title + ": " + repr(header_columns)
        )
    rows: list[tuple[int, list[str]]] = []
    i = start + 2
    while i < len(lines) and lines[i].strip():
        cells = lines[i].split("\t")
        if len(cells) != len(expected_columns):
            raise DialogueError(
                "Source line " + str(i + 1) + ": expected " + str(len(expected_columns))
                + " tab-separated cells, got " + str(len(cells))
            )
        rows.append((i + 1, cells))
        i += 1
    return start, i, header_line, rows


def read_source(path: Path) -> SourceDocument:
    raw = path.read_bytes()
    bom = raw.startswith(codecs.BOM_UTF8)
    if bom:
        raw = raw[len(codecs.BOM_UTF8):]
    try:
        text = raw.decode("utf-8")
    except UnicodeDecodeError as exc:
        raise DialogueError("Source is not UTF-8: " + str(exc))
    eol = "\r\n" if "\r\n" in text else "\n"
    text = text.replace("\r\n", "\n").replace("\r", "\n")
    lines = text.split("\n")

    _, _, opening_header, opening_rows = _read_i7_table(lines, OPENING_TITLE, OPENING_COLUMNS)
    _, _, choice_header, choice_rows = _read_i7_table(lines, CHOICE_TITLE, CHOICE_COLUMNS)

    openings: list[Opening] = []
    for lineno, cells in opening_rows:
        where = path.name + " line " + str(lineno)
        try:
            tier = int(cells[1])
        except ValueError:
            raise DialogueError(where + ": opening tier is not an integer")
        openings.append(
            Opening(
                speaker=cells[0].strip(),
                tier=tier,
                text=_decode_i7_text(cells[2], where),
                single_choice=_parse_source_bool(cells[3], where),
            )
        )

    choices: list[Choice] = []
    for lineno, cells in choice_rows:
        where = path.name + " line " + str(lineno)
        try:
            tier = int(cells[1])
            number = int(cells[2])
            affection = int(cells[5])
        except ValueError:
            raise DialogueError(where + ": tier, choice number and affection change must be integers")
        choices.append(
            Choice(
                speaker=cells[0].strip(),
                tier=tier,
                number=number,
                text=_decode_i7_text(cells[3], where),
                reply=_decode_i7_text(cells[4], where),
                affection=affection,
                reveals_cove=_parse_source_bool(cells[6], where),
                fulfils=_parse_source_bool(cells[7], where),
                special=cells[8].strip(),
                special_reply=_decode_i7_text(cells[9], where),
                available=_parse_source_bool(cells[10], where),
                chosen=_parse_source_bool(cells[11], where),
            )
        )

    return SourceDocument(
        path=path,
        text=text,
        eol=eol,
        bom=bom,
        opening_header=opening_header,
        choice_header=choice_header,
        openings=openings,
        choices=choices,
    )


# ---------------------------------------------------------------------------
# Validation shared by the source and the workbook


def validate_payload(openings: Sequence[Opening], choices: Sequence[Choice]) -> tuple[list[str], list[str]]:
    errors: list[str] = []
    warnings: list[str] = []

    if not openings:
        errors.append("No dialogue openings were found.")
    if not choices:
        errors.append("No dialogue choices were found.")

    opening_keys: dict[tuple[str, int], Opening] = {}
    for o in openings:
        key = (o.speaker, o.tier)
        if not o.speaker:
            errors.append("Dialogue Openings: speaker is empty for tier " + str(o.tier) + ".")
        if o.tier < 1:
            errors.append("Dialogue Openings: tier must be 1 or higher for " + repr(o.speaker) + ".")
        if key in opening_keys:
            errors.append("Dialogue Openings: duplicate row for " + repr(key) + ".")
        opening_keys[key] = o
        if not o.text.strip():
            errors.append("Dialogue Openings: opening text is empty for " + repr(key) + ".")

    groups: dict[tuple[str, int], list[Choice]] = defaultdict(list)
    seen_choices: dict[tuple[str, int, int], Choice] = {}
    for c in choices:
        key3 = (c.speaker, c.tier, c.number)
        if key3 in seen_choices:
            errors.append("Dialogue Choices: duplicate choice " + repr(key3) + ".")
        seen_choices[key3] = c
        groups[(c.speaker, c.tier)].append(c)
        if not c.speaker:
            errors.append("Dialogue Choices: speaker is empty for tier " + str(c.tier) + " choice " + str(c.number) + ".")
        if c.tier < 1:
            errors.append("Dialogue Choices: tier must be 1 or higher for choice " + repr(key3) + ".")
        if c.number < 1:
            errors.append("Dialogue Choices: choice number must be 1 or higher for " + repr(key3) + ".")
        if not c.text.strip():
            errors.append("Dialogue Choices: choice text is empty for " + repr(key3) + ".")
        if not c.reply.strip():
            errors.append("Dialogue Choices: reply text is empty for " + repr(key3) + ".")
        if c.special not in SPECIAL_EFFECTS:
            errors.append(
                "Dialogue Choices: unknown special effect " + repr(c.special) + " for " + repr(key3)
                + ". Use one of: " + ", ".join(SPECIAL_EFFECTS) + "."
            )
        if c.special != "ordinary" and not c.special_reply.strip():
            errors.append(
                "Dialogue Choices: " + repr(key3) + " has special effect " + repr(c.special)
                + " but its special reply text is empty."
            )
        if c.special == "ordinary" and c.special_reply.strip():
            warnings.append(
                "Dialogue Choices: special reply text is ignored on ordinary row " + repr(key3) + "."
            )
        if c.chosen:
            warnings.append(
                "Dialogue Choices: " + repr(key3) + " starts as already chosen (choice chosen = TRUE)."
            )
        if c.chosen and not c.available:
            warnings.append(
                "Dialogue Choices: " + repr(key3) + " is both unavailable and already chosen."
            )

    for key, o in opening_keys.items():
        rows = groups.get(key, [])
        if not rows:
            errors.append("Dialogue Openings: " + repr(key) + " has no rows in Dialogue Choices, so it can never finish.")
            continue
        nums = sorted(c.number for c in rows)
        if nums != list(range(1, len(nums) + 1)):
            warnings.append(
                "Dialogue Choices: numbers for " + repr(key) + " are not contiguous from 1; found " + repr(nums) + ". A removed option can be renumbered for a tidier menu."
            )
        if not any(c.available for c in rows):
            warnings.append(
                "Dialogue Choices: " + repr(key) + " has no available choice and cannot finish unless one is unlocked."
            )

    for key in groups:
        if key not in opening_keys:
            errors.append(
                "Dialogue Choices: " + repr(key) + " has choices but no row in Dialogue Openings."
            )

    speakers = sorted({o.speaker for o in openings})
    for speaker in speakers:
        tiers = sorted({o.tier for o in openings if o.speaker == speaker})
        if tiers and tiers != list(range(1, max(tiers) + 1)):
            errors.append(
                "Dialogue Openings: tiers for " + repr(speaker) + " must be contiguous from 1; found " + repr(tiers) + "."
            )

    return errors, warnings


# ---------------------------------------------------------------------------
# Workbook -> records


def _cell_text(value: Any) -> str:
    if value is None:
        return ""
    return str(value).replace("\r\n", "\n").replace("\r", "\n").strip()


def _single_line(value: Any, where: str, required: bool = False) -> str:
    text = _cell_text(value)
    if "\n" in text or "\t" in text:
        raise DialogueError(where + ": text must stay on one line (use Inform 7 [line break] for a break).")
    if required and not text:
        raise DialogueError(where + ": text is empty.")
    return text


def _bool_value(value: Any, where: str) -> bool:
    if isinstance(value, bool):
        return value
    if isinstance(value, (int, float)) and value in (0, 1):
        return bool(value)
    text = _cell_text(value).lower()
    if text == "true":
        return True
    if text == "false":
        return False
    raise DialogueError(where + ": expected TRUE or FALSE, got " + repr(value) + ".")


def _int_value(value: Any, where: str) -> int:
    if value is None or isinstance(value, bool):
        raise DialogueError(where + ": expected an integer, got " + repr(value) + ".")
    if isinstance(value, (int, float)):
        if isinstance(value, float) and not value.is_integer():
            raise DialogueError(where + ": expected a whole number, got " + repr(value) + ".")
        return int(value)
    try:
        return int(_cell_text(value))
    except ValueError:
        raise DialogueError(where + ": expected an integer, got " + repr(value) + ".")


def _sheet_rows(ws: Any) -> list[tuple[Any, ...]]:
    rows: list[tuple[Any, ...]] = []
    for row in ws.iter_rows(values_only=True):
        values = list(row)
        while values and (values[-1] is None or (isinstance(values[-1], str) and not values[-1].strip())):
            values.pop()
        if any(v is not None and (not isinstance(v, str) or v.strip()) for v in values):
            rows.append(tuple(values))
    return rows


def load_workbook_payload(path: Path) -> tuple[list[Opening], list[Choice]]:
    if not path.exists():
        raise DialogueError("Workbook not found: " + str(path))
    wb = load_workbook(path, read_only=True, data_only=True)
    try:
        for required in (OPENING_SHEET, CHOICE_SHEET):
            if required not in wb.sheetnames:
                raise DialogueError("Workbook is missing the sheet " + repr(required) + ". Keep the original sheet names.")
        ws_o = wb[OPENING_SHEET]
        ws_c = wb[CHOICE_SHEET]
        rows_o = _sheet_rows(ws_o)
        rows_c = _sheet_rows(ws_c)
    finally:
        wb.close()

    if not rows_o:
        raise DialogueError(OPENING_SHEET + ": no header row found.")
    header_o = [_cell_text(x) for x in rows_o[0]]
    if header_o != OPENING_COLUMNS:
        raise DialogueError(
            OPENING_SHEET + ": header must be exactly " + repr(OPENING_COLUMNS) + "; found " + repr(header_o) + "."
        )
    if len(rows_o) == 1:
        raise DialogueError(OPENING_SHEET + ": no data rows found.")

    openings: list[Opening] = []
    for rownum, row in enumerate(rows_o[1:], start=2):
        where = OPENING_SHEET + " row " + str(rownum)
        if len(row) < 4:
            row = tuple(row) + (None,) * (4 - len(row))
        if len(row) > 4:
            raise DialogueError(where + ": extra data beyond the four expected columns.")
        openings.append(
            Opening(
                speaker=_single_line(row[0], where + " (opening speaker)", True),
                tier=_int_value(row[1], where + " (opening tier)"),
                text=_single_line(row[2], where + " (opening text)", True),
                single_choice=_bool_value(row[3], where + " (single choice tier)"),
            )
        )

    if not rows_c:
        raise DialogueError(CHOICE_SHEET + ": no header row found.")
    header_c = [_cell_text(x) for x in rows_c[0]]
    if header_c != CHOICE_COLUMNS:
        raise DialogueError(
            CHOICE_SHEET + ": header must be exactly " + repr(CHOICE_COLUMNS) + "; found " + repr(header_c) + "."
        )
    if len(rows_c) == 1:
        raise DialogueError(CHOICE_SHEET + ": no data rows found.")

    choices: list[Choice] = []
    for rownum, row in enumerate(rows_c[1:], start=2):
        where = CHOICE_SHEET + " row " + str(rownum)
        if len(row) < len(CHOICE_COLUMNS):
            row = tuple(row) + (None,) * (len(CHOICE_COLUMNS) - len(row))
        if len(row) > len(CHOICE_COLUMNS):
            raise DialogueError(where + ": extra data beyond the twelve expected columns.")
        special = _single_line(row[8], where + " (special effect)", False) or "ordinary"
        choices.append(
            Choice(
                speaker=_single_line(row[0], where + " (dialogue person)", True),
                tier=_int_value(row[1], where + " (tier number)"),
                number=_int_value(row[2], where + " (choice number)"),
                text=_single_line(row[3], where + " (choice text)", True),
                reply=_single_line(row[4], where + " (reply text)", True),
                affection=_int_value(row[5], where + " (affection change)"),
                reveals_cove=_bool_value(row[6], where + " (reveals cove)"),
                fulfils=_bool_value(row[7], where + " (fulfils speaker)"),
                special=special,
                special_reply=_single_line(row[9], where + " (special reply text)", False),
                available=_bool_value(row[10], where + " (choice available)"),
                chosen=_bool_value(row[11], where + " (choice chosen)"),
            )
        )

    return openings, choices


# ---------------------------------------------------------------------------
# Workbook generation


def _text_length_lines(text: str, width: int) -> int:
    if not text:
        return 1
    return max(1, math.ceil(len(text) / max(10, int(width * 1.05))))


def _style_grid(ws: Any, widths: Sequence[int], wrap_columns: Sequence[int]) -> None:
    thin = Side(style="thin", color=BORDER_COLOUR)
    border = Border(left=thin, right=thin, top=thin, bottom=thin)
    header_fill = PatternFill("solid", fgColor=NAVY)
    band_fill = PatternFill("solid", fgColor=BAND_FILL)
    for ci, width in enumerate(widths, start=1):
        ws.column_dimensions[get_column_letter(ci)].width = width
    for cell in ws[1]:
        cell.fill = header_fill
        cell.font = Font(bold=True, color=WHITE, size=11)
        cell.alignment = Alignment(horizontal="center", vertical="center", wrap_text=True)
        cell.border = border
    ws.row_dimensions[1].height = 34
    for ri in range(2, ws.max_row + 1):
        for ci in range(1, len(widths) + 1):
            cell = ws.cell(row=ri, column=ci)
            cell.border = border
            cell.alignment = Alignment(
                vertical="top",
                wrap_text=(ci in wrap_columns),
                horizontal="center" if ci not in wrap_columns else "left",
            )
            if ri % 2 == 0:
                cell.fill = band_fill
        max_lines = 1
        for ci in wrap_columns:
            max_lines = max(max_lines, _text_length_lines(str(ws.cell(row=ri, column=ci).value or ""), widths[ci - 1]))
        ws.row_dimensions[ri].height = min(135, max(21, 15 * max_lines + 4))
    ws.freeze_panes = "A2"
    ws.auto_filter.ref = "A1:" + get_column_letter(len(widths)) + str(ws.max_row)
    ws.sheet_view.showGridLines = False


def _add_bool_validation(ws: Any, cell_range: str) -> None:
    dv = DataValidation(type="list", formula1='"TRUE,FALSE"', allow_blank=False)
    dv.errorTitle = "Use TRUE or FALSE"
    dv.error = "This column takes only TRUE or FALSE."
    dv.showErrorMessage = True
    ws.add_data_validation(dv)
    dv.add(cell_range)


def _add_readme_sheet(ws: Any) -> None:
    ws.sheet_view.showGridLines = False
    ws.column_dimensions["A"].width = 122
    title_font = Font(bold=True, color=NAVY, size=20)
    heading_font = Font(bold=True, color=NAVY, size=12)
    body_font = Font(size=11)
    body_fill = PatternFill("solid", fgColor="F4F8FD")

    rows: list[tuple[str, str]] = [
        ("title", "THE LOST ISLAND - DIALOGUE WORKBOOK"),
        ("subtitle", "An editable overview of the numbered dialogue tables in story.ni"),
        ("blank", ""),
        ("heading", "RECOMMENDED EDITOR"),
        ("body", "LibreOffice Calc is installed on this computer. Open this workbook in Calc, edit the two data sheets, and save as Excel .xlsx."),
        ("blank", ""),
        ("heading", "ROUND-TRIP WORKFLOW"),
        ("body", "1. Edit 'Dialogue Openings' or 'Dialogue Choices'. One row is one item. Keep sheet names, column names, column order and the header row unchanged."),
        ("body", "2. Save this workbook in place as .xlsx."),
        ("body", "3. From the repository root run:  python Tools/dialogue_workbook.py check"),
        ("body", "4. Apply the workbook to story.ni with:  python Tools/dialogue_workbook.py import --write"),
        ("body", "5. Review git diff, compile in Inform 7, play-test, then commit. The import is a dry run unless --write is supplied."),
        ("body", "IMPORTANT: export overwrites this workbook and dialogue_overview.md from story.ni. Do not run export while this workbook has changes that are not imported yet."),
        ("blank", ""),
        ("heading", "WHAT THE TWO DATA SHEETS CONTAIN"),
        ("body", "Dialogue Openings: one row per character and tier. It holds the opening paragraph and whether one answer ends the tier."),
        ("body", "Dialogue Choices: one row per numbered option. It holds the menu label, reply, state changes, special effect and availability."),
        ("blank", ""),
        ("heading", "CELL RULES"),
        ("body", "Text must stay on one line. Use Inform 7 markup such as [line break] when a line break is needed."),
        ("body", "You may type normal double quotes in a cell; the importer writes them as the Inform 7 [quotation mark] substitution."),
        ("body", "Boolean columns accept only TRUE or FALSE."),
        ("body", "special effect accepts ordinary or compass-gift. Leave special reply text blank unless it is used."),
        ("body", "Tier 6 is a single-choice tier. In tiers 1-5 an available answer with a negative affection change is optional and every other available answer is required. Choice numbers must be unique and positive; contiguous numbering from 1 is recommended."),
        ("body", "The game offers 0. Leave the conversation. in every dialogue menu; a later TALK TO resumes the same tier. This is not a workbook row."),
        ("body", "choice chosen is runtime state. Leave it FALSE for normal authoring; the game changes it while the player talks."),
        ("body", "To hide an option, set choice available to FALSE. It does not count towards finishing the tier until unlock dialogue choice ... is called."),
        ("body", "Copy a complete existing row when adding an option. Do not leave any required column empty."),
        ("blank", ""),
        ("heading", "OTHER FILES"),
        ("body", "Dialogue/dialogue_overview.md is a read-only, human-readable export. Regenerate it with the export command. Do not edit it for round-trip changes."),
        ("body", "More detail: Documentation/DIALOGUE_WORKBOOK.md and Documentation/DIALOGUE_AUTHORING.md."),
    ]
    r = 1
    for kind, text in rows:
        cell = ws.cell(row=r, column=1, value=text)
        if kind == "title":
            cell.font = title_font
            ws.row_dimensions[r].height = 30
        elif kind == "subtitle":
            cell.font = Font(italic=True, size=11, color="44546A")
            ws.row_dimensions[r].height = 20
        elif kind == "heading":
            cell.font = heading_font
            cell.fill = PatternFill("solid", fgColor="DDEBF7")
            ws.row_dimensions[r].height = 25
        elif kind == "body":
            cell.font = body_font
            cell.alignment = Alignment(wrap_text=True, vertical="top")
            cell.fill = body_fill
            ws.row_dimensions[r].height = max(19, 15 * math.ceil(len(text) / 120) + 3)
        r += 1


def save_workbook(path: Path, openings: Sequence[Opening], choices: Sequence[Choice]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    wb = Workbook()
    readme = wb.active
    readme.title = "Start here"
    _add_readme_sheet(readme)

    ws_o = wb.create_sheet(OPENING_SHEET)
    ws_o.append(OPENING_COLUMNS)
    for o in openings:
        ws_o.append([o.speaker, o.tier, o.text, o.single_choice])
    _style_grid(ws_o, [20, 13, 100, 22], [3])
    _add_bool_validation(ws_o, "D2:D" + str(ws_o.max_row))
    dv_tier = DataValidation(type="whole", operator="greaterThanOrEqual", formula1="1", allow_blank=False)
    dv_tier.error = "Tier numbers are whole numbers from 1 upwards."
    dv_tier.errorTitle = "Invalid tier number"
    ws_o.add_data_validation(dv_tier)
    dv_tier.add("B2:B" + str(ws_o.max_row))
    ws_o.sheet_properties.tabColor = "70AD47"

    ws_c = wb.create_sheet(CHOICE_SHEET)
    ws_c.append(CHOICE_COLUMNS)
    for c in choices:
        ws_c.append([
            c.speaker, c.tier, c.number, c.text, c.reply, c.affection,
            c.reveals_cove, c.fulfils, c.special, c.special_reply, c.available, c.chosen,
        ])
    choice_widths = [17, 12, 14, 37, 68, 14, 14, 14, 17, 68, 15, 14]
    _style_grid(ws_c, choice_widths, [4, 5, 10])
    for col in ("G", "H", "K", "L"):
        _add_bool_validation(ws_c, col + "2:" + col + str(ws_c.max_row))
    dv_special = DataValidation(type="list", formula1='"ordinary,compass-gift"', allow_blank=False)
    dv_special.errorTitle = "Unknown special effect"
    dv_special.error = "Use ordinary, or compass-gift for Kael's carried-compass branch."
    dv_special.showErrorMessage = True
    ws_c.add_data_validation(dv_special)
    dv_special.add("I2:I" + str(ws_c.max_row))
    for col in ("B", "C"):
        dv = DataValidation(type="whole", operator="greaterThanOrEqual", formula1="1", allow_blank=False)
        dv.error = "Use a whole number from 1 upwards."
        dv.errorTitle = "Invalid number"
        ws_c.add_data_validation(dv)
        dv.add(col + "2:" + col + str(ws_c.max_row))
    ws_c.sheet_properties.tabColor = "2E75B6"

    tmp = path.with_name(path.stem + "__saving.xlsx")
    wb.save(tmp)
    wb.close()
    os.replace(tmp, path)


# ---------------------------------------------------------------------------
# Readable Markdown overview


def _outcome_terms(c: Choice) -> list[str]:
    terms: list[str] = []
    if c.affection:
        terms.append("Affection " + ("+" if c.affection > 0 else "") + str(c.affection))
    if c.reveals_cove:
        terms.append("reveals the cove")
    if c.fulfils:
        terms.append("fulfils " + c.speaker)
    return terms or ["no state change"]


def _outcome_text(c: Choice) -> str:
    return "; ".join(_outcome_terms(c))


def _sorted_speakers(openings: Sequence[Opening]) -> list[str]:
    result: list[str] = []
    for o in openings:
        if o.speaker not in result:
            result.append(o.speaker)
    return result


def _is_optional_choice(c: Choice) -> bool:
    """An available answer with a negative affection change is optional (v1.8.0)."""
    return c.affection < 0


def render_overview(openings: Sequence[Opening], choices: Sequence[Choice]) -> str:
    speakers = _sorted_speakers(openings)
    out: list[str] = []
    out.append("# The Lost Island - Dialogue Overview")
    out.append("")
    out.append("A read-only reading copy of the numbered dialogue. Edit Dialogue/dialogue_workbook.xlsx instead, then regenerate this file with python Tools/dialogue_workbook.py export.")
    out.append("")
    out.append("Answers with a negative affection change are optional: they are marked (optional), can still be chosen, but do not have to be chosen to finish the tier. Every dialogue menu in the game also offers 0. Leave the conversation.; a later TALK TO resumes the same tier. Tier 6 stays single-choice.")
    out.append("")
    out.append("## Tier index")
    out.append("")
    out.append("| Speaker | Tier | Options | Finishes when |")
    out.append("|---|---:|---:|---|")
    for sp in speakers:
        for o in sorted([x for x in openings if x.speaker == sp], key=lambda x: x.tier):
            group = sorted([c for c in choices if c.speaker == sp and c.tier == o.tier], key=lambda c: c.number)
            if o.single_choice:
                ending = "one answer is chosen"
            else:
                required = [c for c in group if c.available and not _is_optional_choice(c)]
                optional = [c for c in group if c.available and _is_optional_choice(c)]
                ending = "all required answers are chosen (" + str(len(required)) + " required, " + str(len(optional)) + " optional)"
            out.append("| " + sp + " | " + str(o.tier) + " | " + str(len(group)) + " | " + ending + " |")
    out.append("")

    for sp in speakers:
        out.append("---")
        out.append("")
        out.append("## " + sp)
        out.append("")
        for o in sorted([x for x in openings if x.speaker == sp], key=lambda x: x.tier):
            group = sorted([c for c in choices if c.speaker == sp and c.tier == o.tier], key=lambda c: c.number)
            out.append("### " + sp + " - Tier " + str(o.tier))
            out.append("")
            out.append("> **Opening**")
            out.append("> " + o.text)
            out.append("")
            if o.single_choice:
                out.append("*Tier rule: one answer ends this tier.*")
            else:
                required = [c for c in group if c.available and not _is_optional_choice(c)]
                optional = [c for c in group if c.available and _is_optional_choice(c)]
                rule = "*Tier rule: all required answers must be chosen to finish this tier (" + str(len(required)) + " required, " + str(len(optional)) + " optional)."
                if optional:
                    rule += " Optional answers are marked (optional) and may be skipped."
                out.append(rule + "*")
            out.append("")
            for c in group:
                heading = "#### " + str(c.number) + ". " + c.text
                if _is_optional_choice(c):
                    heading += " (optional)"
                out.append(heading)
                out.append("")
                out.append("> " + c.reply)
                out.append("")
                out.append("*Outcome:* " + _outcome_text(c) + ".")
                if c.special == "compass-gift":
                    out.append("")
                    out.append("**With the weathered compass:** " + c.special_reply)
                    out.append("")
                    special_terms = ["the weathered compass moves to " + c.speaker]
                    if c.affection + 2:
                        special_terms.append("Affection " + ("+" if c.affection + 2 > 0 else "") + str(c.affection + 2))
                    if c.reveals_cove:
                        special_terms.append("reveals the cove")
                    if c.fulfils:
                        special_terms.append("fulfils " + c.speaker)
                    out.append("*Outcome with the compass:* " + "; ".join(special_terms) + ".")
                    out.append("*Without the compass:* the reply above and its outcome apply, with Affection " + ("+" if c.affection > 0 else "") + str(c.affection) + ".")
                if not c.available:
                    out.append("")
                    out.append("*Starts hidden (choice available = false).*")
                if c.chosen:
                    out.append("")
                    out.append("*Starts already chosen (choice chosen = true).*")
                out.append("")
    return "\n".join(out).rstrip() + "\n"


# ---------------------------------------------------------------------------
# Rendering source / importing


def _encode_i7_text(text: str) -> str:
    if "\n" in text or "\r" in text or "\t" in text:
        raise DialogueError("Text being written to story.ni must be one line and cannot contain tabs: " + repr(text[:80]))
    safe = text.replace(chr(34), "[quotation mark]").replace(chr(0x201C), "[quotation mark]").replace(chr(0x201D), "[quotation mark]")
    return '"' + safe + '"'


def _speaker_order(doc: SourceDocument, openings: Sequence[Opening], choices: Sequence[Choice]) -> list[str]:
    order: list[str] = []
    for item in list(doc.openings) + list(openings) + list(choices):
        if item.speaker not in order:
            order.append(item.speaker)
    return order


def _replace_i7_rows(text: str, title: str, header: str, rows: Sequence[str]) -> str:
    lines = text.split("\n")
    hits = [i for i, line in enumerate(lines) if line.strip() == title]
    if len(hits) != 1:
        raise DialogueError("Could not find exactly one " + title + " heading while rendering the source.")
    start = hits[0]
    end = start + 2
    while end < len(lines) and lines[end].strip():
        end += 1
    new_block = [title, header] + list(rows)
    return "\n".join(lines[:start] + new_block + lines[end:])


def render_source_text(doc: SourceDocument, openings: Sequence[Opening], choices: Sequence[Choice]) -> str:
    order = _speaker_order(doc, openings, choices)
    rank = {name: i for i, name in enumerate(order)}
    sorted_openings = sorted(openings, key=lambda o: (rank.get(o.speaker, 9999), o.tier))
    sorted_choices = sorted(choices, key=lambda c: (rank.get(c.speaker, 9999), c.tier, c.number))
    opening_rows = [
        "\t".join([
            o.speaker, str(o.tier), _encode_i7_text(o.text), "true" if o.single_choice else "false",
        ])
        for o in sorted_openings
    ]
    choice_rows = [
        "\t".join([
            c.speaker, str(c.tier), str(c.number), _encode_i7_text(c.text), _encode_i7_text(c.reply),
            str(c.affection), "true" if c.reveals_cove else "false",
            "true" if c.fulfils else "false", c.special, _encode_i7_text(c.special_reply),
            "true" if c.available else "false", "true" if c.chosen else "false",
        ])
        for c in sorted_choices
    ]
    text = doc.text
    text = _replace_i7_rows(text, OPENING_TITLE, doc.opening_header, opening_rows)
    text = _replace_i7_rows(text, CHOICE_TITLE, doc.choice_header, choice_rows)
    return text


def write_source_text(doc: SourceDocument, text: str) -> None:
    data = text.replace("\n", doc.eol).encode("utf-8")
    if doc.bom:
        data = codecs.BOM_UTF8 + data
    tmp = doc.path.with_name(doc.path.name + ".dialogue_saving.tmp")
    tmp.write_bytes(data)
    os.replace(tmp, doc.path)


def _same_payload(a_o: Sequence[Opening], a_c: Sequence[Choice], b_o: Sequence[Opening], b_c: Sequence[Choice]) -> bool:
    return Counter(a_o) == Counter(b_o) and Counter(a_c) == Counter(b_c)


def _changed_line_count(old: str, new: str) -> int:
    if old == new:
        return 0
    cnt = 0
    for line in unified_diff(old.splitlines(), new.splitlines(), n=0):
        if line.startswith("+") and not line.startswith("+++"):
            cnt += 1
        elif line.startswith("-") and not line.startswith("---"):
            cnt += 1
    return cnt


def _print_issues(errors: Sequence[str], warnings: Sequence[str]) -> None:
    for warning in warnings:
        print("WARNING: " + warning)
    for error in errors:
        print("ERROR: " + error, file=sys.stderr)


# ---------------------------------------------------------------------------
# Commands


def cmd_export(args: argparse.Namespace) -> int:
    source = Path(args.source)
    workbook = Path(args.workbook)
    overview = Path(args.overview)
    try:
        doc = read_source(source)
        errors, warnings = validate_payload(doc.openings, doc.choices)
        _print_issues(errors, warnings)
        if errors:
            return 1
        save_workbook(workbook, doc.openings, doc.choices)
        overview.parent.mkdir(parents=True, exist_ok=True)
        overview.write_bytes(render_overview(doc.openings, doc.choices).encode("utf-8"))
        again_o, again_c = load_workbook_payload(workbook)
        if not _same_payload(doc.openings, doc.choices, again_o, again_c):
            raise DialogueError("Workbook verification failed after export.")
    except DialogueError as exc:
        print("ERROR: " + str(exc), file=sys.stderr)
        return 1
    print("Exported " + str(len(doc.openings)) + " openings and " + str(len(doc.choices)) + " choices.")
    print("Workbook: " + str(workbook))
    print("Readable overview: " + str(overview))
    return 0


def cmd_check(args: argparse.Namespace) -> int:
    source = Path(args.source)
    workbook = Path(args.workbook)
    try:
        doc = read_source(source)
        openings, choices = load_workbook_payload(workbook)
        errors, warnings = validate_payload(openings, choices)
        _print_issues(errors, warnings)
        if errors:
            return 1
        new_text = render_source_text(doc, openings, choices)
        changed = _changed_line_count(doc.text, new_text)
        print("OK: " + str(len(openings)) + " openings, " + str(len(choices)) + " choices, " + str(len(_sorted_speakers(openings))) + " speakers.")
        if _same_payload(doc.openings, doc.choices, openings, choices):
            print("Workbook and story.ni dialogue tables agree.")
        else:
            print("Workbook is valid and differs from story.ni in " + str(changed) + " source line(s).")
            print("Run 'python Tools/dialogue_workbook.py import --write' to apply it.")
        return 0
    except DialogueError as exc:
        print("ERROR: " + str(exc), file=sys.stderr)
        return 1


def cmd_import(args: argparse.Namespace) -> int:
    source = Path(args.source)
    workbook = Path(args.workbook)
    try:
        doc = read_source(source)
        openings, choices = load_workbook_payload(workbook)
        errors, warnings = validate_payload(openings, choices)
        _print_issues(errors, warnings)
        if errors:
            return 1
        new_text = render_source_text(doc, openings, choices)
        if new_text == doc.text:
            print("No changes: workbook and story.ni dialogue tables already agree.")
            return 0
        changed = _changed_line_count(doc.text, new_text)
        if not args.write:
            print("Workbook is valid. " + str(changed) + " source line(s) would change.")
            diff = list(unified_diff(doc.text.splitlines(), new_text.splitlines(), fromfile=str(source), tofile=str(source), n=0))
            for line in diff[:32]:
                print(line.rstrip("\n"))
            if len(diff) > 32:
                print("... (" + str(len(diff) - 32) + " more diff lines)")
            print("Dry run only. Re-run with --write to update story.ni.")
            return 0
        write_source_text(doc, new_text)
        again = read_source(source)
        if not _same_payload(again.openings, again.choices, openings, choices):
            raise DialogueError("Verification after writing failed; inspect story.ni before continuing.")
        print("Updated story.ni dialogue tables from the workbook (" + str(changed) + " source line(s) changed).")
        print("Next: run git diff, compile in Inform 7, play-test, then commit.")
        return 0
    except DialogueError as exc:
        print("ERROR: " + str(exc), file=sys.stderr)
        return 1


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = parser.add_subparsers(dest="command", required=True)

    common = argparse.ArgumentParser(add_help=False)
    common.add_argument("--source", default=str(DEFAULT_SOURCE), help="path to story.ni")
    common.add_argument("--workbook", default=str(DEFAULT_WORKBOOK), help="path to the dialogue .xlsx workbook")
    common.add_argument("--overview", default=str(DEFAULT_OVERVIEW), help="path to dialogue_overview.md (export only)")

    sub.add_parser("export", parents=[common], help="write the workbook and readable Markdown overview from story.ni")
    sub.add_parser("check", parents=[common], help="validate the workbook and compare it with story.ni")
    p_import = sub.add_parser("import", parents=[common], help="replace the dialogue table rows in story.ni from the workbook")
    p_import.add_argument("--write", action="store_true", help="actually write story.ni (otherwise only show the diff)")
    return parser


def main(argv: Sequence[str] | None = None) -> int:
    parser = build_parser()
    args = parser.parse_args(argv)
    if args.command == "export":
        return cmd_export(args)
    if args.command == "check":
        return cmd_check(args)
    if args.command == "import":
        return cmd_import(args)
    parser.error("unknown command")
    return 2


if __name__ == "__main__":
    raise SystemExit(main())
