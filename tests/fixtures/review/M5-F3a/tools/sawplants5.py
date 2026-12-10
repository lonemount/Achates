"""Plants of tools/dumps5.py's rule for STATIC_ARRAY_WRITE at a call (the M5-F3a review, --deep; not product code; C1-S2-f3, third
session). The rule: under own-summary-writes-store-readonly or -move-readonly, a method may lose STATIC_ARRAY_WRITE at a line only where
a call's callee, accepted in both, loses from `writes` the parameter that an argument rooted at S(F) fills (docs/ownership.md section 6:
"At a call, any summary write to an actual argument rooted at S(F) is the same code at the call"; section 5.1 rule 4).

From the dumps that the whole --deep keeps (<jp>/control-own/dump and <jp>/own-summary-writes-store-readonly/dump), the parts of
OwnStaticTablePassed under its three compilers (`fill` writes its parameter only by a scalar store; `passWrite` gives it the table `T`,
`passRowWrite` a row of `M`) and javac's OwnStaticArrayWrite (direct stores, which the lifter refuses, L38) are copied into a scratch
pair of dumps, and the judge's entry (dumps5.own_entry) runs on them as they are, then with one change each, in both copies when the
change is to a document (a checker patch changes no document):
  K1  as they are, under -store-readonly: no failure, `passWrite` and `passRowWrite` among the changes (R STATIC_ARRAY_WRITE -> A);
  K2  the same dumps under -move-readonly (the clause is the two entries'): no failure;
  W1  the callee kept: the mutant's `fill` is the control's (writes a);
  W2  the same under -move-readonly;
  W3  the argument at another position: `passWrite`'s call gives the table as `v` and the constant as `a`;
  W4  the argument not rooted at S(F): `passWrite`'s local is a new array, not the table's `load static`;
  W5  the method's own store: `passWrite` also stores into its table's element on the call's line (the frozen clause keeps it);
  W6  a code gained: the mutant's `passWrite` is REJECT ALIAS_ARGS where the control has STATIC_ARRAY_WRITE;
  W7  a method the IR refuses: OwnStaticArrayWrite#write(II)V accepted in the mutant (a checker patch cannot undo the lifter's L38).
Each W must make the judge fail on the planted method, with "not the bug's direction".

Since M6-G4's reviewer step on the review sets (2026-10-20), the rule for STATIC_ARRAY_WRITE gained under the AMBIGUOUS_PATH entries (and
-maybe-null-use): only at a line that stores into an element of an array local that may be rooted at S(F), where the base the bug makes
usable meets section 4's write rule (dumps5.saw_gain_problems). From <jp>/own-off-ambiguous-path-merge/dump, the document fixture
DocStaticJoin (docs/fixture-format.md section 15: a table joined with another table, a parameter, a fresh array, or two rows):
  K3  as it is, under -merge: no failure, the four joins gain STATIC_ARRAY_WRITE (R AMBIGUOUS_PATH -> R STATIC_ARRAY_WRITE);
  W8  the gained code moved to the line of the method's check.nonnull (no store there): joinTableParam;
  W9  joinTwoTables's two tables replaced by new arrays in both documents (no local rooted at S(F)).

usage: sawplants5.py <jp dir> <set dir>      exit 0 when K1, K2 pass and every W is caught
"""
import contextlib
import copy
import io
import json
import os
import sys
import tempfile

sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import dumps5  # noqa: E402

STORE, MOVE = "own-summary-writes-store-readonly", "own-summary-writes-move-readonly"
TABLE = ["ecj/java/ownership/OwnStaticTablePassed", "javac/java/ownership/OwnStaticTablePassed", "kotlinc/kotlin/ownership/OwnStaticTablePassed"]
DIRECT = "javac/java/ownership/OwnStaticArrayWrite"
MERGE, JOIN = "own-off-ambiguous-path-merge", "document/java/document/DocStaticJoin"
fails = 0


def fail(msg):
    global fails
    fails += 1
    print("FAIL " + msg)


def load(jp, who, part, ext):
    return json.load(open(os.path.join(jp, who, "dump", part + ext)))


def method(doc, suffix):
    hits = [m for m in doc["methods"] if m["id"].endswith(suffix)]
    assert len(hits) == 1, suffix
    return hits[0]


def judge(data, entry):
    """Runs dumps5.own_entry for `entry` on the parts {part: {who: {ext: json}}}; returns (failures, output, changes)."""
    with tempfile.TemporaryDirectory() as jp:
        for part, whos in data.items():
            for who, files in whos.items():
                d = os.path.join(jp, "control-own" if who == "control" else entry, "dump")
                os.makedirs(os.path.dirname(os.path.join(d, part)), exist_ok=True)
                for ext, doc in files.items():
                    with open(os.path.join(d, part + ext), "w") as f:
                        json.dump(doc, f)
        dumps5.fails = 0
        out = io.StringIO()
        with contextlib.redirect_stdout(out):
            got = dumps5.own_entry(jp, entry, dumps5.parts(os.path.join(jp, "control-own", "dump")))
        return dumps5.fails, out.getvalue(), got


def main():
    jp = sys.argv[1]
    data = {}
    for part in TABLE + [DIRECT]:
        data[part] = {who: {ext: load(jp, src, part, ext) for ext in (".ir.json", ".manifest.json")}
                      for who, src in (("control", "control-own"), ("mutant", STORE))}

    def edit(fn):
        d = copy.deepcopy(data)
        fn(d)
        return d

    def both_docs(d, fn):
        for part in TABLE:
            for who in ("control", "mutant"):
                fn(method(d[part][who][".ir.json"], "#passWrite()V"))

    def callee_kept(d):
        for part in TABLE:
            ctl = method(d[part]["control"][".manifest.json"], "#fill([II)V")
            mut = d[part]["mutant"][".manifest.json"]["methods"]
            mut[:] = [ctl if m["id"] == ctl["id"] else m for m in mut]

    def swap_args(m):
        call = next(n for n in dumps5.nodes(m["body"]) if n.get("k") == "call")
        call["args"].reverse()

    def fresh_local(m):
        a = next(n for n in m["body"] if n.get("k") == "assign" and n["value"].get("place", {}).get("k") == "static")
        a["value"] = {"k": "newarray", "type": "[I", "length": {"k": "const", "type": "I", "value": "4"}}

    def own_store(m):
        at = next(i for i, n in enumerate(m["body"]) if n.get("k") == "call")
        arg = m["body"][at]["args"][0]["place"]["name"]
        m["body"].insert(at, {"k": "store", "place": {"k": "elem", "array": {"k": "local", "name": arg}, "index": {"k": "const", "type": "I", "value": "0"}},
                              "value": {"k": "const", "type": "I", "value": "1"}, "line": m["body"][at].get("line")})

    def gains_code(d):
        for part in TABLE:
            ctl = method(d[part]["control"][".manifest.json"], "#passWrite()V")
            mut = d[part]["mutant"][".manifest.json"]["methods"]
            mut[:] = [{"id": ctl["id"], "status": "REJECTED", "reasons": [{"code": "ALIAS_ARGS", "line": r.get("line")} for r in ctl["reasons"]]}
                      if m["id"] == ctl["id"] else m for m in mut]

    def refused_accepted(d):
        mut = d[DIRECT]["mutant"][".manifest.json"]["methods"]
        mut[:] = [{"id": m["id"], "lean": "x", "status": "ACCEPTED", "reads": [], "writes": [], "returns": {"kind": "void", "updated": []},
                   "assumes": [], "externals": [], "callees": [], "hazards": []} if m["id"].endswith("#write(II)V") else m for m in mut]

    n, out, got = judge(data, STORE)
    flips = sorted(mid.split("#")[1] for (p, mid), (x, y) in got.items() if dumps5.SAW in dumps5.codes(x) and y["status"] == "ACCEPTED")
    want = ["passRowWrite(I)V"] * 3 + ["passWrite()V"] * 3
    if n or flips != want:
        fail(f"K1: as they are, under -store-readonly: {n} failure(s), flips {flips}, want {want}:\n{out}")
    else:
        print(f"ok   K1 as they are, -store-readonly: {len(got)} change(s), the six flips judged the bug's: "
              + ", ".join(sorted({f'{p.split("/")[0]} {mid.split("#")[1]}' for (p, mid) in got})))
    n, out, _ = judge(data, MOVE)
    if n:
        fail(f"K2: the same under -move-readonly: {n} failure(s):\n{out}")
    else:
        print("ok   K2 the same dumps, -move-readonly: no failure")
    plants = [
        ("W1 the callee kept (fill as the control's)", edit(callee_kept), STORE, "passWrite"),
        ("W2 the callee kept, under -move-readonly", edit(callee_kept), MOVE, "passWrite"),
        ("W3 the table given as v, the constant as a", edit(lambda d: both_docs(d, swap_args)), STORE, "passWrite"),
        ("W4 passWrite's local a new array", edit(lambda d: both_docs(d, fresh_local)), STORE, "passWrite"),
        ("W5 passWrite stores into its table on the call's line", edit(lambda d: both_docs(d, own_store)), STORE, "passWrite"),
        ("W6 passWrite REJECT ALIAS_ARGS in the mutant", edit(gains_code), STORE, "passWrite"),
        ("W7 a refused direct store accepted", edit(refused_accepted), STORE, "OwnStaticArrayWrite#write(II)V"),
    ]
    # M6-G4: STATIC_ARRAY_WRITE gained where the bug makes a base usable
    jdata = {JOIN: {who: {ext: load(jp, src, JOIN, ext) for ext in (".ir.json", ".manifest.json")}
                    for who, src in (("control", "control-own"), ("mutant", MERGE))}}
    n, out, got = judge(jdata, MERGE)
    gains = sorted(mid.split("#")[1] for (p, mid), (x, y) in got.items() if dumps5.SAW in dumps5.codes(y) - dumps5.codes(x))
    want = ["joinRowsDifferent(I)V", "joinTableFresh(I)V", "joinTableParam([II)V", "joinTwoTables(I)V"]
    if n or gains != want:
        fail(f"K3: DocStaticJoin as it is, under -merge: {n} failure(s), gains {gains}, want {want}:\n{out}")
    else:
        print(f"ok   K3 DocStaticJoin as it is, -merge: {len(got)} change(s), the four gains of STATIC_ARRAY_WRITE judged the bug's")

    def moved_line(d):
        m = method(d[JOIN]["control"][".ir.json"], "#joinTableParam([II)V")
        line = next(n["line"] for n in dumps5.nodes(m["body"]) if n.get("k") == "check.nonnull")
        for r in method(d[JOIN]["mutant"][".manifest.json"], "#joinTableParam([II)V")["reasons"]:
            if r["code"] == dumps5.SAW:
                r["line"] = line

    def fresh_join(d):
        for who in ("control", "mutant"):
            for n in dumps5.nodes(method(d[JOIN][who][".ir.json"], "#joinTwoTables(I)V")["body"]):
                if n.get("k") == "assign" and n["value"].get("place", {}).get("k") == "static":
                    n["value"] = {"k": "newarray", "type": "[I", "length": {"k": "const", "type": "I", "value": "4"}}

    def edit_join(fn):
        d = copy.deepcopy(jdata)
        fn(d)
        return d
    plants += [
        ("W8 joinTableParam's gained code at its check.nonnull's line", edit_join(moved_line), MERGE, "joinTableParam"),
        ("W9 joinTwoTables's tables new arrays", edit_join(fresh_join), MERGE, "joinTwoTables"),
    ]
    for name, d, entry, who in plants:
        n, out, _ = judge(d, entry)
        lines = [x for x in out.split("\n") if x.startswith("FAIL ") and who in x and "not the bug's direction" in x]
        if not lines:
            fail(f"{name}: not caught ({n} failure(s)):\n{out}")
        else:
            first = lines[0][5:]
            print(f"ok   {name}: caught, {len(lines)} line(s), first: {first[first.find(' ') + 1:]}")
    print(f"sawplants5: K1, K2, K3 and {len(plants)} plants, {fails} failure(s)")
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
