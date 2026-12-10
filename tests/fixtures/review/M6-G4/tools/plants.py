#!/usr/bin/env python3
"""Planted readers and checkers for review/M6-G4 (README, "The plants").

    plants.py <repo root> <out dir> <name>

Writes <out dir>/<name>/src/<path of the planted source> and prints that path. A text plant replaces one exact text of the product's
source, which must occur exactly once; a catalog plant is the patch file of mutation/patches, applied with `git apply` to a copy of its
file (the scratch directory is outside every repository, so git applies it as a plain patch). A plant that does not apply is an error
(exit 1): the set then fails, never passes for want of its plant.
"""
import os
import subprocess
import sys

IR_READER = "frontend/ir/src/main/java/achates/ir/IrReader.java"
IR_VALIDATOR = "frontend/ir/src/main/java/achates/ir/IrValidator.java"
METHOD_ANALYSIS = "frontend/own/src/main/java/achates/own/MethodAnalysis.java"
DOCUMENT_INPUT = "frontend/cli/src/main/java/achates/cli/DocumentInput.java"

# name -> (source, kind, what): kind "text" with (old, new), or "patch" with the catalog file, or "patch-text" with the file and a list of
# (old, new) applied in order after it
PLANTS = {
    # P1: the reader takes a method's compiler `javac` for `ecj`. Every other member reads as before.
    "p1-compiler": (IR_READER, "text", ('Ir.Compiler compiler = Ir.Compiler.valueOf(str(o, "compiler"));',
                                        'Ir.Compiler compiler = Ir.Compiler.valueOf(str(o, "compiler").equals("javac") ? "ecj" : str(o, "compiler"));')),
    # P2: the reader puts every method id's class one package down (`document.X` read as `document.sub.X`); the order of the ids is kept.
    "p2-id": (IR_READER, "text", ('String id = str(o, "id");',
                                  'String id = str(o, "id").replaceFirst("^document\\\\.", "document.sub.");')),
    # P3 (control): the catalog's ir-validator-nn1-adjacent-only, a validator refusal (round 2's F2).
    "p3-nn1": (IR_VALIDATOR, "patch", "mutation/patches/ir-validator-nn1-adjacent-only.patch"),
    # P4a: the catalog's own-statics-store-into-owned-tree-allowed (round 1's F1): a frozen value is "fresh", so a store of a table's row
    # into the same table moves S(F) into its own slot. On main since M6-T4b-f1, TJ2 (`tj2`, around the move) leaves out every tail of
    # a rewritten path that its slot's type does not give, so the loop's paths stay within the types' levels and the plant ends with a
    # manifest (the entry's bug: no ALIAS_STORE at the store), never at the bound (M6-G4-r's R4, docs/reviews/M6-G4-r.md).
    "p4a-selfmove": (METHOD_ANALYSIS, "patch", "mutation/patches/own-statics-store-into-owned-tree-allowed.patch"),
    # P4: P4a with the move as it was before TJ2 (the rewrite alone, as at round 1's F1), so the loop again makes array paths longer than
    # L; the bound must end it. Since M6-G4-r's R4 the bound is TB (M6-T4b-f1, on main, in DF8's place; decision "M6-G4-merge", item 2).
    "p4-selfmove-no-tj2": (METHOD_ANALYSIS, "patch-text", ("mutation/patches/own-statics-store-into-owned-tree-allowed.patch", [
        ("        return tj2(rewriteMove(slot, moved, a, st, indexOk), st, slot, moved);\n",
         "        return rewriteMove(slot, moved, a, st, indexOk);\n")])),
    # P5 (--deep): P4 with the bound's call at the statement dispatcher removed: TB's `checkPathLimit(st);` (DF8's was
    # `arrayPathLimit.check(st);`).
    "p5-selfmove-no-tj2-no-tb": (METHOD_ANALYSIS, "patch-text", ("mutation/patches/own-statics-store-into-owned-tree-allowed.patch", [
        ("        return tj2(rewriteMove(slot, moved, a, st, indexOk), st, slot, moved);\n",
         "        return rewriteMove(slot, moved, a, st, indexOk);\n"),
        ("        checkPathLimit(st);\n", "")])),
    # P6 (--deep, check 6): the validator accepts a parameter kind that the grammar does not have, reading it as no kind (so neither
    # 10e's V-SYN-2 nor V-MARK-1 is reported for it). Check 3 must then be red at B14Kind.
    "p6-unknown-kind": (IR_VALIDATOR, "text", ('boolean marked = o.members().containsKey("kind");',
                                               'boolean marked = o.members().containsKey("kind") && "marker".equals(run.string(o, "kind", p));')),
    # P7 (--deep, check 6): DF2 (b)'s clause "no parameter with a kind member" dropped from DF2's reader. Check 3 must then be red at
    # B21Default, the one probe whose document the validator admits with a kind.
    "p7-no-kind-clause": (DOCUMENT_INPUT, "text", ('if (((JsonTree.Obj) param).members().containsKey("kind")) refuse("no parameter kind member");',
                                                   'if (((JsonTree.Obj) param).members().containsKey("kind")) { }')),
}


def text_plant(path, old, new):
    with open(path, encoding="utf-8") as f:
        text = f.read()
    if text.count(old) != 1:
        sys.exit("plants.py: the text of the plant occurs %d times in %s, not once: %r" % (text.count(old), path, old))
    with open(path, "w", encoding="utf-8") as f:
        f.write(text.replace(old, new))


def main():
    root, out, name = sys.argv[1], sys.argv[2], sys.argv[3]
    source, kind, what = PLANTS[name]
    work = os.path.join(out, name, "src")
    target = os.path.join(work, source)
    os.makedirs(os.path.dirname(target), exist_ok=True)
    with open(os.path.join(root, source), "rb") as f:
        original = f.read()
    with open(target, "wb") as f:
        f.write(original)
    if kind == "text":
        text_plant(target, *what)
    else:
        patch = what if kind == "patch" else what[0]
        env = dict(os.environ, GIT_CEILING_DIRECTORIES=os.path.dirname(os.path.abspath(out)))
        r = subprocess.run(["git", "apply", "--verbose", os.path.join(root, patch)], cwd=work, env=env, capture_output=True, text=True)
        with open(target, "rb") as f:
            planted = f.read()
        if r.returncode != 0 or planted == original:
            sys.exit("plants.py: %s does not apply to %s: %s%s" % (patch, source, r.stdout, r.stderr))
        if kind == "patch-text":
            for old, new in what[1]:
                text_plant(target, old, new)
    print(target)


if __name__ == "__main__":
    main()
