#!/usr/bin/env python3
"""The M5-F3a review's table of the probes (not product code): what each planted variant of tools/Plant5.java changes against the control.

Usage: probes5.py <plant work dir> <set dir> [--write <file>]     exit 0 when the table is expected/plant.tsv; else 1, and the lines that differ

One line per change, tab-separated, `<kind> <variant> <where> <what>`:
  own       the checker alone on the control's own probes: a method whose verdict, codes or `writes` differ (`control -> variant`);
  stat      the checker alone on tools/Statics5.java's static-table document (when Plant5 ran with --statics): the same, or its error;
  pipe-own  the same through the pipeline (the variant's lifter and writer first), where it differs from `own`, or its error;
  lift      the lift probes through the variant's lifter and writer: a method whose IR differs (its first leaves that differ), or the error;
  lean      the Lean of the lift probes from the variant's pipeline: a function whose text differs (its first line that differs), or the error;
  pipe-lean the Lean of the own probes from the variant's pipeline, when it fails;
  reread    the control's lift document read by the variant and written again: a method whose IR differs, or the error;
  reread-rest  (M12-S4) where reread is an error and the variant's validator names methods: the same on the control's document of the
            lift probes less those methods;
  validate  the variant's validator on the control's lift document: a method with errors, and their rules.
The control's own and stat tables are pinned in full (kinds `own` and `stat`, variant `control`), so a trusted change that moves a probe's
product verdict shows.
"""
import json
import os
import re
import sys

sys.dont_write_bytecode = True


def read(path):
    return open(path, encoding="utf-8").read() if os.path.isfile(path) else None


def short(mid):
    return mid.replace("review.", "")


def verdicts(text):
    out = {}
    for e in json.loads(text)["methods"]:
        if e["status"] == "REJECTED":
            out[short(e["id"])] = "REJECT " + " ".join(sorted({r["code"] for r in e["reasons"]}))
        else:
            out[short(e["id"])] = "ACCEPT w=" + ",".join(e["writes"])
    return out


def methods(text):
    return {short(m["id"]): m for m in json.loads(text)["methods"]}


def leaves(a, b, path, out):
    """The paths where two JSON values differ, with the two values (lists of different lengths: the lengths)."""
    if type(a) is not type(b):
        out.append(f"{path}: {json.dumps(a)[:60]} -> {json.dumps(b)[:60]}")
    elif isinstance(a, dict):
        for k in sorted(set(a) | set(b)):
            if k in ("line",):
                continue
            leaves(a.get(k), b.get(k), f"{path}.{k}", out)
    elif isinstance(a, list):
        if len(a) != len(b):
            out.append(f"{path}: {len(a)} items -> {len(b)}")
        else:
            for i, (x, y) in enumerate(zip(a, b)):
                leaves(x, y, f"{path}[{i}]", out)
    elif a != b:
        out.append(f"{path}: {json.dumps(a)[:60]} -> {json.dumps(b)[:60]}")


def docdiff(kind, variant, control_text, text, error, rows):
    if error is not None:
        rows.append((kind, variant, "*", "error: " + error.strip()))
        return
    c, v = methods(control_text), methods(text)
    for mid in sorted(set(c) | set(v)):
        if mid not in c or mid not in v:
            rows.append((kind, variant, mid, "only in " + ("variant" if mid in v else "control")))
            continue
        out = []
        leaves(c[mid], v[mid], "", out)
        if out:
            rows.append((kind, variant, mid, "; ".join(out[:3]) + (f"; ... {len(out)} in all" if len(out) > 3 else "")))


DEF = re.compile(r"^(?:private |protected )?(?:partial |noncomputable )?(?:def|abbrev|theorem|instance|structure|inductive) +(\S+)")


TV_RECORD = re.compile(r'^-- tv-method: (".*")$')


def blocks(text):
    """The Lean text cut at each top-level declaration, keyed by its name (the head before it under the key ''), and, in
    Tv.lean, at each method's record (`-- tv-method: "<id>"`, then its kinds, its coverage and, when covered, its theorem;
    M12-T5a), keyed `tv <id literal>`: a record's change is the method's, not the preceding theorem's."""
    out, key = {}, ""
    for line in text.split("\n"):
        m = DEF.match(line)
        r = TV_RECORD.match(line)
        if r:
            key = "tv " + r.group(1)
        elif m and not (key.startswith("tv ") and m.group(1).endswith(".tv")):
            key = m.group(1)
        out.setdefault(key, []).append(line)
    return out


def leandiff(kind, variant, cdir, vdir, error, rows):
    if error is not None:
        rows.append((kind, variant, "*", "error: " + error.strip()))
        return
    names = sorted(set(os.listdir(cdir)) | set(os.listdir(vdir)))
    for n in names:
        a, b = read(os.path.join(cdir, n)) or "", read(os.path.join(vdir, n)) or ""
        if a == b:
            continue
        ba, bb = blocks(a), blocks(b)
        for k in sorted(set(ba) | set(bb), key=str):
            la, lb = ba.get(k, []), bb.get(k, [])
            if la != lb:
                first = next(((x, y) for x, y in zip(la, lb) if x != y), (f"{len(la)} lines", f"{len(lb)} lines"))
                rows.append((kind, variant, f"{n}:{k}", f"{first[0].strip()[:90]} -> {first[1].strip()[:90]}"))


def validations(text):
    out = {}
    for line in text.splitlines():
        parts = line.split(" ")
        if len(parts) >= 2:
            out.setdefault(short(parts[1]), set()).add(parts[0])
    return out


def table(work):
    rows = []
    cdir = os.path.join(work, "control")
    control_own = verdicts(read(os.path.join(cdir, "own.manifest.json")))
    for mid in sorted(control_own):
        rows.append(("own", "control", mid, control_own[mid]))
    control_stat = None
    if os.path.isfile(os.path.join(cdir, "stat.manifest.json")):
        control_stat = verdicts(read(os.path.join(cdir, "stat.manifest.json")))
        for mid in sorted(control_stat):
            rows.append(("stat", "control", mid, control_stat[mid]))
    control_lift = read(os.path.join(cdir, "lift.ir.json"))
    for name in ("lift.error", "pipe-own.error", "own.error", "stat.error", "reread.error", "validate.error"):
        if os.path.isfile(os.path.join(cdir, name)):
            rows.append(("error", "control", name, read(os.path.join(cdir, name)).strip()))
    if read(os.path.join(cdir, "validate.txt")):
        rows.append(("validate", "control", "*", "the control's document has errors"))
    for variant in sorted(d for d in os.listdir(work) if os.path.isdir(os.path.join(work, d)) and d != "control"):
        vdir = os.path.join(work, variant)
        # a variant Plant5 could not plant (its FAIL line: a stale patch) has neither output: no row, so its rows are expected and not seen
        if read(os.path.join(vdir, "own.error")) is None and read(os.path.join(vdir, "own.manifest.json")) is None:
            continue
        # own: the checker alone
        err = read(os.path.join(vdir, "own.error"))
        if err is not None:
            rows.append(("own", variant, "*", "error: " + err.strip()))
            own = None
        else:
            own = verdicts(read(os.path.join(vdir, "own.manifest.json")))
            for mid in sorted(set(control_own) | set(own)):
                if control_own.get(mid) != own.get(mid):
                    rows.append(("own", variant, mid, f"{control_own.get(mid)} -> {own.get(mid)}"))
        # stat: the checker alone on the static-table document
        if control_stat is not None:
            err = read(os.path.join(vdir, "stat.error"))
            if err is not None:
                rows.append(("stat", variant, "*", "error: " + err.strip()))
            else:
                st = verdicts(read(os.path.join(vdir, "stat.manifest.json")))
                for mid in sorted(set(control_stat) | set(st)):
                    if control_stat.get(mid) != st.get(mid):
                        rows.append(("stat", variant, mid, f"{control_stat.get(mid)} -> {st.get(mid)}"))
        # pipe-own: the pipeline's manifest where it differs from the checker alone
        err = read(os.path.join(vdir, "pipe-own.error"))
        if err is not None:
            rows.append(("pipe-own", variant, "*", "error: " + err.strip()))
        else:
            pipe = verdicts(read(os.path.join(vdir, "pipe-own.manifest.json")))
            base = own if own is not None else control_own
            for mid in sorted(set(base) | set(pipe)):
                if base.get(mid) != pipe.get(mid):
                    rows.append(("pipe-own", variant, mid, f"{base.get(mid)} -> {pipe.get(mid)}"))
            if not os.path.isdir(os.path.join(vdir, "pipe-own.lean")):
                rows.append(("pipe-lean", variant, "*", "no Lean"))
        docdiff("lift", variant, control_lift, read(os.path.join(vdir, "lift.ir.json")), read(os.path.join(vdir, "lift.error")), rows)
        if os.path.isdir(os.path.join(vdir, "lift.lean")):
            leandiff("lean", variant, os.path.join(cdir, "lift.lean"), os.path.join(vdir, "lift.lean"), None, rows)
        docdiff("reread", variant, control_lift, read(os.path.join(vdir, "reread.ir.json")), read(os.path.join(vdir, "reread.error")), rows)
        # M12-S4: a variant that refuses the whole document is read on the control's document less the methods its validator names
        rest = read(os.path.join(vdir, "reread-rest.control.ir.json"))
        if rest is not None:
            docdiff("reread-rest", variant, rest, read(os.path.join(vdir, "reread-rest.ir.json")), read(os.path.join(vdir, "reread-rest.error")), rows)
        err = read(os.path.join(vdir, "validate.error"))
        if err is not None:
            rows.append(("validate", variant, "*", "error: " + err.strip()))
        else:
            for mid, rules in sorted(validations(read(os.path.join(vdir, "validate.txt"))).items()):
                rows.append(("validate", variant, mid, " ".join(sorted(rules))))
    return rows


def main():
    work, setdir = os.path.abspath(sys.argv[1]), os.path.abspath(sys.argv[2])
    rows = table(work)
    text = "".join("\t".join(r) + "\n" for r in rows)
    if "--write" in sys.argv:
        open(sys.argv[sys.argv.index("--write") + 1], "w", encoding="utf-8").write(text)
    want = [l for l in read(os.path.join(setdir, "expected/plant.tsv")).split("\n") if l and not l.startswith("#")]
    got = text.rstrip("\n").split("\n")
    if want == got:
        print(f"ok   the probes' table: {len(got)} lines, as expected/plant.tsv")
        return 0
    ws, gs = set(want), set(got)
    for l in want:
        if l not in gs:
            print("FAIL expected, not seen: " + l)
    for l in got:
        if l not in ws:
            print("FAIL seen, not expected: " + l)
    if ws == gs:
        print("FAIL the table's lines are expected/plant.tsv's in another order")
    return 1


if __name__ == "__main__":
    sys.exit(main())
