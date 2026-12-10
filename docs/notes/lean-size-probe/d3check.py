#!/usr/bin/env python3
"""D3's templates against a form (M4-T11a): the models of lean/Spikes/D3.lean are written in FORM and the file is elaborated again.

Usage: d3check.py FORM OUTFILE      then, in lean/:  lake env lean OUTFILE
The models are the `def ... := do` blocks that D3.lean says are in the emitter's shape (scale, Limbs.norm.loop0, Limbs.norm, thrower, needsSpec);
the tactic's own code (which also has `do`) is not touched. The proofs (`jstep*`, `unfold`, the specs) are the file's, unchanged: the check is that
they still go through on the rewritten models, with the same `#print axioms` lines.
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import forms  # noqa: E402

form, out = sys.argv[1], sys.argv[2]
src = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../../lean/Spikes/D3.lean")
text = open(src).read().split("\n")
MODELS = ("def scale ", "def Limbs.norm.loop0 ", "def Limbs.norm ", "def thrower ", "def needsSpec ")
res, i, n = [], 0, 0
while i < len(text):
    if text[i].startswith(MODELS) and text[i].endswith(":= do"):
        j = i + 1
        while j < len(text) and (text[j].startswith(" ") or text[j].startswith("partial_fixpoint")):
            j += 1
        block = "\n".join(text[i:j])
        res.extend(forms.apply(form, block).split("\n"))
        n += 1
        i = j
    else:
        res.append(text[i])
        i += 1
if n != len(MODELS):
    raise SystemExit("d3check.py: found %d of %d models" % (n, len(MODELS)))
open(out, "w").write("\n".join(res))
print("models rewritten:", n)
