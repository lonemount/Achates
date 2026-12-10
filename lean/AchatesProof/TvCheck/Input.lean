import Lean
import AchatesExec.Sem
import AchatesProof.TvCheck.Json

/-!
Inputs of the trusted validation check (M12-T7, round 2, B and E).
Only paths cross the command-line boundary. Manifest data is never recovered
from a package's registry. Errors carry stable rule names.
-/
namespace AchatesProof.TvCheck
open Lean
variable {α : Type}

def lineControl (c : Char) : Bool :=
  c.toNat < 0x20 || (0x7f ≤ c.toNat && c.toNat ≤ 0x9f) || c == '\u2028' || c == '\u2029'

/-- Every untrusted diagnostic is one bounded line. Method ids are checked
separately and retain their full length. -/
def shown (s : String) : String :=
  String.ofList ((s.toList.take 300).map fun c => if lineControl c then '?' else c)

initialize refusalMark : IO.Ref (Option String) ← IO.mkRef none

def refuse (method rule detail : String) : IO α := do
  let method := method.map fun c => if lineControl c then '?' else c
  let line := s!"refused\t{method}\t{rule}\t{shown detail}"
  refusalMark.set (some line)
  throw <| IO.userError line

/-- Recognition uses a mark made by refuse, never the exception's prefix. -/
def exceptionLine (e : IO.Error) : IO String := do
  let text := e.toString
  return if (← refusalMark.get) == some text then text else shown text

/-- Extract a marked refusal's detail for a surrounding module/mode error. -/
def exceptionDetail (e : IO.Error) : IO String := do
  let text := e.toString
  if (← refusalMark.get) == some text then
    let parts := text.splitOn "\t"
    if parts.length == 4 then return parts[3]!
  return shown text

def readJson (p : System.FilePath) : IO Json := do
  match StrictJson.parse (← IO.FS.readFile p) with
  | .ok j => pure j
  | .error e => refuse "<package>" "input.json" s!"{p}: {e}"

def requireJson (x : Except String α) : IO α :=
  match x with
  | .ok a => pure a
  | .error e => refuse "<package>" "input.schema" e

def field (j : Json) (key : String) : IO Json := requireJson (j.getObjVal? key)
def stringField (j : Json) (key : String) : IO String := do
  requireJson ((← field j key).getStr?)
def arrayField (j : Json) (key : String) : IO (Array Json) := do
  requireJson ((← field j key).getArr?)
def stringsField (j : Json) (key : String) : IO (List String) := do
  (← arrayField j key).toList.mapM fun v => requireJson v.getStr?

structure Method where
  id : String
  lean : String
  writes : List Nat
  words : List Sem.Word
  deriving Inhabited

def position (id : String) (params : List String) (name : String) : IO Nat := do
  match params.idxOf? name with
  | some i => pure i
  | none => refuse id "manifest.parameter" s!"unknown ordinary parameter {name}"

def parseWord (id : String) (params : List String) (w : String) : IO Sem.Word := do
  match w with
  | "clinit_ok" => return .clinitOk
  | "extracted_constants" => return .extractedConstants
  | "closed_world" => return .closedWorld
  | "no_stack_overflow" => return .noStackOverflow
  | "no_oom" => return .noOom
  | _ => pure ()
  for (wordName, arity) in [("nonnull", 1), ("unshared", 1), ("disjoint", 2), ("in_range", 1)] do
    if w.startsWith (wordName ++ "(") && w.endsWith ")" then
      let args := ((w.drop (wordName.length + 1)).dropEnd 1).toString.splitOn ", "
      unless args.length == arity do refuse id "manifest.word" w
      let ps ← args.mapM (position id params)
      match wordName, ps with
      | "nonnull", [p] => return .nonnull p
      | "unshared", [p] => return .unshared p
      | "disjoint", [p, q] => return .disjoint p q
      | "in_range", [p] => return .inRange p
      | _, _ => refuse id "manifest.word" w
  refuse id "manifest.word" w

def readMethods (manifest ir : Json) : IO (Array Method) := do
  unless (← stringField manifest "schema") == "achates-manifest/0.1" do
    refuse "<package>" "manifest.schema" "expected achates-manifest/0.1"
  let records ← arrayField ir "methods"
  let mut ids : List String := []
  let mut names : List String := []
  let mut result := #[]
  for row in ← arrayField manifest "methods" do
    let id ← stringField row "id"
    if ids.contains id then refuse id "manifest.duplicate" "duplicate method id"
    ids := id :: ids
    let status ← stringField row "status"
    if status == "REJECTED" then continue
    if id.toList.any lineControl then refuse "<package>" "input.schema" id
    unless status == "ACCEPTED" do refuse id "manifest.status" status
    let found ← records.filterM fun r => return (← stringField r "id") == id
    unless found.size == 1 do refuse id "manifest.method" "IR must contain exactly one matching method"
    let record := found[0]!
    let mut params := []
    for p in ← arrayField record "params" do
      -- Outlined captures are not ordinary JVM parameters (IR §2.3).
      let kind := (p.getObjVal? "kind" >>= Json.getStr?).toOption
      if kind.isNone || kind == some "ordinary" then
        params := params ++ [← stringField p "name"]
    let spelling ← stringField row (toString `lean)
    if spelling.isEmpty || names.contains spelling then
      refuse id "manifest.lean" "missing or duplicate Lean name"
    names := spelling :: names
    let writes ← (← stringsField row "writes").mapM (position id params)
    let words ← (← stringsField row "assumes").mapM (parseWord id params)
    result := result.push { id, lean := spelling, writes, words }
  return result

def runProcess (cmd : String) (args : Array String) (cwd : Option System.FilePath := none)
    : IO IO.Process.Output := IO.Process.output { cmd, args, cwd }

def digest (file : System.FilePath) : IO String := do
  let out ← runProcess "sha256sum" #["--", file.toString]
  unless out.exitCode == 0 do refuse "<package>" "input.digest" out.stderr
  return ((out.stdout.splitOn " ").head!).trimAscii.toString

def checkDigest (manifest : Json) (ir : System.FilePath) : IO Unit := do
  unless (← stringField manifest "ir_sha256") == (← digest ir) do
    refuse "<package>" "manifest.digest" "ir_sha256 differs from the IR file"

def listExpr (ty : Expr) (xs : List Expr) : Expr :=
  xs.foldr (fun x tail => mkApp3 (mkConst ``List.cons [0]) ty x tail)
    (mkApp (mkConst ``List.nil [0]) ty)

/-- Match Lean's elaboration of a Nat numeral, rather than reducing OfNat. -/
def natExpr (n : Nat) : Expr :=
  mkApp3 (mkConst ``OfNat.ofNat [0]) (mkConst ``Nat) (mkRawNatLit n)
    (mkApp (mkConst ``instOfNatNat) (mkRawNatLit n))

def wordExpr : Sem.Word → Expr
  | .nonnull p => mkApp (mkConst ``Sem.Word.nonnull) (natExpr p)
  | .unshared p => mkApp (mkConst ``Sem.Word.unshared) (natExpr p)
  | .disjoint p q => mkApp2 (mkConst ``Sem.Word.disjoint) (natExpr p) (natExpr q)
  | .inRange p => mkApp (mkConst ``Sem.Word.inRange) (natExpr p)
  | .clinitOk => mkConst ``Sem.Word.clinitOk
  | .extractedConstants => mkConst ``Sem.Word.extractedConstants
  | .closedWorld => mkConst ``Sem.Word.closedWorld
  | .noStackOverflow => mkConst ``Sem.Word.noStackOverflow
  | .noOom => mkConst ``Sem.Word.noOom

end AchatesProof.TvCheck
