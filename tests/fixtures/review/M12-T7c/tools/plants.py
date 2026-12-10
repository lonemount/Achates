#!/usr/bin/env python3
"""The plants of the review set (README.md). A helper: it writes packages and manifests, it judges nothing.

  plants.py edit <package> <name>            edit a package that `achates lean` wrote, in place (the plant <name>)
  plants.py manifest <in> <out> <name>       write the manifest <in> with the plant <name> in every entry
  plants.py expect <manifest> <Tv.lean>      print the summary line an honest package must get

A package plant is what a wrong emitter would write: tools/emitter.sh runs the real `achates lean` and then `edit`.
`swap`, `instance`, `missing`, `empty` and the four `mis…` forms are for the package of inputs/plant.ir.json;
`bvdecide`, `native` and `sidecert` are for any package with a theorem, `row` for one with an uncovered method.
"""
import json, pathlib, re, sys


def alter(path, f):
    old = path.read_text()
    new = f(old)
    if new == old:
        sys.exit(f"plants.py: the edit of {path} changed nothing (the emitter's text moved)")
    path.write_text(new)


def edit(pkg, name):
    pkg = pathlib.Path(pkg)
    tv, funs, ir = pkg / "Tv.lean", pkg / "Funs.lean", pkg / "Ir.lean"
    head = "".join(l for l in tv.read_text().splitlines(True) if l.startswith("import "))

    def proof(text):                                   # the first theorem's proof
        alter(tv, lambda s: s.replace("  achates_tv", text, 1))

    if name == "honest":
        return
    if name in ("swap", "instance", "missing", "empty", "misthm", "misdef", "misforall", "mismdata"):
        m = re.search(r"^theorem (\S+)\.tv : (.*) := by\n  achates_tv$", tv.read_text(), flags=re.M)
        if not m:
            sys.exit("plants.py: no theorem of the expected shape in the emitted Tv.lean")
        fn, stmt = m.group(1), m.group(2)
        ref = fn.rsplit(".", 1)[0] + ".reference"      # a function that is not the manifest's
    if name == "swap":                 # P1 and `binding`: the method's function returns 1 (the IR returns 0); the
        ref_stmt = stmt.replace("_root_." + fn + " ", "_root_." + ref + " ")   # theorem is about another function
        if ref_stmt == stmt:
            sys.exit("plants.py: the statement does not name the function as expected")
        alter(funs, lambda s: s.replace(".ok 0#32", ".ok 1#32"))
        alter(funs, lambda s: s + f"\ndef {ref} (x : JInt) : JResult JInt := .ok 0#32\n")
        alter(tv, lambda s: s.replace(stmt, ref_stmt))
    elif name == "instance":           # P2: a Sem.Abs instance in Funs
        alter(funs, lambda s: s + "\nstructure rv.W where\n  bits : JLong\n"
              "instance rv.instW : Sem.Abs rv.W where\n  abs _ _ _ := none\n  descr := { ty := .J }\n")
    elif name == "bvdecide":           # P4 and the second opinion's `native`: a bv_decide certificate under a tv proof
        proof("  have h : ∀ x y : BitVec 8, (x <<< 1) + (y <<< 1) = (x + y) <<< 1 := by bv_decide\n"
              "  exact (And.intro h (by achates_tv)).2")
    elif name == "native":             # native_decide under a tv proof
        proof("  have h : (2 : Nat) + 2 = 4 := by native_decide\n  exact (And.intro h (by achates_tv)).2")
    elif name in ("missing", "empty"): # the second opinion's `missing` and `empty`
        tv.write_text(head)
        if name == "empty":
            alter(ir, lambda s: s.split("\ndef entries :")[0] +
                  "\ndef entries : List (String × List Nat × List Sem.Word) := []\nend Ir\n")
    elif name in ("misthm", "misdef", "misforall", "mismdata"):   # the method's Sem.tv statement proved in Funs, four forms
        decl = {"misthm": f"theorem {fn}.tv : {stmt} := by\n  achates_tv",
                "misdef": f"def {fn}.tv : {stmt} := by\n  achates_tv",
                "misforall": f"theorem {fn}.tv (_ : Unit) : {stmt} := by\n  achates_tv",
                "mismdata": f"theorem {fn}.tv : no_index ({stmt}) := by\n  achates_tv"}[name]
        tv.write_text(head)
        alter(funs, lambda s: "import AchatesProof\nimport Ir\n" + s + "\nset_option maxRecDepth 16384\n" + decl + "\n")
        alter(tv, lambda s: s.replace("import Ir\n", "", 1))
    elif name == "sidecert":           # a definition in Tv (no Sem.tv theorem, no statement) on a bv_decide certificate
        alter(tv, lambda s: s + "\ndef rv.side : Nat :=\n"
              "  have _h : ∀ x y : BitVec 8, (x <<< 1) + (y <<< 1) = (x + y) <<< 1 := by bv_decide\n  0\n")
    elif name == "row":                # the Ir.entries row of the first uncovered method loses its last word (no_oom)
        m = re.search(r'^-- tv-method: ("(?:[^"\\\\]|\\\\.)*")\n-- tv-kinds: .*\n-- tv-covered: no$', tv.read_text(), flags=re.M)
        if not m:
            sys.exit("plants.py: the package has no uncovered method")
        key = "(" + m.group(1) + ", "

        def drop(s):
            lines = s.splitlines(True)
            hits = [i for i, l in enumerate(lines) if key in l and l.rstrip().endswith(", .noOom])]")]
            if len(hits) != 1:
                sys.exit("plants.py: no single Ir.entries row of the uncovered method ends in no_oom")
            i = hits[0]
            lines[i] = lines[i].rstrip()[:-len(", .noOom])]")] + "])]\n"
            return "".join(lines)
        alter(ir, drop)
    else:
        sys.exit(f"plants.py: unknown plant {name}")


def manifest(src, out, name):
    doc = json.loads(pathlib.Path(src).read_text())
    change = {"manifest": lambda row: row.update(lean=row["lean"].rsplit(".", 1)[0] + ".another"),
              "words": lambda row: row.update(assumes=[]),
              "writes": lambda row: row.update(writes=["x"])}[name]
    for row in doc["methods"]:
        change(row)
    pathlib.Path(out).write_text(json.dumps(doc) + "\n")


def expect(manifest_file, tv):
    accepted = sum(1 for row in json.loads(pathlib.Path(manifest_file).read_text())["methods"] if row["status"] == "ACCEPTED")
    uncovered = len(re.findall(r"^-- tv-covered: no$", pathlib.Path(tv).read_text(), flags=re.M))
    print(f"tv-check: {accepted} accepted, {accepted - uncovered} validated, {uncovered} uncovered")


if __name__ == "__main__":
    cmd, args = sys.argv[1], sys.argv[2:]
    {"edit": edit, "manifest": manifest, "expect": expect}[cmd](*args)
