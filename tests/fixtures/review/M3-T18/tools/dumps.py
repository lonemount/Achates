#!/usr/bin/env python3
"""The reviewer's judge of M3-T18, deep part: the control and mutant dumps that `RunCatalog --check-patches --keep` leaves under
<scratch>/jp, one mutant against its entry's bug (plan/M3-tasks.md M3-T18 step 3; decision "M3-mutkinds" items 4 and 5).

Usage: dumps.py <scratch>/jp <set dir>           exit 0 when every check passes; each failure is one line `FAIL ...`

A part is <compiler>/<path>/<Fixture> with, in a dump, <Fixture>.ir.json, <Fixture>.manifest.json and <Fixture>/ (Lean), or <Fixture>.error.
 - lift-drop-check-index: the changed parts are exactly the control parts whose IR has a check.index statement, and each is an .error that
   names V-IDX-1 (the lifter validates what it writes, L12: no document without the check reaches the checker). Nothing else differs.
 - lift-drop-check-index-store: the changed parts are exactly the control parts whose IR has a store into an array element (a `store`
   whose place is an `elem`: the check.index that the mutant drops is the element's; a field store of M4 has none); each is a V-IDX-1
   .error, or an IR whose only difference from the control's is removed check.index statements (the load's check covers the store:
   `a[i] += v`), the manifest equal but for ir_sha256 (the document's hash) and the Lean allowed to differ. Nothing else differs.
 - own-off-alias-store-params-borrowed, own-off-alias-store-fresh-allocations: both bugs are about a store into a slot of an array
   (mutation/catalog.toml), so an ALIAS_STORE of the control is an element's when the method's IR has an element store at its line (one
   without a line: when the method has an element store at all), and a field's otherwise (M4's field stores: docs/ownership.md section 6,
   the store rows). For every method of every control manifest: if the control reports an element's ALIAS_STORE, exactly one mutant
   drops every one of them and keeps every field's (at M3, with no field's: the code is gone) and the other leaves the method as it
   was; otherwise (no ALIAS_STORE, or a field's alone) both mutants leave status and reasons as they were, unless the
   control's reasons name a flipped method as an UNKNOWN_EXTERNAL callee. An .error part of a mutant holds a flipped method (the emitter
   refuses the aliasing store the checker now accepts). expected/flipped.tsv names methods that must flip under each mutant; a method
   that flips and is not named is printed.
 - Since M6-G4's reviewer step on the review sets (2026-10-20): a document fixture's unit (a part under `document/`,
   docs/fixture-format.md section 15) has the file's IR, which the lifter does not write, so no lift mutant reaches it: the lift judges
   ask no change of it and fail on one. And an element's ALIAS_STORE whose stored value may be rooted at S(F) (docs/ownership.md section
   6, `statics` (M5): "A static-derived reference stored into another owned tree is ALIAS_STORE; it is never a fresh move") is neither
   entry's: the two patches accept a value rooted at a parameter or at an allocation or moved slot, never at S(F) (the M5-T1b paragraph
   of README.md), so both mutants keep it. Such a store first came with C1-S4's OwnStaticRowStored (96e7b60f, after this judge's last
   deep record) and M6-G4's DocStaticValue.
"""
import difflib
import json
import os
import sys

fails = 0


def fail(msg):
    global fails
    fails += 1
    print("FAIL " + msg)


def parts(dump):
    """{part: {'ir','manifest','lean','error'} present} over a dump directory."""
    out = {}
    for dirpath, dirnames, filenames in os.walk(dump):
        rel = os.path.relpath(dirpath, dump)
        for f in filenames:
            for suffix, kind in ((".ir.json", "ir"), (".manifest.json", "manifest"), (".error", "error")):
                if f.endswith(suffix):
                    out.setdefault(os.path.join(rel, f[: -len(suffix)]), set()).add(kind)
        for d in dirnames:
            # a Lean directory sits beside <Fixture>.ir.json; a compiler or path directory does not
            if os.path.isfile(os.path.join(dirpath, d + ".ir.json")) or os.path.isfile(os.path.join(dirpath, d + ".manifest.json")):
                out.setdefault(os.path.join(rel, d), set()).add("lean")
    return out


def read(path):
    with open(path, encoding="utf-8") as f:
        return f.read()


def walk(node, want, found):
    if isinstance(node, dict):
        if node.get("k") == want:
            found.append(node)
        for v in node.values():
            walk(v, want, found)
    elif isinstance(node, list):
        for v in node:
            walk(v, want, found)


def has_stmt(ir_text, kind):
    found = []
    walk(json.loads(ir_text), kind, found)
    if kind == "store":   # the element's store: the check.index the mutant drops guards an `elem` place, never a field's
        found = [n for n in found if n.get("place", {}).get("k") == "elem"]
    return bool(found)


def store_lines(ir, mid):
    """the lines of the element stores and of the field stores of one method of an IR document (its body and outlines)"""
    elem, field = set(), set()
    for m in ir.get("methods", []):
        if m.get("id") != mid:
            continue
        found = []
        walk([m.get("body", []), m.get("outlines", [])], "store", found)
        for n in found:
            (elem if n.get("place", {}).get("k") == "elem" else field).add(n.get("line"))
    return elem, field


def static_locals(m):
    """The reference locals of a method's record that may hold a reference rooted at S(F) (docs/ownership.md section 6, `statics`: a
    `load static` of an array is Ref(S(F)); row loads, local copies and joins keep the root; a call's result is fresh): every local
    assigned, in its body or outlines, a value that is no call and names a `static` place or such a local. The reading of
    review/M5-F3a's dumps5.static_locals, over the outlines too."""
    types = {d["name"]: d["type"] for d in m.get("params", []) + m.get("locals", [])}
    found = []
    walk([m.get("body", []), m.get("outlines", [])], "assign", found)
    assigns = [(n["local"], n["value"]) for n in found if n["value"].get("k") != "call" and types.get(n["local"], "")[:1] in ("[", "L")]
    out, grew = set(), True
    while grew:
        grew = False
        for name, v in assigns:
            if name in out:
                continue
            places = []
            walk(v, "static", places)
            walk(v, "local", places)
            if any(n.get("k") == "static" or n.get("name") in out for n in places):
                out.add(name)
                grew = True
    return out


def static_store_lines(ir, mid):
    """the lines of the element stores of one method whose stored value is a local that may be rooted at S(F)"""
    lines = set()
    for m in ir.get("methods", []):
        if m.get("id") != mid or "body" not in m:
            continue
        stat = static_locals(m)
        found = []
        walk([m.get("body", []), m.get("outlines", [])], "store", found)
        for n in found:
            v = n.get("value", {})
            if n.get("place", {}).get("k") == "elem" and v.get("k") == "load" and v.get("place", {}).get("k") == "local" and v["place"].get("name") in stat:
                lines.add(n.get("line"))
    return lines


def lean_equal(a, b):
    if not (os.path.isdir(a) and os.path.isdir(b)):
        return os.path.isdir(a) == os.path.isdir(b)
    fa = sorted(os.path.relpath(os.path.join(dp, f), a) for dp, _, fs in os.walk(a) for f in fs)
    fb = sorted(os.path.relpath(os.path.join(dp, f), b) for dp, _, fs in os.walk(b) for f in fs)
    return fa == fb and all(read(os.path.join(a, f)) == read(os.path.join(b, f)) for f in fa)


def part_equal(cd, md, part, kinds_c, kinds_m):
    if kinds_c != kinds_m:
        return False
    for kind, suffix in (("ir", ".ir.json"), ("manifest", ".manifest.json"), ("error", ".error")):
        if kind in kinds_c and read(os.path.join(cd, part + suffix)) != read(os.path.join(md, part + suffix)):
            return False
    if "lean" in kinds_c and not lean_equal(os.path.join(cd, part), os.path.join(md, part)):
        return False
    return True


def lift(jp, mutant, stmt, allow_valid):
    cd, md = os.path.join(jp, "control-lift", "dump"), os.path.join(jp, mutant, "dump")
    if not os.path.isdir(md):
        fail(f"{mutant}: no dump under {md}")
        return
    pc, pm = parts(cd), parts(md)
    if set(pc) != set(pm):
        fail(f"{mutant}: the dumps do not cover the same parts: only control {sorted(set(pc) - set(pm))[:5]}, only mutant {sorted(set(pm) - set(pc))[:5]}")
    changed, expected, errors, valid, documents = set(), set(), 0, 0, 0
    for part in sorted(set(pc) & set(pm)):
        kc, km = pc[part], pm[part]
        document = part.startswith("document/")   # M6-G4: a document fixture's unit, whose IR is the file's (section 15)
        documents += document
        reaches = not document and "ir" in kc and has_stmt(read(os.path.join(cd, part + ".ir.json")), stmt)
        if reaches:
            expected.add(part)
        if part_equal(cd, md, part, kc, km):
            continue
        changed.add(part)
        if document:
            fail(f"{mutant}: {part} changed: a document fixture's unit, whose IR the lifter does not write (fixture-format.md section 15)")
            continue
        if not reaches:
            fail(f"{mutant}: {part} changed, but its control IR has no {'element store' if stmt == 'store' else stmt}")
            continue
        if "error" in km:
            text = read(os.path.join(md, part + ".error"))
            if "V-IDX-1" not in text:
                fail(f"{mutant}: {part}: the error is not V-IDX-1: {text[:160]}")
            if km != {"error"}:
                fail(f"{mutant}: {part}: an error beside other files {sorted(km)}")
            errors += 1
        elif allow_valid and "ir" in km:
            a, b = read(os.path.join(cd, part + ".ir.json")).splitlines(), read(os.path.join(md, part + ".ir.json")).splitlines()
            bad = [l for l in difflib.unified_diff(a, b, n=0, lineterm="") if l[:1] in "+-" and not l.startswith(("+++", "---"))]
            if not bad or any(l.startswith("+") or '"k":"check.index"' not in l.replace(" ", "") for l in bad):
                fail(f"{mutant}: {part}: the IR differs otherwise than by removed check.index statements: {bad[:3]}")
            mc, mm = json.load(open(os.path.join(cd, part + ".manifest.json"))), json.load(open(os.path.join(md, part + ".manifest.json")))
            if mc.get("ir_sha256") == mm.get("ir_sha256") or {k: v for k, v in mc.items() if k != "ir_sha256"} != {k: v for k, v in mm.items() if k != "ir_sha256"}:
                fail(f"{mutant}: {part}: the manifest changed otherwise than in ir_sha256, though the document stayed valid")
            valid += 1
        else:
            fail(f"{mutant}: {part}: neither an error nor an IR ({sorted(km)})")
    missing = expected - changed
    if missing:
        fail(f"{mutant}: {len(missing)} part(s) with {'an element store' if stmt == 'store' else 'a ' + stmt} in the control did not change: {sorted(missing)[:5]}")
    print(f"{mutant}: {len(pc)} parts, {len(changed)} changed = {len(expected)} with {'an element store' if stmt == 'store' else 'a ' + stmt}; {errors} V-IDX-1 errors, {valid} valid with fewer check.index; {documents} document part(s) left as they were")


def manifest_methods(path):
    m = json.load(open(path, encoding="utf-8"))
    return {x["id"]: x for x in m["methods"]}


def codes(method):
    return sorted({r.get("code") for r in method.get("reasons", [])})


def own(jp, pb, fa, pinned):
    cd = os.path.join(jp, "control-own", "dump")
    dumps = {pb: os.path.join(jp, pb, "dump"), fa: os.path.join(jp, fa, "dump")}
    for name, d in dumps.items():
        if not os.path.isdir(d):
            fail(f"{name}: no dump under {d}")
            return
    pc = parts(cd)
    flipped = {pb: set(), fa: set()}
    seen = set()
    fields = statics = 0
    for part in sorted(pc):
        if "manifest" not in pc[part]:
            continue
        control = manifest_methods(os.path.join(cd, part + ".manifest.json"))
        ir = json.load(open(os.path.join(cd, part + ".ir.json"), encoding="utf-8")) if "ir" in pc[part] else {}
        mut = {}
        for name, d in dumps.items():
            mp = os.path.join(d, part + ".manifest.json")
            mut[name] = manifest_methods(mp) if os.path.isfile(mp) else None
            if mut[name] is None:
                fail(f"{name}: {part}: no manifest in the mutant's dump")
        if any(v is None for v in mut.values()):
            continue
        for mid, cm in control.items():
            seen.add(mid)
            cc = codes(cm)
            reasons = cm.get("reasons", [])
            elem_lines, field_lines = store_lines(ir, mid)
            elem = [r for r in reasons if r.get("code") == "ALIAS_STORE" and (r.get("line") in elem_lines if r.get("line") is not None else bool(elem_lines))]
            # an element's ALIAS_STORE of a value that may be rooted at S(F) is the rule `statics`' (the docstring): kept by both mutants
            frozen_lines = static_store_lines(ir, mid) if elem else set()
            frozen = [r for r in elem if r.get("line") is not None and r.get("line") in frozen_lines]
            if frozen:
                statics += 1
            elem = [r for r in elem if r not in frozen]
            # Since M4-R2's review/M4/ShareStores#nested (`c.b.w = c.m[0] = new int[2]`, the M5-T1b reviewer step): a line can hold an
            # element store and a field store, and its reason is the field's when the element store is a first move. When every such
            # reason sits on a line with a field store too, both mutants leaving the method as it was is the field's verdict.
            ambiguous = bool(elem) and all(r.get("line") is not None and r.get("line") in field_lines for r in elem)
            if "ALIAS_STORE" in cc and not elem and not frozen:
                fields += 1
            drops = []
            unchanged = 0
            for name in (pb, fa):
                mm = mut[name].get(mid)
                if mm is None:
                    fail(f"{name}: {part}: {mid} missing from the mutant's manifest")
                    continue
                same = mm["status"] == cm["status"] and codes(mm) == cc and mm.get("reasons", []) == reasons
                unchanged += 1 if same else 0
                if elem:
                    alias_left = [r for r in mm.get("reasons", []) if r.get("code") == "ALIAS_STORE"]
                    if alias_left == [r for r in reasons if r.get("code") == "ALIAS_STORE" and r not in elem]:
                        drops.append(name)   # every element's ALIAS_STORE gone, a field's and a frozen value's kept (none, at M3: the code gone, as before)
                        flipped[name].add(mid)
                    elif not same:
                        fail(f"{name}: {part}: {mid} keeps an element's ALIAS_STORE but changed otherwise: {cm['status']} {cc} -> {mm['status']} {codes(mm)}")
                elif not same:
                    callees = {r.get("detail") for r in cm.get("reasons", []) if r.get("code") == "UNKNOWN_EXTERNAL"}
                    if not (callees and all(c in flipped[name] or c in pinned.get(name, set()) or c.split("(")[0] in {x.split("(")[0] for x in flipped[name]} for c in callees)):
                        fail(f"{name}: {part}: {mid} has no element's ALIAS_STORE that an entry drops in the control (none, a field's or one of a value rooted at S(F)) and changed: {cm['status']} {cc} -> {mm['status']} {codes(mm)}")
            if ambiguous and not drops and unchanged == 2:
                fields += 1   # the field store's ALIAS_STORE on a line with a first move into an element
            elif elem and len(drops) != 1:
                fail(f"{part}: {mid}: an element's ALIAS_STORE dropped by {drops or 'neither mutant'}; exactly one must")
        for name, d in dumps.items():
            ep = os.path.join(d, part + ".error")
            if os.path.isfile(ep):
                if not any(mid.split("(")[0] in read(ep) for mid in flipped[name] if mid in control):
                    fail(f"{name}: {part}: an error that names no flipped method of the part: {read(ep)[:160]}")
            elif any(mid in control for mid in flipped[name]) and "lean" in pc[part]:
                # the control had Lean for the part; the mutant too, and it must have accepted the flipped method
                pass
    for name in (pb, fa):
        short = {m.split("(")[0] for m in flipped[name]}
        for want in sorted(pinned.get(name, set())):
            if want not in short:
                fail(f"{name}: the pinned method {want} did not flip")
        extra = sorted(short - pinned.get(name, set()))
        print(f"{name}: {len(flipped[name])} methods flipped over the compilers, {len(short)} distinct; not pinned: {extra or 'none'}")
    both = flipped[pb] & flipped[fa]
    if both:
        fail(f"flipped under both mutants: {sorted(both)[:5]}")
    print(f"own: {len(seen)} methods in the control manifests ({fields} whose ALIAS_STORE is a field's alone, left as they were by both; "
          f"{statics} with an element's ALIAS_STORE of a value rooted at S(F), kept by both)")


def main():
    jp, setdir = os.path.abspath(sys.argv[1]), os.path.abspath(sys.argv[2])
    pinned = {}
    for line in open(os.path.join(setdir, "expected/flipped.tsv"), encoding="utf-8"):
        line = line.rstrip("\n")
        if line and not line.startswith("#"):
            name, method = line.split("\t")
            pinned.setdefault(name, set()).add(method)
    known = {"lift-drop-check-index", "lift-drop-check-index-store", "own-off-alias-store-params-borrowed", "own-off-alias-store-fresh-allocations"}
    # the entries that a later review pins (tools/patches.py, PIN_SETS) are judged by that set's own deep judge (review/M4-F4: tools/dumps4.py;
    # review/M5-F3a: tools/dumps5.py; review/M5-F3b: tools/probes6.py, its probes through each planted variant; review/M6-F6: its run.sh,
    # each plant against its entry's reading; review/M6-F6b: its run.sh, likewise, and its --deep's tools/dumps6b.py over the dumps)
    for later in ("M4-F4", "M5-F3a", "M5-F3b", "M6-F6", "M6-F6b"):
        for line in open(os.path.join(os.path.dirname(setdir), later, "expected/changed-lines.sha256"), encoding="utf-8"):
            if line.strip() and not line.startswith("#"):
                known.add(line.split("  ", 1)[1].strip())
    present = {d for d in os.listdir(jp) if not d.startswith("control-")}
    for d in sorted(present - known):
        fail(f"a java-patch mutant this judge has no check for: {d}")
    lift(jp, "lift-drop-check-index", "check.index", allow_valid=False)
    lift(jp, "lift-drop-check-index-store", "store", allow_valid=True)
    own(jp, "own-off-alias-store-params-borrowed", "own-off-alias-store-fresh-allocations", pinned)
    print(f"dumps: {fails} failure(s)")
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
