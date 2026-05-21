#!/usr/bin/env python3
from __future__ import annotations

import csv
import sys
from collections import defaultdict
from pathlib import Path


def main() -> int:
    if len(sys.argv) != 3:
        print("usage: summarize_perf_cases.py <cases.csv> <results_dir>", file=sys.stderr)
        return 1

    manifest = Path(sys.argv[1])
    results_dir = Path(sys.argv[2])

    groups: dict[str, list[str]] = defaultdict(list)
    with manifest.open("r", encoding="utf-8") as fh:
        reader = csv.DictReader(fh)
        for row in reader:
            groups[row["work_class"]].append(row["case_name"])

    for work_class, cases in sorted(groups.items()):
        scores = []
        failures = []
        for case in cases:
            result = results_dir / case
            if not result.exists():
                failures.append(f"{case}:missing")
                continue
            line = result.read_text(encoding="utf-8").strip()
            if line.startswith("FAIL:"):
                failures.append(f"{case}:{line}")
                continue
            parts = line.split("|")
            score = parts[-1] if parts else ""
            if score:
                scores.append(float(score))
            else:
                failures.append(f"{case}:no_score")

        print(f"[{work_class}]")
        if scores:
            avg = sum(scores) / len(scores)
            print(f"  scores={', '.join(f'{s:.2f}' for s in scores)}")
            print(f"  avg={avg:.2f}")
        if failures:
            print(f"  failures={'; '.join(failures)}")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
