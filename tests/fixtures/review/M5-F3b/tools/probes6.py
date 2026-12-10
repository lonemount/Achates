#!/usr/bin/env python3
"""The M5-F3b review's table of the probes (not product code): what each planted variant of tools/Plant6.java changes against the control.

Usage: probes6.py <plant work dir> <set dir> [--write <file>]     exit 0 when the table is expected/plant.tsv; else 1, and the lines that differ

One line per fact, tab-separated, `<kind> <variant> <group> <where> <what>`. The control's verdicts, constants and errors are pinned whole
(variant `control`); a variant's lines are its differences from the control (`control -> variant`):
  verdict   a method: `LIFT <codes>` (refused by the lifter, with the detail of UNSUPPORTED_INSN), `ACCEPT` or `REJECT <codes>` (the checker)
  const     an extracted constant record: its type, its arrays and elements (a digest past 40 elements)
  ir        a lifted method whose body differs while its verdict does not: the first paths that differ
  manifest  an accepted or rejected method whose assumes, externals, reads or writes differ
  lean      a Lean declaration whose text differs (or that only one side has), for the variants of the emitter and the checker
  twice     a Lean declaration name that a variant's file declares twice
  hole      a Lean declaration of a variant that holds `_` as a term (`let x := _`): the generated code cannot elaborate
  error     the group's first failing step: `lift:`, `check:` or `emit:`, the exception and, when the root cause is another, the root's
            class, its innermost achates. frame and its message (the line R1 prints for an internal error)
  stat      the checker alone on tools/Statics6.java's document: a method's verdict, or its error
"""
import hashlib
import json
import os
import re
import sys

sys.dont_write_bytecode = True


def read(path):
    return open(path, encoding="utf-8").read() if os.path.isfile(path) else None


def short(mid):
    return mid.replace("review.", "")


def codes(reasons, with_detail):
    out = set()
    for r in reasons:
        c = r["code"]
        if with_detail and r.get("detail") and c == "UNSUPPORTED_INSN":
            c += ":" + r["detail"]
        out.add(c)
    return " ".join(sorted(out))


def load_group(d, g):
    err = read(os.path.join(d, g + ".error"))
    ir = read(os.path.join(d, g + ".ir.json"))
    man = read(os.path.join(d, g + ".manifest.json"))
    lean, twice = {}, []
    ld = os.path.join(d, g + ".lean")
    if os.path.isdir(ld):
        for f in sorted(os.listdir(ld)):
            text = read(os.path.join(ld, f))
            names = [f + ":" + m.group(2) for m in (DECL.match(l) for l in text.split("\n")) if m]
            twice += sorted({n for n in names if names.count(n) > 1})
            lean.update(decls(f, text))
    return {"error": err.strip() if err else None, "ir": json.loads(ir) if ir else None, "man": json.loads(man) if man else None, "lean": lean,
            "twice": twice}


DECL = re.compile(r"^(?:@\[[^\]]*\]\s*)?(?:private |noncomputable |partial )*(def|theorem|abbrev|instance|structure|inductive)\s+(\S+)")


def decls(fname, text):
    """Top-level declarations of one Lean file by name: their lines up to the next top-level line, comments left out (the generated
    `-- <method id>` line before each function belongs to the next one)."""
    out, name, buf = {}, None, []
    for line in text.split("\n"):
        if line.startswith("--"):
            continue
        m = DECL.match(line)
        if m or (line and not line[0].isspace() and not line.startswith("--") and name is not None):
            if name is not None:
                out[name] = "\n".join(buf).rstrip()
            name, buf = (fname + ":" + m.group(2), [line]) if m else (None, [])
        elif name is not None:
            buf.append(line)
    if name is not None:
        out[name] = "\n".join(buf).rstrip()
    return out


def verdicts(grp):
    out = {}
    if grp["ir"] is None:
        return out
    man = {m["id"]: m for m in grp["man"]["methods"]} if grp["man"] else {}
    for m in grp["ir"]["methods"]:
        if "refused" in m:
            out[short(m["id"])] = "LIFT " + codes(m["refused"], True)
        elif m["id"] in man:
            x = man[m["id"]]
            out[short(m["id"])] = "ACCEPT" if x["status"] == "ACCEPTED" else "REJECT " + codes(x.get("reasons", []), False)
        else:
            out[short(m["id"])] = "LIFTED"
    return out


def const_summary(c):
    if "arrays" in c:
        elems = [e for a in c["arrays"] for e in a["elements"]]
        text = json.dumps(c["arrays"], sort_keys=True)
        body = ";".join(f"{a['id']}:{a['type']}[{','.join(str(e) for e in a['elements'])}]" for a in c["arrays"]) if len(elems) <= 40 else \
            f"{len(c['arrays'])} arrays, {len(elems)} elements, sha {hashlib.sha256(text.encode()).hexdigest()[:12]}"
        return f"{c['type']} root={c['root']} {body}"
    return f"{c['type']} value={c.get('value')}"


def consts(grp):
    if grp["ir"] is None:
        return {}
    return {short(f"{c['class']}.{c['name']}:{c['type']}"): const_summary(c) for c in grp["ir"].get("constants", [])}


def leaves(a, b, path, out):
    if type(a) is not type(b):
        out.append(f"{path}: {json.dumps(a)[:50]} -> {json.dumps(b)[:50]}")
    elif isinstance(a, dict):
        for k in sorted(set(a) | set(b)):
            if k == "line":
                continue
            leaves(a.get(k), b.get(k), f"{path}.{k}", out)
    elif isinstance(a, list):
        if len(a) != len(b):
            out.append(f"{path}: {len(a)} items -> {len(b)}")
        else:
            for i, (x, y) in enumerate(zip(a, b)):
                leaves(x, y, f"{path}[{i}]", out)
    elif a != b:
        out.append(f"{path}: {json.dumps(a)[:50]} -> {json.dumps(b)[:50]}")


MANIFEST_FIELDS = ("assumes", "externals", "reads", "writes")
# `let x := _`: a placeholder the elaborator cannot fill, never a value the emitter means (a binder `let _ ← e` is not one)
HOLE = re.compile(r":=\s*_(?=\s*(?:--|$))", re.M)


def table(work, groups):
    rows = []
    variants = sorted(v for v in os.listdir(work) if os.path.isdir(os.path.join(work, v)) and v != "control")
    ctl = {g: load_group(os.path.join(work, "control"), g) for g in groups}
    for g in groups:
        c = ctl[g]
        if c["error"]:
            rows.append(("error", "control", g, "*", c["error"]))
        for m, v in sorted(verdicts(c).items()):
            rows.append(("verdict", "control", g, m, v))
        for k, s in sorted(consts(c).items()):
            rows.append(("const", "control", g, k, s))
    stat_c = read(os.path.join(work, "control", "stat.manifest.json"))
    stat_cv = stat_verdicts(stat_c) if stat_c else {}
    if stat_c is None:
        rows.append(("stat", "control", "stat", "*", "error: " + (read(os.path.join(work, "control", "stat.error")) or "none").strip()))
    for m, v in sorted(stat_cv.items()):
        rows.append(("stat", "control", "stat", m, v))
    for var in variants:
        d = os.path.join(work, var)
        for g in groups:
            if not any(os.path.exists(os.path.join(d, g + s)) for s in (".error", ".ir.json")):
                continue                                  # the variant does not run this group (tools/runs.txt)
            c, v = ctl[g], load_group(d, g)
            if v["error"] != c["error"]:
                rows.append(("error", var, g, "*", f"{c['error'] or 'none'} -> {v['error'] or 'none'}"))
            if v["error"] and v["ir"] is None:
                continue                                  # the group stopped before any document: its error is the line
            cv, vv = verdicts(c), verdicts(v)
            for m in sorted(set(cv) | set(vv)):
                if cv.get(m) != vv.get(m):
                    rows.append(("verdict", var, g, m, f"{cv.get(m, 'absent')} -> {vv.get(m, 'absent')}"))
                elif c["ir"] and v["ir"]:
                    cm = next((x for x in c["ir"]["methods"] if short(x["id"]) == m), None)
                    vm = next((x for x in v["ir"]["methods"] if short(x["id"]) == m), None)
                    out = []
                    leaves(cm, vm, "", out)
                    if out:
                        rows.append(("ir", var, g, m, "; ".join(out[:3]) + (f"; ... {len(out)} in all" if len(out) > 3 else "")))
            if c["man"] and v["man"]:
                cmm = {short(x["id"]): x for x in c["man"]["methods"]}
                vmm = {short(x["id"]): x for x in v["man"]["methods"]}
                for m in sorted(set(cmm) & set(vmm)):
                    if cv.get(m) != vv.get(m):
                        continue                          # the verdict line says it
                    for f in MANIFEST_FIELDS:
                        a, b = cmm[m].get(f), vmm[m].get(f)
                        if a != b:
                            rows.append(("manifest", var, g, m, f"{f}: {json.dumps(a)} -> {json.dumps(b)}"))
            cc, vc = consts(c), consts(v)
            for k in sorted(set(cc) | set(vc)):
                if cc.get(k) != vc.get(k):
                    rows.append(("const", var, g, k, f"{cc.get(k, 'absent')} -> {vc.get(k, 'absent')}"))
            for n in v["twice"]:
                if n not in c["twice"]:
                    rows.append(("twice", var, g, n, "declared twice: the generated code cannot elaborate"))
            for n, text in sorted(v["lean"].items()):
                if HOLE.search(text):
                    rows.append(("hole", var, g, n, "a Lean term that is a hole: " + HOLE.search(text).group(0).strip()))
            if c["lean"] and v["lean"] and not var.startswith("lift-"):   # a lifter's change shows in its verdicts and IR
                for n in sorted(set(c["lean"]) | set(v["lean"])):
                    if c["lean"].get(n) != v["lean"].get(n):
                        what = "only in the control" if n not in v["lean"] else "only in the variant" if n not in c["lean"] else "differs"
                        rows.append(("lean", var, g, n, what))
        if os.path.exists(os.path.join(d, "stat.manifest.json")) or os.path.exists(os.path.join(d, "stat.error")):
            sv = read(os.path.join(d, "stat.manifest.json"))
            if sv is None:
                rows.append(("stat", var, "stat", "*", "error: " + read(os.path.join(d, "stat.error")).strip()))
            else:
                svv = stat_verdicts(sv)
                for m in sorted(set(stat_cv) | set(svv)):
                    if stat_cv.get(m) != svv.get(m):
                        rows.append(("stat", var, "stat", m, f"{stat_cv.get(m)} -> {svv.get(m)}"))
    return rows


def stat_verdicts(text):
    out = {}
    for x in json.loads(text)["methods"]:
        out[x["id"]] = "ACCEPT" if x["status"] == "ACCEPTED" else "REJECT " + codes(x.get("reasons", []), False)
    return out


def groups_of(setdir):
    out = []
    for line in open(os.path.join(setdir, "tools/runs.txt"), encoding="utf-8"):
        if line.strip() and not line.startswith("#"):
            out.append(line.split("\t")[0])
    return out


def main():
    work, setdir = sys.argv[1], sys.argv[2]
    rows = ["\t".join(r) for r in table(work, groups_of(setdir))]
    if len(sys.argv) > 4 and sys.argv[3] == "--write":
        with open(sys.argv[4], "w", encoding="utf-8") as f:
            f.write("\n".join(rows) + "\n")
        return 0
    want = [l.rstrip("\n") for l in open(os.path.join(setdir, "expected/plant.tsv"), encoding="utf-8") if l.strip() and not l.startswith("#")]
    got = set(rows)
    bad = 0
    for line in want:
        if line not in got:
            print("FAIL expected, not seen: " + line)
            bad += 1
    wanted = set(want)
    for line in rows:
        if line not in wanted:
            print("FAIL seen, not expected: " + line)
            bad += 1
    print(f"probes6: {len(rows)} lines, {bad} difference(s) from expected/plant.tsv")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
