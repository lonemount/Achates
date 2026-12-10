import AchatesProof.Scan

/-! M8-T5l review: `Scan.importClosure` over in-memory headers. Every import's root is judged in every suite module
of the closure, at its own file, line and column, in each import form of the pinned grammar; a cycle anywhere in the
suite closure and a missing suite module are refused; only non-suite imports of the four roots are collected, once;
bodies are never read as commands. Builds with no message. -/

namespace ReviewM8T5l.Closure
open Lean Elab Command AchatesProof.Scan

/-- In-memory suite: file path = module name; `entry` is scanned. Counts header reads. -/
private def closureOf (files : Array (Name × String)) (entry : Name) : IO (ImportClosure × Nat) := do
  let reads ← IO.mkRef 0
  let suite := files.map fun (n, _) => (n, System.FilePath.mk n.toString)
  let readFile := fun (p : System.FilePath) => do
    reads.modify (· + 1)
    let some (_, text) := files.find? (fun (n, _) => n.toString == p.toString)
      | throw <| IO.userError s!"unexpected read {p}"
    pure text
  let c ← importClosure suite (System.FilePath.mk entry.toString) readFile
  return (c, ← reads.get)

private def desc (c : ImportClosure) : String :=
  s!"{c.refusals.map toString} / {c.imports.map (·.module)}"

private def expectRefusal (c : ImportClosure) (p : Refusal → Bool) (what : String) : CommandElabM Unit := do
  unless c.refusals.any p do throwError "{what}: {desc c}"

-- diamond: A → B, C; B → D; C → D. No refusal; non-suite imports collected once; D read once
#guard_msgs in
run_cmd do
  let (c, n) ← liftIO <| closureOf #[
    (`ProofRegression.A, "import ProofRegression.B\nimport ProofRegression.C\n"),
    (`ProofRegression.B, "import ProofRegression.D\nimport AchatesExec\n"),
    (`ProofRegression.C, "import ProofRegression.D\nimport AchatesExec\n"),
    (`ProofRegression.D, "import AchatesProof\n")] `ProofRegression.A
  unless c.refusals.isEmpty do throwError "diamond refused: {desc c}"
  unless (c.imports.filter (·.module == `AchatesExec)).size == 1 &&
      c.imports.any (·.module == `AchatesProof) do throwError "diamond imports: {desc c}"
  unless n == 4 do throwError "diamond read {n} headers"

-- three-cycle through the entry
#guard_msgs in
run_cmd do
  let (c, _) ← liftIO <| closureOf #[
    (`ProofRegression.A, "import ProofRegression.B\n"),
    (`ProofRegression.B, "import ProofRegression.C\n"),
    (`ProofRegression.C, "import ProofRegression.A\n")] `ProofRegression.A
  expectRefusal c (·.subject == "import cycle at ProofRegression.A") "3-cycle"

-- self import
#guard_msgs in
run_cmd do
  let (c, _) ← liftIO <| closureOf #[(`ProofRegression.A, "import AchatesExec\nimport ProofRegression.A\n")] `ProofRegression.A
  expectRefusal c (fun r => r.subject == "import cycle at ProofRegression.A" && r.line == 2 && r.column == 7) "self import"

-- a cycle below the entry, not through it
#guard_msgs in
run_cmd do
  let (c, _) ← liftIO <| closureOf #[
    (`ProofRegression.A, "import ProofRegression.B\n"),
    (`ProofRegression.B, "import ProofRegression.C\n"),
    (`ProofRegression.C, "import ProofRegression.B\n")] `ProofRegression.A
  expectRefusal c (fun r => r.subject == "import cycle at ProofRegression.B" && r.file.toString == "ProofRegression.C") "inner cycle"

-- a cycle reached second, after a finished sibling
#guard_msgs in
run_cmd do
  let (c, _) ← liftIO <| closureOf #[
    (`ProofRegression.A, "import ProofRegression.D\nimport ProofRegression.B\n"),
    (`ProofRegression.D, "import AchatesExec\n"),
    (`ProofRegression.B, "import ProofRegression.D\nimport ProofRegression.C\n"),
    (`ProofRegression.C, "import ProofRegression.B\n")] `ProofRegression.A
  expectRefusal c (·.subject == "import cycle at ProofRegression.B") "cycle after sibling"

-- quoted module names are the same modules: traversal reaches B and its bad root
#guard_msgs in
run_cmd do
  let (c, _) ← liftIO <| closureOf #[
    (`ProofRegression.A, "import «ProofRegression».«B»\n"),
    (`ProofRegression.B, "import «Lean».Elab\n")] `ProofRegression.A
  expectRefusal c (fun r => r.subject == "Lean.Elab" && r.list == "admittedImportRoots" &&
    r.file.toString == "ProofRegression.B" && r.line == 1 && r.column == 7) "quoted names"
  unless c.imports.all (·.module.getRoot != `Lean) do throwError "Lean collected: {desc c}"

-- two levels down: a refused root and a missing suite module, each with its file and position
#guard_msgs in
run_cmd do
  let (c, _) ← liftIO <| closureOf #[
    (`ProofRegression.A, "import ProofRegression.B\n"),
    (`ProofRegression.B, "import ProofRegression.C\n"),
    (`ProofRegression.C, "import AchatesExec\n\nimport Std.Data\nimport ProofRegression.Gone\n")] `ProofRegression.A
  expectRefusal c (fun r => r.subject == "Std.Data" && r.file.toString == "ProofRegression.C" && r.line == 3 && r.column == 7) "Std"
  expectRefusal c (fun r => r.subject == "missing suite import ProofRegression.Gone" && r.file.toString == "ProofRegression.C" && r.line == 4) "missing nested"

-- roots outside the four, in every import form of the pinned grammar
#guard_msgs in
run_cmd do
  for (src, root, col) in [("import Lake\n", "Lake", 7), ("import Lean.Elab.Frontend\n", "Lean.Elab.Frontend", 7),
      ("module\n\npublic import Lean\n", "Lean", 14), ("module\n\nmeta import Lean\n", "Lean", 12),
      ("module\n\nimport all Lean\n", "Lean", 11), ("module\n\npublic meta import all Lean\n", "Lean", 23)] do
    let (c, _) ← liftIO <| closureOf #[(`ProofRegression.A, src)] `ProofRegression.A
    expectRefusal c (fun r => r.subject == root && r.list == "admittedImportRoots" && r.column == col) s!"form {src}"
    unless c.imports.all (fun i => admittedImportRoots.contains i.module.getRoot) do throwError "collected: {desc c}"

-- admitted roots: Init's own submodules and the library
#guard_msgs in
run_cmd do
  let (c, _) ← liftIO <| closureOf #[(`ProofRegression.A, "import Init.Data.BitVec\nimport AchatesProof.Templates\nimport ProofRegression\n"),
    (`ProofRegression, "import AchatesExec\n")] `ProofRegression.A
  unless c.refusals.isEmpty do throwError "admitted roots refused: {desc c}"

-- a header parse error in a dependency, with that dependency's file
#guard_msgs in
run_cmd do
  let (c, _) ← liftIO <| closureOf #[(`ProofRegression.A, "import ProofRegression.B\n"),
    (`ProofRegression.B, "import AchatesExec\nimport\n")] `ProofRegression.A
  expectRefusal c (fun r => r.list == "Lean parser/scope" && r.file.toString == "ProofRegression.B") "dep parse error"

-- bodies are never read as commands: a body that would log is inert
#guard_msgs in
run_cmd do
  let (c, _) ← liftIO <| closureOf #[(`ProofRegression.A, "import ProofRegression.B\n#eval IO.println \"REVIEW_M8T5L_BODY\"\n"),
    (`ProofRegression.B, "import AchatesExec\n#eval IO.println \"REVIEW_M8T5L_BODY\"\n")] `ProofRegression.A
  unless c.refusals.isEmpty do throwError "header-only closure refused a body: {desc c}"

end ReviewM8T5l.Closure
