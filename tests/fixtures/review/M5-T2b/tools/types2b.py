#!/usr/bin/env python3
"""Review M5-T2b: the types of docs/naming.md's JDK table ("JDK models (M5)") as a Lean file that checks each model's declared type.

    types2b.py <naming.md> [--plant <model>]  > Types.lean

The table's rows give `| JVM row | `Jdk.<Class>.<f>` | `<type>` | <ops> |`. `A_T` abbreviates `JArrayRef E_T` with the element types
the text lists under the table's preamble (`E_I = JInt`, ...): this script reads those definitions from the same section, so a row
and its abbreviations come from one text. Each row becomes `#review_type Jdk.<Class>.<f> : <type>`, which elaborates the type and
requires the constant's declared type to equal it up to binder names (`Expr.eqv`): an argument's order or type, `JShort` against
`JChar` (both `BitVec 16`), the result's `JResult`, and the implicit element type of `arraycopy` all count. `--plant` writes one row's
type with its last two differing neighbouring arguments swapped or, for a one-argument model, its result type as `JResult Unit`, and
`--plant Jdk.System.arraycopy:explicit` writes its element type as an explicit binder: the check must name each. The binder
annotations (`{α : Type}`, implicit: a generated call passes no type) are compared besides, since `Expr.eqv` ignores them.
"""
import re
import sys


def section(text):
    out, on = [], False
    for line in text.split("\n"):
        if line.startswith("### JDK models"):
            on = True
            continue
        if on and line.startswith("### "):
            break
        if on:
            out.append(line)
    return out


def main():
    naming = open(sys.argv[1], encoding="utf-8").read()
    plant = sys.argv[sys.argv.index("--plant") + 1] if "--plant" in sys.argv else None
    lines = section(naming)
    prose = " ".join(l for l in lines if not l.startswith("|"))
    elems = dict(re.findall(r"`E_([A-Z])\s*=\s*([A-Za-z]+)`", prose))
    if sorted(elems) != sorted("IJBSCZ") or "`A_T` abbreviates `JArrayRef E_T`" not in prose:
        sys.exit("types2b: the section does not define A_T and E_I..E_Z as this script reads them: %r" % (elems,))
    rows = []
    for l in lines:
        if not l.startswith("| `"):
            continue
        cells = [c.strip() for c in l.strip().strip("|").split("|")]
        m = re.fullmatch(r"`(Jdk\.[A-Za-z]+\.[A-Za-z0-9_]+)`", cells[1])
        t = re.fullmatch(r"`(.*)`", cells[2])
        if not m or not t:
            sys.exit("types2b: a row that is not `| JVM row | `model` | `type` | ops |`: " + l)
        ty = re.sub(r"\bA_([IJBSCZ])\b", lambda a: "(JArrayRef %s)" % elems[a.group(1)], t.group(1))
        if plant == m.group(1):
            parts = [p.strip() for p in ty.split("→")]
            # the last two neighbouring argument types that differ are swapped; a model with one argument returns Unit
            i = next((k for k in range(len(parts) - 3, -1, -1) if parts[k] != parts[k + 1] and not parts[k].startswith("{")), None)
            if i is not None:
                parts[i], parts[i + 1] = parts[i + 1], parts[i]
            else:
                parts[-1] = "JResult Unit"
            ty = " → ".join(parts)
        if plant == m.group(1) + ":explicit":
            ty = ty.replace("{α : Type}", "(α : Type)")
        rows.append((m.group(1), ty))
    if len(rows) != 29:
        sys.exit("types2b: %d rows in the table, 29 at M5-T2a" % len(rows))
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
    for name, ty in rows:
        print("#review_type %s : %s" % (name, ty))


main()
