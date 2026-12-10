import AchatesExec

/-!
Review M6-T2b: the cases of `tools/Rows2b.java cases` answered by the fourteen public sealed models of docs/naming.md's table
"Unsigned boundaries and external rows (M6)" (`Jdk.Integer.*`, `Jdk.Long.*`, `Jdk.Kotlin.*`), which the compiler replaces by
their `.real` definitions through their `csimp` theorems, as a generated package runs them. Each answer is printed as
`Rows2b run` prints the pinned JVM's: `<case> => ok <signed value at the result width>` or
`<case> => throws <class> < <superclass> < ... < java.lang.Object` (the `JExn`'s class and chain).

The second output is the power of the cases: `plants` below are wrong readings of the rows, each of one op. For each, the file
`ACHATES_REVIEW_OUT.plants` gets one line `plant <name> <op> <n> <first case>`, where `n` counts the cases of that op on which the
planted answer differs from the model's. run.sh reads them only when the models answered every case as the JVM did, so `n > 0`
means that check 3 would have caught that wrong model.
-/

namespace Review6

def parseInt (s : String) : Option Int := s.toInt?
def i32 (s : String) : Option JInt := (parseInt s).map (BitVec.ofInt 32)
def i64 (s : String) : Option JLong := (parseInt s).map (BitVec.ofInt 64)
def i8 (s : String) : Option JByte := (parseInt s).map (BitVec.ofInt 8)
def i16 (s : String) : Option JShort := (parseInt s).map (BitVec.ofInt 16)

def showExn (e : JExn) : String := "throws " ++ " < ".intercalate (e.cls :: e.supers)

def answer {w : Nat} : JResult (BitVec w) → String
  | .ok v => "ok " ++ toString v.toInt
  | .throw e => showExn e
  | .div => "diverges"

/-- The fourteen rows: each op of naming.md's table with its model, read from the case's decimal arguments. -/
structure Rows where
  divI : JInt → JInt → JResult JInt := Jdk.Integer.divideUnsigned
  remI : JInt → JInt → JResult JInt := Jdk.Integer.remainderUnsigned
  cmpUI : JInt → JInt → JResult JInt := Jdk.Integer.compareUnsigned
  toUL : JInt → JResult JLong := Jdk.Integer.toUnsignedLong
  divJ : JLong → JLong → JResult JLong := Jdk.Long.divideUnsigned
  remJ : JLong → JLong → JResult JLong := Jdk.Long.remainderUnsigned
  cmpUJ : JLong → JLong → JResult JInt := Jdk.Long.compareUnsigned
  uint : JInt → JResult JInt := Jdk.Kotlin.uintConstructor
  ulong : JLong → JResult JLong := Jdk.Kotlin.ulongConstructor
  ubyte : JByte → JResult JByte := Jdk.Kotlin.ubyteConstructor
  ushort : JShort → JResult JShort := Jdk.Kotlin.ushortConstructor
  cmpI : JInt → JInt → JResult JInt := Jdk.Kotlin.compare_i
  uintCmp : JInt → JInt → JResult JInt := Jdk.Kotlin.uintCompare
  ulongCmp : JLong → JLong → JResult JInt := Jdk.Kotlin.ulongCompare

def caseAnswer (m : Rows) (op : String) (args : List String) : Option String :=
  match op, args with
  | "jdk_integer_divide_unsigned", [a, b] => do pure (answer (m.divI (← i32 a) (← i32 b)))
  | "jdk_integer_remainder_unsigned", [a, b] => do pure (answer (m.remI (← i32 a) (← i32 b)))
  | "jdk_integer_compare_unsigned", [a, b] => do pure (answer (m.cmpUI (← i32 a) (← i32 b)))
  | "jdk_integer_to_unsigned_long", [a] => do pure (answer (m.toUL (← i32 a)))
  | "jdk_long_divide_unsigned", [a, b] => do pure (answer (m.divJ (← i64 a) (← i64 b)))
  | "jdk_long_remainder_unsigned", [a, b] => do pure (answer (m.remJ (← i64 a) (← i64 b)))
  | "jdk_long_compare_unsigned", [a, b] => do pure (answer (m.cmpUJ (← i64 a) (← i64 b)))
  | "kotlin_uint_constructor", [a] => do pure (answer (m.uint (← i32 a)))
  | "kotlin_ulong_constructor", [a] => do pure (answer (m.ulong (← i64 a)))
  | "kotlin_ubyte_constructor", [a] => do pure (answer (m.ubyte (← i8 a)))
  | "kotlin_ushort_constructor", [a] => do pure (answer (m.ushort (← i16 a)))
  | "kotlin_intrinsics_compare_i", [a, b] => do pure (answer (m.cmpI (← i32 a) (← i32 b)))
  | "kotlin_uint_compare", [a, b] => do pure (answer (m.uintCmp (← i32 a) (← i32 b)))
  | "kotlin_ulong_compare", [a, b] => do pure (answer (m.ulongCmp (← i64 a) (← i64 b)))
  | _, _ => none

/-- -1, 0 or 1 from an order a builder might get wrong. -/
def sign3 (lt : Bool) (eq : Bool) : JInt := if eq then 0#32 else if lt then -1#32 else 1#32

/-- An exception with the right class and a wrong chain (it skips `RuntimeException`), and one of another class. -/
def arithShort : JExn := ⟨"java.lang.ArithmeticException", ["java.lang.Exception", "java.lang.Throwable", "java.lang.Object"]⟩
def arithIllegal : JExn := JExn.sub "java.lang.IllegalArgumentException" JExn.runtimeException

/-- The wrong readings, each the op it changes and the rows with that op replaced. -/
def plants : List (String × String × Rows) := [
  ("divI-signed", "jdk_integer_divide_unsigned",
    { divI := fun a b => if b = 0#32 then .throw JExn.arithmeticException else .ok (a.sdiv b) }),
  ("divI-no-zero-test", "jdk_integer_divide_unsigned", { divI := fun a b => .ok (a.udiv b) }),
  ("divI-chain", "jdk_integer_divide_unsigned",
    { divI := fun a b => if b = 0#32 then .throw arithShort else .ok (a.udiv b) }),
  ("divI-ceiling", "jdk_integer_divide_unsigned",
    { divI := fun a b => if b = 0#32 then .throw JExn.arithmeticException
        else .ok (if a.umod b = 0#32 then a.udiv b else a.udiv b + 1#32) }),
  ("remI-signed", "jdk_integer_remainder_unsigned",
    { remI := fun a b => if b = 0#32 then .throw JExn.arithmeticException else .ok (a.srem b) }),
  ("remI-no-zero-test", "jdk_integer_remainder_unsigned", { remI := fun a b => .ok (a.umod b) }),
  ("remI-class", "jdk_integer_remainder_unsigned",
    { remI := fun a b => if b = 0#32 then .throw arithIllegal else .ok (a.umod b) }),
  ("cmpUI-signed", "jdk_integer_compare_unsigned", { cmpUI := fun a b => .ok (sign3 (a.slt b) (a = b)) }),
  ("cmpUI-difference", "jdk_integer_compare_unsigned",
    { cmpUI := fun a b => .ok (if a = b then 0#32 else if a.ult b then (a - b) ||| 0x80000000#32 else 1#32) }),
  ("cmpUI-low31", "jdk_integer_compare_unsigned",
    { cmpUI := fun a b => .ok (sign3 ((a &&& 0x7fffffff#32).ult (b &&& 0x7fffffff#32)) (a = b)) }),
  ("toUL-sign-extend", "jdk_integer_to_unsigned_long", { toUL := fun a => .ok (a.signExtend 64) }),
  ("divJ-signed", "jdk_long_divide_unsigned",
    { divJ := fun a b => if b = 0#64 then .throw JExn.arithmeticException else .ok (a.sdiv b) }),
  ("divJ-no-zero-test", "jdk_long_divide_unsigned", { divJ := fun a b => .ok (a.udiv b) }),
  ("divJ-low32-divisor", "jdk_long_divide_unsigned",
    { divJ := fun a b => if b = 0#64 then .throw JExn.arithmeticException
        else let d := (b.setWidth 32).zeroExtend 64; if d = 0#64 then .ok 0#64 else .ok (a.udiv d) }),
  ("remJ-signed", "jdk_long_remainder_unsigned",
    { remJ := fun a b => if b = 0#64 then .throw JExn.arithmeticException else .ok (a.srem b) }),
  ("remJ-no-zero-test", "jdk_long_remainder_unsigned", { remJ := fun a b => .ok (a.umod b) }),
  ("remJ-is-divide", "jdk_long_remainder_unsigned",
    { remJ := fun a b => if b = 0#64 then .throw JExn.arithmeticException else .ok (a.udiv b) }),
  ("cmpUJ-signed", "jdk_long_compare_unsigned", { cmpUJ := fun a b => .ok (sign3 (a.slt b) (a = b)) }),
  ("cmpUJ-high-word", "jdk_long_compare_unsigned",
    { cmpUJ := fun a b => .ok (sign3 ((a >>> 32).ult (b >>> 32)) ((a >>> 32) = (b >>> 32))) }),
  ("uint-clear-sign", "kotlin_uint_constructor", { uint := fun a => .ok (a &&& 0x7fffffff#32) }),
  ("ulong-low32", "kotlin_ulong_constructor", { ulong := fun a => .ok ((a.setWidth 32).zeroExtend 64) }),
  ("ubyte-clear-sign", "kotlin_ubyte_constructor", { ubyte := fun a => .ok (a &&& 0x7f#8) }),
  ("ushort-byte", "kotlin_ushort_constructor", { ushort := fun a => .ok ((a.setWidth 8).signExtend 16) }),
  ("ushort-negative-throws", "kotlin_ushort_constructor",
    { ushort := fun a => if a.msb then .throw JExn.arithmeticException else .ok a }),
  ("cmpI-unsigned", "kotlin_intrinsics_compare_i", { cmpI := fun a b => .ok (sign3 (a.ult b) (a = b)) }),
  ("cmpI-two", "kotlin_intrinsics_compare_i",
    { cmpI := fun a b => .ok (if a = b then 0#32 else if a.slt b then -1#32 else 2#32) }),
  ("uintCmp-signed", "kotlin_uint_compare", { uintCmp := fun a b => .ok (sign3 (a.slt b) (a = b)) }),
  ("uintCmp-subtract", "kotlin_uint_compare",
    { uintCmp := fun a b => .ok (if a = b then 0#32 else if (a - b).msb then -1#32 else 1#32) }),
  ("ulongCmp-signed", "kotlin_ulong_compare", { ulongCmp := fun a b => .ok (sign3 (a.slt b) (a = b)) }),
  ("ulongCmp-low32", "kotlin_ulong_compare",
    { ulongCmp := fun a b => .ok (sign3 ((a.setWidth 32).ult (b.setWidth 32)) (a.setWidth 32 = b.setWidth 32)) }),
  ("ulongCmp-int-bias", "kotlin_ulong_compare",
    { ulongCmp := fun a b => .ok (sign3 ((a ^^^ 0x80000000#64).slt (b ^^^ 0x80000000#64)) (a = b)) })
]

end Review6

#eval show IO Unit from do
  let some path ← IO.getEnv "ACHATES_REVIEW_CASES" | throw (IO.userError "ACHATES_REVIEW_CASES is not set")
  let some outPath ← IO.getEnv "ACHATES_REVIEW_OUT" | throw (IO.userError "ACHATES_REVIEW_OUT is not set")
  let lines ← IO.FS.lines path
  -- a file, not stdout: `#eval` collects stdout into one message, and appending to it grows with the square of the output
  let out ← IO.FS.Handle.mk outPath .write
  let model : Review6.Rows := {}
  let mut counts : Array (Nat × String) := Review6.plants.toArray.map fun _ => (0, "")
  for line in lines do
    if line.isEmpty then continue
    match line.splitOn " " with
    | op :: args =>
        let a := (Review6.caseAnswer model op args).getD "no such case"
        out.putStrLn s!"{line} => {a}"
        let mut k := 0
        for (_, pop, rows) in Review6.plants do
          if pop == op then
            let p := (Review6.caseAnswer rows op args).getD "no such case"
            if p != a then
              let (n, first) := counts[k]!
              counts := counts.set! k (n + 1, if n == 0 then line else first)
          k := k + 1
    | [] => out.putStrLn s!"{line} => no such case"
  let po ← IO.FS.Handle.mk (outPath ++ ".plants") .write
  let mut k := 0
  for (name, pop, _) in Review6.plants do
    let (n, first) := counts[k]!
    po.putStrLn s!"plant {name} {pop} {n} {first}"
    k := k + 1
