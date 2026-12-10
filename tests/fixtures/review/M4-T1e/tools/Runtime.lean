import AchatesExec

/-!
Review M4-T1e: the cases of ../cases.txt answered by lean/AchatesExec, printed as tools/Probe.java prints the pinned JVM's answers
(`<case> => <value>`, `<case> => throws <class>`, or `<case> => <text>` for `chain` and `encode`); run.sh diffs the two outputs. Each
field probe is written as the emitter will write the IR of its bytecode (docs/ir-spec.md L31 to L33; docs/naming.md, "Fields (M4)"):
the object is `some` of a structure at its zeros (`new`), `Java.checkNonnull` is a step before each access in the JVM's order, the
operation of the field's type follows with the projection `fun c => c.w` or the update `fun c v => { c with w := v }`, and a write
rebinds the object to `some` of its result. A `Bare` probe leaves the IR's check out: the operation's own test must give the same
answer (docs/naming.md: "each operation is exact by itself"). A `throw` is `JResult.throw` of `JExn.sub` over a predefined constant,
written from the superclass chain as the emitter will ("Exceptions"). The path of the case file is `ACHATES_REVIEW_CASES`.
-/

open Java

namespace Review

def i32 (n : Int) : JInt := BitVec.ofInt 32 n

/-- The class `Y` of the probe: one `byte` field. -/
structure Inner where
  b : JByte := 0#8
  deriving DecidableEq

/-- The class `X` of the probe (and `review.FieldOps` of the fixture): a field of each type of the IR. -/
structure Cell where
  z : Bool := false
  b : JByte := 0#8
  s : JShort := 0#16
  c : JChar := 0#16
  i : JInt := 0#32
  l : JLong := 0#64
  a : JArrayRef JInt := none
  o : Option Inner := none

def Cell.setZ (c : Cell) (v : Bool) : Cell := { c with z := v }
def Cell.setB (c : Cell) (v : JByte) : Cell := { c with b := v }
def Cell.setS (c : Cell) (v : JShort) : Cell := { c with s := v }
def Cell.setC (c : Cell) (v : JChar) : Cell := { c with c := v }
def Cell.setI (c : Cell) (v : JInt) : Cell := { c with i := v }
def Cell.setL (c : Cell) (v : JLong) : Cell := { c with l := v }
def Cell.setA (c : Cell) (v : JArrayRef JInt) : Cell := { c with a := v }
def Cell.setO (c : Cell) (v : Option Inner) : Cell := { c with o := v }

/-- `x = new X(); x.f = v; return x.f`: the store narrows, the read widens. -/
def rt {α : Type} (store : Option Cell → (Cell → α → Cell) → JInt → JResult Cell) (set : Cell → α → Cell)
    (load : Option Cell → (Cell → α) → JResult JInt) (f : Cell → α) (v : JInt) : JResult JInt := do
  let o : Option Cell := some {}
  checkNonnull o
  let o' ← store o set v
  let o := some o'
  checkNonnull o
  load o f

def rtZ : JInt → JResult JInt := rt putfieldZ Cell.setZ getfieldZ (fun c => c.z)
def rtB : JInt → JResult JInt := rt putfieldB Cell.setB getfieldB (fun c => c.b)
def rtS : JInt → JResult JInt := rt putfieldS Cell.setS getfieldS (fun c => c.s)
def rtC : JInt → JResult JInt := rt putfieldC Cell.setC getfieldC (fun c => c.c)
def rtI : JInt → JResult JInt := rt putfield Cell.setI getfield (fun c => c.i)
/-- `x.fJ = (long) v * 4294967297; (int)(x.fJ >> 32) + (int) x.fJ`. -/
def rtJ (v : JInt) : JResult JInt := do
  let o : Option Cell := some {}
  checkNonnull o
  let o' ← putfield o Cell.setL (lmul (i2l v) 4294967297#64)
  let o := some o'
  checkNonnull o
  let x ← getfield o (fun c => c.l)
  pure (iadd (l2i (lshr x 32#32)) (l2i x))

def fresh : JResult JInt := do
  let o : Option Cell := some {}
  checkNonnull o; let a ← getfield o (fun c => c.i)
  checkNonnull o; let b ← getfieldB o (fun c => c.b)
  checkNonnull o; let z ← getfieldZ o (fun c => c.z)
  checkNonnull o; let s ← getfieldS o (fun c => c.s)
  checkNonnull o; let c ← getfieldC o (fun c => c.c)
  checkNonnull o; let l ← getfield o (fun c => c.l)
  checkNonnull o; let fa ← getfield o (fun c => c.a)
  checkNonnull o; let fo ← getfield o (fun c => c.o)
  pure (iadd (iadd (iadd (iadd (iadd (iadd (iadd a b) z) s) c) (l2i l)) (if isnull fa then 100#32 else 0#32)) (if isnull fo then 1000#32 else 0#32))

/-- `fresh` of the fixture `FieldOps.asm`: its constructor stores `new int[0]` into `fA` (an accepted constructor assigns every
field of an array type, docs/ownership.md section 4; M4-T2a, A4), so the scalar fields are zero and the array field is not null.
`review.FieldOps` has no object field: the listing adds 1000 itself. -/
def fxFresh : JResult JInt := do
  let o : Option Cell := some {}
  checkNewsize 0#32
  let e ← newarrayI 0#32
  checkNonnull o; let o0 ← putfield o Cell.setA (some e)
  let o := some o0
  checkNonnull o; let a ← getfield o (fun c => c.i)
  checkNonnull o; let b ← getfieldB o (fun c => c.b)
  checkNonnull o; let z ← getfieldZ o (fun c => c.z)
  checkNonnull o; let s ← getfieldS o (fun c => c.s)
  checkNonnull o; let c ← getfieldC o (fun c => c.c)
  checkNonnull o; let l ← getfield o (fun c => c.l)
  checkNonnull o; let fa ← getfield o (fun c => c.a)
  pure (iadd (iadd (iadd (iadd (iadd (iadd (iadd a b) z) s) c) (l2i l)) (if isnull fa then 100#32 else 0#32)) 1000#32)

def frame (v : JInt) : JResult JInt := do
  let o : Option Cell := some {}
  checkNonnull o; let o1 ← putfield o Cell.setI v
  let o := some o1
  checkNonnull o; let o2 ← putfieldB o Cell.setB (iadd v 1#32)
  let o := some o2
  checkNonnull o; let o3 ← putfieldC o Cell.setC (iadd v 2#32)
  let o := some o3
  checkNonnull o; let x ← getfield o (fun c => c.i)
  checkNonnull o; let y ← getfieldB o (fun c => c.b)
  checkNonnull o; let w ← getfieldC o (fun c => c.c)
  pure (iadd (iadd x (imul y 3#32)) (imul w 5#32))

def twice (v w : JInt) : JResult JInt := do
  let o : Option Cell := some {}
  checkNonnull o; let o1 ← putfieldB o Cell.setB v
  let o := some o1
  checkNonnull o; let o2 ← putfieldB o Cell.setB w
  let o := some o2
  checkNonnull o; getfieldB o (fun c => c.b)

def getNull (check : Bool) : JResult JInt := do
  let o : Option Cell := none
  if check then checkNonnull o
  getfield o (fun c => c.i)

def putNull (check : Bool) (v : JInt) : JResult JInt := do
  let o : Option Cell := none
  if check then checkNonnull o
  let _ ← putfieldB o Cell.setB v
  pure 0#32

/-- `x = null; x.fI = 1 / v`: the division (its check, then the step) before the receiver is tested. -/
def putOrder (check : Bool) (v : JInt) : JResult JInt := do
  checkDivisor v
  let q ← idiv 1#32 v
  let o : Option Cell := none
  if check then checkNonnull o
  let _ ← putfield o Cell.setI q
  pure 0#32

/-- `x.fA = new int[1]; x.fA[0] = v; x.fA[0]`: the row read from the field is written through and stored back (ownership.md section 9). -/
def arrField (v : JInt) : JResult JInt := do
  let o : Option Cell := some {}
  checkNewsize 1#32
  let a ← newarrayI 1#32
  checkNonnull o; let o1 ← putfield o Cell.setA (some a)
  let o := some o1
  checkNonnull o; let r ← getfield o (fun c => c.a)
  checkNonnull r; checkIndex r 0#32
  let r' ← iastore r 0#32 v
  checkNonnull o; let o2 ← putfield o Cell.setA (some r')
  let o := some o2
  checkNonnull o; let r2 ← getfield o (fun c => c.a)
  checkNonnull r2; checkIndex r2 0#32
  iaload r2 0#32

def arrNull : JResult JInt := do
  let o : Option Cell := some {}
  checkNonnull o; let r ← getfield o (fun c => c.a)
  checkNonnull r; checkIndex r 0#32
  iaload r 0#32

/-- `x.fO = new Y(); x.fO.fB = v; x.fO.fB`. -/
def nested (v : JInt) : JResult JInt := do
  let o : Option Cell := some {}
  let y : Option Inner := some {}
  checkNonnull o; let o1 ← putfield o Cell.setO y
  let o := some o1
  checkNonnull o; let t ← getfield o (fun c => c.o)
  checkNonnull t; let t' ← putfieldB t (fun c v => { c with b := v }) v
  checkNonnull o; let o2 ← putfield o Cell.setO (some t')
  let o := some o2
  checkNonnull o; let t2 ← getfield o (fun c => c.o)
  checkNonnull t2; getfieldB t2 (fun c => c.b)

def nestedNull : JResult JInt := do
  let o : Option Cell := some {}
  checkNonnull o; let t ← getfield o (fun c => c.o)
  checkNonnull t; getfieldB t (fun c => c.b)

-- the application exception classes of the probe and of the fixture, as the emitter writes them from the class records' `super`
def myExn : JExn := JExn.sub "p.A$MyExn" JExn.runtimeException
def anon : JExn := JExn.sub "p.A$1" myExn
def exnE : JExn := JExn.sub "p.E" JExn.exception
def exnF : JExn := JExn.sub "p.F" JExn.illegalStateException
def fxExn : JExn := JExn.sub "review.FieldOps$MyExn" JExn.runtimeException
def fxAnon : JExn := JExn.sub "review.FieldOps$1" fxExn

def throwApp (k : JInt) : JResult JInt :=
  if icmpeq k 0#32 then .throw myExn
  else if icmpeq k 1#32 then .throw anon
  else if icmpeq k 2#32 then .throw exnE
  else if icmpeq k 3#32 then .throw exnF
  else .ok k

def named : List JExn :=
  [myExn, anon, exnE, exnF, JExn.throwable, JExn.exception, JExn.runtimeException, JExn.nullPointerException,
   JExn.arithmeticException, JExn.indexOutOfBoundsException, JExn.arrayIndexOutOfBoundsException,
   JExn.negativeArraySizeException, JExn.arrayStoreException, JExn.illegalArgumentException,
   JExn.illegalStateException, JExn.unsupportedOperationException]

def chain (cls : String) : String :=
  match named.find? (fun e => e.cls == cls) with
  | some e => " <- ".intercalate (e.cls :: e.supers)
  | none => s!"no such class {cls}"

/-- What the bridge writes for a throw of the class: the outcome line without its leading members. -/
def encode (cls : String) : String :=
  let s := Bridge.encodeOutcome (.throw cls)
  "{" ++ (s.dropWhile (· != ',')).drop 1

def probe (op : String) (args : List Int) : JResult JInt :=
  let as := args.map i32
  let arg (k : Nat) : JInt := as.getD k 0#32
  match op with
  | "rtZ" | "boolRt" => rtZ (arg 0)
  | "rtB" | "byteRt" => rtB (arg 0)
  | "rtS" | "shortRt" => rtS (arg 0)
  | "rtC" | "charRt" => rtC (arg 0)
  | "rtI" | "intRt" => rtI (arg 0)
  | "rtJ" | "longRt" => rtJ (arg 0)
  | "fresh" => fresh
  | "fxFresh" => fxFresh
  | "frame" => frame (arg 0)
  | "twice" => twice (arg 0) (arg 1)
  | "getNull" => getNull true
  | "getNullBare" => getNull false
  | "putNull" => putNull true (arg 0)
  | "putNullBare" => putNull false (arg 0)
  | "putOrder" => putOrder true (arg 0)
  | "putOrderBare" => putOrder false (arg 0)
  | "arrField" => arrField (arg 0)
  | "arrNull" => arrNull
  | "nested" => nested (arg 0)
  | "nestedNull" => nestedNull
  | "throwApp" => throwApp (arg 0)
  | "throwIt" => if icmplt (arg 0) 0#32 then .throw fxExn else .ok (arg 0)
  | "throwAnon" => if icmplt (arg 0) 0#32 then .throw fxAnon else .ok (arg 0)
  | _ => .throw ⟨"no such probe", []⟩

def render (r : JResult JInt) : String :=
  match r with
  | .ok v => toString v.toInt
  | .throw e => s!"throws {e.cls}"
  | .div => "div"

/-- `rtB49` is `rtB`: the class-file version is the JVM's question, the runtime has one answer. -/
def stripVersion (op : String) : String :=
  if op.endsWith "49" || op.endsWith "50" || op.endsWith "52" then String.ofList op.toList.dropLast.dropLast else op

def unary (op : String) : Option (JInt → JResult JInt) :=
  match stripVersion op with
  | "rtZ" => some rtZ | "rtB" => some rtB | "rtS" => some rtS | "rtC" => some rtC | "rtI" => some rtI | "rtJ" => some rtJ
  | _ => none

def main : IO Unit := do
  let some path ← IO.getEnv "ACHATES_REVIEW_CASES" | throw (IO.userError "ACHATES_REVIEW_CASES is not set")
  let text ← IO.FS.readFile path
  for raw in text.splitOn "\n" do
    let line := raw
    if line.isEmpty || line.startsWith "#" then continue
    let cs := (line.splitOn " ").filter (· != "")
    match cs with
    | "sum" :: op :: lo :: hi :: [] =>
      match unary op with
      | some f =>
        let mut acc : JInt := 0#32
        for v in [0:(hi.toInt! - lo.toInt! + 1).toNat] do
          match f (i32 (lo.toInt! + v)) with
          | .ok r => acc := acc * 31#32 + r
          | _ => acc := acc   -- a throw in a sum: the JVM would stop; none of the summed probes throws
        IO.println s!"{line} => {acc.toInt}"
      | none => IO.println s!"{line} => no such probe"
    | "chain" :: cls :: [] => IO.println s!"{line} => {chain cls}"
    | "encode" :: cls :: [] => IO.println s!"{line} => {encode cls}"
    | "fx" :: op :: rest => IO.println s!"{line} => {render (probe (if op == "fresh" then "fxFresh" else op) (rest.map String.toInt!))}"
    | op :: rest => IO.println s!"{line} => {render (probe (stripVersion op) (rest.map String.toInt!))}"
    | [] => pure ()

end Review

#eval Review.main
