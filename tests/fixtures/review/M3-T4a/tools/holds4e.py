#!/usr/bin/env python3
# review/M3-T4a check 7 (f) (M6-T4e reviewer step after F2's repair; a helper, no fixture marker): whether the product's Funs.lean of a
# golden holds a call's write-back on a node-free path to a class of a closed tree, the part that -Dalt=f2LeafReread writes another way:
# a `putfield` whose stored value is a call's written result `wbK`, as it is or in a typed match, into a field whose declared type in the
# Types.lean beside it is `_root_.Option C.«#T»` with C a variant (a payload of an inductive) or a node. A field is judged by its name
# across the package's structures (a name so typed in any structure counts). Usage: holds4e.py <Funs.lean>; exit 0 when it holds, else 1.
# Since M6-T4e round 2, `holds4e.py --index <Funs.lean>`: whether it holds a write-back through a node whose index is evaluated again
# with a step, the part that -Dalt=f2IndexReuse writes another way: a division's or a remainder's step line right before a reconstruction
# from a call's written result (`let «#P0» ← (let view… wbK …`), or such steps right before it inside E2's guard (`else (do let qK ← …;
# let «#P0» ← (let view…`).
import os, re, sys

if sys.argv[1] == "--index":
    lines = open(sys.argv[2], encoding="utf-8").read().split("\n")
    step = re.compile(r"\s*let [qr][0-9]+ ← _root_\.Java\.[il](div|rem) ")
    recon = re.compile(r"\s*let «#[PA][0-9]+» ← \(let view.*\bwb[0-9]+\b")
    guard = re.compile(r"else \(do (let [qr][0-9]+ ← _root_\.Java\.[il](div|rem) [^;]*; )+let «#[PA][0-9]+» ← \(let view.*\bwb[0-9]+\b")
    held = any(guard.search(l) for l in lines) or any(step.match(a) and recon.match(b) for a, b in zip(lines, lines[1:]))
    sys.exit(0 if held else 1)

funs = open(sys.argv[1], encoding="utf-8").read()
types = open(os.path.join(os.path.dirname(sys.argv[1]), "Types.lean"), encoding="utf-8").read()
# M12-T4c: Types.lean declares a node as `achates_node "<IR name>" N.«#T»` with `("<variant>" _root_.V.«#T»)` binders and a class as
# `achates_class "<IR name>" C.«#T»` with `("<field>" : <type>[, <nullable>, <unsigned>])` binders; the field's spelling in Funs.lean is
# Sem.leanField of the binder's string (`#` + the name, `_` after the second character of each forbidden word).
LIT = r'"((?:[^"\\]|\\.)*)"'
def unesc(s):
    out, i = [], 0
    while i < len(s):
        if s[i] == "\\":
            if s[i + 1] == "x": out.append(chr(int(s[i + 2:i + 4], 16))); i += 4
            else: out.append(s[i + 1]); i += 2
        else: out.append(s[i]); i += 1
    return "".join(out)
def lean_field(name):
    out, cs = [], list(name)
    while cs:
        low = "".join(chr(ord(c) + 32) if "A" <= c <= "Z" else c for c in cs)
        if any(low.startswith(w) for w in ("sorry", "axiom", "implemented_by", "unsafe")) and len(cs) >= 2:
            out.append(cs[0] + cs[1] + "_"); cs = cs[2:]
        else:
            out.append(cs[0]); cs = cs[1:]
    return "«#" + "".join(out) + "»"
tree = {c for _, c in re.findall(r"^  \(" + LIT + r" _root_\.(.+?)\.«#T»\)$", types, re.M)} \
    | {n for _, n in re.findall(r"^achates_node " + LIT + r" (.+?)\.«#T»$", types, re.M)}
fields = {lean_field(unesc(f)) for f, c in re.findall(r"^  \(" + LIT + r" : _root_\.Option _root_\.(.+?)\.«#T»(?:, [^)]*)?\)$", types, re.M) if c in tree}
stores = re.findall(r"_root_\.Java\.putfield \S+ \(fun c v => \{ c with («#[^»]*») := v \}\) (?:wb[0-9]+\b|\(+match wb[0-9]+ with)", funs)
sys.exit(0 if any(f in fields for f in stores) else 1)
