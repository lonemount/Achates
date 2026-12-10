#!/usr/bin/env python3
# review/M3-T4a check 11 (c) (M6-F1b reviewer step; a helper, no fixture marker): a second reading, from docs/naming.md alone, of the
# search that orders Types: "The structures (Types)": a depth-first search that starts at the records in the order of the document and
# visits the classes of a record's fields in field order (a field of class type `L<c>;` with a record only), a class written when the
# search leaves it; "Closed class trees": "when it visits a node, after its field-type visits it visits each of its variants in that
# order, and writes its inductive after their structures", the variants "a depth-first traversal from N through `permitted` in each
# record's list order, taking a final variant when reached and descending through a node", an open node visiting them all the same.
# Which classes are written, and as what, it takes from the product's Types.lean beside the IR (a comment line with the binary name,
# then `structure C.«#T»` or `inductive N.«#T»`: the checker's classes are not this reading's), and it holds its order to that file's.
# It answers whether the golden holds the part that -Dalt=treeInductiveFirst writes another way: a node with an inductive whose visit
# reaches one of its variants not visited before, so that the variant's structure is written inside the visit, before the inductive.
# Usage: trees1b.py <ir.json> <Types.lean>; exit 0 when the golden holds the part, 1 when not, 2 when this order is not the product's.
import json, sys

doc = json.load(open(sys.argv[1], encoding="utf-8"))
lines = open(sys.argv[2], encoding="utf-8").read().split("\n")
records = {r["name"]: r for r in doc.get("classes", [])}
written = {}   # binary name -> "structure" | "inductive", in the product's order
for prev, line in zip(lines, lines[1:]):
    # M12-T4c: a structure is declared `achates_class "<IR name>" C.«#T»`, a node `achates_node "<IR name>" N.«#T»` (the macros expand to them)
    for kind, head in (("structure", "achates_class "), ("inductive", "achates_node ")):
        if line.startswith(head) and prev.startswith("-- "):
            written[prev[3:]] = kind
if any(c not in records for c in written):
    print("a class of Types.lean has no record: " + ", ".join(c for c in written if c not in records)); sys.exit(2)

def variants(n):
    out = []
    for q in records[n]["permitted"]:
        out += [q] if records[q]["kind"] == "final" else variants(q)
    return out

seen, order, held = set(), [], []
def visit(c):
    if c in seen or c not in records:
        return
    seen.add(c)
    for f in records[c]["fields"]:
        if f["type"].startswith("L"):
            visit(f["type"][1:-1].replace("/", "."))
    if records[c].get("sealed") is True:
        if written.get(c) == "inductive" and any(v not in seen for v in variants(c)):
            held.append(c)
        for v in variants(c):
            visit(v)
    if c in written:
        order.append(c)

for r in doc.get("classes", []):
    visit(r["name"])
if order != list(written):
    print("this order " + " ".join(order) + " is not the product's " + " ".join(written)); sys.exit(2)
print("held at " + " ".join(held) if held else "not held")
sys.exit(0 if held else 1)
