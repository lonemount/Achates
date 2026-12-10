import AchatesExec.Sem
open Sem Sem.Ir

/-!
F2 (review of M12-T3, round 1). Design note m12-t1 section 5: "a node is supported when no node of its
tree declares an instance field and every variant of its tree is a value class or an owned class
(3.1, "Nodes")"; "a value class is a class `C` that is a plain class (…) or a variant, and such that every
field of `C` is `final` and has a scalar type, the type of a value class, or the type of a supported node
all of whose variants are value classes". docs/ownership.md 3.1, "Nodes": "It is a type only when no node
of its tree declares an instance field and **every variant of its tree** is a type under the variant rule.
A variant with an unsupported field therefore makes every node of that tree open".

The classes (javac 21, records as `achates extract` writes them; `run.sh` checks the checker's verdicts):
  abstract sealed class R permits N, X {}          abstract sealed class N extends R permits V {}
  final class V extends N { final int x; }          final class X extends R { final float f; }
  final class H { final N n; }
and the control tree R2 { N2 { V2 { final int x } }, Y { final int y } }, H2 { final N2 n }.
X's `float` makes R's tree unsupported, so N is open and H is no value class (the checker:
`n.M#idH(Ln/H;)Ln/H;` and `n.M#tagN(Ln/N;)I` REJECTED with UNSUPPORTED_TYPE). `Sem.classTypeAt` reads N's
support from the variants below N alone (V), so `Sem.valueClass doc "n.H"` is true, and `Sem.fp` leaves
H's objects out of every footprint. Every `#guard` must hold; the file must print nothing.
-/

namespace ReviewM12T3.F2

def fin (name super : String) (fields : List Field := []) : Class := { name, super, fields }
def node (name super : String) (permitted : List String) : Class :=
  { name, kind := "abstract", super, «sealed» := some permitted }

def doc : Doc := { classes := [
  fin "n.H" "java.lang.Object" [⟨"n", .cls "n.N", true, false, false⟩],
  fin "n.H2" "java.lang.Object" [⟨"n", .cls "n.N2", true, false, false⟩],
  node "n.N" "n.R" ["n.V"], node "n.N2" "n.R2" ["n.V2"],
  node "n.R" "java.lang.Object" ["n.N", "n.X"], node "n.R2" "java.lang.Object" ["n.N2", "n.Y"],
  fin "n.V" "n.N" [⟨"x", .I, true, false, false⟩], fin "n.V2" "n.N2" [⟨"x", .I, true, false, false⟩],
  fin "n.X" "n.R" [⟨"f", .other "F", true, false, false⟩], fin "n.Y" "n.R2" [⟨"y", .I, true, false, false⟩]] }

-- Controls (hold on the branch): variants keep their own types in an unsupported tree; X is open;
-- the supported control tree gives a value class H2.
#guard valueClass doc "n.V"
#guard !valueClass doc "n.X"
#guard valueClass doc "n.V2"
#guard valueClass doc "n.H2"

-- The finding: H's field has the type of a node of an unsupported tree.
#guard !valueClass doc "n.H"

-- So an object of H is in the footprint (section 5: "its members that are arrays or objects of a class
-- that is no value class"), as an object of the checker's open classes is.
def heap : Heap := ⟨2, [(0, .obj "n.V" [(("n.V", "x"), .int 1)]), (1, .obj "n.H" [(("n.H", "n"), .ref (some 0))])]⟩
example : fp doc heap (.ref (some 1)) 1 := ⟨.refl, by change valueClass doc "n.H" = false; native_decide⟩

end ReviewM12T3.F2
