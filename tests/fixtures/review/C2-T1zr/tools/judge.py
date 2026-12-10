#!/usr/bin/env python3
"""Judge one built package of the C2-T1zr review set.

Usage: python3 -I judge.py NAME VERDICTS.tsv PKG_DIR BUILD.out BUILD_EXIT ID...
VERDICTS.tsv: `<name> TAB <method id> TAB <regex>`, the theorems of package NAME that the walk must refuse; the
regex is searched in the error's lines joined by ` / `. Every ID must have a theorem in PKG_DIR/Tv.lean marked
covered. A theorem with a row must have an `achates_tv` error that matches; every other theorem none. No other
error line, no `sorry`. Prints `ok <summary>` and exits 0, or `FAIL <reason>` and exits 1.
"""
import os, re, sys

name, verdicts, pkg, log, rc = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4], int(sys.argv[5])
ids = sys.argv[6:]
want = {}
for n, line in enumerate(open(verdicts, encoding="utf-8").read().splitlines(), 1):
    if not line.strip() or line.startswith("#"):
        continue
    cells = line.split("\t")
    if len(cells) != 3:
        sys.exit(f"FAIL verdicts line {n}: {len(cells)} cells, want 3")
    if cells[0] == name:
        want[cells[1]] = cells[2]
tv = open(os.path.join(pkg, "Tv.lean"), encoding="utf-8").read()
theorems = set(re.findall(r'^-- tv-method: "([^"]+)"\n-- tv-kinds: .*\n-- tv-covered: yes\ntheorem \S+\.tv : ', tv, re.M))
missing = [i for i in ids if i not in theorems]
if missing:
    print(f"FAIL {name}: no covered theorem for {' '.join(missing)}"); sys.exit(1)
unknown = [i for i in want if i not in theorems]
if unknown:
    print(f"FAIL {name}: a verdict row names no theorem: {' '.join(unknown)}"); sys.exit(1)
text = open(log, encoding="utf-8", errors="replace").read()
if "sorry" in text:
    print(f"FAIL {name}: the build's output speaks of sorry"); sys.exit(1)
lines = text.splitlines()
got, other = {}, []
i = 0
while i < len(lines):
    m = re.match(r"error: Tv\.lean:\d+:\d+: achates_tv: (\S+): (.*)$", lines[i])
    if m:
        parts = [m.group(2)]
        i += 1
        while i < len(lines) and not re.match(r"(error|warning|info): |Some required targets|[✔✖ℹ⚠] \[", lines[i]):
            if lines[i].strip():
                parts.append(lines[i].strip())
            i += 1
        got.setdefault(m.group(1), " / ".join(parts))
        continue
    if lines[i].startswith("error: ") and lines[i] not in ("error: build failed", "error: Lean exited with code 1"):
        other.append(lines[i])
    i += 1
if other:
    print(f"FAIL {name}: {other[0][:200]}"); sys.exit(1)
bad = []
for method in sorted(theorems):
    if method in want:
        if method not in got:
            bad.append(f"{method} is proved, and its model is planted")
        elif not re.search(want[method], got[method]):
            bad.append(f"{method} is refused with `{got[method][:160]}`, want /{want[method]}/")
    elif method in got:
        bad.append(f"{method}: {got[method][:200]}")
if not bad and ((rc == 0) != (not want) or (not want and "Built Tv" not in text)):
    bad.append(f"the build's exit is {rc} with {len(want)} refusal(s) wanted")
if bad:
    print(f"FAIL {name}: " + "; ".join(bad)); sys.exit(1)
print(f"ok {name}: {len(theorems) - len(want)} theorem(s) proved, {len(want)} planted refused")
