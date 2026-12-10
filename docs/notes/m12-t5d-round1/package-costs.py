"""Retain complete-package and common-ID costs beside the raw method comparison.

Usage: python3 package-costs.py methods.json records102.json reports output.json
First-theorem costs include shared setup; they do not isolate setup from its proof.
"""
import collections
import json
import pathlib
import sys

methods, baseline, reports, output = map(pathlib.Path, sys.argv[1:])
old = {r["package"]: r["costs"] for r in json.loads(baseline.read_text())}
new = collections.defaultdict(list)
for row in json.loads(methods.read_text()):
    new[row["package"]].append([row["method"], row["seconds"]])
completed = set()
for report in reports.glob("*.result"):
    fields = report.read_text().splitlines()[0].split("\t")
    if fields[0] == "ok":
        completed.add(fields[1])
assert set(new) <= completed
rows = []
for unit in sorted(completed):
    before, after = old.get(unit, []), new[unit]
    a, b = dict(before), dict(after)
    assert len(a) == len(before) and len(b) == len(after), unit
    common = a.keys() & b.keys()
    rows.append(dict(
        package=unit,
        baseline_present=unit in old,
        baseline_methods=len(a), current_methods=len(b), common_methods=len(common),
        baseline_seconds=sum(a.values()), current_seconds=sum(b.values()),
        baseline_common_seconds=sum(a[m] for m in sorted(common)),
        current_common_seconds=sum(b[m] for m in sorted(common)),
        baseline_first=before[0] if before else None,
        current_first=after[0] if after else None,
        added=sorted(b.keys() - a.keys()), removed=sorted(a.keys() - b.keys()),
    ))
output.write_text(json.dumps(rows, ensure_ascii=False) + "\n")
print(json.dumps(dict(packages=len(rows),
    baseline_present=sum(r["baseline_present"] for r in rows),
    baseline_methods=sum(r["baseline_methods"] for r in rows),
    current_methods=sum(r["current_methods"] for r in rows),
    baseline_seconds=sum(r["baseline_seconds"] for r in rows),
    current_seconds=sum(r["current_seconds"] for r in rows)), indent=2))
