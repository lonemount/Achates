import AchatesProof.Tv.PreparedTreeType
import AchatesProof.Tv.PreparedVariantCycles

/-! Negative tree metadata and the production mixed-mode sealed/field
cycle. All metadata is prepared by commands, with no handwritten rfl stubs. -/
namespace AchatesProof.Tv.PreparedTreeTypeTests
open Lean Meta Elab Command Tactic

elab "completed_type_eq" : tactic => withMainContext do
  let goal ← getMainGoal
  let some (_, left, right) := (← goal.getType).eq? | throwError "expected equality"
  let (value, checked) ← ClassFacts.equation left
  unless ← isDefEq value right do throwError "wrong completed type"
  goal.assign checked
  replaceMainGoal []

namespace RecordRoot
def empty : List String := []
def c : Sem.Ir.Class := {
  name := "Node", kind := "abstract", super := "java.lang.Record", «sealed» := some empty}
def classes : List Sem.Ir.Class := [c]
def doc : Sem.Ir.Doc := {classes := classes}
achates_tv_source classes
achates_tv_source doc.classes
achates_tv_select classes "Node"
achates_tv_select doc.classes "Node"
achates_tv_class_chain doc "java.lang.Record"
achates_tv_class_chain doc "Node"
achates_tv_class_last doc "java.lang.Record"
achates_tv_class_last doc "Node"
achates_tv_tree_root doc "Node"
achates_tv_class_type_tree doc true "Node"
theorem no_root (fuel : Nat) : Sem.classTypeAt doc fuel true "Node" = false := by completed_type_eq
#print axioms no_root
end RecordRoot

namespace VariantCycle
def children : List String := ["Node"]
def c : Sem.Ir.Class := {name := "Node", kind := "abstract", «sealed» := some children}
def classes : List Sem.Ir.Class := [c]
def doc : Sem.Ir.Doc := {classes := classes}
achates_tv_source classes
achates_tv_source doc.classes
achates_tv_source children
achates_tv_select classes "Node"
achates_tv_select doc.classes "Node"
achates_tv_contains children "Node"
achates_tv_class_chain doc "java.lang.Object"
achates_tv_class_chain doc "Node"
achates_tv_class_last doc "java.lang.Object"
achates_tv_class_last doc "Node"
achates_tv_tree_root doc "Node"
achates_tv_variants_bad_member doc children "Node" "Node"
achates_tv_variants_bad_closed doc children children
achates_tv_variants_bad doc children "Node"
achates_tv_class_type_tree doc false "Node"
theorem no_variants (fuel : Nat) : Sem.classTypeAt doc fuel false "Node" = false := by completed_type_eq
#print axioms no_variants
end VariantCycle

namespace MixedMode
def children : List String := ["Leaf"]
def r : Sem.Ir.Class := {name := "Root", kind := "abstract", «sealed» := some children}
def c : Sem.Ir.Class := {
  name := "Leaf", kind := "final", super := "Root",
  fields := [{name := "root", ty := .cls "Root", isFinal := true}]}
def classes : List Sem.Ir.Class := [r, c]
def doc : Sem.Ir.Doc := {classes := classes}
def yes : List String := ["Root"]
def ownCycle : List String := ["Root", "Leaf"]
def no : List String := ["Root", "Leaf"]
achates_tv_source classes
achates_tv_source doc.classes
achates_tv_source children
achates_tv_source yes
achates_tv_source ownCycle
achates_tv_source no
achates_tv_select classes "Root"
achates_tv_select doc.classes "Root"
achates_tv_select classes "Leaf"
achates_tv_select doc.classes "Leaf"
achates_tv_class_chain doc "java.lang.Object"
achates_tv_class_chain doc "Root"
achates_tv_class_last doc "java.lang.Object"
achates_tv_class_last doc "Root"
achates_tv_tree_root doc "Root"
achates_tv_variants doc "Leaf"
achates_tv_variants_children doc children
achates_tv_variants doc "Root"
achates_tv_contains yes "Root"
achates_tv_contains no "Root"
achates_tv_contains no "Leaf"
run_cmd liftTermElabM do
  let variants ← PreparedVariants.get (mkConst ``doc) (mkStrLit "Root")
  let rec prepare (source : Expr) : MetaM Unit := do
    let node ← Source.get source
    match node.shape with
    | .leaf _ => pure ()
    | .link child => prepare child
    | .join children => for child in children do prepare child
    discard <| SourceContains.prepare source (mkStrLit "Leaf")
  prepare variants.value.appArg!
achates_tv_class_type_variant doc yes no true "Root" "Leaf"
achates_tv_class_type_variant doc yes no false "Root" "Leaf"
achates_tv_class_type_field doc yes no false "Leaf" 0
achates_tv_class_type_closed doc yes no true yes
achates_tv_class_type_closed doc yes no false no
achates_tv_class_type_bad doc yes no true "Root"
achates_tv_class_type_bad doc yes no false "Root"
achates_tv_class_type_bad doc yes no false "Leaf"
theorem sealed_field_cycle (fuel : Nat) : Sem.classTypeAt doc fuel true "Root" = false := by
  completed_type_eq
theorem owned_cycle (fuel : Nat) : Sem.classTypeAt doc fuel false "Leaf" = false := by completed_type_eq

achates_tv_contains ownCycle "Root"
achates_tv_contains ownCycle "Leaf"
achates_tv_class_type_variant doc ownCycle no true "Root" "Leaf" !
achates_tv_class_type_field doc ownCycle no true "Leaf" 0
achates_tv_class_type_variant doc ownCycle no false "Root" "Leaf"
achates_tv_class_type_field doc ownCycle no false "Leaf" 0
achates_tv_class_type_closed doc ownCycle no true ownCycle
achates_tv_class_type_closed doc ownCycle no false no
achates_tv_class_type_bad doc ownCycle no true "Leaf"
theorem value_variant_cycle (fuel : Nat) : Sem.classTypeAt doc fuel true "Leaf" = false := by completed_type_eq
#print axioms sealed_field_cycle
#print axioms owned_cycle
#print axioms value_variant_cycle
end MixedMode
end AchatesProof.Tv.PreparedTreeTypeTests
