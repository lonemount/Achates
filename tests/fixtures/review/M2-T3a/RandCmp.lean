-- Reviewer program for M2-T3a: the Lean side of the random differential (RandCmp.java is the JDK
-- side). Not an `achates fixtures` fixture (no marker); run.sh runs it with `lake env lean --run`.
import AchatesExec
open Java

/-!
The same SplitMix64 stream as `RandCmp.java` (seed 42, restarted for each row kind), the same row
kinds in the same order, printed the same way (`toInt`; a branch prints 1 when the jump is taken).
The derived operands (`lcmp_lo`, `_near`, `_small`) are computed with the M1 operations `ladd`,
`lsub`, `iadd`, `isub`, `iand`, `i2l` and the `BitVec` masks, which wrap as Java does.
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

def bit (b : Bool) : String := if b then "1" else "0"

/-- `n` rows of `op`, each from a fresh draw of the restarted stream: `draw` makes the operands. -/
def rows (op : String) (n : Nat) (draw : Sm → Sm × (String × String × String)) : IO Unit := do
  let mut g : Sm := ⟨42⟩
  for _ in [0:n] do
    let (g', (a, b, r)) := draw g
    g := g'
    IO.println s!"{op} {a} {b} {r}"

def conds : List (String × (JInt → JInt → Bool)) :=
  [("eq", icmpeq), ("ne", icmpne), ("lt", icmplt), ("ge", icmpge), ("gt", icmpgt), ("le", icmple)]

def main (args : List String) : IO Unit := do
  let n := (args.head? >>= String.toNat?).getD 100
  rows "lcmp" n fun g =>
    let (g, a) := nl g; let (g, b) := nl g
    (g, (toString a.toInt, toString b.toInt, toString (lcmp a b).toInt))
  rows "lcmp_lo" n fun g =>
    let (g, a) := nl g; let (g, c) := nl g
    let b := (a &&& 0xFFFFFFFF#64) ||| (c &&& 0xFFFFFFFF00000000#64)
    (g, (toString a.toInt, toString b.toInt, toString (lcmp a b).toInt))
  rows "lcmp_near" n fun g =>
    let (g, a) := nl g; let (g, x) := ni g
    let b := lsub (ladd a (i2l (iand x 3#32))) 1#64
    (g, (toString a.toInt, toString b.toInt, toString (lcmp a b).toInt))
  for (c, f) in conds do
    rows s!"if_icmp{c}" n fun g =>
      let (g, a) := ni g; let (g, b) := ni g
      (g, (toString a.toInt, toString b.toInt, bit (f a b)))
    rows s!"if_icmp{c}_near" n fun g =>
      let (g, a) := ni g; let (g, x) := ni g
      let b := isub (iadd a (iand x 3#32)) 1#32
      (g, (toString a.toInt, toString b.toInt, bit (f a b)))
  for (c, f) in conds do
    rows s!"if{c}" n fun g =>
      let (g, a) := ni g
      (g, (toString a.toInt, "_", bit (f a 0#32)))
    rows s!"if{c}_small" n fun g =>
      let (g, x) := ni g
      let a := isub (iand x 7#32) 3#32
      (g, (toString a.toInt, "_", bit (f a 0#32)))
