import AchatesProof.Templates
import ReviewM8T5e.Models.Objects

/- F4 (round 2): honest statements about object methods, which the command must accept. Section 2 of
   M8-T5:docs/promise/proof-templates.md (the reach rule): "Other models of the package, the package's `Types` and
   `Consts`, the library and Lean's own constants are allowed"; `$binders*` lists "an object type of the package".
   A class's structure, its constructor and its fields are constants of `Types`: none holds a method's code.

   The round-2 repair of F2 (`modelReachRoots`) forbids every constant the model's value uses that lies under a
   constant of any generated module. The structure's constructor and projections lie under `spec.FsOne.«#T»`, a
   constant of `ReviewM8T5e.Models.Types`, so they become forbidden roots:
   - writeOk: `writeOne` uses `spec.FsOne.«#T».mk`, and the walk of every hole that names the type
     `spec.FsOne.«#T»` (here `pre`'s binder type; also `fun _ _ => True`, and the witness `spec.FsOne.«#zero»`)
     reaches it through the structure's constructors: "reaches model declaration spec.FsOne.«#T».mk".
   - readOk: `readOne` uses the projections, and a spec that reads a field is refused: "reaches model declaration
     spec.FsOne.«#T».«#x»".
   The round-1 command and the reviewer's round-1 plant (extra roots in the model's own module only) accept both,
   with the #check types below. -/
namespace ReviewM8T5e.F4Objects

-- exnFree of a setter: it returns whenever the object is not null.
achates_theorem exnFree writeOk (p0 : Option spec.FsOne.«#T») (p1 : JInt) where
  (pre := fun p0 _ => p0 ≠ none) (model := _root_.spec.FieldSameNameTypes.writeOne) := by
  cases p0 with
  | none => exact absurd rfl hpre
  | some c =>
    exact ⟨_, by
      simp only [spec.FieldSameNameTypes.writeOne, Java.checkNonnull, Java.checkNonnull.holder.eq,
        Java.checkNonnull.real, Java.putfield, Java.putfield.holder.eq, Java.putfield.real, JField.storeField]
      rfl⟩
achates_witness exnFree writeOk some spec.FsOne.«#zero», 0#32

-- funCorrect of a getter: its result is the sum of the two fields, read from the structure.
achates_theorem funCorrect readOk (p0 : Option spec.FsOne.«#T») where
  (pre := fun p0 => p0 ≠ none) (model := _root_.spec.FieldSameNameTypes.readOne)
  spec := (fun p0 => match p0 with
    | some c => Java.ladd (Java.i2l c.«#x») c.«#y»
    | none => 0#64) := by
  cases p0 with
  | none => exact absurd rfl hpre
  | some c =>
    simp only [spec.FieldSameNameTypes.readOne, Java.checkNonnull, Java.checkNonnull.holder.eq,
      Java.checkNonnull.real, Java.getfield, Java.getfield.holder.eq, Java.getfield.real, JField.loadField]
    rfl
achates_witness funCorrect readOk some spec.FsOne.«#zero»

-- The schema instances, as the command gives them.
example : ∀ (p0 : Option spec.FsOne.«#T») (p1 : JInt), (fun p0 _ => p0 ≠ none) p0 p1 →
    ∃ r, spec.FieldSameNameTypes.writeOne p0 p1 = _root_.JResult.ok r := writeOk
example : ∀ (p0 : Option spec.FsOne.«#T»), (fun p0 => p0 ≠ none) p0 →
    spec.FieldSameNameTypes.readOne p0 = _root_.JResult.ok ((fun p0 => match p0 with
      | some c => Java.ladd (Java.i2l c.«#x») c.«#y»
      | none => 0#64) p0) := readOk

end ReviewM8T5e.F4Objects
