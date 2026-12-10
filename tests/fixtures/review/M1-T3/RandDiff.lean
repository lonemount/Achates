-- achates-fixture
-- source: review:M1-T3
-- feature: the 26 M1 operations on operands outside the edge grid (Lean side of the differential)
-- verdict: ACCEPT             (its rows must equal those of RandDiff.java byte for byte)
-- evidence: diff              (run.sh: `lake env lean --run RandDiff.lean N`, cmp against the JDK)
-- compilers: lean v4.34.1
import AchatesExec
open Java

/-!
The same SplitMix64 stream as `RandDiff.java` (seed 42, restarted per operation), the same
operations in the same order, printed the same way (`toInt`, `AE` for the exception). `ii` draws
two ints, `ll` two longs, `li` a long and an int, so the streams line up with the Java side's
`(int) next()` (the low 32 bits) and `next()`.
-/

structure Sm where
  s : UInt64

def Sm.next (g : Sm) : Sm × UInt64 :=
  let s := g.s + 0x9E3779B97F4A7C15
  let z := s
  let z := (z ^^^ (z >>> 30)) * 0xBF58476D1CE4E5B9
  let z := (z ^^^ (z >>> 27)) * 0x94D049BB133111EB
  (⟨s⟩, z ^^^ (z >>> 31))

def ni (g : Sm) : Sm × JInt := let (g, z) := g.next; (g, z.toUInt32.toBitVec)
def nl (g : Sm) : Sm × JLong := let (g, z) := g.next; (g, z.toBitVec)

def show32 : JResult JInt → String
  | .ok v => toString v.toInt
  | .throw e => if e = JExn.arithmeticException then "AE" else s!"throw {e.cls}"
  | .div => "DIV"
def show64 : JResult JLong → String
  | .ok v => toString v.toInt
  | .throw e => if e = JExn.arithmeticException then "AE" else s!"throw {e.cls}"
  | .div => "DIV"

def ii (op : String) (n : Nat) (f : JInt → JInt → JResult JInt) : IO Unit := do
  let mut g : Sm := ⟨42⟩
  for _ in [0:n] do
    let (g1, a) := ni g
    let (g2, b) := ni g1
    g := g2
    IO.println s!"{op} {a.toInt} {b.toInt} {show32 (f a b)}"

def ll (op : String) (n : Nat) (f : JLong → JLong → JResult JLong) : IO Unit := do
  let mut g : Sm := ⟨42⟩
  for _ in [0:n] do
    let (g1, a) := nl g
    let (g2, b) := nl g1
    g := g2
    IO.println s!"{op} {a.toInt} {b.toInt} {show64 (f a b)}"

def li (op : String) (n : Nat) (f : JLong → JInt → JLong) : IO Unit := do
  let mut g : Sm := ⟨42⟩
  for _ in [0:n] do
    let (g1, a) := nl g
    let (g2, b) := ni g1
    g := g2
    IO.println s!"{op} {a.toInt} {b.toInt} {(f a b).toInt}"

def main (args : List String) : IO Unit := do
  let n := (args.head? >>= String.toNat?).getD 100
  let t (f : JInt → JInt → JInt) := fun a b => JResult.ok (f a b)
  let tl (f : JLong → JLong → JLong) := fun a b => JResult.ok (f a b)
  ii "iadd" n (t iadd)
  ii "isub" n (t isub)
  ii "imul" n (t imul)
  ii "idiv" n (fun a b => idiv a (iand b 7#32))
  ii "irem" n (fun a b => irem a (iand b 7#32))
  ii "iand" n (t iand)
  ii "ior" n (t ior)
  ii "ixor" n (t ixor)
  ii "ishl" n (t ishl)
  ii "ishr" n (t ishr)
  ii "iushr" n (t iushr)
  ii "ineg" n (fun a _ => .ok (ineg a))
  ii "i2l_lo" n (fun a _ => .ok (l2i (lushr (i2l a) 32#32)))
  ll "ladd" n (tl ladd)
  ll "lsub" n (tl lsub)
  ll "lmul" n (tl lmul)
  ll "ldiv" n (fun a b => ldiv a (land b 7#64))
  ll "lrem" n (fun a b => lrem a (land b 7#64))
  ll "land" n (tl land)
  ll "lor" n (tl lor)
  ll "lxor" n (tl lxor)
  li "lshl" n lshl
  li "lshr" n lshr
  li "lushr" n lushr
  ll "lneg" n (fun a _ => .ok (lneg a))
  ll "l2i" n (fun a _ => .ok (i2l (l2i a)))
