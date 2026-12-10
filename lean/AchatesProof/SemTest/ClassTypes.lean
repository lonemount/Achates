import AchatesExec.Sem

namespace SemTest.ClassTypes
open Sem Sem.Ir

private def node (name super : String) (children : List String) : Class :=
  { name, super, kind := "abstract", «sealed» := some children }
private def holder (name : String) (ty : Ty) (final : Bool := true) : Class :=
  { name, fields := [⟨"n", ty, final, false, false⟩] }

private def bad : Doc := { classes := [
  node "p.R" "java.lang.Object" ["p.N", "p.X"], node "p.N" "p.R" ["p.V"],
  { name := "p.V", super := "p.N", fields := [⟨"x", .I, true, false, false⟩] },
  { name := "p.X", super := "p.R", fields := [⟨"f", .other "F", true, false, false⟩] },
  holder "p.H" (.cls "p.N"), holder "p.O" (.cls "p.N") false] }

-- An unsupported sibling opens every node of its root's tree; variants keep their types.
example : valueClass bad "p.V" = true := by decide
example : valueClass bad "p.X" = false := by decide
example : valueClass bad "p.H" = false := by decide
example : classTypeAt bad (bad.classes.length + 1) false "p.O" = false := by decide
example : (treeRoot bad "p.N").map (·.name) = some "p.R" := by decide

-- Root support permits owned siblings. Value fields ask only for value variants below their node.
private def mixed : Doc := { bad with classes := bad.classes.map fun c =>
  if c.name == "p.X" then { c with fields := [⟨"a", .arr .I, false, false, false⟩] } else c }
example : valueClass mixed "p.H" = true := by decide
example : classTypeAt mixed (mixed.classes.length + 1) false "p.O" = true := by decide
example : classTypeAt mixed (mixed.classes.length + 1) true "p.R" = false := by decide
example : classTypeAt mixed (mixed.classes.length + 1) false "p.R" = true := by decide

-- An instance field on a sibling node also opens the entire tree.
private def nodeField : Doc := { classes := [
  node "p.R" "java.lang.Object" ["p.N", "p.S"], node "p.N" "p.R" ["p.V"],
  { node "p.S" "p.R" ["p.X"] with fields := [⟨"bad", .I, true, false, false⟩] },
  { name := "p.V", super := "p.N" }, { name := "p.X", super := "p.S" }, holder "p.H" (.cls "p.N")] }
example : valueClass nodeField "p.V" = true := by decide
example : valueClass nodeField "p.H" = false := by decide

private def cyclic : Doc := { classes := [node "p.A" "p.B" ["p.B"], node "p.B" "p.A" ["p.A"]] }
example : (treeRoot cyclic "p.A").isNone = true := by decide
example : classTypeAt cyclic 3 false "p.A" = false := by decide

end SemTest.ClassTypes
