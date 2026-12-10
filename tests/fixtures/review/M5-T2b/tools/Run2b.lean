import AchatesExec

/-!
Review M5-T2b: the cases of `tools/Jdk2b.java cases` answered by the public sealed models of `lean/AchatesExec/Jdk`
(`Jdk.<Class>.<f>`, which the compiler replaces by `Jdk.<Class>.<f>.real` through its `csimp` theorem, as in a generated
package), printed as `Jdk2b run` prints the pinned JVM's answers: `<case> => ok <value>`, `<case> => ok <array>` or
`<case> => throws <class> < <superclass> < ... < java.lang.Object` (the class and the chain of the `JExn`). The one-array
call of ownership 5.2 (`same` for arraycopy's destination) passes the source's value for both arrays and prints the
returned destination, the value the emitter writes back once. The path of the case file is `ACHATES_REVIEW_CASES`, that of
the answers `ACHATES_REVIEW_OUT`; run.sh diffs them with the JVM's.
-/

namespace Review2b

/-- The element types of the six primitive arrays: how a value is read from the case and printed as the JVM prints it. -/
class Elem (α : Type) where
  parse : String → Option α
  render : α → String

def parseInt (s : String) : Option Int := s.toInt?

instance : Elem JInt := ⟨fun s => (parseInt s).map (BitVec.ofInt 32), fun x => toString x.toInt⟩
instance : Elem JLong := ⟨fun s => (parseInt s).map (BitVec.ofInt 64), fun x => toString x.toInt⟩
instance : Elem JByte := ⟨fun s => (parseInt s).map (BitVec.ofInt 8), fun x => toString x.toInt⟩
/-- `short` and `char` are both `BitVec 16`: this instance reads and prints `S` (signed); `C` uses `charParse` and `charShow`
(the code, unsigned). -/
instance : Elem JShort := ⟨fun s => (parseInt s).map (BitVec.ofInt 16), fun x => toString x.toInt⟩
instance : Elem Bool := ⟨fun s => if s == "true" then some true else if s == "false" then some false else none,
  fun b => if b then "true" else "false"⟩

def charParse (s : String) : Option JChar := (parseInt s).map (BitVec.ofInt 16)
def charShow (x : JChar) : String := toString x.toNat

def parseList {α : Type} (p : String → Option α) (s : String) : Option (List α) :=
  if s.length < 2 || s.front != '[' || s.back != ']' then none
  else
    let body := String.ofList ((s.toList.drop 1).take (s.length - 2))
    if body.isEmpty then some [] else (body.splitOn ",").mapM p

def parseArr {α : Type} (p : String → Option α) (s : String) : Option (JArrayRef α) :=
  if s == "null" then some none
  else match parseList p s with
    | some l => if h : l.length ≤ 2147483647 then some (some ⟨l, h⟩) else none
    | none => none

def showArr {α : Type} (sh : α → String) : JArrayRef α → String
  | none => "null"
  | some a => "[" ++ ",".intercalate (a.val.map sh) ++ "]"

def showExn (e : JExn) : String := "throws " ++ " < ".intercalate (e.cls :: e.supers)

def answer {α : Type} (sh : α → String) : JResult α → String
  | .ok v => "ok " ++ sh v
  | .throw e => showExn e
  | .div => "diverges"

def i32 (s : String) : Option JInt := (parseInt s).map (BitVec.ofInt 32)
def i64 (s : String) : Option JLong := (parseInt s).map (BitVec.ofInt 64)
def showI (x : JInt) : String := toString x.toInt
def showJ (x : JLong) : String := toString x.toInt

/-- The array models at one element type: arraycopy (with `same`), the whole-array fill, copyOf. -/
def arrayCase {α : Type} (p : String → Option α) (sh : α → String)
    (fill : JArrayRef α → α → JResult (JArrayRef α)) (copyOf : JArrayRef α → JInt → JResult (JArrayRef α))
    (kind : String) (w : List String) : Option String :=
  match kind, w with
  | "arraycopy", [s, sp, d, dp, n] => do
      let src ← parseArr p s
      let dst ← if d == "same" then pure src else parseArr p d
      pure (answer (showArr sh) (Jdk.System.arraycopy src (← i32 sp) dst (← i32 dp) (← i32 n)))
  | "fill", [a, v] => do pure (answer (showArr sh) (fill (← parseArr p a) (← p v)))
  | "copyOf", [a, n] => do pure (answer (showArr sh) (copyOf (← parseArr p a) (← i32 n)))
  | _, _ => none

def caseAnswer (line : String) : Option String :=
  match line.splitOn " " with
  | ["abs_i", a] => do pure (answer showI (Jdk.Math.abs_i (← i32 a)))
  | ["abs_j", a] => do pure (answer showJ (Jdk.Math.abs_j (← i64 a)))
  | ["min_i", a, b] => do pure (answer showI (Jdk.Math.min_i (← i32 a) (← i32 b)))
  | ["min_j", a, b] => do pure (answer showJ (Jdk.Math.min_j (← i64 a) (← i64 b)))
  | ["max_i", a, b] => do pure (answer showI (Jdk.Math.max_i (← i32 a) (← i32 b)))
  | ["max_j", a, b] => do pure (answer showJ (Jdk.Math.max_j (← i64 a) (← i64 b)))
  | ["integer_nlz", a] => do pure (answer showI (Jdk.Integer.numberOfLeadingZeros (← i32 a)))
  | ["integer_ntz", a] => do pure (answer showI (Jdk.Integer.numberOfTrailingZeros (← i32 a)))
  | ["integer_bitcount", a] => do pure (answer showI (Jdk.Integer.bitCount (← i32 a)))
  | ["integer_rotl", a, d] => do pure (answer showI (Jdk.Integer.rotateLeft (← i32 a) (← i32 d)))
  | ["integer_rotr", a, d] => do pure (answer showI (Jdk.Integer.rotateRight (← i32 a) (← i32 d)))
  | ["long_nlz", a] => do pure (answer showI (Jdk.Long.numberOfLeadingZeros (← i64 a)))
  | ["long_ntz", a] => do pure (answer showI (Jdk.Long.numberOfTrailingZeros (← i64 a)))
  | ["long_bitcount", a] => do pure (answer showI (Jdk.Long.bitCount (← i64 a)))
  | ["long_rotl", a, d] => do pure (answer showJ (Jdk.Long.rotateLeft (← i64 a) (← i32 d)))
  | ["long_rotr", a, d] => do pure (answer showJ (Jdk.Long.rotateRight (← i64 a) (← i32 d)))
  | op :: rest =>
      match op.splitOn "_" with
      | [kind, "i"] => arrayCase (Elem.parse (α := JInt)) Elem.render Jdk.Arrays.fill_i Jdk.Arrays.copyOf_i kind rest
      | [kind, "j"] => arrayCase (Elem.parse (α := JLong)) Elem.render Jdk.Arrays.fill_j Jdk.Arrays.copyOf_j kind rest
      | [kind, "b"] => arrayCase (Elem.parse (α := JByte)) Elem.render Jdk.Arrays.fill_b Jdk.Arrays.copyOf_b kind rest
      | [kind, "s"] => arrayCase (Elem.parse (α := JShort)) Elem.render Jdk.Arrays.fill_s Jdk.Arrays.copyOf_s kind rest
      | [kind, "c"] => arrayCase charParse charShow Jdk.Arrays.fill_c Jdk.Arrays.copyOf_c kind rest
      | [kind, "z"] => arrayCase (Elem.parse (α := Bool)) Elem.render Jdk.Arrays.fill_z Jdk.Arrays.copyOf_z kind rest
      | _ => none
  | _ => none

end Review2b

#eval show IO Unit from do
  let some path ← IO.getEnv "ACHATES_REVIEW_CASES" | throw (IO.userError "ACHATES_REVIEW_CASES is not set")
  let some outPath ← IO.getEnv "ACHATES_REVIEW_OUT" | throw (IO.userError "ACHATES_REVIEW_OUT is not set")
  let lines ← IO.FS.lines path
  -- a file, not stdout: `#eval` collects stdout into one message, and appending to it grows with the square of the output
  let out ← IO.FS.Handle.mk outPath .write
  for line in lines do
    if line.isEmpty then continue
    match Review2b.caseAnswer line with
    | some a => out.putStrLn s!"{line} => {a}"
    | none => out.putStrLn s!"{line} => no such case"
