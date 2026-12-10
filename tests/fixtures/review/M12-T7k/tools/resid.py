#!/usr/bin/env python3
"""Plant a residual input constant in an emitted `Ir.lean` (judges nothing).

  resid.py <in Ir.lean> <out Ir.lean>

The module gets an inductive type `Ir.Pick`, and the document's method list
becomes `(fun (_ : Pick) => <the list>) Pick.a`: the same list, in a term that
names two constants of the input module which are no definitions. Closing the
document over its definitions' values leaves both, so the words audit must
refuse it (`the reduced term still names input constant`): a term it compiles
names no input constant.
"""
import re
import sys

src, dst = sys.argv[1], sys.argv[2]
text = open(src).read()
text, n = re.subn(r"^namespace Ir\n", "namespace Ir\n\ninductive Pick where\n  | a\n  | b\n", text, count=1, flags=re.M)
if n != 1:
    sys.exit("resid: no `namespace Ir` line")
text, n = re.subn(r"^  methods := (.*)$", lambda m: "  methods := ((fun (_ : Pick) => " + m.group(1) + ") Pick.a)",
                  text, count=1, flags=re.M)
if n != 1:
    sys.exit("resid: no `methods :=` line in the document")
open(dst, "w").write(text)
