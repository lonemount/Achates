import AchatesProof.Array
import ReviewM8T3b.Specs
import ProofRegression.Models.java.tricky.AlgoPopCount.Funs
import ProofRegression.Models.java.tricky.AlgoCrcStep.Funs
import ProofRegression.Models.java.tricky.AlgoAdler.Funs

/-! Evaluates, on the inputs `tools/Oracle.java` wrote, one line each (`pop <int>`, `step <int> <byte>`, `crc <hex>`,
`adler <hex>`), either
- `spec`: the reviewer's specifications of `Specs.lean` (`popSpec`, `crcStepSpec`, `crc32Spec`, `adlerSpec`), each
  pinned by `Statements.lean` to the prover's theorem, so each is the model's value if the theorem holds; or
- `model`: the generated models themselves (`popTricks`, `crc32Step`, `crc32 (some arr)`, `adler32 (some arr)`), run as
  compiled code: no theorem and no `bv_decide` certificate is used, so this checks the theorems' content on these inputs
  apart from the native axioms they rest on. An array longer than `modelMaxBytes` is skipped (`-`): `baload` reads a
  `List`, so a model's run is quadratic in the length; 6000 bytes still wrap Adler's sums modulo 65521 many times.
Prints the value as 8 lowercase hex digits a line (`throw` when a model does not return `.ok`); `run.sh` compares the
output with the JDK's.
  lake env lean --run Oracle.lean spec|model <vectors> -/

namespace ReviewM8T3b.Oracle

def hexDigit (c : Char) : Option Nat :=
  if '0' ≤ c ∧ c ≤ '9' then some (c.toNat - '0'.toNat)
  else if 'a' ≤ c ∧ c ≤ 'f' then some (c.toNat - 'a'.toNat + 10)
  else none

def bytes (s : String) : Except String (List JByte) := do
  let rec go : List Char → List JByte → Except String (List JByte)
    | [], acc => pure acc.reverse
    | h :: l :: t, acc => match hexDigit h, hexDigit l with
      | some a, some b => go t (BitVec.ofNat 8 (a * 16 + b) :: acc)
      | _, _ => throw s!"not hex: {h}{l}"
    | _, _ => throw "odd hex length"
  go s.toList []

/-- A decimal `int` (Java's `Integer.toString`), as its 32 bits. -/
def int (s : String) : Except String JInt :=
  match s.toInt? with
  | some i => if -2147483648 ≤ i ∧ i ≤ 2147483647 then pure (BitVec.ofInt 32 i) else throw s!"not an int: {s}"
  | none => throw s!"not an int: {s}"

def byte (s : String) : Except String JByte :=
  match s.toInt? with
  | some i => if -128 ≤ i ∧ i ≤ 127 then pure (BitVec.ofInt 8 i) else throw s!"not a byte: {s}"
  | none => throw s!"not a byte: {s}"

def hex8 (v : JInt) : String :=
  let s := String.ofList (Nat.toDigits 16 v.toNat)
  "".pushn '0' (8 - s.length) ++ s

def line (l : String) : Except String JInt :=
  match l.splitOn " " with
  | ["pop", x] => return popSpec (← int x)
  | ["step", s, x] => return crcStepSpec (← int s) (← byte x)
  | ["crc", h] => return crc32Spec (← bytes h)
  | ["adler", h] => return adlerSpec (← bytes h)
  | ["crc"] => return crc32Spec []
  | ["adler"] => return adlerSpec []
  | _ => throw s!"bad line: {l}"

def modelMaxBytes : Nat := 6000

def arr (bs : List JByte) : JArrayRef JByte :=
  if h : bs.length ≤ 2147483647 then some ⟨bs, h⟩ else none

def outcome (r : JResult JInt) : String :=
  match r with
  | .ok v => hex8 v
  | _ => "throw"

/-- The model's value on one line, or `-` for an array over `modelMaxBytes`. -/
def modelLine (l : String) : Except String String := do
  let long (bs : List JByte) (f : List JByte → String) : String := if bs.length > modelMaxBytes then "-" else f bs
  match l.splitOn " " with
  | ["pop", x] => return outcome (tricky.AlgoPopCount.popTricks (← int x))
  | ["step", s, x] => return outcome (tricky.AlgoCrcStep.crc32Step (← int s) (← byte x))
  | ["crc", h] => return long (← bytes h) fun bs => outcome (tricky.AlgoCrcStep.crc32 (arr bs))
  | ["adler", h] => return long (← bytes h) fun bs => outcome (tricky.AlgoAdler.adler32 (arr bs))
  | ["crc"] => return outcome (tricky.AlgoCrcStep.crc32 (arr []))
  | ["adler"] => return outcome (tricky.AlgoAdler.adler32 (arr []))
  | _ => throw s!"bad line: {l}"

end ReviewM8T3b.Oracle

open ReviewM8T3b.Oracle in
def main (args : List String) : IO UInt32 := do
  let [mode, path] := args | IO.eprintln "usage: Oracle.lean spec|model <vectors>"; return 2
  let eval : String → Except String String ← match mode with
    | "spec" => pure fun l => hex8 <$> line l
    | "model" => pure modelLine
    | _ => IO.eprintln s!"unknown mode {mode}"; return 2
  let out ← IO.getStdout
  for l in (← IO.FS.lines path) do
    if l.isEmpty then continue
    match eval l with
    | .ok v => out.putStrLn v
    | .error e => IO.eprintln e; return 2
  return 0
