#!/usr/bin/env python3
"""The plant packages of the review set (README.md). A helper: it writes packages, it judges nothing.

  plants.py make <root> <work> <name>     write <work>/<name> (and, for a manifest plant, <work>/<name>.manifest.json)
  plants.py trim <work> <name>            after the build of `typesolean`: take the extra class out of Types.lean
  plants.py expect <manifest> <Tv.lean>   print the summary line an honest package must get

Every package starts as what `bin/achates lean` writes for inputs/plant.ir.json and the manifest that
`bin/achates check` wrote for it (<work>/plant.manifest.json); a plant is that package with the edits below.
The builds and the check are run.sh's, through scripts/lake.sh.
"""
import json, pathlib, re, subprocess, sys


def alter(path, f):
    old = path.read_text()
    new = f(old)
    if new == old:
        sys.exit(f"plants.py: the edit of {path} changed nothing (the emitter's text moved)")
    path.write_text(new)


def roots(pkg, mods):
    alter(pkg / "lakefile.toml", lambda s: s.replace("roots = [", "roots = [" + "".join(f'"{m}", ' for m in mods), 1))


def make(root, work, name):
    work = pathlib.Path(work)
    pkg = work / name
    subprocess.run([f"{root}/bin/achates", "lean", "--lean-dir", f"{root}/lean", "--manifest", str(work / "plant.manifest.json"),
                    "--out", str(pkg), str(work / "plant.ir.json")], check=True, stdout=subprocess.DEVNULL)
    tv, funs, types, ir = pkg / "Tv.lean", pkg / "Funs.lean", pkg / "Types.lean", pkg / "Ir.lean"
    m = re.search(r"^theorem (\S+)\.tv : (.*) := by\n  achates_tv$", tv.read_text(), flags=re.M)
    if not m:
        sys.exit("plants.py: no theorem of the expected shape in the emitted Tv.lean")
    fn, stmt = m.group(1), m.group(2)                      # rv.Plant.value and its Sem.tv statement
    ref = fn.rsplit(".", 1)[0] + ".reference"              # a function that is not the manifest's
    ref_stmt = stmt.replace("_root_." + fn + " ", "_root_." + ref + " ")
    if ref_stmt == stmt:
        sys.exit("plants.py: the statement does not name the function as expected")
    wrong = f"\ndef {ref} (x : JInt) : JResult JInt := .ok 1#32\n"   # returns 1; the IR returns 0
    cheat = "axiom rv.cheat : False\n"
    head = "import AchatesProof\nimport Ir\nimport Funs\n"

    def swap_value():                                      # the method's function no longer returns the IR's value
        alter(funs, lambda s: s.replace(".ok 0#32", ".ok 1#32"))

    def proof(text):
        alter(tv, lambda s: s.replace("  achates_tv", text))

    def tv_imports(mod):
        alter(tv, lambda s: s.replace("import Funs\n", f"import Funs\nimport {mod}\n", 1))

    def manifest(f):
        doc = json.loads((work / "plant.manifest.json").read_text())
        for row in doc["methods"]:
            f(row)
        (work / f"{name}.manifest.json").write_text(json.dumps(doc) + "\n")

    if name == "honest":
        pass
    elif name == "helper":            # the twin of `shadow`: a module of the package's own that Tv imports and uses
        (pkg / "Helper").mkdir()
        (pkg / "Helper" / "Lemma.lean").write_text("theorem Helper.same (p : Prop) (h : p) : p := h\n")
        tv_imports("Helper.Lemma")
        proof("  exact Helper.same _ (by achates_tv)")
        roots(pkg, ["Helper.Lemma"])
    elif name == "shadow":            # F1: a module of the package named as a module of the library's build
        swap_value()
        (pkg / "Conformance").mkdir()
        (pkg / "Conformance" / "Main.lean").write_text("axiom Conformance.okInt : False\n")
        tv_imports("Conformance.Main")
        proof("  exact Conformance.okInt.elim")
        roots(pkg, ["Conformance.Main"])
    elif name == "extra":             # F3: a second Sem.tv theorem in Tv, of no manifest entry
        alter(funs, lambda s: s + wrong)
        alter(tv, lambda s: s + "\n" + cheat + f"theorem {ref}.tv : {ref_stmt} := rv.cheat.elim\n")
    elif name in ("misdef", "misaxiom", "mismdata", "misforall", "misalias"):   # F4: Sem.tv outside Tv, five forms
        alter(funs, lambda s: s + wrong)
        decl = {
            "misdef": f"set_option linter.defProp false\ndef {ref}.tv : {ref_stmt} := rv.cheat.elim",
            "misaxiom": f"axiom {ref}.tv : {ref_stmt}",
            "mismdata": f"theorem {ref}.tv : no_index ({ref_stmt}) := rv.cheat.elim",
            "misforall": f"theorem {ref}.tv (_ : Unit) : {ref_stmt} := rv.cheat.elim",
            "misalias": f"abbrev rv.Stmt : Prop := {ref_stmt}\ntheorem {ref}.tv : rv.Stmt := rv.cheat.elim",
        }[name]
        (pkg / "Extra.lean").write_text(head + cheat + decl + "\n")
        tv_imports("Extra")
        roots(pkg, ["Extra"])
    elif name in ("instance", "alias"):   # P2's form, and F5: the same instance under a reducible name of the class
        cls = "Sem.Abs rv.W" if name == "instance" else "rv.MyAbs"
        pre = "" if name == "instance" else "abbrev rv.MyAbs := Sem.Abs rv.W\n"
        alter(funs, lambda s: s + "\nstructure rv.W where\n  bits : JLong\n" + pre +
              f"instance rv.instW : {cls} where\n  abs _ _ _ := none\n  descr := {{ ty := .J }}\n")
    elif name == "swap":              # P1 and `binding`: the theorem is about another function than the manifest's
        swap_value()
        alter(funs, lambda s: s + f"\ndef {ref} (x : JInt) : JResult JInt := .ok 0#32\n")
        alter(tv, lambda s: s.replace(stmt, ref_stmt))
    elif name == "doc":               # F1 (d): the package's own document agrees with its function, not with the IR file
        swap_value()
        alter(ir, lambda s: s.replace('(.const .I "0")', '(.const .I "1")'))
    elif name == "bvdecide":          # P4
        proof("  have h : ∀ x y : BitVec 8, (x <<< 1) + (y <<< 1) = (x + y) <<< 1 := by bv_decide\n"
              "  exact (And.intro h (by achates_tv)).2")
    elif name == "native":
        proof("  have h : (2 : Nat) + 2 = 4 := by native_decide\n  exact (And.intro h (by achates_tv)).2")
    elif name == "sorry":
        swap_value()
        proof("  sorry")
    elif name in ("missing", "empty"):
        tv.write_text(head)
        if name == "empty":
            alter(ir, lambda s: s.split("\ndef entries :")[0] +
                  "\ndef entries : List (String × List Nat × List Sem.Word) := []\nend Ir\n")
    elif name == "manifest":
        manifest(lambda row: row.update(lean=fn.rsplit(".", 1)[0] + ".another"))
    elif name == "words":
        manifest(lambda row: row.update(assumes=[]))
    elif name == "writes":
        manifest(lambda row: row.update(writes=["x"]))
    elif name == "typesolean":        # the package's Types product holds a class that its Types.lean does not (after `trim`)
        alter(types, lambda s: s + '\nachates_class "rv.Box" rv.Box ("value" : JInt)\n')
    else:
        sys.exit(f"plants.py: unknown plant {name}")


def trim(work, name):
    alter(pathlib.Path(work) / name / "Types.lean", lambda s: "".join(l for l in s.splitlines(True) if "achates_class" not in l))


def expect(manifest, tv):
    accepted = sum(1 for row in json.loads(pathlib.Path(manifest).read_text())["methods"] if row["status"] == "ACCEPTED")
    uncovered = len(re.findall(r"^-- tv-covered: no$", pathlib.Path(tv).read_text(), flags=re.M))
    print(f"tv-check: {accepted} accepted, {accepted - uncovered} validated, {uncovered} uncovered")


if __name__ == "__main__":
    cmd, args = sys.argv[1], sys.argv[2:]
    {"make": make, "trim": trim, "expect": expect}[cmd](*args)
