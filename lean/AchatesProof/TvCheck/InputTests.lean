import AchatesProof.TvCheck.Check

/-! Boundary regressions: no overwritten method sets, including escaped keys;
manifest names use Lean's identifier grammar, including quoted components. -/
open AchatesProof.TvCheck

#guard (StrictJson.parse "{\"methods\":[],\"methods\":[]}").toOption.isNone
#guard (StrictJson.parse "{\"nested\":[{\"a\":1,\"\\u0061\":2}]}").toOption.isNone
#guard (StrictJson.parse "{\"nested\":[{\"a\":1},{\"a\":2}],\"ok\":true}").isOk
#guard (StrictJson.parse "{\"methods\":[]} trailing").toOption.isNone

open Lean Elab Command in
run_cmd do
  let env ← getEnv
  let quoted ← liftIO <| methodName env {
    id := "p.C#match()I", lean := "p.C.«match»", writes := [], words := [] }
  unless quoted == (`p.C ++ Name.mkSimple "match") do
    throwError "quoted manifest name was not parsed as the method's Lean name"
  let mut rejected := false
  try
    let _ ← liftIO <| methodName env {
      id := "p.C#value()I", lean := "p.C.value + 1", writes := [], words := [] }
  catch _ => rejected := true
  unless rejected do throwError "a manifest expression was accepted as a constant name"
  liftIO <| admitModuleName env `ProofRegression.Models.java.tricky.AlgoAdler.Types
  let injected := Name.str .anonymous "Bad»\n#eval IO.Process.exit 0\n"
  let mut moduleRejected := false
  try
    liftIO <| admitModuleName env (injected ++ `Types)
  catch _ => moduleRejected := true
  unless moduleRejected do throwError "a module name injected a command into stage source"

open Lean Elab Command in
run_cmd do
  let env ← getEnv
  let classes : NameSet := ({} : NameSet).insert (`p.C ++ Name.mkSimple "#T")
  for source in [
      "def p.C.«#zero» : _root_.p.C.«#T» := {}",
      "def p.C.«#zero» : p.C.«#T» := { x := 0#32, y := (_root_.Option.none) }",
      "achates_class \"p.C\" p.C (\"x\" : _root_.JArrayRef (_root_.JArrayRef _root_.JInt))",
      "achates_class \"p.C\" p.C (\"x\" : JInt, _root_.Bool.true, _root_.Bool.false)"] do
    let .ok stx := Parser.runParserCategory env `command source
      | throwError "honest Types command did not parse: {source}"
    unless admittedTypeCommand classes stx do
      throwError "honest Types command was refused: {source}"
  for source in [
      "def p.zero : _root_.p.C := {}",
      "def p.zero : p.C := { x := 0#32, y := (_root_.Option.none), z := f 0 }",
      "def p.C.other : p.C.«#T» := {}",
      "def p.D.«#zero» : p.C.«#T» := {}",
      "def p.C.«#zero» : p.D.«#T» := {}",
      "/-! module documentation -/",
      "achates_class \"p.C\" p.C (\"x\" : (by exact JInt))",
      "achates_class \"p.C\" p.C (\"x\" : (let T := JInt; T))",
      "achates_class \"p.C\" p.C (\"x\" : (fun T => T) JInt)",
      "achates_class \"p.C\" p.C (\"x\" : JInt × JInt)",
      "@[simp] def p.C.«#zero» : p.C.«#T» := {}", "private def p.C.«#zero» : p.C.«#T» := {}",
      "noncomputable def p.C.«#zero» : p.C.«#T» := {}", "def p.C.«#zero».{u} : p.C.«#T» := {}",
      "def p.C.«#zero» (x : Nat) : p.C.«#T» := {}", "def p.C.«#zero» : p.D := {}",
      "def p.C.«#zero» : p.C.«#T» := {} where x := 0", "def p.C.«#zero» : p.C.«#T» where x := 0",
      "def p.C.«#zero» : p.C.«#T» := { x := by exact 0 }",
      "def p.C.«#zero» : p.C.«#T» := { x := 1 + 2 }",
      "def p.C.«#zero» : p.C.«#T» := { other with x := 0 }",
      "def p.C.«#zero» : p.C.«#T» := { x := 0 : p.C.«#T» }"] do
    let .ok stx := Parser.runParserCategory env `command source
      | throwError "boundary test did not parse: {source}"
    if admittedTypeCommand classes stx then
      throwError "non-emitter Types command was admitted: {source}"
  let ids ← liftIO <| uncoveredIds env
    "-- tv-method: \"\\x61xiom.\\x69mplemented_by#f(I)I\"\n-- tv-kinds: call\n-- tv-covered: no\n"
  unless ids == #["axiom.implemented_by#f(I)I"] do
    throwError "Lean coverage literal was decoded incorrectly"
  for source in ["\"abc\" junk", "\"a\" ++ \"b\""] do
    let mut rejected := false
    try
      let _ ← liftIO <| uncoveredIds env s!"-- tv-method: {source}\n"
    catch _ => rejected := true
    unless rejected do throwError "coverage record admitted a nonliteral: {source}"

open Lean in
#guard (typeHead (fun _ => none) 8
  (.forallE `x (mkConst ``Unit) (.mdata {} (mkApp (mkConst ``Sem.tv) (.bvar 0))) .default)
    ).toOption == some (some ``Sem.tv)
open Lean in
#guard (typeHead (fun _ => none) 8
  (.letE `t (mkSort .zero) (mkConst ``Sem.tv) (.bvar 0) false)).toOption == some (some ``Sem.tv)
open Lean in
#guard (typeHead (fun _ => none) 0 (mkConst ``Sem.tv)).toOption.isNone

-- A package's diagnostics cannot inject result lines, and exception prefixes
-- are not a substitute for the mark set by refuse (M12-T9, review O6).
#eval show IO Unit from do
  refusalMark.set none
  let text ← exceptionLine (IO.userError "refused\tx\ty\tz\nok\tplanted")
  unless text == "refused?x?y?z?ok?planted" do
    throw (IO.userError "unmarked exception escaped the line renderer")
  try
    refuse "<package>" "kernel" "a\nb\t\u0085\u2028\u2029"
  catch e =>
    unless (← exceptionLine e) == "refused\t<package>\tkernel\ta?b????" do
      throw (IO.userError "marked refusal was not retained as one result line")
  try
    let _ ← readMethods (Lean.Json.mkObj [("schema", .str "achates-manifest/0.1"),
      ("methods", .arr #[Lean.Json.mkObj [("id", .str "a\nok\tb"), ("status", .str "ACCEPTED")]])])
      (Lean.Json.mkObj [("methods", .arr #[])])
    throw (IO.userError "control character in a method id was accepted")
  catch e =>
    unless (← exceptionLine e) == "refused\t<package>\tinput.schema\ta?ok?b" do
      throw (IO.userError "method id did not get input.schema")
  let rejectedId := "a\n\u0085\u2028\u2029b"
  let rejectedRow := Lean.Json.mkObj [("id", .str rejectedId), ("status", .str "REJECTED")]
  let methods ← readMethods (Lean.Json.mkObj [("schema", .str "achates-manifest/0.1"),
    ("methods", .arr #[rejectedRow])]) (Lean.Json.mkObj [("methods", .arr #[])])
  unless methods.isEmpty do
    throw (IO.userError "a REJECTED row yielded a method")
  try
    let _ ← readMethods (Lean.Json.mkObj [("schema", .str "achates-manifest/0.1"),
      ("methods", .arr #[rejectedRow, rejectedRow])]) (Lean.Json.mkObj [("methods", .arr #[])])
    throw (IO.userError "a duplicate REJECTED id was accepted")
  catch e =>
    unless (← exceptionLine e) == "refused\ta????b\tmanifest.duplicate\tduplicate method id" do
      throw (IO.userError "duplicate REJECTED id did not get manifest.duplicate with a shown method field")
  try
    let _ ← readMethods (Lean.Json.mkObj [("schema", .str "achates-manifest/0.1"),
      ("methods", .arr #[Lean.Json.mkObj [("id", .str rejectedId), ("status", .str "UNKNOWN")]])])
      (Lean.Json.mkObj [("methods", .arr #[])])
    throw (IO.userError "an unknown-status row with a control character id was accepted")
  catch e =>
    unless (← exceptionLine e) == "refused\t<package>\tinput.schema\ta????b" do
      throw (IO.userError "unknown-status method id did not get input.schema")
