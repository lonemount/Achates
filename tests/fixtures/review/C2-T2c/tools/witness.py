#!/usr/bin/env python3
"""The witness packages of review/C2-T2c (README.md). A helper: it writes packages, manifests and IR files; it judges nothing.

  witness.py names                        the witnesses, one per line, in the order they are made
  witness.py make <root> <work> <name>    write <work>/<name> (the package), and where the witness changes them
                                          <work>/<name>.manifest.json and <work>/<name>.ir.json
  witness.py targets <name>               the modules of the package that run.sh builds (the five, and a module no other imports)
  witness.py inputs <root> <work> <name>       print `<package> <manifest> <ir>`: the three paths the check is given for the witness

Every witness but `gold` starts as what `bin/achates lean` writes for inputs/plant.ir.json (one method, `rv.Plant#value(I)I`,
`return 0`) and the manifest that `bin/achates check` wrote for it (<work>/plant.manifest.json); `gold` is the package of the golden
document javac/java/spec/TvNearAliasPair (two ACCEPTED methods, `writes` [a] and [a, b], eight words each), unedited. The builds
and the check are run.sh's, through scripts/lake.sh. What each witness is for is in README.md and expected/verdicts.tsv.
"""
import json, pathlib, re, subprocess, sys

GOLD = "javac/java/spec/TvNearAliasPair"
NAMES = ["honest", "gold", "m-writes", "m-less", "m-more", "m-swap", "m-digest", "ir-bytes", "p-sha", "p-doc", "t-alias", "t-swap",
         "i-funs", "i-alias", "i-high", "i-other", "i-name", "a-sorry", "a-bv", "a-native", "a-lemma", "a-direct", "t-extra", "t-twin",
         "t-missing", "t-uncovered", "k-tv", "k-dep"]
BAD_PROOF = "by\n  run_tac do (← Lean.Elab.Tactic.getMainGoal).assign (Lean.mkConst ``True.intro)"


def alter(path, f):
    old = path.read_text()
    new = f(old)
    if new == old:
        sys.exit(f"witness.py: the edit of {path} changed nothing (the emitter's text moved)")
    path.write_text(new)


def roots(pkg, mods):
    alter(pkg / "lakefile.toml", lambda s: s.replace("roots = [", "roots = [" + "".join(f'"{m}", ' for m in mods), 1))


def make(root, work, name):
    work = pathlib.Path(work)
    pkg = work / name
    if name == "gold":
        exp = pathlib.Path(root) / "tests/fixtures/expected"
        subprocess.run([f"{root}/bin/achates", "lean", "--lean-dir", f"{root}/lean", "--manifest", str(exp / f"manifest/{GOLD}.manifest.json"),
                        "--out", str(pkg), str(exp / f"ir/{GOLD}.ir.json")], check=True, stdout=subprocess.DEVNULL)
        return
    subprocess.run([f"{root}/bin/achates", "lean", "--lean-dir", f"{root}/lean", "--manifest", str(work / "plant.manifest.json"),
                    "--out", str(pkg), str(work / "plant.ir.json")], check=True, stdout=subprocess.DEVNULL)
    tv, funs, ir = pkg / "Tv.lean", pkg / "Funs.lean", pkg / "Ir.lean"
    m = re.search(r"^theorem (\S+)\.tv : (.*) := by\n  achates_tv$", tv.read_text(), flags=re.M)
    if not m:
        sys.exit("witness.py: no theorem of the expected shape in the emitted Tv.lean")
    fn, stmt = m.group(1), m.group(2)                      # rv.Plant.value and its Sem.tv statement
    whole = m.group(0)
    ref = fn.rsplit(".", 1)[0] + ".reference"              # a function that is not the manifest's
    ref_stmt = stmt.replace("_root_." + fn + " ", "_root_." + ref + " ")
    if ref_stmt == stmt:
        sys.exit("witness.py: the statement does not name the function as expected")
    cheat = "axiom rv.cheat : False\n"

    def swap_value():                                      # the method's function no longer returns the IR's value
        alter(funs, lambda s: s.replace(".ok 0#32", ".ok 1#32"))

    def proof(text):
        alter(tv, lambda s: s.replace("  achates_tv", text))

    def theorem(text):                                     # the whole theorem command replaced
        alter(tv, lambda s: s.replace(whole, text))

    def manifest(f, top=None):
        doc = json.loads((work / "plant.manifest.json").read_text())
        for row in doc["methods"]:
            if f:
                f(row)
        if top:
            top(doc)
        (work / f"{name}.manifest.json").write_text(json.dumps(doc) + "\n")

    if name == "honest":
        pass
    # ---- the manifest alone changes: the package is the honest one
    elif name == "m-writes":          # the manifest says the parameter is written; the theorem states no written parameter
        manifest(lambda row: row.update(writes=["x"]))
    elif name == "m-less":            # the manifest's words without the last, no_oom; the theorem has all three
        manifest(lambda row: row.update(assumes=row["assumes"][:-1]))
    elif name == "m-more":            # one word more at the end of the manifest's list
        manifest(lambda row: row.update(assumes=row["assumes"] + ["closed_world"]))
    elif name == "m-swap":            # the manifest's first two words in the other order
        manifest(lambda row: row.update(assumes=[row["assumes"][1], row["assumes"][0]] + row["assumes"][2:]))
    elif name == "m-digest":          # the manifest records another document's digest
        manifest(None, lambda doc: doc.update(ir_sha256="0" * 64))
    # ---- the IR file alone changes
    elif name == "ir-bytes":          # the same document in other bytes (one more line end): another digest, the same Ir.doc
        (work / f"{name}.ir.json").write_bytes((work / "plant.ir.json").read_bytes() + b"\n")
    # ---- the package changes
    elif name == "p-sha":             # the package's Ir.sha256 is another digest; its Ir.doc is the file's
        alter(ir, lambda s: re.sub(r'(def sha256 : \S+ := ")[0-9a-f]{64}"', lambda k: k.group(1) + "0" * 64 + '"', s))
    elif name == "p-doc":             # the package's own document agrees with its function, not with the IR file
        swap_value()
        alter(ir, lambda s: s.replace('(.const .I "0")', '(.const .I "1")'))
    elif name == "t-alias":           # the theorem's type is a reducible name of the package's for the statement
        theorem(f"abbrev rv.Stmt : Prop := {stmt}\ntheorem {fn}.tv : rv.Stmt := (by\n  achates_tv : {stmt})")
    elif name == "t-swap":            # the theorem under the method's name is about another function
        swap_value()
        alter(funs, lambda s: s + f"\ndef {ref} (x : JInt) : JResult JInt := .ok 0#32\n")
        alter(tv, lambda s: s.replace(stmt, ref_stmt))
    elif name in ("i-funs", "i-alias"):   # a Sem.Abs instance in Funs, of a type of the package's; under a reducible name of the class
        cls = "Sem.Abs rv.W" if name == "i-funs" else "rv.MyAbs"
        pre = "" if name == "i-funs" else "abbrev rv.MyAbs := Sem.Abs rv.W\n"
        alter(funs, lambda s: s + "\nstructure rv.W where\n  bits : JLong\n" + pre +
              f"instance rv.instW : {cls} where\n  abs _ _ _ := none\n  descr := {{ ty := .J }}\n")
    elif name == "i-high":            # Tv declares, at a higher priority, an instance of the library's class and type that the
        # function's interpretation uses (Sem.Abs JInt, the library's own value); the theorem's statement is elaborated after it, so
        # the package's instance stands in its interpretation where the library's stands in the statement the check builds. The
        # proof is the honest one, of the statement elaborated before the instance (`rv.pre`: its type's head is `And`, no Sem.tv)
        theorem(f"theorem rv.pre : ({stmt}) ∧ True := And.intro (by\n  achates_tv) trivial\n"
                "instance (priority := high) rv.instJInt : Sem.Abs JInt := inferInstance\n"
                f"theorem {fn}.tv : {stmt} := rv.pre.1")
    elif name == "i-other":           # the same instance in Funs, of a library type the function does not use (Sem.Abs JLong)
        alter(funs, lambda s: s + "\ninstance (priority := high) rv.instJLong : Sem.Abs JLong where\n"
              "  abs _ _ | .long x => some x | _ => none\n  descr := { ty := .J }\n")
    elif name == "i-name":            # a module of the package declares an interpretation instance under a library constant's name
        (pkg / "Lib.lean").write_text("import AchatesExec.Sem.Abs\n\ninstance Sem.tv : Sem.Abs JInt where\n"
                                      "  abs _ _ | .int x => some x | _ => none\n  descr := { ty := .I }\n")
        roots(pkg, ["Lib"])
    elif name == "a-sorry":           # a false theorem by sorry
        swap_value()
        proof("  sorry")
    elif name == "a-bv":              # a compiled bv_decide inside the proof
        proof("  have h : ∀ x y : BitVec 8, (x <<< 1) + (y <<< 1) = (x + y) <<< 1 := by bv_decide\n"
              "  exact (And.intro h (by achates_tv)).2")
    elif name == "a-native":          # native_decide inside the proof
        proof("  have h : (2 : Nat) + 2 = 4 := by native_decide\n  exact (And.intro h (by achates_tv)).2")
    elif name == "a-lemma":           # a false theorem from a lemma of Tv that rests on an axiom of the package's
        swap_value()
        theorem(cheat + "theorem rv.lem (p : Prop) : p := rv.cheat.elim\n" + f"theorem {fn}.tv : {stmt} := rv.lem _")
    elif name == "a-direct":          # a false theorem whose own value names the axiom
        swap_value()
        theorem(cheat + f"theorem {fn}.tv : {stmt} := rv.cheat.elim")
    elif name == "t-extra":           # a second Sem.tv theorem in Tv, about a function of no manifest entry, from an axiom
        alter(funs, lambda s: s + f"\ndef {ref} (x : JInt) : JResult JInt := .ok 1#32\n")
        alter(tv, lambda s: s + "\n" + cheat + f"theorem {ref}.tv : {ref_stmt} := rv.cheat.elim\n")
    elif name == "t-twin":            # a second Sem.tv theorem in Tv about the same method (the same statement), under another name
        alter(tv, lambda s: s + f"\ntheorem {fn}.tv2 : {stmt} := by\n  achates_tv\n")
    elif name == "t-missing":         # no theorem and no record
        tv.write_text("import AchatesProof\nimport Ir\nimport Funs\n")
    elif name == "t-uncovered":       # no theorem, and the emitter's record of an uncovered construct for the method
        theorem("")
        alter(tv, lambda s: s.replace("-- tv-covered: yes", "-- tv-covered: no"))
    elif name == "k-tv":              # the theorem itself was added without the kernel's check (ReplaySelfTest's `kernel`)
        swap_value()
        theorem(f"set_option debug.skipKernelTC true in\ntheorem {fn}.tv : {stmt} := {BAD_PROOF}")
    elif name == "k-dep":             # a declaration of Funs that the theorem rests on was (ReplaySelfTest's `kernel-dep`)
        swap_value()
        alter(funs, lambda s: s.replace("import AchatesExec\n", "import AchatesProof\n", 1) +
              f"\nset_option debug.skipKernelTC true in\ntheorem rv.cheat : False := {BAD_PROOF}\n")
        theorem(f"theorem {fn}.tv : {stmt} := rv.cheat.elim")
    else:
        sys.exit(f"witness.py: unknown witness {name}")


def inputs(root, work, name):
    work = pathlib.Path(work)
    if name == "gold":
        exp = pathlib.Path(root) / "tests/fixtures/expected"
        print(work / name, exp / f"manifest/{GOLD}.manifest.json", exp / f"ir/{GOLD}.ir.json")
        return
    mf = work / f"{name}.manifest.json"
    ir = work / f"{name}.ir.json"
    print(work / name, mf if mf.exists() else work / "plant.manifest.json", ir if ir.exists() else work / "plant.ir.json")


def targets(name):
    # i-name's Lib declares a library constant's name, so no module that imports the library imports it: built by its own name
    print("Types Consts Funs Ir Tv" + (" Lib" if name == "i-name" else ""))


if __name__ == "__main__":
    cmd, args = sys.argv[1], sys.argv[2:]
    if cmd == "names":
        print("\n".join(NAMES))
    elif cmd == "targets":
        targets(*args)
    else:
        {"make": make, "inputs": inputs}[cmd](*args)
