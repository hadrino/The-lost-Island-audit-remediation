#!/usr/bin/env python3
"""Run the audit-remediation gameplay scenarios in fresh Voxam sessions.

Each scenario gets its own interpreter process, so no state leaks between
scenarios. A scenario passes only when every expected literal is present,
every forbidden literal is absent and every requested count matches after
whitespace normalisation.
"""
from __future__ import annotations

import argparse
import json
import os
import re
import subprocess
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
DEFAULT_ULX = REPO / "The lost Island - Git.inform" / "Build" / "output.ulx"
DEFAULT_SOURCE = REPO / "The lost Island - Git.inform" / "Source" / "story.ni"


def norm(text: str) -> str:
    return re.sub(r"\s+", " ", text.replace("\r", "")).strip()


def run_source_checks(source: Path, checks: list[dict]) -> list[dict]:
    text = source.read_text(encoding="utf-8-sig")
    out = []
    for check in checks:
        actual = len(re.findall(check["pattern"], text))
        out.append({"label": check["label"], "expected": check["count"],
                    "actual": actual, "passed": actual == check["count"]})
    return out


def run_one(python: str, ulx: Path, scenario: dict, outdir: Path, timeout: int) -> dict:
    started = time.time()
    text = "\n".join(scenario["commands"]) + "\n"
    try:
        proc = subprocess.run(
            [python, "-m", "voxam", str(ulx), "--plain"],
            input=text.encode("utf-8"), stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT, timeout=timeout,
        )
        transcript = proc.stdout.decode("utf-8", "replace").replace("\r\n", "\n").replace("\r", "\n")
        returncode = proc.returncode
        timed_out = False
    except subprocess.TimeoutExpired as exc:
        transcript = (exc.stdout or b"").decode("utf-8", "replace").replace("\r\n", "\n").replace("\r", "\n")
        returncode = None
        timed_out = True
    (outdir / f"{scenario['id']}.txt").write_text(transcript.rstrip() + "\n", encoding="utf-8")
    seen = norm(transcript)
    failures: list[str] = []
    for literal in scenario.get("expect", []):
        if norm(literal) not in seen:
            failures.append(f"missing: {literal[:120]}")
    for literal in scenario.get("forbid", []):
        if norm(literal) in seen:
            failures.append(f"forbidden: {literal[:120]}")
    for literal, wanted in scenario.get("counts", {}).items():
        got = seen.count(norm(literal))
        if got != wanted:
            failures.append(f"count {literal[:100]!r}: wanted {wanted}, got {got}")
    if timed_out:
        failures.append(f"interpreter timed out after {timeout}s")
    elif returncode != 0:
        failures.append(f"interpreter exit code {returncode}")
    return {"id": scenario["id"], "issues": scenario.get("issues", []),
            "version": scenario.get("version", ""), "passed": not failures,
            "failures": failures, "chars": len(transcript),
            "seconds": round(time.time() - started, 1), "returncode": returncode}


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--ulx", default=str(DEFAULT_ULX))
    ap.add_argument("--source", default=str(DEFAULT_SOURCE))
    ap.add_argument("--scenarios", default=str(HERE / "scenarios.json"))
    ap.add_argument("--outdir", default=str(HERE / "transcripts"))
    ap.add_argument("--only", default="", help="comma-separated scenario ids")
    ap.add_argument("--timeout", type=int, default=180)
    ap.add_argument("--pythonpath", default="",
                    help="extra directory holding the voxam package")
    ap.add_argument("--json-out", default=str(HERE / "results.json"))
    args = ap.parse_args()

    if args.pythonpath:
        os.environ["PYTHONPATH"] = args.pythonpath + os.pathsep + os.environ.get("PYTHONPATH", "")
    spec = json.loads(Path(args.scenarios).read_text(encoding="utf-8"))
    outdir = Path(args.outdir); outdir.mkdir(parents=True, exist_ok=True)
    wanted = {s for s in args.only.split(",") if s}
    results = []
    for scenario in spec["scenarios"]:
        if wanted and scenario["id"] not in wanted:
            continue
        result = run_one(sys.executable, Path(args.ulx), scenario, outdir, args.timeout)
        results.append(result)
        mark = "PASS" if result["passed"] else "FAIL"
        print(f"{mark} {result['id']} ({result['chars']} chars, {result['seconds']}s)", flush=True)
        for failure in result["failures"]:
            print("    " + failure, flush=True)
    checks = run_source_checks(Path(args.source), spec.get("source_checks", []))
    print("Source checks:")
    for check in checks:
        print(("PASS " if check["passed"] else "FAIL ") + f"{check['label']} ({check['actual']} != {check['expected']})" if not check["passed"] else "PASS " + check["label"])
    summary = {"ulx": Path(args.ulx).name, "scenarios": results,
               "source_checks": checks,
               "passed": sum(r["passed"] for r in results),
               "total": len(results)}
    Path(args.json_out).write_text(json.dumps(summary, indent=2) + "\n", encoding="utf-8")
    ok = summary["passed"] == summary["total"] and all(c["passed"] for c in checks)
    print(f"{summary['passed']}/{summary['total']} scenarios passed; source checks " + ("passed" if all(c["passed"] for c in checks) else "FAILED"))
    return 0 if ok else 1


if __name__ == "__main__":
    raise SystemExit(main())