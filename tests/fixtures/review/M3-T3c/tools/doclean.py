#!/usr/bin/env python3
"""doclean.py <manifest golden> <Funs.lean written by achates lean> <the run's log>

M12-S4. A document fixture (docs/fixture-format.md section 15, M6-G4) has an IR golden and a manifest golden and no Lean golden, so
check 5(a) has no file to compare the module with. This judges what `achates lean --manifest <golden>` wrote from the manifest alone:
  - the log says the manifest names the document, and its summary line counts the ACCEPTED entries as modeled and the others as not emitted;
  - every ACCEPTED entry's `lean` name is a `def` of Funs.lean (docs/ownership.md section 8: "It is the name the emitter writes");
  - every `def` of Funs.lean is an ACCEPTED entry's name or a helper under it (`<name>.<helper>`): no entry that is not ACCEPTED has a model.
Prints one line per fault and exits 1; prints nothing and exits 0 otherwise.
"""
import json
import re
import sys


def main():
    manifest, funs, log = sys.argv[1:4]
    faults = []
    methods = json.load(open(manifest, encoding="utf-8"))["methods"]
    accepted = [m for m in methods if m.get("status") == "ACCEPTED"]
    names = []
    for m in accepted:
        if not isinstance(m.get("lean"), str) or not m["lean"]:
            faults.append(f"the ACCEPTED entry {m.get('id')} has no lean name")
        else:
            names.append(m["lean"])
    if len(set(names)) != len(names):
        faults.append("two ACCEPTED entries have one lean name")
    try:
        text = open(funs, encoding="utf-8").read()
    except OSError as e:
        print(f"no Funs.lean was written: {e}")
        return 1
    defs = re.findall(r"^(?:private |protected |partial |noncomputable )*def (\S+)", text, re.M)
    if len(set(defs)) != len(defs):
        faults.append("Funs.lean defines a name twice")
    for n in names:
        if n not in defs:
            faults.append(f"the ACCEPTED entry's name {n} is not a def of Funs.lean")
    for d in defs:
        if d not in names and not any(d.startswith(n + ".") for n in names):
            faults.append(f"Funs.lean defines {d}, which is no ACCEPTED entry's name and no helper under one")
    logtext = open(log, encoding="utf-8", errors="replace").read()
    if "names this document" not in logtext:
        faults.append("the log does not say that the manifest names this document")
    want = f": {len(accepted)} method(s) modeled, {len(methods) - len(accepted)} not emitted "
    if want not in logtext:
        faults.append(f"the log's summary is not '{want.strip()}'")
    for f in faults:
        print(f)
    return 1 if faults else 0


if __name__ == "__main__":
    sys.exit(main())
