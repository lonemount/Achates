#!/usr/bin/env python3
"""Which accepted methods of the package have no theorem, why, and where every record of Tv.lean stands.
Usage: uncovered.py <repo root> <Rv.ir.json> <pkg/Tv.lean> [<method id that must be uncovered> ...]

Filed in M12-S7's review: until then run.sh compared the uncovered ids as one string in document order (caller first:
`callOverlap` sorts before `twoRows`). Since 83cdcb7ef (M12-T5d, 2026-11-07) the emitter writes the records callees before
callers (plan/M12-tasks.md, M12-T4 item 2: "callee-first"; TvEmitter.proofOrder: "Callees before callers, preserving
document order within recursive components"), so that string was a pin of an order nobody defines. What the set was filed
for is judged here from the document, the covered set and the records, and no case is dropped:

  WHICH  the uncovered records are exactly the ids named on the command line (none: every record is covered).
  WHY    a record is uncovered exactly when one of its kinds is outside the covered set (frontend/emit's tv-covered.txt) or
         it calls, in the document, a method whose record is uncovered (design m12-t1 section 9: the callee closure); the
         only kind outside the covered set is `call.overlap`, and a method uncovered through a callee carries no such kind.
  ORDER  over every record, not only the uncovered ones: a callee's record stands before its caller's unless the two call
         each other (one recursive component); a recursive component's records are adjacent and in document order.
  POWER  the same judge refuses four doctored record lists: the old caller-first order, a lost reason (`call.overlap`
         taken from a callee's kinds), a covered record marked uncovered, and a caller of an uncovered method marked covered.
"""
import json
import pathlib
import re
import sys

root, doc_path, tv_path, want = pathlib.Path(sys.argv[1]), sys.argv[2], sys.argv[3], sys.argv[4:]
active = set()
for line in (root / "frontend/emit/src/main/resources/achates/emit/tv-covered.txt").read_text().splitlines():
    if line.strip() and not line.lstrip().startswith("#"):
        active.add(line.split()[1])
doc = json.load(open(doc_path))
position = {m["id"]: i for i, m in enumerate(doc["methods"])}


def targets(node, out):
    if isinstance(node, dict):
        if isinstance(node.get("target"), str): out.add(node["target"])
        for v in node.values(): targets(v, out)
    elif isinstance(node, list):
        for v in node: targets(v, out)
    return out


calls = {m["id"]: {t for t in targets(m.get("body", []), set()) if t in position} for m in doc["methods"]}
RECORD = re.compile(r'^-- tv-method: "([^"]*)"\n-- tv-kinds: (.*)\n-- tv-covered: (yes|no)$', re.M)
records = [(m[1], m[2].split(","), m[3] == "yes") for m in RECORD.finditer(pathlib.Path(tv_path).read_text())]


def judge(records, want):
    """The problems of a record list; empty when it is what the emitter defines."""
    out = []
    ids = [r[0] for r in records]
    if len(set(ids)) != len(ids) or any(i not in position for i in ids):
        return ["a record is repeated or names no method of the document"]
    kinds = {i: set(k) for i, k, _ in records}
    edges = {i: {t for t in calls[i] if t in kinds} for i in ids}
    uncovered = [i for i, _, c in records if not c]
    if sorted(uncovered) != sorted(want):
        out.append(f"WHICH the uncovered records are {sorted(uncovered)}, expected {sorted(want)}")
    own = {i for i in ids if kinds[i] - active}
    for i in sorted(own):
        if kinds[i] - active != {"call.overlap"}:
            out.append(f"WHY {i}: kinds outside the covered set are {sorted(kinds[i] - active)}, expected call.overlap alone")
    closure, grew = set(own), True
    while grew:
        grew = False
        for i in ids:
            if i not in closure and edges[i] & closure:
                closure.add(i); grew = True
    for i in sorted(closure ^ set(uncovered)):
        out.append(f"WHY {i}: " + ("covered, though a kind is outside the covered set or a callee is uncovered" if i in closure
                                     else "uncovered, though every kind is covered and so is every callee"))
    for i in sorted(closure - own):
        if "call.overlap" in kinds[i]: out.append(f"WHY {i}: uncovered through a callee and yet carries call.overlap")
    # reach[i]: the methods i reaches by calls; one recursive component = two methods that reach each other.
    reach = {}
    for i in ids:
        seen, todo = set(), list(edges[i])
        while todo:
            t = todo.pop()
            if t not in seen:
                seen.add(t); todo.extend(edges[t])
        reach[i] = seen
    at = {i: n for n, i in enumerate(ids)}
    same = lambda a, b: a == b or (b in reach[a] and a in reach[b])
    for caller in ids:
        for callee in sorted(edges[caller]):
            if not same(caller, callee) and at[callee] > at[caller]:
                out.append(f"ORDER {callee} is called by {caller} and stands after it")
    for i in ids:
        members = sorted((j for j in ids if same(i, j)), key=at.get)
        if members[0] != i or len(members) == 1: continue
        if [at[j] for j in members] != list(range(at[i], at[i] + len(members))):
            out.append(f"ORDER the recursive component of {i} is not adjacent")
        if sorted(members, key=position.get) != members:
            out.append(f"ORDER the recursive component of {i} is not in document order")
    return out


problems = judge(records, want)
for p in problems: print("FAIL", p)
bad = len(problems)
if not bad and want:
    by = {r[0]: n for n, r in enumerate(records)}
    callee = next(i for i in want if "call.overlap" in records[by[i]][1])
    caller = next(i for i in want if callee in calls[i])
    covered_one = next(i for i, _, c in records if c)

    def swapped():
        out = list(records)
        out[by[callee]], out[by[caller]] = out[by[caller]], out[by[callee]]
        return out

    doctored = {
        "the caller's record before its callee's (the order pinned until M12-S7)": swapped(),
        "call.overlap taken from the callee's kinds": [(i, [x for x in k if x != "call.overlap"], c) if i == callee else (i, k, c)
                                                         for i, k, c in records],
        "a covered record marked uncovered": [(i, k, False) if i == covered_one else (i, k, c) for i, k, c in records],
        "the caller of an uncovered method marked covered": [(i, k, True) if i == caller else (i, k, c) for i, k, c in records],
    }
    for name, recs in doctored.items():
        w = want + [covered_one] if name.startswith("a covered") else [i for i in want if i != caller] if name.startswith("the caller of") else want
        if not judge(recs, w):
            print(f"FAIL POWER the judge accepts {name}"); bad += 1
if bad: sys.exit(1)
edges = sum(len({t for t in calls[i] if t in {r[0] for r in records}}) for i, _, _ in records)
print(f"ok uncovered: {len(records)} records, {len(want)} uncovered ({' '.join(i for i, _, c in records if not c) or 'none'}), "
      f"each by call.overlap or through a callee; {edges} call edges, every callee's record before its caller's"
      + ("; four doctored record lists refused" if want else ""))
