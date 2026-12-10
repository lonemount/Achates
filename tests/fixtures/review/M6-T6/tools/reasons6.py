#!/usr/bin/env python3
"""Review M6-T6, rounds 2 (F6), 3 (F8) and 4 (M6-T1c landed), and M6-T4c's step (M6-T2c and M6-T4c landed), and M6-T2f's reviewer
step (M6-T2c and M6-T2f landed): the product's verdicts on the m6 methods, each reason read against the activation that removes it.

Usage: reasons6.py <section 14 text file> <program> <gen-manifest.json> <compiler>=<achates-manifest.json>...

The manifests are `achates check` of `achates extract --closure` on the program's m6 methods (the run's manifest ids whose focus is
`kotlin:*`, of each compiler as tools/langs6.py reads the entry's `lang`), on the pipeline of the branch's base: M6-T3b's and, since
main's `ddae3a8cc` was merged at round 4's request (`4af1b7c56`), M6-T1c's activations are in it. Since M6-T4c's step on this set
(docs/reviews/M6-T4c.md, "review/M6-T6 after the text repair"), the set runs on M6-T4c's branch, whose base has M6-T2c (`dae958042`)
and whose lifter is M6-T4c's, and it merges with that lifter; so both are read as landed, and no other M6 activation is in
(M6-T4c's step). Since M6-T2f's reviewer step (docs/reviews/M6-T2f.md), on M6-T2f's branch, whose lifter links KU1's K rows,
M6-T2f is read as landed too, and since that branch merged main's `bb2d3a90b` (Merge M6-T4c) it has M6-T4c's lifter. A
refused method is refused for its reasons; an activation removes a reason only where the texts say so. A reason of an activation
that has landed (LANDED) is final: that activation would already have removed it (round 3's lesson, F8). Each reason is read as one
of these (the reviewer's reading of the texts, not the product):

- `UNSUPPORTED_INSN:instanceof`; `UNKNOWN_EXTERNAL` of a variant's or a node's method or constructor; `UNSUPPORTED_TYPE` of a node or
  a variant: M6-T4c (ir-spec 2.6.1, 6.1 L30, L33's delegation case, L36; ownership 3.1). On M6-T4c's branch such a reason is final
  (LANDED): a node at the boundary, for one, stays `UNSUPPORTED_TYPE` until M6-T4e, which section 14 does not name.
- `UNKNOWN_EXTERNAL` of KU1's J rows (`Integer`'s and `Long`'s unsigned helpers, `Integer.toUnsignedLong`): M6-T2c, merged in the base
  (`dae958042`), so such a reason is final (LANDED). M6-T2c is merged in the base (`dae958042`), so since M6-T2f's reviewer step such
  a reason is final (LANDED).
- `UNKNOWN_EXTERNAL` of KU1's K rows (`constructor-impl` of the four unsigned types, `Intrinsics.compare(II)I`,
  `UnsignedKt.uintCompare`/`ulongCompare`): M6-T2f. On M6-T2f's branch (`c58ee3fd3` links them, docs/ir-spec.md 7.2 KU2 and KU5)
  and on main after its merge, such a reason is final too (LANDED; M6-T2f's reviewer step before round 1, docs/reviews/M6-T2f.md).
- nothing as M6-T3b's (round 3, F8). M6-T3b "implements and activates" KD1 to KD4 (docs/ir-spec.md, "M6 data classes, companions and
  default arguments (M6-T3a)"), and it is merged in the branch's base (`de463bcd1`, under `fa06aeb5c`): a reason it removes is not in
  today's manifests, and one that remains is final. Round 2's reading mapped the companion's type and getter to KD2, which the text
  refuses: "A read of f in lifted code, including a companion getter call through it or an `@JvmStatic` wrapper, remains
  `UNSUPPORTED_TYPE:LC;` under L38.2: the grammar's object is no extracted object constant" (L38.3, "The companion production (M6,
  KD2)"). Those two reasons are named as F8's below.
- `NULL_ELEMENTS` under kotlinc: M6-T1c, whose flags make a `T?` slot `nullable` (KN1 reads metadata of a kotlinc document). M6-T1c
  is merged in the base (`9463f3b80`, under `ddae3a8cc`), so since round 4 such a reason is final (LANDED). Under javac and ECJ:
  none, since no flag is ever read for them (KN1), and ownership 5's table gives `NULL_ELEMENTS` for null at an unflagged boundary.
- anything else (`ALIAS_RETURN`, `ALIAS_STORE`, `AMBIGUOUS_PATH`, ...): none. ownership 5.0, "Order and reasons": "A `nullable` flag
  removes only the nullness report at its listed boundary. It removes no `AMBIGUOUS_PATH`, ..., `ALIAS_RETURN`, ...".

A line `ok` or `FAIL` per compiler, and the reasons that no named activation removes. The check is one way: the checker does not look
into a method that the lifter refuses, so a method refused for an activation's reason today can have a checker reason later.
"""
import json
import pathlib
import re
import sys

sys.path.insert(0, str(pathlib.Path(__file__).parent))
from langs6 import LANGS  # noqa: E402

section14 = open(sys.argv[1], encoding="utf-8").read()
prog = sys.argv[2]
gen = [m for m in json.load(open(sys.argv[3], encoding="utf-8"))["methods"]
       if m["id"].startswith("gen." + prog) and m["focus"].startswith("kotlin:")]
P = re.escape(prog)
TREE = rf"gen\.{P}(Shape|Point|Pair|Empty)"
RULES = [
    (r"UNSUPPORTED_INSN:instanceof", "M6-T4c"),
    (rf"UNKNOWN_EXTERNAL:{TREE}#.+", "M6-T4c"),
    (rf"UNSUPPORTED_TYPE:Lgen/{P}(Shape|Point|Pair|Empty);", "M6-T4c"),
    (r"UNKNOWN_EXTERNAL:java\.lang\.Integer#(divideUnsigned\(II\)I|remainderUnsigned\(II\)I|compareUnsigned\(II\)I|toUnsignedLong\(I\)J)",
     "M6-T2c"),
    (r"UNKNOWN_EXTERNAL:java\.lang\.Long#(divideUnsigned\(JJ\)J|remainderUnsigned\(JJ\)J|compareUnsigned\(JJ\)I)", "M6-T2c"),
    (r"UNKNOWN_EXTERNAL:kotlin\.(UInt#constructor-impl\(I\)I|ULong#constructor-impl\(J\)J|UByte#constructor-impl\(B\)B"
     r"|UShort#constructor-impl\(S\)S|jvm\.internal\.Intrinsics#compare\(II\)I|UnsignedKt#uintCompare\(II\)I"
     r"|UnsignedKt#ulongCompare\(JJ\)I)", "M6-T2f"),
]
# Activations merged in the branch's base, and M6-T4c, whose lifter is the branch's: a reason that one of them removes is not in
# today's manifests, so one that remains is final. Since M6-T2f's reviewer step, M6-T2f too, whose branch links the K rows; that branch
# has M6-T4c's lifter since it merged main's `bb2d3a90b` (Merge M6-T4c).
LANDED = {"M6-T1c": "9463f3b80", "M6-T2c": "dae958042", "M6-T4c": "its branch (this set's step there)", "M6-T2f": "c58ee3fd3"}
# F8 (round 3): a companion's val read through its getter, refused at every activation (L38.3, KD2; M6-T3b has landed).
F8 = [rf"UNSUPPORTED_TYPE:Lgen/{P}Constants\$Companion;", rf"UNKNOWN_EXTERNAL:gen\.{P}Constants\$Companion#.+"]


def activation(compiler, reason):
    if reason == "NULL_ELEMENTS":
        return "M6-T1c" if compiler == "kotlinc" else None
    for pattern, task in RULES:
        if re.fullmatch(pattern, reason):
            return task
    return None


for arg in sys.argv[4:]:
    compiler, path = arg.split("=", 1)
    entries = {e["id"]: e for e in json.load(open(path, encoding="utf-8"))["methods"]}
    ids = [m["id"] for m in gen if m.get("lang", LANGS[compiler]) == LANGS[compiler]]
    bad = []
    for mid in ids:
        e = entries.get(mid)
        if e is None:
            bad.append(f"{mid}: no entry in the manifest")
            continue
        for r in e.get("reasons", []):
            reason = r["code"] + (":" + r["detail"] if r.get("detail") else "")
            task = activation(compiler, reason)
            if task is None and any(re.fullmatch(f, reason) for f in F8):
                bad.append(f"{mid}: {reason} (F8: a companion getter read through f stays UNSUPPORTED_TYPE:LC; at every activation, "
                           "ir-spec L38.3 KD2; M6-T3b has landed)")
            elif task is None:
                bad.append(f"{mid}: {reason} (no M6 activation removes it)")
            elif task in LANDED:
                bad.append(f"{mid}: {reason} ({task}, which would remove it, has landed at {LANDED[task]}: it remains at every activation)")
            elif task not in section14:
                bad.append(f"{mid}: {reason} ({task}, which section 14 does not name)")
    refused = sum(1 for mid in ids if entries.get(mid, {}).get("status") != "ACCEPTED")
    if bad:
        print(f"FAIL {compiler}: {len(bad)} reason(s) of the {len(ids)} m6 methods that no activation section 14 names removes")
        for b in sorted(set(bad)):
            print(f"       {b}")
    else:
        print(f"ok   {compiler}: {len(ids)} m6 methods, {refused} refused today, each only for a reason that an activation of section 14 removes")
