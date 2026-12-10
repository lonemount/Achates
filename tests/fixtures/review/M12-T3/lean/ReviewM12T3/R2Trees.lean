import AchatesExec.Sem
open Sem Sem.Ir

/-!
F2's repair (review of M12-T3, round 2): a node's support is read on the tree of its root. Ownership 3.1,
"Nodes": "It is a type only when no node of its tree declares an instance field and **every variant of
its tree** is a type under the variant rule"; "A cycle through a node and its variants remains open,
including a cycle between trees"; "Value and owned variants keep their own classification when used
through their own type". Note m12-t1 section 5: a node-typed field of a value class needs a supported node
"all of whose variants are value classes".

The classes (javac 21, `tools/c/M.java`, records as `achates extract` writes them, `expected/R2-classes.json`;
`run.sh` checks the checker's verdicts on them):
  A  RA { NA { VA {final int x} }, XA {final NA n} }, HA {final NA n}: XA closes a cycle through NA and its
     tree, so NA, XA and HA are open (checker: tagNA, getHA REJECTED); VA keeps its type (xVA ACCEPTED).
  B  RB { NB { VB {final int x} }, XB {int[] a} }, HB {final NB n}, OB {NB n}: an owned sibling variant
     leaves NB supported; HB is a value class, OB owned (tagNB, getHB, idHB, getOB ACCEPTED). RB, whose
     variants below include the owned XB, is no value-class field type.
  C  RC {final int k} { NC { VC }, YC }, HC {final NC n}: the root declares a field (tagNC, getHC REJECTED).
  D  RD { ND1 { ND2 { VD } }, YD {final double d} }, HD {final ND2 n}: the open variant hangs off the root
     two levels above ND2 (tagND, getHD REJECTED).
Every `#guard` must hold and every `decide` close; the file must print nothing.
-/

namespace ReviewM12T3.R2Trees

def fin (name super : String) (fields : List Field := []) : Class := { name, super, fields }
def node (name super : String) (permitted : List String) (fields : List Field := []) : Class :=
  { name, kind := "abstract", super, fields, «sealed» := some permitted }
def fx (n : String) (t : Ty) (f : Bool := true) : Field := ⟨n, t, f, false, false⟩

def doc : Doc := { classes := [
  fin "c.HA" "java.lang.Object" [fx "n" (.cls "c.NA")],
  fin "c.HB" "java.lang.Object" [fx "n" (.cls "c.NB")],
  fin "c.HC" "java.lang.Object" [fx "n" (.cls "c.NC")],
  fin "c.HD" "java.lang.Object" [fx "n" (.cls "c.ND2")],
  node "c.NA" "c.RA" ["c.VA"], node "c.NB" "c.RB" ["c.VB"], node "c.NC" "c.RC" ["c.VC"],
  node "c.ND1" "c.RD" ["c.ND2"], node "c.ND2" "c.ND1" ["c.VD"],
  fin "c.OB" "java.lang.Object" [fx "n" (.cls "c.NB") false],
  node "c.RA" "java.lang.Object" ["c.NA", "c.XA"], node "c.RB" "java.lang.Object" ["c.NB", "c.XB"],
  node "c.RC" "java.lang.Object" ["c.NC", "c.YC"] [fx "k" .I],
  node "c.RD" "java.lang.Object" ["c.ND1", "c.YD"],
  fin "c.VA" "c.NA" [fx "x" .I], fin "c.VB" "c.NB" [fx "x" .I], fin "c.VC" "c.NC" [fx "x" .I],
  fin "c.VD" "c.ND2" [fx "x" .I],
  fin "c.XA" "c.RA" [fx "n" (.cls "c.NA")], fin "c.XB" "c.RB" [fx "a" (.arr .I) false],
  fin "c.YC" "c.RC", fin "c.YD" "c.RD" [fx "d" (.other "D")]] }

/-- A value or an owned class, or a supported node as a field type of an owned class. -/
def typed (n : String) : Bool := classTypeAt doc (doc.classes.length + 1) false n
/-- A value class, or a supported node all of whose variants below are value classes. -/
def valueTyped (n : String) : Bool := classTypeAt doc (doc.classes.length + 1) true n

-- A: the sibling cycle through NA is open; the variant VA keeps its type.
#guard !typed "c.NA" && !typed "c.RA" && !typed "c.XA" && !typed "c.HA"
#guard valueClass doc "c.VA"
-- B: an owned sibling leaves NB supported; HB value, OB owned, RB no value-class field type.
#guard valueTyped "c.NB" && valueClass doc "c.HB" && valueClass doc "c.VB"
#guard typed "c.OB" && !valueClass doc "c.OB" && typed "c.XB" && !valueClass doc "c.XB"
#guard typed "c.RB" && !valueTyped "c.RB"
-- C: a field on the root opens every node, and VC (a node on its chain declares a field).
#guard !typed "c.NC" && !typed "c.HC" && !typed "c.VC" && !typed "c.YC"
-- D: the root two levels up is found; every node is open; VD keeps its type.
#guard !typed "c.ND2" && !typed "c.ND1" && !typed "c.RD" && !typed "c.HD"
#guard valueClass doc "c.VD"

-- The set is computable by `decide` (note sections 7 and 9).
example : valueClass doc "c.HB" = true := by decide
example : valueClass doc "c.HA" = false := by decide
example : valueClass doc "c.HD" = false := by decide

end ReviewM12T3.R2Trees
