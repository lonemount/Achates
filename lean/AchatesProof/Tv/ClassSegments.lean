import AchatesProof.Tv.SourceOrder
import AchatesProof.Tv.SourcePredicate

/-! A view of the class list cut at fixed record positions. The view keeps
the order and multiplicity of the writer's separately packed parts. -/
namespace AchatesProof.Tv.ClassSegments
open Lean Meta
open Sem.Ir (Class Doc)

private def Slice (whole : List Class) (first : Nat) (items : List Class) : Prop :=
  ∀ i, i < items.length → SourceOrder.point whole (first + i) = SourceOrder.point items i

private theorem nil (whole : List Class) (first : Nat) : Slice whole first [] := by
  intro i valid
  simp at valid

private theorem cons (whole : List Class) (first : Nat) (item : Class) (rest : List Class)
    (head : SourceOrder.point whole first = some item)
    (tail : Slice whole (first + 1) rest) : Slice whole first (item :: rest) := by
  intro i valid
  cases i with
  | zero => simpa [SourceOrder.point] using head
  | succ i =>
    have bound : i < rest.length := by simpa using valid
    simpa [SourceOrder.point, Nat.add_assoc, Nat.add_comm 1 i] using tail i bound

private theorem append (whole : List Class) (first : Nat) (left right : List Class)
    (count : Nat) (size : left.length = count) (a : Slice whole first left)
    (b : Slice whole (first + count) right) : Slice whole first (left ++ right) := by
  intro i valid
  simp only [SourceOrder.point]
  by_cases before : i < left.length
  · rw [List.getElem?_append_left before]
    exact a i before
  · have bound : i - left.length < right.length := by
      simp only [List.length_append] at valid
      omega
    have offset : first + i = first + count + (i - left.length) := by omega
    have past : left.length ≤ i := by omega
    rw [List.getElem?_append_right past, offset]
    exact b (i - left.length) bound

private theorem flatten_cons (whole : List Class) (first count : Nat) (part : List Class)
    (parts : List (List Class)) (size : part.length = count) (head : Slice whole first part)
    (tail : Slice whole (first + count) parts.flatten) :
    Slice whole first (part :: parts).flatten := append whole first part _ count size head tail

private theorem finish (whole items : List Class) (size : whole.length = items.length)
    (checked : Slice whole 0 items) : whole = items := by
  apply List.ext_getElem?
  intro i
  by_cases valid : i < items.length
  · simpa [SourceOrder.point] using checked i valid
  · rw [List.getElem?_eq_none (by omega), List.getElem?_eq_none (by omega)]

structure View where
  value : Expr
  equation : Expr

private structure Part where
  value : Expr
  size : Nat
  proof : Expr

private initialize slices : EnvExtension (ClosedMetadata.Cache Part) ← ClosedMetadata.register Part
private initialize segments : EnvExtension (ClosedMetadata.Cache Part) ← ClosedMetadata.register Part
private initialize views : EnvExtension (ClosedMetadata.Cache View) ← ClosedMetadata.register View

def width : Nat := 8

private def key (source : Expr) (first : Nat) : MetaM Expr :=
  mkAppM ``Prod.mk #[source, mkNatLit first]

private def sourceOf (doc : Expr) : MetaM Expr := mkAppM ``Doc.classes #[doc]

def view? (source : Expr) : CoreM (Option View) := ClosedMetadata.find? views source

private def part (cache : EnvExtension (ClosedMetadata.Cache Part)) (source : Expr)
    (first : Nat) : MetaM Part := do
  let some part ← ClosedMetadata.find? cache (← key source first)
    | throwError "tv.class.segment.part.unprepared"
  return part

private def prepareSlice (doc : Expr) (first : Nat) : MetaM Unit := do
  let source ← sourceOf doc
  let query ← key source first
  if (← ClosedMetadata.find? slices query).isSome then return
  let root ← Source.getStaged source
  unless first % width == 0 && (first < root.size || first == 0) do
    throwError "tv.class.segment.slice.bound"
  let finish := min root.size (first + width)
  let mut items ← mkListLit (mkConst ``Class) []
  let mut proof ← mkAppM ``nil #[source, mkNatLit finish]
  for index in (List.range' first (finish - first)).reverse do
    let (item, point) ← SourceOrder.pointAt source index
    proof ← mkAppM ``cons #[source, mkNatLit index, item, items, point, proof]
    items ← mkAppM ``List.cons #[item, items]
  let value ← DocumentFacts.namedValue items
  discard <| Source.prepare value
  proof ← DocumentFacts.proof (mkExpectedPropHint proof (mkApp3 (mkConst ``Slice) source
    (mkNatLit first) value))
  ClosedMetadata.remember slices query {value, size := finish - first, proof}

private def join (source : Expr) (first : Nat) (children : Array Part) : MetaM Part := do
  let element := mkConst ``Class
  let size := children.foldl (fun total child => total + child.size) 0
  let mut start := first + size
  let mut parts ← mkListLit (mkApp (mkConst ``List [.zero]) element) []
  let mut proof ← mkAppM ``nil #[source, mkNatLit start]
  for child in children.reverse do
    start := start - child.size
    let length := (← Source.get child.value).lengthEquation
    proof ← mkAppM ``flatten_cons
      #[source, mkNatLit start, mkNatLit child.size, child.value, parts, length, child.proof, proof]
    parts ← mkAppM ``List.cons #[child.value, parts]
  let value ← DocumentFacts.namedValue (← mkAppM ``List.flatten #[parts])
  discard <| Source.prepare value
  proof ← DocumentFacts.proof (mkExpectedPropHint proof (mkApp3 (mkConst ``Slice) source
    (mkNatLit first) value))
  return {value, size, proof}

private def prepareSegment (doc : Expr) (first : Nat) : MetaM Unit := do
  let source ← sourceOf doc
  let query ← key source first
  if (← ClosedMetadata.find? segments query).isSome then return
  let root ← Source.getStaged source
  unless first % Source.limit == 0 && (first < root.size || first == 0) do
    throwError "tv.class.segment.bound"
  let mut children := #[]
  for i in [first:max (first + 1) (min (first + Source.limit) root.size):width] do
    children := children.push (← part slices source i)
  ClosedMetadata.remember segments query (← join source first children)

private def prepareView (doc : Expr) : MetaM Unit := do
  let source ← sourceOf doc
  if (← view? source).isSome then return
  let root ← Source.getStaged source
  let mut children := #[]
  for first in [:max 1 root.size:Source.limit] do
    children := children.push (← part segments source first)
  let joined ← join source 0 children
  let joinedSize := (← Source.get joined.value).lengthEquation
  let len ← mkEqTrans root.lengthEquation (← mkEqSymm joinedSize)
  let equation ← DocumentFacts.proof (← mkAppM ``finish #[source, joined.value, len, joined.proof])
  ClosedMetadata.remember views source {value := joined.value, equation}

/-- At the original class-list projection, compose the segment results
and transfer them back to the writer's list. Other nodes are already slices
or joins, or are explicit legacy sources. -/
def preparePredicate (source predicate : Expr) (read : Expr → MetaM (Expr × Expr)) :
    MetaM SourcePredicate.Fact := do
  let some view ← view? source | return ← SourcePredicate.prepare source predicate read
  let fact ← SourcePredicate.prepare view.value predicate read
  SourcePredicate.transport source predicate view.equation fact

private def elaborate (doc : Syntax) (act : Expr → MetaM Unit) : Elab.Command.CommandElabM Unit :=
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    act (← instantiateMVars doc)

elab "achates_tv_class_segment_slice " doc:term:max first:num : command =>
  elaborate doc fun doc => prepareSlice doc first.getNat

elab "achates_tv_class_segment " doc:term:max first:num : command =>
  elaborate doc fun doc => prepareSegment doc first.getNat

elab "achates_tv_class_segments " doc:term : command =>
  elaborate doc prepareView

elab "achates_tv_class_segment_slice% " doc:term:max first:num : term => do
  let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Doc)
  return (← part slices (← sourceOf doc) first.getNat).value

elab "achates_tv_class_segment% " doc:term:max first:num : term => do
  let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Doc)
  return (← part segments (← sourceOf doc) first.getNat).value

end AchatesProof.Tv.ClassSegments
