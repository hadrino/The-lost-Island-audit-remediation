#!/usr/bin/env python3
"""Compare documented project facts with the working tree. Writes only to stdout."""

import argparse
import collections
import csv
import hashlib
import json
import plistlib
import re
import subprocess
import sys
import urllib.parse
import xml.etree.ElementTree as ET
import zipfile
from pathlib import Path

IMAGE_SUFFIXES = {".png", ".jpg", ".jpeg", ".gif", ".bmp", ".tif", ".tiff", ".webp"}
WORD_NS = {"w": "http://schemas.openxmlformats.org/wordprocessingml/2006/main"}


def git(root, *args):
    return subprocess.run(
        ["git", "-C", str(root), *args], check=True, stdout=subprocess.PIPE,
        stderr=subprocess.PIPE, encoding="utf-8"
    ).stdout.strip()


def document_text(path):
    if path.suffix.lower() == ".docx":
        with zipfile.ZipFile(path) as archive:
            tree = ET.fromstring(archive.read("word/document.xml"))
        return "\n".join(
            "".join(t.text or "" for t in paragraph.findall(".//w:t", WORD_NS))
            for paragraph in tree.findall(".//w:p", WORD_NS)
        )
    return path.read_text(encoding="utf-8-sig")


def sha256(path):
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def without_comments(text):
    """Mask Inform bracket comments, preserving line numbers and quoted text."""
    out = []
    depth = 0
    quoted = False
    for char in text:
        if depth:
            if char == "[":
                depth += 1
            elif char == "]":
                depth -= 1
            out.append("\n" if char == "\n" else " ")
        elif char == '"':
            quoted = not quoted
            out.append(char)
        elif char == "[" and not quoted:
            depth = 1
            out.append(" ")
        else:
            out.append(char)
    return "".join(out)


def direct_room_edges(source):
    """Read simple Inform room relations, including plural names and 'below'."""
    return {
        tuple(part.lower() for part in match)
        for match in re.findall(
            r"(?im)^the ([\w -]+?) (?:is|are) (north|south|east|west|below)(?: of)? the ([\w -]+?)\.", source
        )
        if " and " not in match[2].lower()
    }


def check_collections(root, config, assets, metrics, report):
    """Check consistency within supporting audit datasets and their snapshots."""
    def load(name, kind):
        try:
            path = root / name
            if kind == "csv":
                with path.open(encoding="utf-8-sig", newline="") as stream:
                    return list(csv.DictReader(stream))
            return json.loads(path.read_text(encoding="utf-8-sig"))
        except (OSError, ValueError, csv.Error) as exc:
            report("ERROR", "DATA_READ", f"{name}: {exc}")
            return []

    for pair in config.get("table_pairs", []):
        keys = pair["keys"]
        def identities(rows):
            return [tuple(str(row[key]) for key in keys) for row in rows]
        left = identities(load(pair["csv"], "csv"))
        right = identities(load(pair["json"], "json"))
        if len(set(left)) != len(left) or len(set(right)) != len(right):
            report("ERROR", "TABLE_DUPLICATE", f"{pair['csv']} / {pair['json']}")
        if set(left) != set(right):
            report("ERROR", "TABLE_MISMATCH", f"{pair['csv']} / {pair['json']}")

    if config.get("asset_usage_csv"):
        name = config["asset_usage_csv"]
        rows = load(name, "csv")
        current = {path.relative_to(root).as_posix(): digest for path, digest in assets.values()}
        seen = set()
        for row in rows:
            path = row["relative_path"]
            if path in seen:
                report("ERROR", "USAGE_DUPLICATE", path)
            seen.add(path)
            if path not in current:
                report("ERROR", "USAGE_MISSING", path)
            elif row["sha256"].lower() != current[path]:
                report("ERROR", "USAGE_HASH_CHANGED", path)
        if current.keys() - seen:
            report("WARN", "USAGE_STALE", f"{name}: {len(current.keys() - seen)} images absent.")

    if config.get("recovery"):
        recovery = config["recovery"]
        index = load(recovery["index"], "json")
        attachments = load(recovery["attachments"], "json")
        confirmed = load(recovery["confirmed"], "json")
        ids = {row["conversation_id"] for row in index}
        confirmed_ids = {row["conversation_id"] for row in confirmed}
        marked = {row["conversation_id"] for row in index if row["category"] == "PEWNA"}
        metrics["recovery.indexed"] = len(index)
        metrics["recovery.confirmed"] = len(confirmed)
        metrics["recovery.attachments"] = len(attachments)
        if len(ids) != len(index) or len(confirmed_ids) != len(confirmed):
            report("ERROR", "RECOVERY_DUPLICATE", "Repeated conversation IDs.")
        if confirmed_ids != marked:
            report("ERROR", "RECOVERY_CONFIRMED", "Confirmed JSON differs from PEWNA index entries.")
        for row in attachments:
            if row["conversation_id"] not in ids:
                report("ERROR", "RECOVERY_ATTACHMENT", f"Unknown conversation {row['conversation_id']}.")
        try:
            text = document_text(root / recovery["report"])
            for pattern, actual in [
                (r"PEWNE:\s*(\d+)", len(confirmed)),
                (r"Załączniki powiązane z potwierdzonymi rozmowami:\s*(\d+)", len(attachments))
            ]:
                match = re.search(pattern, text, re.IGNORECASE)
                if not match:
                    report("WARN", "RECOVERY_COUNT_MISSING", f"{recovery['report']}: {pattern}")
                elif int(match[1]) != actual:
                    report("ERROR", "RECOVERY_COUNT", f"{recovery['report']}: {match[1]} vs {actual}.")
        except OSError as exc:
            report("ERROR", "RECOVERY_REPORT", str(exc))

    if config.get("audio"):
        audio = config["audio"]
        registry = load(audio["registry"], "csv")
        ids = [row["ID"] for row in registry]
        if len(set(ids)) != len(ids):
            report("ERROR", "AUDIO_DUPLICATE", "Duplicate audio registry IDs.")
        metrics["audio.registry_rows"] = len(registry)
        for key in ("project_settings", "test_settings"):
            try:
                with (root / audio[key]).open("rb") as stream:
                    settings = plistlib.load(stream)["IFOutputSettings"]
                if settings.get("IFSettingZCodeVersion") != 256 or not settings.get("IFSettingCreateBlorb"):
                    report("WARN", "AUDIO_SETTINGS", f"{audio[key]} differs from Stage 0 Glulx/Blorb plan.")
            except (OSError, ValueError, KeyError, plistlib.InvalidFileException) as exc:
                report("ERROR", "AUDIO_SETTINGS_READ", f"{audio[key]}: {exc}")

    for name in config.get("historical_reports", []):
        if not (root / name).is_file():
            report("ERROR", "HISTORY_MISSING", name)
        else:
            report("INFO", "HISTORICAL_REPORT", f"{name}: snapshot or test plan; conclusions require separate review.")


def validate(root, config):
    findings = []

    def report(level, code, message):
        findings.append({"level": level, "code": code, "message": message})

    metrics = {}
    try:
        metrics["git.head"] = git(root, "rev-parse", "HEAD")
        tracked = set(git(root, "ls-files", "-z").split("\0"))
        metrics["source.blob"] = git(root, "hash-object", "--", config["source"])
        metrics["source.head_blob"] = git(root, "rev-parse", f"HEAD:{config['source']}")
        if metrics["source.blob"] != metrics["source.head_blob"]:
            report("WARN", "SOURCE_WORKTREE", "Working source differs from HEAD.")
    except (OSError, subprocess.CalledProcessError) as exc:
        report("ERROR", "GIT", f"Cannot read Git state: {exc}")
        tracked = set()

    source_path = root / config["source"]
    source = without_comments(source_path.read_text(encoding="utf-8-sig")) if source_path.is_file() else ""
    if not source_path.is_file():
        report("ERROR", "SOURCE_MISSING", config["source"])
    markers = re.findall(
        r"(?im)^\s*(?:figure of\b|backdrop\b|display (?:the |a |an )?(?:figure|image|picture)\b)",
        source
    )
    metrics["source.graphic_markers"] = len(markers)
    edges = direct_room_edges(source)
    metrics["world.direct_edges"] = len(edges)
    for edge in config.get("room_edges", []):
        if tuple(part.lower() for part in edge) not in edges:
            report("WARN", "ROOM_EDGE_CHANGED", f"Expected room relation {tuple(edge)}.")
    if markers:
        report("WARN", "GRAPHIC_MARKERS", "Graphic-related declarations found; review audit claims.")
    else:
        report("INFO", "GRAPHIC_MARKERS", "No configured graphic declaration patterns found in source.")

    assets = {}
    for folder in config["asset_roots"]:
        directory = root / folder
        if not directory.is_dir():
            report("ERROR", "ASSET_ROOT_MISSING", folder)
            continue
        category = directory.name
        for path in sorted(directory.rglob("*")):
            if path.is_file() and path.suffix.lower() in IMAGE_SUFFIXES:
                key = (category, path.name)
                if key in assets:
                    report("ERROR", "DUPLICATE_NAME", f"{category}/{path.name}")
                    continue
                assets[key] = (path, sha256(path))
        metrics[f"images.{category}"] = sum(k[0] == category for k in assets)
    metrics["images.total"] = len(assets)
    metrics["images.tracked"] = sum(
        path.relative_to(root).as_posix() in tracked for path, _ in assets.values()
    )
    for path, _ in assets.values():
        if path.relative_to(root).as_posix() not in tracked:
            report("WARN", "ASSET_UNTRACKED", str(path.relative_to(root)))
    metrics["images.numbered_backgrounds"] = sum(
        category == "Backgrounds" and bool(re.match(r"^\d{2}_", name))
        for category, name in assets
    )
    groups = collections.Counter(digest for _, digest in assets.values())
    metrics["images.duplicate_groups"] = sum(n > 1 for n in groups.values())
    metrics["images.duplicate_files"] = sum(n for n in groups.values() if n > 1)
    check_collections(root, config, assets, metrics, report)

    inventory = root / config["inventory"]
    rows = {}
    if not inventory.is_file():
        report("ERROR", "INVENTORY_MISSING", config["inventory"])
    else:
        with inventory.open(encoding="utf-8-sig", newline="") as stream:
            for row in csv.DictReader(stream):
                key = (row["source_directory"], row["file_name"])
                if key in rows:
                    report("ERROR", "INVENTORY_DUPLICATE", "/".join(key))
                rows[key] = row["sha256"].lower()
        for key in sorted(rows.keys() - assets.keys()):
            report("ERROR", "ASSET_MISSING", "/".join(key))
        for key in sorted(assets.keys() - rows.keys()):
            report("WARN", "INVENTORY_NEW", "/".join(key))
        for key in sorted(rows.keys() & assets.keys()):
            if rows[key] != assets[key][1]:
                report("ERROR", "ASSET_HASH_CHANGED", "/".join(key))
    metrics["inventory.rows"] = len(rows)

    report_path = root / config["inventory_report"]
    if report_path.is_file():
        match = re.search(r"Plików graficznych:\s*\*\*(\d+)\*\*", document_text(report_path))
        if not match:
            report("WARN", "REPORT_COUNT_MISSING", config["inventory_report"])
        elif int(match[1]) != len(rows):
            report("ERROR", "REPORT_CSV_MISMATCH", "Inventory report count differs from CSV rows.")
        elif len(rows) != len(assets):
            report("WARN", "REPORT_STALE", f"Report and CSV list {len(rows)} images; tree has {len(assets)}.")
    else:
        report("ERROR", "REPORT_MISSING", config["inventory_report"])

    documents = {}

    def read_document(name):
        if name not in documents:
            try:
                documents[name] = document_text(root / name)
            except (OSError, KeyError, zipfile.BadZipFile, ET.ParseError, UnicodeError) as exc:
                report("ERROR", "DOCUMENT_READ", f"{name}: {exc}")
                documents[name] = ""
        return documents[name]

    for claim in config.get("claims", []):
        name, metric = claim["document"], claim["metric"]
        match = re.search(claim["pattern"], read_document(name), re.IGNORECASE | re.MULTILINE)
        if not match:
            report("WARN", "CLAIM_NOT_FOUND", f"{name}: pattern for {metric} did not match.")
        elif metric not in metrics:
            report("ERROR", "METRIC_UNKNOWN", metric)
        elif str(match[1]).lower() != str(metrics[metric]).lower():
            report(claim.get("severity", "WARN"), "CLAIM_MISMATCH",
                   f"{name}: {metric} says {match[1]}, observed {metrics[metric]}.")

    for rule in config.get("source_expectations", []):
        if re.search(rule["document_pattern"], read_document(rule["document"]), re.IGNORECASE):
            if not re.search(rule["source_pattern"], source):
                report("WARN", "SOURCE_DISAGREEMENT", rule["label"])
        else:
            report("WARN", "SOURCE_CLAIM_NOT_FOUND", rule["label"])

    for folder in config.get("markdown_roots", []):
        for path in sorted((root / folder).rglob("*.md")):
            text = document_text(path)
            for target in re.findall(r"\[[^\]\n]+\]\(([^)\n]+)\)", text):
                target = target.strip().strip("<>")
                if re.match(r"^(?:[a-z][a-z0-9+.-]*:|#|//)", target, re.I):
                    continue
                target = urllib.parse.unquote(target.split("#", 1)[0])
                if target and not (path.parent / target).exists():
                    report("WARN", "BROKEN_LINK", f"{path.relative_to(root)} -> {target}")
            for match in re.finditer(
                r"(?im)^[-*] (?:Inspected commit|Commit inspected):\s*`?([0-9a-f]{40})", text
            ):
                if match[1] != metrics.get("git.head"):
                    report("INFO", "HISTORICAL_BASELINE", f"{path.relative_to(root)}: {match[1]}")

    report("INFO", "MANUAL_REVIEW",
           "Visual canon, approval status, narrative interpretation and external references require human review.")
    return metrics, findings


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument("--json", action="store_true", help="Print machine-readable results")
    parser.add_argument("--strict", action="store_true", help="Return failure for warnings too")
    args = parser.parse_args()
    root = args.root.resolve()
    try:
        config = json.loads((root / "Documentation/documentation_validation.json").read_text(encoding="utf-8-sig"))
        metrics, findings = validate(root, config)
    except (OSError, ValueError, KeyError, TypeError, re.error, csv.Error) as exc:
        print(f"Validation could not complete: {exc}", file=sys.stderr)
        return 2
    if args.json:
        print(json.dumps({"metrics": metrics, "findings": findings}, ensure_ascii=False, indent=2))
    else:
        for name, value in sorted(metrics.items()):
            print(f"{name}: {value}")
        for finding in findings:
            print(f'{finding["level"]} {finding["code"]}: {finding["message"]}')
    return int(any(f["level"] == "ERROR" or (args.strict and f["level"] == "WARN") for f in findings))


if __name__ == "__main__":
    sys.exit(main())
