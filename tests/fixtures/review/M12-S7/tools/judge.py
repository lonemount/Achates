#!/usr/bin/env python3
"""Judges the planted package's build log (lake build Tv). Every rv.Ctl theorem closes, with standard axioms only (#print
axioms: propext, Classical.choice, Quot.sound, or none). Every rv.Plant theorem fails with the tactic's failure line (the
stuck statement's path and kind): the planted constant is in its own model or in the model of the callee it calls. Since
C2-T1n a planted method's directional commands (`achates_tv_reference_direction`) may stop too, only at the statement its
theorem stops at and only in their own direction; no control's command stops. No other error, and no `sorry`. Usage: judge.py <log> <planted Tv.lean> <expected number of rv.Ctl theorems>."""
import pathlib
import re
import sys

log, tv, want = pathlib.Path(sys.argv[1]).read_text(), pathlib.Path(sys.argv[2]).read_text(), int(sys.argv[3])
theorems = {m[2]: m[1] for m in re.finditer(r'^theorem (\S+)\.tv : _root_\.Sem\.tv _root_\.Ir\.doc "([^"]+)"', tv, re.M)}
# Since C2-T1n (decision "C2-T1m", item 1 (a): what a theorem needs is computed before it by the library's commands). A method
# with reference parameters has its two simulations checked by `achates_tv_reference_direction` lines above its theorem, so a
# planted model stops there too. Such an error is read by its line: the command's method and direction, and the statement of
# the message, which must be the theorem's own (checked below). Any other error at a preparation line stays "no failure line".
DIRECTION = re.compile(r'achates_tv_reference_direction \(achates_tv_ir% _root_\.Ir\.doc "doc"\) "([^"]+)" _root_\.\S+ '
                       r'_root_\.Sem\.Tv\.Direction\.(forward|backward)$')
STUCK = re.compile(r"stuck at statement (/\S+ \([a-z.]+\)), (forward|backward)")

def direction(source_lines, lineno, message):
    """(method, statement) when the error is a directional command's stop in its own direction, else None."""
    c = DIRECTION.match(source_lines[int(lineno) - 1]) if 0 < int(lineno) <= len(source_lines) else None
    s = STUCK.fullmatch(message)
    return (c[1], s[1]) if c and s and c[2] == s[2] else None

def directions_bad(method, prepared, theorem_message):
    """The directional stops of a planted method that are not at the statement its theorem stops at."""
    at = STUCK.search(theorem_message)
    return [s for s in prepared.get(method, []) if at is None or s != at[1]]
bad = 0
failed, prepared = {}, {}
source_lines = tv.split("\n")
for line in re.findall(r"^error: (?!Tv\.lean:|build failed$).*$", log, re.M):
    print(f"FAIL the package does not build: {line[:200]}"); bad += 1
for lineno, message in re.findall(r"^error: Tv\.lean:(\d+):\d+: (.*)$", log, re.M):
    m = re.match(r"achates_tv: ([^:]+): (.*)", message)
    d = direction(source_lines, lineno, message)
    if m: failed.setdefault(m[1], []).append(m[2])
    elif d: prepared.setdefault(d[0], []).append(d[1])
    else: print(f"FAIL an error that is no failure line: Tv.lean:{lineno}: {message[:160]}"); bad += 1
if "sorry" in log: print("FAIL the log names `sorry`"); bad += 1
axioms = dict(re.findall(r"^info: Tv\.lean:\d+:\d+: '(\S+)' (does not depend on any axioms|depends on axioms: \[[^\]]*\])$", log, re.M))
ctl = plant = 0
for method, name in sorted(theorems.items()):
    if method.startswith("rv.Ctl#"):
        ax = axioms.get(name + ".tv")
        standard = ax is not None and (ax.startswith("does not") or set(re.findall(r"[\w.]+", ax[len("depends on axioms: ["):-1])) <= {"propext", "Classical.choice", "Quot.sound"})
        if method in failed: print(f"FAIL {method}: {failed[method][0][:200]}"); bad += 1
        elif method in prepared: print(f"FAIL {method}: its directional command stops at {prepared[method][0]}"); bad += 1
        elif not standard: print(f"FAIL {method}: axioms {ax}"); bad += 1
        else: print(f"ok {method}: closes"); ctl += 1
    elif method.startswith("rv.Plant#"):
        lines = failed.get(method, [])
        if len(lines) == 1 and re.match(r"stuck at statement /\S+ \([a-z.]+\)", lines[0]) and directions_bad(method, prepared, lines[0]):
            print(f"FAIL {method}: its directional command stops at {directions_bad(method, prepared, lines[0])[0]}, not at the theorem's statement: {lines[0][:90]}"); bad += 1
        elif len(lines) == 1 and re.match(r"stuck at statement /\S+ \([a-z.]+\)", lines[0]):
            print(f"ok {method}: fails, {lines[0][:90]}" + (f" ({len(prepared[method])} directional command(s) stop there too)" if method in prepared else "")); plant += 1
        else: print(f"FAIL {method}: the planted model's theorem " + (f"fails otherwise: {lines[0][:160]}" if lines else "closes")); bad += 1
    else:
        print(f"FAIL {method}: neither twin"); bad += 1
if ctl != want or plant != want:
    print(f"FAIL {ctl} control theorems close and {plant} planted ones fail; expected {want} of each"); bad += 1
if bad: sys.exit(1)
print(f"ok walk: {ctl} control theorems close with standard axioms, {plant} planted twins fail at a statement")
