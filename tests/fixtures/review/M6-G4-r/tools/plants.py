#!/usr/bin/env python3
"""Planted IR readers for review/M6-G4-r (README, check 1).

    plants.py <repo root> <out dir> <name>

Writes <out dir>/<name>/src/<path of the planted source> and prints that path. A plant replaces one exact text of the product's
source, which must occur exactly once; a plant that does not apply is an error (exit 1), and the set then fails, never passes for want
of its plant. The plants are review/M6-G4's P1 and P2 kind (a reader below the real DocumentInput.read whose document DF2's checks must
refuse inside the unit), read on M6-G4-r's head: P6 to P6d at round 2 (check 1), P9, P9s and P10 at round 3 (check 4).
"""
import os
import sys

IR_READER = "frontend/ir/src/main/java/achates/ir/IrReader.java"
ID = 'String id = str(o, "id");'
KEY = 'return new Ir.FieldKey(str(o, "class"), str(o, "name"), type(o));'
ARRAY = 'return new Ir.ArrayConstant(key, integer(o, "root"), nodes);'
SCALAR = 'return new Ir.ScalarConstant(key, str(o, "value"));'
DOCUMENT = 'return document((Obj) root);'

PLANTS = {
    # P6: the reader drops each method id's class: `document.S#f()V` is read as `f()V`. The compiler stays javac, so DF2 (c) is the
    # first check that meets it: the class of the id is not in package `document` (it has none).
    "p6-id-no-class": (IR_READER, ID, 'String id = str(o, "id").substring(str(o, "id").indexOf(\'#\') + 1);'),
    # P6b: the reader reads the id's `#` as `.`: `document.S#f()V` is read as `document.S.f()V`, a binary name with no method part.
    "p6b-id-hash-dot": (IR_READER, ID, 'String id = str(o, "id").replace(\'#\', \'.\');'),
    # P6c: the reader gives every method no id (null): no class at all, so again DF2 (c).
    "p6c-id-null": (IR_READER, ID, 'String id = null;'),
    # P6d: the reader gives every field key (a constant's holder among them) no class (null): DF2 (c)'s second half, "every constant
    # record['s class]".
    "p6d-holder-null": (IR_READER, KEY, 'return new Ir.FieldKey(null, str(o, "name"), type(o));'),
    # Round 3 (check 4), the same class one step before P6d: a constant with no key (null), so no holder at all; and no document.
    # P9: each array constant has no key.
    "p9-array-key-null": (IR_READER, ARRAY, 'return new Ir.ArrayConstant(null, integer(o, "root"), nodes);'),
    # P9s: each scalar constant has no key (DocStaticTypes holds the documents' only two scalar constants).
    "p9s-scalar-key-null": (IR_READER, SCALAR, 'return new Ir.ScalarConstant(null, str(o, "value"));'),
    # P10: the reader returns no document (null), the usual `return null` mutant. On a lifted fixture the same reader ends inside
    # OwnChecker (a trusted frame: evidence closes fail); on a document it must be refused as well.
    "p10-document-null": (IR_READER, DOCUMENT, 'return null;'),
}


def main():
    root, out, name = sys.argv[1], sys.argv[2], sys.argv[3]
    source, old, new = PLANTS[name]
    with open(os.path.join(root, source), encoding="utf-8") as f:
        text = f.read()
    if text.count(old) != 1:
        sys.exit("plants.py: the text of %s occurs %d times in %s, not once: %r" % (name, text.count(old), source, old))
    target = os.path.join(out, name, "src", source)
    os.makedirs(os.path.dirname(target), exist_ok=True)
    with open(target, "w", encoding="utf-8") as f:
        f.write(text.replace(old, new))
    print(target)


if __name__ == "__main__":
    main()
