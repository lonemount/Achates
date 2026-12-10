#!/usr/bin/env python3
"""Review M6-T6, round 3 (F7): an m6 program's inherited entries keep the verdicts they have in the m5 program.

docs/generator.md section 14: "`m6` preserves the complete bounded `m5` program and adds source recipes". Section 12: the differential's
m5 seed set holds "every constant-table and JDK entry and the inherited object constructors and instance methods", and today's product
models each of them (M5-T1d and M5-T2c have landed). At m6's activation the seed set becomes m6, so an entry of the m5 program that the
m6 program refuses fails the differential ("a method the pipeline cannot model fails the differential", DiffUnits.KOTLIN_SEED_SET;
"every generated method must be modeled", section 8.1). No M6 activation lets L38.4 define a class beyond N(D): "another unit class
required by either verifier is unavailable here and linking fails ... These are coverage limits, never permission to define more
classes" (docs/ir-spec.md, L38.4).

Usage:
  inherit6.py ids <m5 gen-manifest.json> <m6 gen-manifest.json> <program>
      the m5 run's entries of the program (gen.<program># and gen.<program>Obj#), one per line; exit 1, with a FAIL line on stderr,
      when the m6 run's entries of the program that are not M6's (focus not `kotlin:*`) are not exactly those, in order.
  inherit6.py compare <ids file> <compiler>=<m5 achates-manifest.json>,<m6 achates-manifest.json>...
      `achates check` of `achates extract --closure` on those ids from the m5 program's classes and from the m6 program's classes,
      under the same compiler: each id's status and reasons must be equal. One line per compiler, `ok` or `FAIL`, and each difference.
"""
import json
import re
import sys


def gen_entries(path, prog):
    own = re.compile(r"gen\." + re.escape(prog) + r"(Obj)?#")
    return [m for m in json.load(open(path, encoding="utf-8"))["methods"] if own.match(m["id"])]


def ids(m5_path, m6_path, prog):
    m5 = [(m["id"], m["focus"]) for m in gen_entries(m5_path, prog)]
    m6 = [(m["id"], m["focus"]) for m in gen_entries(m6_path, prog) if not m["focus"].startswith("kotlin:")]
    if not m5 or m5 != m6:
        print(f"FAIL {prog}: the m6 run's inherited entries ({len(m6)}) are not the m5 run's ({len(m5)}), in order", file=sys.stderr)
        return 1
    for mid, _ in m5:
        print(mid)
    return 0


def verdicts(path):
    out = {}
    for e in json.load(open(path, encoding="utf-8"))["methods"]:
        reasons = [r["code"] + (":" + r["detail"] if r.get("detail") else "") for r in e.get("reasons", [])]
        out[e["id"]] = (e.get("status"), tuple(reasons))
    return out


def show(v):
    return "no entry" if v is None else v[0] + (" [" + ", ".join(v[1]) + "]" if v[1] else "")


def compare(ids_path, args):
    want = [line.strip() for line in open(ids_path, encoding="utf-8") if line.strip()]
    fails = 0
    for arg in args:
        compiler, paths = arg.split("=", 1)
        m5_path, m6_path = paths.split(",", 1)
        m5, m6 = verdicts(m5_path), verdicts(m6_path)
        diff = [(mid, m5.get(mid), m6.get(mid)) for mid in want if m5.get(mid) != m6.get(mid)]
        accepted = sum(1 for mid in want if (m5.get(mid) or ("",))[0] == "ACCEPTED")
        if diff:
            fails += 1
            print(f"FAIL {compiler}: {len(diff)} of {len(want)} inherited entries have another verdict in the m6 program than in the m5 "
                  f"program ({accepted} accepted there)")
            for mid, a, b in diff:
                print(f"       {mid}: m5 {show(a)}; m6 {show(b)}")
        else:
            print(f"ok   {compiler}: {len(want)} inherited entries, each with its m5 verdict and reasons ({accepted} accepted)")
    return 1 if fails else 0


if __name__ == "__main__":
    if sys.argv[1] == "ids":
        sys.exit(ids(sys.argv[2], sys.argv[3], sys.argv[4]))
    sys.exit(compare(sys.argv[2], sys.argv[3:]))
