#!/usr/bin/env python3
"""Judges the planted package's build log (lake build Tv): every rv.Ctl theorem closes with standard axioms only
(#print axioms: propext, Classical.choice, Quot.sound, or none); every rv.Plant theorem of expected/verdicts.tsv fails
with its failure line (the design's: the stuck statement's path and kind) or closes as pinned; every rv.Gap theorem the
emitter writes closes (none is written while F3 is open); no other error. Usage: judge.py <log> <planted Tv.lean> <set dir>."""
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
errors = re.findall(r"^error: Tv\.lean:(\d+):\d+: (.*)$", log, re.M)
failed = {}
# A planted package that does not build (a plant that is ill-typed in Funs.lean, a missing module) judges nothing.
for line in re.findall(r"^error: (?!Tv\.lean:|build failed$).*$", log, re.M):
    print(f"FAIL the package does not build: {line[:200]}"); failed.setdefault("?", []).append(line)
for lineno, message in errors:
    m = re.match(r"achates_tv: ([^:]+): (.*)", message)
    if m:
        failed.setdefault(m[1], []).append(message)
    else:
        print(f"FAIL an error that is no failure line: Tv.lean:{lineno}: {message[:160]}"); failed.setdefault("?", []).append(message)
axioms = dict(re.findall(r"^info: Tv\.lean:\d+:\d+: '(\S+)' (does not depend on any axioms|depends on axioms: \[[^\]]*\])$", log, re.M))
bad = 0
for method, name in sorted(theorems.items()):
    if method.startswith("rv.Ctl#") or method.startswith("rv.Gap#"):
        if method in failed:
            print(f"FAIL {method}: {failed[method][0][:200]}"); bad += 1; continue
        if method.startswith("rv.Ctl#"):
            ax = axioms.get(name + ".tv")
            if ax is None or not (ax == "does not depend on any axioms" or set(re.findall(r"[\w.]+", ax[len("depends on axioms: ["):-1])) <= {"propext", "Classical.choice", "Quot.sound"}):
                print(f"FAIL {method}: axioms {ax}"); bad += 1; continue
        print(f"ok {method}: closes" + (f" ({axioms.get(name + '.tv')})" if method.startswith("rv.Ctl#") else ""))
    elif method.startswith("rv.Plant#"):
        verdict, detail = verdicts.get(method, ("ok", ""))
        if verdict == "ok":
            if method in failed:
                print(f"FAIL {method}: pinned to close: {failed[method][0][:200]}"); bad += 1
            else:
                print(f"ok {method}: closes ({detail})")
        else:
            if method not in failed:
                print(f"FAIL {method}: the planted model proves its theorem"); bad += 1
            elif not any(msg.startswith(detail) for msg in failed[method]):
                print(f"FAIL {method}: failure line '{failed[method][0][:120]}' is not the design's '{detail}'"); bad += 1
            else:
                print(f"ok {method}: fails, {failed[method][0][:120]}")
if "?" in failed:
    bad += 1
sys.exit(1 if bad else 0)
