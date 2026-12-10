#!/usr/bin/env python3
"""M6-F6b --deep: the runner's lines and the dumps of `mutate --check-patches --with-waiting --keep --only <the four>`.

Usage: dumps6b.py <the runner's standard output, with a last line `exit <n>`> <scratch>

  - lift-kd2-marker-ctor-body-unchecked, lift-kd3-marker-slot-read-allowed and lift-ks1-final-check-dropped print `applies, compiles,
    changed 0 (no fixture part is changed)`, and their dumps equal the control's file for file (no fixture holds a companion whose
    constructors' code breaks L38.3, a marker method that names its slot, or a tree that (d) alone leaves open; review/M3-T18's
    expected/check-patches.tsv pins them `not applicable` until one does, and then this judge is read again);
  - lift-ks3-cast-without-must-analysis prints `applies, compiles, changed <n>`, n > 0, and the n parts that differ are each:
    (a) an `.error` of the lifter's own validation, V-NARROW-1 naming a method that the control's document refuses with an
        UNSUPPORTED_INSN:checkcast reason (the narrowing written without its proof); or
    (b) a written document in which every method is the control's, but refused methods that lose UNSUPPORTED_INSN:checkcast reasons
        and nothing else (a method refused for another reason too: the unproved cast's row gone), the manifest likewise
        (ir_sha256 aside), and no other file of the part changed;
  - the exit is 1 (with --with-waiting, an entry that changes nothing fails the check).
Layout (M5-mutdeep-f2's): <scratch>/shared/plants/lift/dump is the control's, <scratch>/m/<id>/dump each mutant's.
"""
import json
import os
import re
import sys

NONE = ("lift-kd2-marker-ctor-body-unchecked", "lift-kd3-marker-slot-read-allowed", "lift-ks1-final-check-dropped")
KS3 = "lift-ks3-cast-without-must-analysis"
fails = 0


def fail(msg):
    global fails
    fails += 1
    print("FAIL " + msg)


def files(root):
    out = {}
    for d, _, names in os.walk(root):
        for n in names:
            p = os.path.join(d, n)
            out[os.path.relpath(p, root)] = p
    return out


def part(rel):
    """The part a dump file belongs to: <compiler>/<path>/<Name> for <Name>.ir.json, .manifest.json, .error and <Name>/**."""
    for suffix in (".ir.json", ".manifest.json", ".error"):
        if rel.endswith(suffix):
            return rel[: -len(suffix)]
    head, _, _ = rel.rpartition("/")
    return head


def reasons(m):
    return sorted(json.dumps(r, sort_keys=True) for r in m.get("refused", []))


def judge_written(label, name, cdir, mdir):
    before = fails
    ci = json.load(open(os.path.join(cdir, name + ".ir.json"), encoding="utf-8"))
    mi = json.load(open(os.path.join(mdir, name + ".ir.json"), encoding="utf-8"))
    cm = {m["id"]: m for m in ci["methods"]}
    mm = {m["id"]: m for m in mi["methods"]}
    if set(cm) != set(mm) or {k: v for k, v in ci.items() if k != "methods"} != {k: v for k, v in mi.items() if k != "methods"}:
        fail(f"{label}: the mutant's document has other methods or other members than the control's")
        return
    lost = 0
    for i, c in cm.items():
        m = mm[i]
        if c == m:
            continue
        cr, mr = reasons(c), reasons(m)
        gone = [r for r in cr if r not in mr]
        if not ("refused" in c and "refused" in m and set(mr) <= set(cr) and gone
                and all(json.loads(r)["code"] == "UNSUPPORTED_INSN" and json.loads(r).get("detail") == "checkcast" for r in gone)):
            fail(f"{label}: {i} changes beyond a lost UNSUPPORTED_INSN:checkcast reason")
        lost += 1
    cman = json.load(open(os.path.join(cdir, name + ".manifest.json"), encoding="utf-8"))
    mman = json.load(open(os.path.join(mdir, name + ".manifest.json"), encoding="utf-8"))
    for e in (cman, mman):
        e.pop("ir_sha256", None)
    ce = {e["id"]: e for e in cman["methods"]}
    for e in mman["methods"]:
        c = ce.get(e["id"])
        if c == e:
            continue
        gone = [r for r in (c or {}).get("reasons", []) if r not in e.get("reasons", [])]
        if c is None or e["status"] != "REJECTED" or c["status"] != "REJECTED" or not gone \
                or any(r not in c["reasons"] for r in e.get("reasons", [])) \
                or any(r["code"] != "UNSUPPORTED_INSN" or r.get("detail") != "checkcast" for r in gone):
            fail(f"{label}: the manifest entry of {e['id']} changes beyond a lost UNSUPPORTED_INSN:checkcast reason")
    if not lost:
        fail(f"{label}: the documents differ in no method")
    if fails == before:
        print(f"ok   {label}: written; {lost} refused method(s) lost an unproved cast's reason, nothing else")


def main():
    out_path, scratch = sys.argv[1], sys.argv[2]
    lines = open(out_path, encoding="utf-8").read().splitlines()
    printed = {}
    for l in lines:
        m = re.match(r"(lift-\S+)\s+(applies, compiles, changed (\d+).*?)(\s+\(\d+ s\))?$", l)
        if m:
            printed[m.group(1)] = (m.group(2), int(m.group(3)))
    exit_line = [l for l in lines if l.startswith("exit ")]
    for i in NONE:
        if printed.get(i, ("", -1))[0] != "applies, compiles, changed 0 (no fixture part is changed)":
            fail(f"{i}: prints {printed.get(i, ('nothing',))[0]!r}, not `changed 0`: a fixture reaches it now; read the entry's catcher and this judge again")
    if KS3 not in printed or printed[KS3][1] <= 0:
        fail(f"{KS3}: prints {printed.get(KS3, ('nothing',))[0]!r}, not `changed <n>` with n > 0")
    if exit_line != ["exit 1"]:
        fail(f"the runner's exit: {exit_line}, not `exit 1` (three entries change nothing, which --with-waiting fails)")
    control = os.path.join(scratch, "shared", "plants", "lift", "dump")
    cf = files(control)
    if not cf:
        fail(f"no control dump at {control}")
        return 1
    for i in NONE + (KS3,):
        mdump = os.path.join(scratch, "m", i, "dump")
        mf = files(mdump)
        if not mf:
            fail(f"{i}: no dump at {mdump}")
            continue
        changed = sorted({part(r) for r in set(cf) | set(mf)
                          if r not in cf or r not in mf or open(cf[r], "rb").read() != open(mf[r], "rb").read()})
        if i in NONE:
            if changed:
                fail(f"{i}: {len(changed)} part(s) differ from the control's: {changed[:5]}")
            else:
                print(f"ok   {i}: {len(mf)} dump files, the control's byte for byte")
            continue
        if len(changed) != printed.get(KS3, ("", -1))[1]:
            fail(f"{KS3}: {len(changed)} parts differ, the runner printed {printed.get(KS3)}")
        for p in changed:
            name = os.path.basename(p)
            cdir, mdir = os.path.join(control, os.path.dirname(p)), os.path.join(mdump, os.path.dirname(p))
            err = os.path.join(mdir, name + ".error")
            if os.path.isfile(err):
                text = open(err, encoding="utf-8", errors="replace").read()
                m = re.search(r"the lifted document is invalid \(a bug of the lifter\): V-NARROW-1 (\S+)", text)
                cir = os.path.join(cdir, name + ".ir.json")
                if not m or not os.path.isfile(cir):
                    fail(f"{p}: the mutant's error is not V-NARROW-1 of the lifter's own validation over a written control: {text[:200]!r}")
                    continue
                ids = {x["id"]: x for x in json.load(open(cir, encoding="utf-8"))["methods"]}
                c = ids.get(m.group(1))
                if not c or not any(r["code"] == "UNSUPPORTED_INSN" and r.get("detail") == "checkcast" for r in c.get("refused", [])):
                    fail(f"{p}: V-NARROW-1 names {m.group(1)}, which the control does not refuse for a cast")
                    continue
                print(f"ok   {p}: V-NARROW-1 at {m.group(1)}, which the control refuses with UNSUPPORTED_INSN:checkcast")
            elif os.path.isfile(os.path.join(mdir, name + ".ir.json")) and os.path.isfile(os.path.join(cdir, name + ".ir.json")):
                judge_written(p, name, cdir, mdir)
            else:
                fail(f"{p}: changed in another form (no error, or no document on one side)")
    print(f"dumps6b: {fails} failure(s)")
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
