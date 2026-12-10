#!/usr/bin/env python3
"""The environment of the IR semantics is read through `lookup` alone. Usage: reads.py <repo root>

Why it is judged: M12-S7 changed what `St.bind` builds (an update in place, not a new head). The two builds agree on every
`lookup` (tools/SetLocal.lean), so the semantics keeps its meaning as long as nothing in lean/AchatesExec reads a state's
`locals` another way (its length, its order, a fold, an equality of states). This reads the sources as text: every use of a
state's `.locals` outside comments must be `lookup <state>.locals`, the definition of `St.bind`, or a method record's declared
locals (`m.locals`, another thing with the same field name). A line of another shape is not wrong by itself: it fails here so
that it is read against the lookup law before it is accepted."""
import pathlib
import re
import sys

root = pathlib.Path(sys.argv[1])
bad = uses = 0
for path in sorted((root / "lean/AchatesExec").rglob("*.lean")) + [root / "lean/AchatesExec.lean"]:
    text = re.sub(r"/-.*?-/", lambda m: "\n" * m[0].count("\n"), path.read_text(), flags=re.S)
    for n, line in enumerate(text.splitlines(), 1):
        code = line.split("--")[0]
        for m in re.finditer(r"(\S*)\.locals\b", code):
            owner = m[1]
            before = code[:m.start()]
            if re.search(r"\blookup\s+$", before) and re.fullmatch(r"[A-Za-z_][A-Za-z0-9_']*", owner):
                uses += 1; continue                                    # lookup s.locals key
            if "locals := setLocal name value s.locals" in code and path.name == "State.lean":
                uses += 1; continue                                    # St.bind
            if re.fullmatch(r"\(?m", owner) and re.match(r"\.(map|flatMap)\b", code[m.end():]):
                continue                                               # a method record's declared locals
            print(f"FAIL {path.relative_to(root)}:{n}: a state's locals read otherwise: {line.strip()}"); bad += 1
if uses < 5:
    print(f"FAIL only {uses} reads of a state's locals found: the sources are not the ones this check was written for"); bad += 1
if bad: sys.exit(1)
print(f"ok reads: {uses} uses of a state's locals in lean/AchatesExec, each `lookup <state>.locals` or St.bind's update")
