#!/usr/bin/env python3
"""Judges the planted package's build log (lake build Tv): every rv.Ctl... theorem closes with standard axioms
only (#print axioms: propext, Classical.choice, Quot.sound, or none); every rv.Plant... theorem of expected/verdicts.tsv fails
with its failure line (the design's: the stuck statement's path and kind, or the first conjunct's decide) or closes as pinned;
since C2-T1n a planted method's directional commands (`achates_tv_reference_direction`) may stop too, only at the statement
its theorem stops at and only in their own direction, and no control's or closing method's command stops;
every marker helper's command (`achates_tv_helper`, decision "M12-T5d, marker helpers" items 10 to 19) raises no error, except
a rv.Plant helper pinned `fail` in verdicts.tsv, whose error starts with its pinned prefix (`achates_tv_helper: <id>: ...`);
no other error. Usage: judge.py <log> <planted Tv.lean> <set dir>."""
import pathlib
import re
import sys

log, tv, here = pathlib.Path(sys.argv[1]).read_text(), pathlib.Path(sys.argv[2]).read_text(), pathlib.Path(sys.argv[3])
theorems = {}
for m in re.finditer(r'^theorem (\S+)\.tv : _root_\.Sem\.tv _root_\.Ir\.doc "([^"]+)"', tv, re.M):
    theorems[m[2]] = m[1]
verdicts = {}
for line in (here / "expected/verdicts.tsv").read_text().splitlines():
    if line and not line.startswith("#"):
        method, verdict, detail = line.split("\t")
        verdicts[method] = (verdict, detail)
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
errors = re.findall(r"^error: Tv\.lean:(\d+):\d+: (.*)$", log, re.M)
failed, prepared = {}, {}
for line in re.findall(r"^error: (?!Tv\.lean:|build failed$).*$", log, re.M):
    print(f"FAIL the package does not build: {line[:200]}"); failed.setdefault("?", []).append(line)
lines = tv.split("\n")
helpers = re.findall(r'^achates_tv_helper _root_\.Ir\.doc "([^"]+)" ', tv, re.M)
for lineno, message in errors:
    m = re.match(r"achates_tv(?:_helper)?: ([^:]+): (.*)", message)
    if m:
        failed.setdefault(m[1], []).append(message)
    else:
        # an error at a theorem's or a helper command's line that is not the tactic's failure line (the first conjunct's
        # decide) is attributed by line
        t = re.match(r'^(?:theorem \S+\.tv : _root_\.Sem\.tv _root_\.Ir\.doc|achates_tv_helper _root_\.Ir\.doc) "([^"]+)"', lines[int(lineno) - 1]) if int(lineno) <= len(lines) else None
        d = direction(lines, lineno, message)
        if t:
            failed.setdefault(t[1], []).append(message)
        elif d:
            prepared.setdefault(d[0], []).append(d[1])
        else:
            print(f"FAIL an error that is no failure line: Tv.lean:{lineno}: {message[:160]}"); failed.setdefault("?", []).append(message)
axioms = dict(re.findall(r"^info: Tv\.lean:\d+:\d+: '(\S+)' (does not depend on any axioms|depends on axioms: \[[^\]]*\])$", log, re.M))
bad = 0
for method, name in sorted(theorems.items()):
    if not method.startswith("rv.Plant"):
        if method in failed or method in prepared:
            print(f"FAIL {method}: {(failed.get(method) or ['its directional command stops at ' + prepared[method][0]])[0][:200]}"); bad += 1; continue
        ax = axioms.get(name + ".tv")
        if ax is None or not (ax == "does not depend on any axioms" or set(re.findall(r"[\w.]+", ax[len("depends on axioms: ["):-1])) <= {"propext", "Classical.choice", "Quot.sound"}):
            print(f"FAIL {method}: axioms {ax}"); bad += 1; continue
        print(f"ok {method}: closes ({ax})")
    else:
        verdict, detail = verdicts.get(method, ("ok", ""))
        if verdict == "ok":
            if method in failed or method in prepared:
                print(f"FAIL {method}: pinned to close: {(failed.get(method) or ['its directional command stops at ' + prepared[method][0]])[0][:200]}"); bad += 1
            else:
                print(f"ok {method}: closes ({detail})")
        else:
            pinned = [msg for msg in failed.get(method, []) if msg.startswith(detail)]
            if method not in failed:
                print(f"FAIL {method}: the planted model proves its theorem"); bad += 1
            elif not pinned:
                print(f"FAIL {method}: failure line '{failed[method][0][:120]}' is not the pinned '{detail}'"); bad += 1
            elif directions_bad(method, prepared, pinned[0]):
                print(f"FAIL {method}: its directional command stops at {directions_bad(method, prepared, pinned[0])[0]}, not at the theorem's statement: {pinned[0][:120]}"); bad += 1
            else:
                print(f"ok {method}: fails, {pinned[0][:120]}" + (f" ({len(prepared[method])} directional command(s) stop there too)" if method in prepared else ""))
for method in sorted(helpers):
    verdict, detail = verdicts.get(method, ("ok", "")) if method.startswith("rv.Plant") else ("ok", "a control helper")
    if verdict == "ok":
        if method in failed:
            print(f"FAIL {method}: its command must raise no error: {failed[method][0][:200]}"); bad += 1
        else:
            print(f"ok {method}: its command raises no error ({detail})")
    elif method not in failed:
        print(f"FAIL {method}: the planted helper's command raises no error"); bad += 1
    elif not any(msg.startswith(detail) for msg in failed[method]):
        print(f"FAIL {method}: command error '{failed[method][0][:120]}' is not the pinned '{detail}'"); bad += 1
    else:
        print(f"ok {method}: its command fails, {failed[method][0][:120]}")
if "?" in failed:
    bad += 1
sys.exit(1 if bad else 0)
