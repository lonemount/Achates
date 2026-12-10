#!/usr/bin/env python3
"""Step 0 probe of C1-S5-f1, item 9: read two `fixtures dump` directories as the form would, part by part (RunCatalog.partOf), and
classify each part: document byte-equal or not, manifest in both or not, manifest byte-equal or not, other files changed or not.
Prints the parts the form would make a catch of (document equal, manifest in both and different), those it would not, and the
count `changed` as changedParts counts it.

Round 1:  oracle.py <control dump> <mutant dump> [<manifest goldens dir>]
          (`golden` in each row: a manifest golden exists under that directory; no condition on reading)
Round 2:  oracle.py <control dump> <mutant dump> --snapshot <tree>
          The tree is the run's snapshot (RunCatalog's `root` after freezeInputs); the goldens are read from
          <tree>/tests/fixtures/expected/ir/<part>.ir.json and <tree>/tests/fixtures/expected/manifest/<part>.manifest.json
          and from nowhere else. A part is read only when both goldens exist as regular files and the control's two files equal
          them byte for byte (decision "C1-S5, step 0's round 1", item 1). Every part not read is listed with its reason.
          Then a read part whose .ir.json is byte-equal in both dumps and whose .manifest.json is in both and differs is a catch;
          the first such part in name order and the count are what the detail would say.
          Exit 0 always; the records are the output."""
import os, sys, json

def tree(d):
    out = {}
    for base, _, files in os.walk(d):
        for f in files:
            p = os.path.join(base, f)
            out[os.path.relpath(p, d).replace(os.sep, '/')] = open(p, 'rb').read()
    return out

def part_of(rel):
    for s in ('.ir.json', '.manifest.json', '.error'):
        if rel.endswith(s):
            return rel[:-len(s)]
    return rel[:rel.rfind('/')] if '/' in rel else rel

def golden_bytes(path):
    """The stored bytes of a golden, or None when it is not a regular file (a missing file, a directory, a dangling link)."""
    if not os.path.isfile(path):
        return None
    with open(path, 'rb') as f:
        return f.read()

args = sys.argv[1:]
snapshot = None
if '--snapshot' in args:
    i = args.index('--snapshot'); snapshot = args[i + 1]; del args[i:i + 2]
a, b = tree(args[0]), tree(args[1])
goldens = args[2] if len(args) > 2 else None
changed = set()
for k in set(a) | set(b):
    if a.get(k) != b.get(k):
        changed.add(part_of(k))
parts = sorted({part_of(k) for k in set(a) | set(b)})
catch, other = [], []
for p in parts:
    doc, man = p + '.ir.json', p + '.manifest.json'
    doc_eq = doc in a and doc in b and a[doc] == b[doc]
    man_both = man in a and man in b
    man_eq = man_both and a[man] == b[man]
    files = sorted(k for k in set(a) | set(b) if part_of(k) == p and k not in (doc, man))
    rest_changed = [k for k in files if a.get(k) != b.get(k)]
    row = dict(part=p, document_equal=doc_eq, manifest_in_both=man_both, manifest_equal=man_eq, other_changed=len(rest_changed),
               golden=(os.path.isfile(os.path.join(goldens, man)) if goldens else None))
    if doc_eq and man_both and not man_eq:
        catch.append(row)
    elif p in changed:
        other.append(row)
print("changed (changedParts):", len(changed))
print("parts the form makes a catch of (document equal, manifest differs):", len(catch))
for r in catch: print("  CATCH", json.dumps(r))
print("other changed parts (not read by the form):", len(other))
for r in other: print("  other", json.dumps(r))
if catch:
    print("first such part (TreeSet order):", catch[0]['part'])

if snapshot is None:
    sys.exit(0)

# ---- Round 2: which parts are read, and what the reading gives ----
ir_root = os.path.join(snapshot, 'tests/fixtures/expected/ir')
man_root = os.path.join(snapshot, 'tests/fixtures/expected/manifest')
print()
print("round 2: snapshot", snapshot)
read, unread = [], []
for p in parts:
    doc, man = p + '.ir.json', p + '.manifest.json'
    g_doc = golden_bytes(os.path.join(ir_root, doc))
    g_man = golden_bytes(os.path.join(man_root, man))
    why = []
    if g_doc is None: why.append("no IR golden")
    if g_man is None: why.append("no manifest golden")
    if not why:
        if doc not in a: why.append("control has no .ir.json")
        elif a[doc] != g_doc: why.append("control .ir.json differs from its golden")
        if man not in a: why.append("control has no .manifest.json")
        elif a[man] != g_man: why.append("control .manifest.json differs from its golden")
    if why:
        unread.append((p, "; ".join(why)))
    else:
        read.append(p)
print("parts in the dumps:", len(parts), " read:", len(read), " not read:", len(unread))
for p, why in unread: print("  NOT READ", p, "--", why)
gen = [p for p in read if p.startswith('gen/')]
print("read parts under gen/:", len(gen))
hits = []
for p in read:
    doc, man = p + '.ir.json', p + '.manifest.json'
    if doc in b and a[doc] == b[doc] and man in b and a[man] != b[man]:
        hits.append(p)
if hits:
    print("verdict: caught, detection manifest; first part", hits[0], "; count", len(hits))
else:
    print("verdict: survived" if changed else "verdict: not applicable (changed 0)")
for p in hits: print("  HIT", p)
# goldens of the snapshot that no part of the dumps has (never read: the reading starts from the dumps' parts)
golden_parts = set()
for base, _, files in os.walk(ir_root):
    for f in files:
        if f.endswith('.ir.json'):
            golden_parts.add(os.path.relpath(os.path.join(base, f), ir_root).replace(os.sep, '/')[:-len('.ir.json')])
print("IR goldens in the snapshot with no part in the dumps:", len(golden_parts - set(parts)))
