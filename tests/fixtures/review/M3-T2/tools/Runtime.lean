import AchatesExec

/-!
Review M3-T2: the cases of ../cases.txt answered by lean/AchatesExec, printed as tools/Probe.java prints the pinned JVM's answers
(`<case> => <value>` or `<case> => throws <class>`); run.sh diffs the two outputs. Each probe is written as the emitter will write
the IR of its bytecode (docs/ir-spec.md L23 to L28; docs/naming.md, "Arrays (M3)"): the checks `Java.checkNonnull`, `checkIndex`,
`checkNewsize` as steps in the JVM's order, then the operation; a store rebinds the local to `some` of its result; a row read with
`aaload` and written through is stored back with `aastore`. The path of the case file is `ACHATES_REVIEW_CASES`.
-/

open Java

namespace Review

def i32 (n : Int) : JInt := BitVec.ofInt 32 n

/-- `ireturn` of a `boolean` method: the low bit (`Java.toBool`), printed as the JVM prints `true`/`false` read back as 1/0. -/
def retZ (v : JInt) : JInt := ofBool (toBool v)

/-- A one-element array round trip: `new T[1]; a[0] = v; a[0]`. -/
def rt {T : Type} (new : JInt → JResult (JArray T)) (store : JArrayRef T → JInt → JInt → JResult (JArray T))
    (load : JArrayRef T → JInt → JResult JInt) (v : JInt) : JResult JInt := do
  checkNewsize 1#32
  let a ← new 1#32
  let a := some a
  checkNonnull a; checkIndex a 0#32
  let a' ← store a 0#32 v
  let a := some a'
  checkNonnull a; checkIndex a 0#32
  load a 0#32

/-- `new int[a][b]` as the IR: `check.newsize` for each count, then the node. -/
def mk2 (a b : JInt) : JResult (JArray (JArrayRef JInt)) := do
  checkNewsize a; checkNewsize b
  show JResult (JArray (JArrayRef JInt)) from multianewarrayI a [b]

def mk3 (a b c : JInt) : JResult (JArray (JArrayRef (JArrayRef JInt))) := do
  checkNewsize a; checkNewsize b; checkNewsize c
  show JResult (JArray (JArrayRef (JArrayRef JInt))) from multianewarrayI a [b, c]

def mk3J (a b c : JInt) : JResult (JArray (JArrayRef (JArrayRef JLong))) := do
  checkNewsize a; checkNewsize b; checkNewsize c
  show JResult (JArray (JArrayRef (JArrayRef JLong))) from multianewarrayJ a [b, c]

/-- `new T[a][b][i][j]` for a narrow leaf: the row read, then the typed load. -/
def narrow2 {T : Type} (mk : JInt → JInt → JResult (JArray (JArrayRef T))) (load : JArrayRef T → JInt → JResult JInt)
    (a b i j : JInt) : JResult JInt := do
  checkNewsize a; checkNewsize b
  let m ← mk a b
  let m := some m
  checkNonnull m; checkIndex m i
  let r ← aaload m i
  checkNonnull r; checkIndex r j
  load r j

def probe (op : String) (args : List Int) : JResult JInt :=
  let as := args.map i32
  let arg (k : Nat) : JInt := as.getD k 0#32
  match op with
  | "zrt" => rt newarrayZ zastore zaload (arg 0)
  | "brt" => rt newarrayB bastore baload (arg 0)
  | "crt" => rt newarrayC castore caload (arg 0)
  | "srt" => rt newarrayS sastore saload (arg 0)
  | "irt" => rt newarrayI iastore iaload (arg 0)
  | "lrt" => do   -- long[1]; a[0] = (long) v * 4294967297; (int)(a[0] >> 32) + (int) a[0]
      checkNewsize 1#32
      let a ← newarrayJ 1#32
      let a := some a
      checkNonnull a; checkIndex a 0#32
      let a' ← lastore a 0#32 (lmul (i2l (arg 0)) 4294967297#64)
      let a := some a'
      checkNonnull a; checkIndex a 0#32
      let x ← laload a 0#32
      pure (iadd (l2i x) (l2i (lshr x 32#32)))
  | "i2b" => pure (i2b (arg 0))
  | "i2s" => pure (i2s (arg 0))
  | "i2c" => pure (i2c (arg 0))
  | "retB" => pure (ofByte (toByte (arg 0)))      -- the byte the method returns, read back by the caller as an int
  | "retS" => pure (ofShort (toShort (arg 0)))
  | "retC" => pure (ofChar (toChar (arg 0)))
  | "retZ" => pure (retZ (arg 0))
  | "argB" => pure (ofByte (toByte (arg 0)))      -- the caller narrows its int to the parameter type; the body reads it as an int
  | "argS" => pure (ofShort (toShort (arg 0)))
  | "argC" => pure (ofChar (toChar (arg 0)))
  | "load" => do
      checkNewsize (arg 0)
      let a ← newarrayI (arg 0)
      let a := some a
      checkNonnull a; checkIndex a (arg 1)
      iaload a (arg 1)
  | "store" => do
      checkNewsize (arg 0)
      let a ← newarrayI (arg 0)
      let a := some a
      checkNonnull a; checkIndex a (arg 1)
      let a' ← iastore a (arg 1) (arg 2)
      let a := some a'
      checkNonnull a; checkIndex a (arg 1)
      let t ← iaload a (arg 1)
      checkNonnull a
      let n ← arraylength a
      pure (iadd t n)
  | "frame" => do
      checkNewsize (arg 0)
      let a ← newarrayI (arg 0)
      let a := some a
      checkNonnull a; checkIndex a (arg 1)
      let a' ← iastore a (arg 1) (arg 3)
      let a := some a'
      checkNonnull a; checkIndex a (arg 2)
      iaload a (arg 2)
  | "twice" => do
      checkNewsize (arg 0)
      let a ← newarrayI (arg 0)
      let a := some a
      checkNonnull a; checkIndex a (arg 1)
      let a' ← iastore a (arg 1) (arg 2)
      let a := some a'
      checkNonnull a; checkIndex a (arg 1)
      let a' ← iastore a (arg 1) (arg 3)
      let a := some a'
      checkNonnull a; checkIndex a (arg 1)
      iaload a (arg 1)
  | "lstore" => do
      checkNewsize (arg 0)
      let a ← newarrayJ (arg 0)
      let a := some a
      checkNonnull a; checkIndex a (arg 1)
      let a' ← lastore a (arg 1) (lmul (i2l (arg 2)) 3#64)
      let a := some a'
      checkNonnull a; checkIndex a (arg 1)
      let x ← laload a (arg 1)
      pure (l2i x)
  | "alen" => do
      checkNewsize (arg 0)
      let a ← newarrayI (arg 0)
      let a := some a
      checkNonnull a
      arraylength a
  | "alenNull" => do
      let a : JArrayRef JInt := none
      checkNonnull a
      let n ← arraylength a
      pure (iadd n (arg 0))
  | "nullLoad" => do
      let a : JArrayRef JInt := none
      checkNonnull a; checkIndex a (arg 0)
      iaload a (arg 0)
  | "nullStore" => do
      let a : JArrayRef JByte := none
      checkNonnull a; checkIndex a (arg 0)
      let _ ← bastore a (arg 0) (arg 1)
      pure 0#32
  | "nullRow" => do
      let m : JArrayRef (JArrayRef JInt) := none
      checkNonnull m; checkIndex m (arg 0)
      let r ← aaload m (arg 0)
      checkNonnull r
      arraylength r
  | "newZ" => do checkNewsize (arg 0); let a ← newarrayZ (arg 0); let a := some a; checkNonnull a; checkIndex a 0#32; zaload a 0#32
  | "newB" => do checkNewsize (arg 0); let a ← newarrayB (arg 0); let a := some a; checkNonnull a; checkIndex a 0#32; baload a 0#32
  | "newC" => do checkNewsize (arg 0); let a ← newarrayC (arg 0); let a := some a; checkNonnull a; checkIndex a 0#32; caload a 0#32
  | "newS" => do checkNewsize (arg 0); let a ← newarrayS (arg 0); let a := some a; checkNonnull a; checkIndex a 0#32; saload a 0#32
  | "newJ" => do
      checkNewsize (arg 0); let a ← newarrayJ (arg 0); let a := some a; checkNonnull a; checkIndex a 0#32
      let x ← laload a 0#32
      pure (l2i x)
  | "multiLen" => do let m ← mk2 (arg 0) (arg 1); let m := some m; checkNonnull m; arraylength m
  | "multiLenJ3" => do let m ← mk3J (arg 0) (arg 1) (arg 2); let m := some m; checkNonnull m; arraylength m
  -- the node without the IR's check.newsize steps: docs/naming.md says the operation tests every count itself (what AchatesProof.Array's
  -- `multianewarray…_spec` proves and what a reader of the runtime relies on); a dropped test inside the operation shows only here
  | "multiBare" => do
      let m ← show JResult (JArray (JArrayRef JInt)) from multianewarrayI (arg 0) [arg 1]
      let m := some m; checkNonnull m; arraylength m
  | "multiBareJ3" => do
      let m ← show JResult (JArray (JArrayRef (JArrayRef JLong))) from multianewarrayJ (arg 0) [arg 1, arg 2]
      let m := some m; checkNonnull m; arraylength m
  | "multiRow" => do
      let m ← mk2 (arg 0) (arg 1); let m := some m
      checkNonnull m; checkIndex m (arg 2)
      let r ← aaload m (arg 2)
      checkNonnull r
      arraylength r
  | "multiElem" => do
      let m ← mk2 (arg 0) (arg 1); let m := some m
      checkNonnull m; checkIndex m (arg 2)
      let r ← aaload m (arg 2)
      checkNonnull r; checkIndex r (arg 3)
      iaload r (arg 3)
  | "multi3" => do
      let m ← mk3 (arg 0) (arg 1) (arg 2); let m := some m
      checkNonnull m; checkIndex m (arg 3)
      let p ← aaload m (arg 3)
      checkNonnull p; checkIndex p (arg 4)
      let r ← aaload p (arg 4)
      checkNonnull r
      arraylength r
  | "zmulti" => narrow2 (fun a b => show JResult (JArray (JArrayRef Bool)) from multianewarrayZ a [b]) zaload (arg 0) (arg 1) (arg 2) (arg 3)
  | "bmulti" => narrow2 (fun a b => show JResult (JArray (JArrayRef JByte)) from multianewarrayB a [b]) baload (arg 0) (arg 1) (arg 2) (arg 3)
  | "cmulti" => narrow2 (fun a b => show JResult (JArray (JArrayRef JChar)) from multianewarrayC a [b]) caload (arg 0) (arg 1) (arg 2) (arg 3)
  | "smulti" => narrow2 (fun a b => show JResult (JArray (JArrayRef JShort)) from multianewarrayS a [b]) saload (arg 0) (arg 1) (arg 2) (arg 3)
  | "rowNull" => do   -- m = new int[a][1]; m[0] = null; m[0][j]
      let m ← mk2 (arg 0) 1#32; let m := some m
      checkNonnull m; checkIndex m 0#32
      let m' ← aastore m 0#32 none
      let m := some m'
      checkNonnull m; checkIndex m 0#32
      let r ← aaload m 0#32
      checkNonnull r; checkIndex r (arg 1)
      iaload r (arg 1)
  | "rowStore" => do   -- m = new int[a][2]; r = new int[3]; r[1] = v; m[j] = r; m[j][1] + m[j].length
      let m ← mk2 (arg 0) 2#32; let m := some m
      checkNewsize 3#32
      let r ← newarrayI 3#32; let r := some r
      checkNonnull r; checkIndex r 1#32
      let r' ← iastore r 1#32 (arg 2); let r := some r'
      checkNonnull m; checkIndex m (arg 1)
      let m' ← aastore m (arg 1) r; let m := some m'
      checkNonnull m; checkIndex m (arg 1)
      let t1 ← aaload m (arg 1)
      checkNonnull t1; checkIndex t1 1#32
      let x ← iaload t1 1#32
      checkNonnull m; checkIndex m (arg 1)
      let t2 ← aaload m (arg 1)
      checkNonnull t2
      let n ← arraylength t2
      pure (iadd x n)
  | "rows" => do   -- m = new int[a][b]; m[0][0] = v; m[1][0] * 1000 + m[0][0]: the row written through is stored back
      let m ← mk2 (arg 0) (arg 1); let m := some m
      checkNonnull m; checkIndex m 0#32
      let r0 ← aaload m 0#32
      checkNonnull r0; checkIndex r0 0#32
      let r0' ← iastore r0 0#32 (arg 2)
      let m' ← aastore m 0#32 (some r0'); let m := some m'
      checkNonnull m; checkIndex m 1#32
      let r1 ← aaload m 1#32
      checkNonnull r1; checkIndex r1 0#32
      let x ← iaload r1 0#32
      checkNonnull m; checkIndex m 0#32
      let r0 ← aaload m 0#32
      checkNonnull r0; checkIndex r0 0#32
      let y ← iaload r0 0#32
      pure (iadd (imul x 1000#32) y)
  | "isnull" => do
      let a : JArrayRef JInt ← if icmpne (arg 0) 0#32 then do checkNewsize 1#32; let t ← newarrayI 1#32; pure (some t) else pure none
      pure (if notnull a then 8#32 else 7#32)
  | _ => .throw ⟨"no such probe", []⟩

def render (r : JResult JInt) : String :=
  match r with
  | .ok v => toString v.toInt
  | .throw e => s!"throws {e.cls}"
  | .div => "div"

def parseInt (s : String) : Int := s.toInt!

/-- The unary probes resolved once, so that a `sum` line does not match the name again at each value. -/
def unary (op : String) : Option (JInt → JResult JInt) :=
  match op with
  | "zrt" => some (rt newarrayZ zastore zaload)
  | "brt" => some (rt newarrayB bastore baload)
  | "crt" => some (rt newarrayC castore caload)
  | "srt" => some (rt newarrayS sastore saload)
  | "irt" => some (rt newarrayI iastore iaload)
  | "i2b" => some (fun v => pure (i2b v))
  | "i2s" => some (fun v => pure (i2s v))
  | "i2c" => some (fun v => pure (i2c v))
  | "retB" | "argB" => some (fun v => pure (ofByte (toByte v)))
  | "retS" | "argS" => some (fun v => pure (ofShort (toShort v)))
  | "retC" | "argC" => some (fun v => pure (ofChar (toChar v)))
  | "retZ" => some (fun v => pure (retZ v))
  | _ => none

def main : IO Unit := do
  let some path ← IO.getEnv "ACHATES_REVIEW_CASES" | throw (IO.userError "ACHATES_REVIEW_CASES is not set")
  let lines ← IO.FS.lines path
  for line in lines do   -- a case line has no surrounding blanks (the split below drops repeated ones)
    if line.isEmpty || line.startsWith "#" then continue
    let ws := (line.splitOn " ").filter (· ≠ "")
    if ws.head? == some "sum" then
      let op := ws[1]!; let lo := parseInt ws[2]!; let hi := parseInt ws[3]!
      let some f := unary op | IO.println s!"{line} => no such probe"
      let mut acc : JInt := 0#32
      let mut v := lo
      let mut bad := false
      while v ≤ hi do
        match f (i32 v) with
        | .ok x => acc := iadd (imul acc 31#32) x
        | r => if !bad then IO.println s!"{line} => {Review.render r} at {v}"; bad := true
        v := v + 1
      IO.println s!"{line} => {acc.toInt}"
    else
      IO.println s!"{line} => {Review.render (probe ws.head! (ws.tail.map parseInt))}"

end Review

#eval Review.main
