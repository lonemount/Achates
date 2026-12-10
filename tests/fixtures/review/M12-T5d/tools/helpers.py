#!/usr/bin/env python3
"""The marker helpers' form in the set's package (decision "M12-T5d, marker helpers" items 10 to 19; plan M12-T5d, "Marker
helpers, round 2: the certificates"): no record and no theorem of a marker method (an id of Ir.helpers, every `$default` id) in
Tv.lean; exactly one line `achates_tv_helper _root_.Ir.doc "<id>" _root_.<f>` per expected id (the eligible marker methods of
the document, named on the command line), `<f>` the function Funs.lean defines for the id (its `-- <id> (kotlinc)` comment);
each line after the theorem or line of every function its Funs block calls, and before the theorem of every function whose
Funs block calls it (the proof order, callees first; the document has no recursive component through a helper); no other
line of that kind. Usage: helpers.py <package dir> <expected id>...; exit 0 when all hold."""
import pathlib, re, sys

pkg = pathlib.Path(sys.argv[1]); expected = sys.argv[2:]
tv, funs, ir = (pkg / "Tv.lean").read_text(), (pkg / "Funs.lean").read_text(), (pkg / "Ir.lean").read_text()
bad = 0
def fail(msg):
    global bad
    print(f"FAIL helpers: {msg}"); bad += 1
hrows = re.findall(r'^  , \[\(("[^"]*"), ', ir[ir.index("\ndef helpers "):], re.M) if "\ndef helpers " in ir else []
hids = [eval(h) for h in hrows]  # Lean string literals of the ids the emitter writes (no escapes in this document)
records = {m[1]: m.start() for m in re.finditer(r'^-- tv-method: "([^"]*)"$', tv, re.M)}
theorems = {m[1]: m.start() for m in re.finditer(r'^theorem (\S+)\.tv : _root_\.Sem\.tv _root_\.Ir\.doc "[^"]*" _root_\.(\S+) ', tv, re.M)}
for i in set(hids) | {r for r in records if "$default" in r}:
    if i in records:
        fail(f"{i}: a marker method has a record in Tv.lean")
lines = [(m[1], m[2], m.start()) for m in re.finditer(r'^achates_tv_helper _root_\.Ir\.doc "([^"]*)" _root_\.(\S+)$', tv, re.M)]
stray = [l for l in re.findall(r"^achates_tv_helper.*$", tv, re.M) if not re.fullmatch(r'achates_tv_helper _root_\.Ir\.doc "[^"]*" _root_\.\S+', l)]
for l in stray:
    fail(f"a helper line of another form: {l[:120]}")
ids = [l[0] for l in lines]
if sorted(ids) != sorted(expected):
    fail(f"helper lines for {sorted(ids)}; expected exactly {sorted(expected)}")
for i in set(ids):
    if ids.count(i) > 1: fail(f"{i}: {ids.count(i)} helper lines")
    if i not in hids: fail(f"{i}: a helper line with no Ir.helpers row")
# the Funs blocks: `-- <id> (kotlinc)\ndef <f> ... ` up to the next blank line
blocks = {m[1]: (m[2], m[3]) for m in re.finditer(r"^-- (\S+) \((?:javac|ecj|kotlinc|assembler)\)\ndef (\S+)(.*?)(?=\n\n|\Z)", funs, re.M | re.S)}
fname = {i: b[0] for i, b in blocks.items()}
byf = {b[0]: i for i, b in blocks.items()}
def place(i):
    """The line of a function's theorem or helper line in Tv.lean, None when it has neither."""
    if i in theorems: return theorems[i]
    for lid, _, pos in lines:
        if lid == i: return pos
    return None
for i, f, pos in lines:
    if i not in blocks:
        fail(f"{i}: no Funs block for it"); continue
    if fname[i] != f:
        fail(f"{i}: the line names _root_.{f}; Funs.lean defines {fname[i]}")
    callees = {byf[g] for g in re.findall(r"_root_\.(\S+)", blocks[i][1]) if g in byf and byf[g] != i}
    for c in callees:
        cp = place(fname[c]) if fname[c] in theorems else place(c)
        if cp is None: continue  # an uncovered callee has no theorem (then the helper is ineligible and has no line)
        if cp > pos: fail(f"{i}: its line precedes the theorem or line of its callee {c}")
    callers = {j for j, b in blocks.items() if j != i and f"_root_.{f}" in b[1]}
    for j in callers:
        jp = theorems.get(fname[j])
        if jp is None: jp = place(j)
        if jp is not None and jp < pos: fail(f"{i}: its line follows the theorem or line of its caller {j}")
if not bad:
    print(f"ok helpers: {len(lines)} helper lines, exactly the eligible marker methods, each naming its Funs function at its place; no marker method record or theorem")
sys.exit(1 if bad else 0)
