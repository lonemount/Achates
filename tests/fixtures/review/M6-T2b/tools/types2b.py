#!/usr/bin/env python3
"""Review M6-T2b: docs/naming.md's table "Unsigned boundaries and external rows (M6)" read two ways.

    types2b.py <naming.md> lean [--plant <model>:<kind>]... > Types.lean  each row's declared type, as `#review_type` lines
    types2b.py <naming.md> ops                                             the table's conformance ops, one a line, sorted

A row is `| `<JVM row>` | `Jdk.<Class>.<f>` | `<type>` | `<op>` |`. `#review_type c : T` elaborates `T` and requires the constant's
declared type to equal it up to binder names, with the same binder annotations: an argument's width (`JByte` against `JShort` or
`JInt`, all `BitVec`), the order and the result's width count. The table must have fourteen rows (KU1's closed list). Plants, each
of which the check must name alone: `:widen` writes every `JByte` and `JShort` of the row as `JInt` (the int a body computes in);
`:result` writes the result `JResult JLong` as `JResult JInt` and any other result as `JResult JLong`. Several plants may be given,
one row each.
"""
import re
import sys


def section(text):
    out, on = [], False
    for line in text.split("\n"):
        if line.startswith("### Unsigned boundaries and external rows (M6)"):
            on = True
            continue
        if on and line.startswith("### "):
            break
        if on:
            out.append(line)
    return out


def rows(naming):
    out = []
    for l in section(naming):
        if not l.startswith("| `"):
            continue
        cells = [c.strip() for c in l.strip().strip("|").split("|")]
        m = re.fullmatch(r"`(Jdk\.(?:Integer|Long|Kotlin)\.[A-Za-z0-9_]+)`", cells[1])
        t = re.fullmatch(r"`([^`]*)`", cells[2])
        o = re.fullmatch(r"`([a-z0-9_]+)`", cells[3]) if len(cells) == 4 else None
        if not m or not t or not o:
            sys.exit("types2b: a row that is not `| JVM row | `model` | `type` | `op` |`: " + l)
        out.append((m.group(1), t.group(1), o.group(1)))
    if len(out) != 14:
        sys.exit("types2b: %d rows in the table, fourteen in KU1's list" % len(out))
    return out


def main():
    naming = open(sys.argv[1], encoding="utf-8").read()
    table = rows(naming)
    if sys.argv[2] == "ops":
        for op in sorted(o for _, _, o in table):
            print(op)
        return
    plants = dict(sys.argv[k + 1].split(":") for k in range(len(sys.argv)) if sys.argv[k] == "--plant")
    print("import Lean\nimport AchatesExec\n")
    print("open Lean Elab Command Term Meta\n")
    print("/-- The binder annotations along a type's leading binders. -/")
    print("def binderInfos : Expr → List BinderInfo")
    print("  | .forallE _ _ b bi => bi :: binderInfos b")
    print("  | _ => []\n")
    print('/-- `#review_type c : T`: the declared type of `c` is `T` up to binder names, else an error naming both. -/')
    print('elab "#review_type " n:ident " : " t:term : command => liftTermElabM do')
    print("  let c ← getConstInfo n.getId")
    print("  let ty ← instantiateMVars (← elabType t)")
    print('  unless c.type == ty && binderInfos c.type == binderInfos ty do')
    print('    throwError "{n.getId}: declared {c.type} ({repr (binderInfos c.type)}), naming.md has {ty} ({repr (binderInfos ty)})"')
    print('  IO.println s!"type ok {n.getId}"\n')
    planted = set()
    for name, ty, _ in table:
        if name in plants:
            kind = plants[name]
            if kind == "widen":
                new = re.sub(r"\bJ(Byte|Short)\b", "JInt", ty)
            elif kind == "result":
                parts = [p.strip() for p in ty.split("→")]
                parts[-1] = "JResult JInt" if parts[-1] == "JResult JLong" else "JResult JLong"
                new = " → ".join(parts)
            else:
                sys.exit("types2b: no plant kind " + kind)
            if new == ty:
                sys.exit("types2b: the plant %s:%s changes nothing" % (name, kind))
            ty = new
            planted.add(name)
        print("#review_type %s : %s" % (name, ty))
    if set(plants) != planted:
        sys.exit("types2b: no row " + " ".join(sorted(set(plants) - planted)))


main()
