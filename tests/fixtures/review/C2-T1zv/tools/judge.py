#!/usr/bin/env python3
"""Judge one built package of the C2-T1zv review set.

Usage: python3 -I judge.py NAME VERDICTS.tsv PKG_DIR BUILD.out BUILD_EXIT ID...
VERDICTS.tsv: `<name> TAB <method id> TAB <regex>`, the theorems of package NAME that the walk must refuse; the
regex is searched in the error's lines joined by ` / `. A fourth cell `open` marks a row whose model is honest: the
walk refuses it on main too (round 2's observation O4, a task of its own since round 4), and the row pins that
refusal until that task's repair turns it. Every ID must have a theorem in PKG_DIR/Tv.lean marked
covered. A theorem with a row must have an `achates_tv` error that matches; every other theorem none. No other
error line, no `sorry`. A method of the reference walk has two direction commands above its theorem
(`achates_tv_reference_direction … "<id>" …`); the stop of one is an error line of its own, `error: Tv.lean:<its
line>:0: stuck at statement …`, and counts as that method's only when the method's theorem has its `achates_tv` error
too. Prints `ok <summary>` and exits 0, or `FAIL <reason>` and exits 1.
"""
import os, re, sys

name, verdicts, pkg, log, rc = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4], int(sys.argv[5])
ids = sys.argv[6:]
want, opened = {}, set()
for n, line in enumerate(open(verdicts, encoding="utf-8").read().splitlines(), 1):
    if not line.strip() or line.startswith("#"):
        continue
    cells = line.split("\t")
    if len(cells) not in (3, 4) or (len(cells) == 4 and cells[3] != "open"):
        sys.exit(f"FAIL verdicts line {n}: {len(cells)} cells, want 3, or 4 with `open` last")
    if cells[0] == name:
        want[cells[1]] = cells[2]
        if len(cells) == 4:
            opened.add(cells[1])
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
tvlines = tv.splitlines()
got, other, commands = {}, [], []
stop = r"(error|warning|info): |Some required targets|[✔✖ℹ⚠] \["
i = 0
while i < len(lines):
    c = re.match(r"error: Tv\.lean:(\d+):0: stuck at statement ", lines[i])
    if c and 0 < int(c.group(1)) <= len(tvlines):
        command = re.match(r'achates_tv_reference_direction \(.*\) "([^"]+)" ', tvlines[int(c.group(1)) - 1])
        if command:
            commands.append((command.group(1), lines[i]))
            i += 1
            while i < len(lines) and not re.match(stop, lines[i]):
                i += 1
            continue
    m = re.match(r"error: Tv\.lean:\d+:\d+: achates_tv: (\S+): (.*)$", lines[i])
    if m:
        parts = [m.group(2)]
        i += 1
        while i < len(lines) and not re.match(stop, lines[i]):
            if lines[i].strip():
                parts.append(lines[i].strip())
            i += 1
        got.setdefault(m.group(1), " / ".join(parts))
        continue
    if lines[i].startswith("error: ") and lines[i] not in ("error: build failed", "error: Lean exited with code 1"):
        other.append(lines[i])
    i += 1
other += [line for method, line in commands if method not in got]
if other:
    print(f"FAIL {name}: {other[0][:200]}"); sys.exit(1)
bad = []
for method in sorted(theorems):
    if method in want:
        if method not in got:
            bad.append(f"{method} is proved, and " + ("main refuses it (a row marked open: observation O4)"
                                                      if method in opened else "its model is planted"))
        elif not re.search(want[method], got[method]):
            bad.append(f"{method} is refused with `{got[method][:160]}`, want /{want[method]}/")
    elif method in got:
        bad.append(f"{method}: {got[method][:200]}")
if not bad and ((rc == 0) != (not want) or (not want and "Built Tv" not in text)):
    bad.append(f"the build's exit is {rc} with {len(want)} refusal(s) wanted")
if bad:
    print(f"FAIL {name}: " + "; ".join(bad)); sys.exit(1)
print(f"ok {name}: {len(theorems) - len(want)} theorem(s) proved, {len(want) - len(opened)} planted refused"
      + (f", {len(opened)} honest refused as on main (O4)" if opened else ""))
