import AchatesProof.Tv.Source
import AchatesProof.Tv.Static

/-! Order certificates for the three writer lists. A key can be a tuple of
strings, so constant ordering does not depend on a delimiter. The original
predicate is retained and must imply equality of its order keys. -/
namespace AchatesProof.Tv.SourceOrder

abbrev Key := List String

def Ordered {α : Type} (key : α → Key) (items : List α) : Prop :=
  items.Pairwise fun a b => key a < key b

private theorem key_lt_trans {a b c : Key} (ab : a < b) (bc : b < c) : a < c :=
  List.lt_trans ab bc

private theorem key_lt_irrefl (a : Key) : ¬ a < a :=
  List.lt_irrefl a

private theorem key_lt_ne {a b : Key} (lt : a < b) : a ≠ b := by
  rintro rfl
  exact key_lt_irrefl _ lt

private theorem lt_append_left {α : Type} [LT α] (common : List α)
    {left right : List α} (lt : left < right) : common ++ left < common ++ right := by
  induction common with
  | nil => exact lt
  | cons _ _ ih => exact List.Lex.cons ih

private theorem string_lt_of_suffix {common left right a b : String}
    (ha : common ++ left = a) (hb : common ++ right = b)
    (lt : left.toList < right.toList) : a < b := by
  rw [← ha, ← hb, String.lt_iff, String.toList_append, String.toList_append]
  exact lt_append_left common.toList lt

private theorem chars_lt_first {a b : Char} {as bs : String} (lt : a < b) :
    (String.singleton a ++ as).toList < (String.singleton b ++ bs).toList := by
  simp only [String.toList_append, String.toList_singleton, List.singleton_append]
  exact List.Lex.rel lt

private theorem chars_lt_empty (b : Char) (bs : String) :
    "".toList < (String.singleton b ++ bs).toList := by
  simp only [String.toList_append, String.toList_empty, String.toList_singleton,
    List.singleton_append]
  exact List.Lex.nil

theorem strict_at {α : Type} {key : α → Key} {items : List α} (order : Ordered key items)
    {i j : Nat} {a b : α} (left : items[i]? = some a) (right : items[j]? = some b)
    (lt : i < j) : key a < key b := by
  obtain ⟨hi, ha⟩ := List.getElem?_eq_some_iff.mp left
  obtain ⟨hj, hb⟩ := List.getElem?_eq_some_iff.mp right
  rw [← ha, ← hb]
  exact List.pairwise_iff_getElem.mp order i j hi hj lt

theorem unique_at {α : Type} {key : α → Key} {items : List α} (order : Ordered key items)
    {i j : Nat} {a b : α} (left : items[i]? = some a) (right : items[j]? = some b)
    (same : key a = key b) : a = b := by
  rcases Nat.lt_trichotomy i j with lt | rfl | lt
  · exact False.elim (key_lt_ne (strict_at order left right lt) same)
  · exact Option.some.inj (left.symm.trans right)
  · exact False.elim (key_lt_ne (strict_at order right left lt) same.symm)

theorem select_at {α : Type} {key : α → Key} {items : List α}
    (order : Ordered key items) (p : α → Bool) (wanted : Key)
    (key_of_hit : ∀ a, p a = true → key a = wanted)
    (i : Nat) (a : α) (atIndex : items[i]? = some a)
    (result : Bool) (checked : p a = result) (same : key a = wanted) :
    items.find? p = if result then some a else none := by
  cases found : items.find? p with
  | none =>
    cases result
    · rfl
    · exact False.elim ((List.find?_eq_none.mp found) a (List.mem_of_getElem? atIndex) checked)
  | some b =>
    obtain ⟨j, atFound⟩ := List.mem_iff_getElem?.mp (List.mem_of_find?_eq_some found)
    have ba := unique_at order atFound atIndex ((key_of_hit b (List.find?_some found)).trans same.symm)
    subst b
    rw [← checked, List.find?_some found]
    rfl

/-- Endpoints are indexed in the original list. Missing outer endpoints are
allowed only at the two ends, so every possible match is excluded. -/
theorem miss_between {α : Type} {key : α → Key} {items : List α}
    (order : Ordered key items) (p : α → Bool) (wanted : Key)
    (key_of_hit : ∀ a, p a = true → key a = wanted)
    (cut : Nat) (left right : Option α)
    (before : match left with
      | none => cut = 0
      | some a => items[cut - 1]? = some a ∧ key a < wanted)
    (after : match right with
      | none => items.length = cut
      | some b => items[cut]? = some b ∧ wanted < key b) :
    items.find? p = none := by
  apply List.find?_eq_none.mpr
  intro x member hit
  obtain ⟨i, atIndex⟩ := List.mem_iff_getElem?.mp member
  have kx := key_of_hit x hit
  by_cases lower : i < cut
  · cases left with
    | none => simp_all
    | some a =>
      obtain ⟨atLeft, ha⟩ := before
      have le : i ≤ cut - 1 := by omega
      rcases Nat.lt_or_eq_of_le le with lt | eq
      · have tooSmall := key_lt_trans (strict_at order atIndex atLeft lt) ha
        rw [kx] at tooSmall
        exact key_lt_irrefl wanted tooSmall
      · have xa := Option.some.inj ((eq ▸ atIndex).symm.trans atLeft)
        rw [← xa, kx] at ha
        exact key_lt_irrefl wanted ha
  · cases right with
    | none =>
      obtain ⟨hi, _⟩ := List.getElem?_eq_some_iff.mp atIndex
      change items.length = cut at after
      omega
    | some b =>
      obtain ⟨atRight, hb⟩ := after
      have le : cut ≤ i := by omega
      rcases Nat.lt_or_eq_of_le le with lt | eq
      · have tooLarge := key_lt_trans hb (strict_at order atRight atIndex lt)
        rw [kx] at tooLarge
        exact key_lt_irrefl wanted tooLarge
      · have bx := Option.some.inj ((eq ▸ atRight).symm.trans atIndex)
        rw [bx, kx] at hb
        exact key_lt_irrefl wanted hb

inductive Range where
  | empty
  | span (first last : Key)
  deriving Inhabited

def Range.append : Range → Range → Range
  | .empty, right => right
  | left, .empty => left
  | .span first _, .span _ last => .span first last

def Range.before : Range → Range → Prop
  | .span _ last, .span first _ => last < first
  | _, _ => True

/-- An append can be checked with just the endpoints and the two named
certificates. No comparison reduces over either child list. -/
inductive Summary {α : Type} (key : α → Key) : List α → Range → Prop where
  | nil : Summary key [] .empty
  | span {items : List α} {first last : Key}
      (ends : first = last ∨ first < last)
      (order : Ordered key items)
      (lower : ∀ item ∈ items, key item = first ∨ first < key item)
      (upper : ∀ item ∈ items, key item = last ∨ key item < last) :
      Summary key items (.span first last)

theorem Summary.single {α : Type} (key : α → Key) (item : α) (literal : Key)
    (checked : key item = literal) : Summary key [item] (.span literal literal) :=
  .span (Or.inl rfl) (by simp [Ordered]) (by simp [checked]) (by simp [checked])

theorem Summary.ordered {α : Type} {key : α → Key} {items : List α} {range : Range}
    (summary : Summary key items range) : Ordered key items := by
  cases summary with
  | nil => exact .nil
  | span _ order _ _ => exact order

private theorem lt_of_bounds {a b last first : Key} (upper : a = last ∨ a < last)
    (lower : b = first ∨ first < b) (bridge : last < first) : a < b := by
  rcases upper with rfl | upper <;> rcases lower with rfl | lower
  · exact bridge
  · exact key_lt_trans bridge lower
  · exact key_lt_trans upper bridge
  · exact key_lt_trans (key_lt_trans upper bridge) lower

theorem Summary.append {α : Type} {key : α → Key} {xs ys : List α} {l r : Range}
    (left : Summary key xs l) (right : Summary key ys r) (bridge : l.before r) :
    Summary key (xs ++ ys) (l.append r) := by
  cases left with
  | nil => simpa [Range.append] using right
  | @span xs first last endsX orderedX loX hiX =>
    cases right with
    | nil => simpa [Range.append] using Summary.span endsX orderedX loX hiX
    | @span ys first' last' endsY orderedY loY hiY =>
      change last < first' at bridge
      change Summary key (xs ++ ys) (.span first last')
      have across : ∀ a ∈ xs, ∀ b ∈ ys, key a < key b :=
        fun a ha b hb => lt_of_bounds (hiX a ha) (loY b hb) bridge
      have lastLower : last' = first' ∨ first' < last' := endsY.imp Eq.symm id
      refine .span (Or.inr (lt_of_bounds endsX lastLower bridge))
        (List.pairwise_append.mpr ⟨orderedX, orderedY, across⟩) ?_ ?_
      · intro item member
        rcases List.mem_append.mp member with hx | hy
        · exact loX item hx
        · exact Or.inr (lt_of_bounds endsX (loY item hy) bridge)
      · intro item member
        rcases List.mem_append.mp member with hx | hy
        · exact Or.inr (lt_of_bounds (hiX item hx) lastLower bridge)
        · exact hiY item hy

theorem flatten_at {α : Type} {parts : List (List α)} {sizes : List Nat}
    (lengths : Source.Lengths parts sizes) (child index : Nat) (part : List α) (item : α)
    (selected : parts[child]? = some part) (atIndex : part[index]? = some item)
    (offset : Nat) (sum : (sizes.take child).sum + index = offset) :
    parts.flatten[offset]? = some item := by
  subst offset
  induction lengths generalizing child with
  | nil => simp at selected
  | @cons head tail size sizes headSize _ ih =>
    cases child with
    | zero =>
      simp only [List.getElem?_cons_zero, Option.some.injEq] at selected
      subst part
      have valid := (List.getElem?_eq_some_iff.mp atIndex).1
      simpa [List.getElem?_append_left valid] using atIndex
    | succ child =>
      have hn : head.length ≤ ((size :: sizes).take (child + 1)).sum + index := by
        simp [headSize]
        omega
      rw [List.flatten_cons, List.getElem?_append_right hn]
      have stride : (List.take (child + 1) (size :: sizes)).sum + index - head.length =
          (sizes.take child).sum + index := by
        simp only [List.take_succ_cons, List.sum_cons, headSize]
        omega
      rw [stride]
      exact ih child (by simpa using selected)

def singleKey {α : Type} (project : α → String) (item : α) : Key := [project item]

theorem single_hit {α : Type} (project : α → String) (key : String) (item : α)
    (hit : (project item == key) = true) : singleKey project item = [key] := by
  simp [singleKey, eq_of_beq hit]

def fieldKey (key : Sem.FieldKey) : Key := [key.cls, key.name, key.ty.descriptor]

def constantKey (record : Sem.Ir.Constant) : Key := fieldKey (Sem.Tv.constantKey record)

theorem Summary.cons {α : Type} {key : α → Key} {part : List α} {parts : List (List α)}
    {l r : Range} (left : Summary key part l) (right : Summary key parts.flatten r)
    (bridge : l.before r) : Summary key (part :: parts).flatten (l.append r) := by
  rw [List.flatten_cons]
  exact Summary.append left right bridge

def point {α : Type} (items : List α) (index : Nat) : Option α := items[index]?

open Lean Meta

private structure Part where
  source : Expr
  range : Range
  proof : Expr
  deriving Inhabited

private structure Child where
  part : Part
  position : Nat
  offset : Nat
  count : Nat
  deriving Inhabited

private inductive Shape where
  | leaf (keys : Array Key)
  | link (child : Expr)
  | join (parts sizes lengths : Expr) (children : Array Child)
  deriving Inhabited

private structure Index where
  part : Part
  shape : Shape
  deriving Inhabited

private structure Entry where
  item : Expr
  key : Key
  proof : Expr

private def pointQuery (source : Expr) (index : Nat) : MetaM Expr :=
  mkAppM ``point #[source, mkNatLit index]

private structure Slice where
  part : Part
  keys : Array Key
  entry : Option Entry := none
  deriving Inhabited

private initialize indexes : EnvExtension (ClosedMetadata.Cache Index) ←
  ClosedMetadata.register Index

private initialize slices : EnvExtension (ClosedMetadata.Cache Slice) ←
  ClosedMetadata.register Slice

private def rangeExpr : Range → Expr
  | .empty => mkConst ``Range.empty
  | .span first last => mkApp2 (mkConst ``Range.span) (toExpr first) (toExpr last)

/-- Compute the first unequal characters in the metaprogram, then check both
splits and the strict order of the remaining heads in the kernel. -/
private def checkedStringLt (left right : String) : MetaM Expr := do
  let leftChars := left.toList
  let rightChars := right.toList
  let prefixLen := ((leftChars.zip rightChars).takeWhile fun (a, b) => a == b).length
  let (common, as) := leftChars.splitAt prefixLen
  let b :: bs := rightChars.drop prefixLen | throwError "tv.order.key.lt"
  let suffix (head tail : Expr) :=
    mkApp2 (mkConst ``String.append) (mkApp (mkConst ``String.singleton) head) tail
  let b := toExpr b
  let bs := toExpr (String.ofList bs)
  let rightSuffix := suffix b bs
  let (leftSuffix, lt) ← match as with
    | [] => pure (toExpr "", mkApp2 (mkConst ``chars_lt_empty) b bs)
    | a :: as => do
      let a := toExpr a
      let as := toExpr (String.ofList as)
      let lt ← mkDecideProof (← mkLt a b)
      let lt := mkApp5 (mkConst ``chars_lt_first) a b as bs lt
      pure (suffix a as, lt)
  let common := toExpr (String.ofList common)
  let append := mkApp2 (mkConst ``String.append) common
  let ha ← DocumentFacts.equation (append leftSuffix) (toExpr left)
  let hb ← DocumentFacts.equation (append rightSuffix) (toExpr right)
  return mkAppN (mkConst ``string_lt_of_suffix)
    #[common, leftSuffix, rightSuffix, toExpr left, toExpr right, ha, hb, lt]

private abbrev stringLt (a b : String) : Prop := a < b

private def checkedKeyLt : Key → Key → MetaM Expr
  | [], b :: bs => mkAppOptM ``List.Lex.nil #[some (mkConst ``String),
      some (mkConst ``stringLt), some (toExpr b), some (toExpr bs)]
  | a :: as, b :: bs => do
    if a == b then
      mkAppOptM ``List.Lex.cons #[some (mkConst ``String), some (mkConst ``stringLt),
        some (toExpr a), some (toExpr as), some (toExpr bs), some (← checkedKeyLt as bs)]
    else
      mkAppOptM ``List.Lex.rel #[some (mkConst ``String), some (mkConst ``stringLt),
        some (toExpr a), some (toExpr as), some (toExpr b), some (toExpr bs),
        some (← checkedStringLt a b)]
  | _, [] => throwError "tv.order.key.lt"

private def bridge (left right : Range) : MetaM Expr := do
  match left, right with
  | .span _ last, .span first _ => checkedKeyLt last first
  | _, _ => pure (mkConst ``True.intro)

private def summaryType (key source : Expr) (range : Range) : MetaM Expr :=
  mkAppM ``Summary #[key, source, rangeExpr range]

private def indexKey (key source : Expr) : MetaM Expr :=
  mkAppM ``Ordered #[key, source]

private def getIndex (key source : Expr) : MetaM Index := do
  let some index ← ClosedMetadata.find? indexes (← indexKey key source)
    | throwError "tv.order.unprepared"
  return index

private def readString (term : Expr) : MetaM String := do
  let value ← withTransparency .all <| whnf term
  if let some text := getStringValue? value then return text
  let mut chars := mkApp (mkConst ``String.toList) term
  let mut text := ""
  repeat
    chars ← withTransparency .all <| whnf chars
    if chars.isAppOfArity ``List.nil 1 then return text
    unless chars.isAppOfArity ``List.cons 3 do throwError "tv.order.key.string"
    let args := chars.getAppArgs
    let code ← withTransparency .all <| whnf (mkApp (mkConst ``Char.toNat) args[1]!)
    let some code ← getNatValue? code | throwError "tv.order.key.char"
    text := text.push (Char.ofNat code)
    chars := args[2]!
  return text

def readKey (term : Expr) : MetaM Key := do
  let mut term := term
  let mut values := #[]
  for _ in [:4] do
    term ← withTransparency .all <| whnf term
    if term.isAppOfArity ``List.nil 1 then return values.toList
    unless term.isAppOfArity ``List.cons 3 do throwError "tv.order.key.form"
    let args := term.getAppArgs
    values := values.push (← readString args[1]!)
    term := args[2]!
  throwError "tv.order.key.arity"

private def sliceInput {α : Type} (items : List α) (first count : Nat) : List α :=
  (items.drop first).take count

private def sliceKey (key source : Expr) (first width : Nat) : MetaM Expr := do
  indexKey key (← mkAppM ``sliceInput #[source, mkNatLit first, mkNatLit width])

private def getSlice (key source : Expr) (first width : Nat) : MetaM Slice := do
  let some fact ← ClosedMetadata.find? slices (← sliceKey key source first width)
    | throwError "tv.order.slice.unprepared"
  return fact

/-- A projection certificate for one key. Positional commands keep the
same spelling when a fixture is emitted in a larger pack. -/
def prepareKey (key source : Expr) (position : Nat) : MetaM Unit := do
  let node ← Source.getStaged source
  let .leaf items := node.shape | throwError "tv.order.slice.form"
  let some item := items[position]? | throwError "tv.order.slice.bound"
  let cacheKey ← sliceKey key source position 1
  if (← ClosedMetadata.find? slices cacheKey).isSome then return
  let value ← readKey (mkApp key item)
  let literal := toExpr value
  let same := mkExpectedPropHint (← mkEqRefl literal) (← mkEq (mkApp key item) literal)
  let data ← DocumentFacts.namedValue (← mkListLit node.element [item])
  let range := Range.span value value
  let proof ← mkAppM ``Summary.single #[key, item, literal, same]
  let proof ← DocumentFacts.proof (mkExpectedPropHint proof (← summaryType key data range))
  let entry ← if node.element.isConstOf ``Sem.Ir.Class then do
      let position ← pointQuery node.body position
      let selected ← mkAppM ``Option.some #[item]
      pure (some {item, key := value, proof := ← DocumentFacts.equation position selected})
    else pure none
  ClosedMetadata.remember slices cacheKey {part := {source := data, range, proof}, keys := #[value], entry}

/-- Join the two prepared halves with one checked boundary comparison.
A partial final segment may have only a left half. -/
def mergeKeys (key source : Expr) (first width : Nat) : MetaM Unit := do
  let node ← Source.getStaged source
  let .leaf items := node.shape | throwError "tv.order.slice.form"
  unless 2 ≤ width && width ≤ Source.limit && width % 2 == 0 &&
      first % width == 0 && first < items.size do
    throwError "tv.order.slice.bound"
  let cacheKey ← sliceKey key source first width
  if (← ClosedMetadata.find? slices cacheKey).isSome then return
  let half := width / 2
  let left ← getSlice key source first half
  let slice ← if first + half ≥ items.size then pure left else do
    let right ← getSlice key source (first + half) half
    let data ← DocumentFacts.namedValue (← mkAppM ``List.append #[left.part.source, right.part.source])
    let range := left.part.range.append right.part.range
    let proof ← mkAppM ``Summary.append #[left.part.proof, right.part.proof,
      ← bridge left.part.range right.part.range]
    let proof ← DocumentFacts.proof (mkExpectedPropHint proof (← summaryType key data range))
    pure {part := {source := data, range, proof}, keys := left.keys ++ right.keys}
  ClosedMetadata.remember slices cacheKey slice

private def flattenSummary (element key : Expr) (parts : Array Part) : MetaM (Expr × Range × Expr) := do
  let listType := mkApp (mkConst ``List [Level.zero]) element
  let mut children ← mkListLit listType []
  let mut range := Range.empty
  let mut proof ← mkAppOptM ``Summary.nil #[some element, some key]
  for part in parts.toList.reverse do
    let next ← mkAppM ``List.cons #[part.source, children]
    proof ← mkAppOptM ``Summary.cons #[some element, some key, some part.source, some children,
      some (rangeExpr part.range), some (rangeExpr range), some part.proof, some proof,
      some (← bridge part.range range)]
    range := part.range.append range
    children := next
  return (children, range, proof)

private def joinShape (element : Expr) (parts : Expr) (children : Array Child) : MetaM Shape := do
  let mut checked ← mkAppOptM ``Source.Lengths.nil #[some element]
  let mut sizes ← mkListLit (mkConst ``Nat) []
  for child in children.toList.reverse do
    let node ← Source.getStaged child.part.source
    checked ← mkAppM ``Source.Lengths.cons #[node.lengthEquation, checked]
    sizes ← mkAppM ``List.cons #[node.length, sizes]
  return .join parts sizes (← DocumentFacts.proof checked) (children.filter (·.count != 0))

def prepare (key source : Expr) : MetaM Unit := do
  let cacheKey ← indexKey key source
  if (← ClosedMetadata.find? indexes cacheKey).isSome then return
  let node ← Source.getStaged source
  let (range, staged, shape) ← match node.shape with
    | .leaf items => do
      if items.isEmpty then
        pure (Range.empty, ← mkAppOptM ``Summary.nil #[some node.element, some key], Shape.leaf #[])
      else
        let mut width := 1
        while width < items.size do
          width := width * 2
        let slice ← getSlice key source 0 width
        unless slice.keys.size == items.size do throwError "tv.order.slice.incomplete"
        pure (slice.part.range, slice.part.proof, Shape.leaf slice.keys)
    | .link child => do
      let index ← getIndex key child
      pure (index.part.range, index.part.proof, Shape.link child)
    | .join children => do
      let mut checked := #[]
      let mut offset := 0
      for child in children do
        let part := (← getIndex key child).part
        let count := (← Source.getStaged child).size
        checked := checked.push {part, position := checked.size, offset, count}
        offset := offset + count
      let (parts, range, proof) ← flattenSummary node.element key (checked.map (·.part))
      pure (range, proof, ← joinShape node.element parts checked)
  let pred ← withLocalDeclD `items (← inferType source) fun items => do
    mkLambdaFVars #[items] (← summaryType key items range)
  let equality ← mkCongrArg pred node.equation
  let expected ← summaryType key node.body range
  let derived ← mkAppM ``Eq.mpr #[equality, mkExpectedPropHint staged expected]
  let proof ← DocumentFacts.proof derived
  ClosedMetadata.remember indexes cacheKey {part := {source, range, proof}, shape}

private def lowerBound (size : Nat) (before : Nat → Bool) : Nat := Id.run do
  let mut lo := 0
  let mut hi := size
  while lo < hi do
    let mid := (lo + hi) / 2
    if before mid then lo := mid + 1 else hi := mid
  return lo

private partial def locate (key source : Expr) (wanted : Key) : MetaM Nat := do
  let index ← getIndex key source
  match index.shape with
  | .leaf keys => return lowerBound keys.size (fun i => keys[i]! < wanted)
  | .link child => locate key child wanted
  | .join _ _ _ children =>
    let position := lowerBound children.size fun i =>
      match children[i]!.part.range with
      | .empty => false
      | .span _ last => last < wanted
    if let some child := children[position]? then
      return child.offset + (← locate key child.part.source wanted)
    return (← Source.getStaged source).size

private partial def getEntry (key source : Expr) (atIndex : Nat) : MetaM Entry := do
  let node ← Source.getStaged source
  let index ← getIndex key source
  let entry ← match index.shape with
    | .leaf keys => do
      if node.element.isConstOf ``Sem.Ir.Class then
        let some entry := (← getSlice key source atIndex 1).entry
          | throwError "tv.order.class.entry.unprepared"
        return entry
      let .leaf items := node.shape | throwError "tv.order.entry.form"
      let some item := items[atIndex]? | throwError "tv.order.entry.index"
      let proof ← DocumentFacts.equation (← pointQuery node.body atIndex)
        (← mkAppM ``Option.some #[item])
      pure {item, key := keys[atIndex]!, proof}
    | .link child => getEntry key child atIndex
    | .join parts sizes lengths children => do
      let position := lowerBound children.size fun i => children[i]!.offset + children[i]!.count ≤ atIndex
      let some child := children[position]? | throwError "tv.order.entry.index"
      let i := child.position
      let relative := atIndex - child.offset
      let entry ← getEntry key child.part.source relative
      let picked ← DocumentFacts.equation (← pointQuery parts i)
        (← mkAppM ``Option.some #[child.part.source])
      let preceding ← mkAppM ``List.take #[mkNatLit i, sizes]
      let sum ← mkAppM ``List.sum #[preceding]
      let offset ← DocumentFacts.equation (← mkAppM ``Nat.add #[sum, mkNatLit relative])
        (mkNatLit atIndex)
      let proof ← mkAppM ``flatten_at #[lengths, mkNatLit i, mkNatLit relative, child.part.source,
        entry.item, picked, entry.proof, mkNatLit atIndex, offset]
      pure {entry with proof}
  let congruence ← withLocalDeclD `items (← inferType source) fun items => do
    mkCongrArg (← mkLambdaFVars #[items] (← pointQuery items atIndex)) node.equation
  return {entry with proof := ← DocumentFacts.proof (← mkEqTrans congruence entry.proof)}

def stringKey (key : String) : Key := [key]

private def projectionOf (element : Expr) : MetaM Expr := do
  if element == mkConst ``Sem.Ir.MethodRecord then
    return ← mkAppM ``singleKey #[mkConst ``Sem.Ir.MethodRecord.id]
  if element == mkConst ``Sem.Ir.Class then
    return ← mkAppM ``singleKey #[mkConst ``Sem.Ir.Class.name]
  if element == mkConst ``Sem.Ir.Constant then return mkConst ``constantKey
  if element == mkConst ``Sem.FieldKey then return mkConst ``fieldKey
  if element == mkConst ``String then return mkConst ``stringKey
  throwError "tv.order.type"

def projection (source : Expr) : MetaM Expr :=
  Source.getStaged source >>= fun node => projectionOf node.element

def orderProof (source : Expr) : MetaM Expr := do
  let index ← getIndex (← projection source) source
  mkAppM ``Summary.ordered #[index.part.proof]

/-- A positional read uses the same checked path as ordered selection. -/
def pointAt (source : Expr) (position : Nat) : MetaM (Expr × Expr) := do
  let entry ← getEntry (← projection source) source position
  return (entry.item, entry.proof)

structure RankedClass where
  position : Nat
  item : Expr
  equation : Expr
  order : Expr

/-- Read the rank, its indexed element and the checked order of a class list. -/
def rankedClass (source : Expr) (name : String) : MetaM RankedClass := do
  let node ← Source.getStaged source
  unless node.element.isConstOf ``Sem.Ir.Class do throwError "tv.order.class.type"
  let key ← projection source
  let index ← getIndex key source
  let position ← locate key source [name]
  let entry ← getEntry key source position
  unless entry.key == [name] do throwError "tv.order.class.key"
  let order ← mkAppM ``Summary.ordered #[index.part.proof]
  return {position, item := entry.item, equation := entry.proof, order}

/-- Select one record or certify the gap between two neighbors. The original
predicate is reduced only on the selected candidate. -/
def select (key source predicate : Expr) (wanted : Key) (keyOfHit : Expr) :
    MetaM (Expr × Expr) := do
  let node ← Source.getStaged source
  let index ← getIndex key source
  let sorted ← mkAppM ``Summary.ordered #[index.part.proof]
  let cut ← locate key source wanted
  let literal := toExpr wanted
  let right ← if cut < node.size then some <$> getEntry key source cut else pure none
  if let some entry := right then
    if entry.key == wanted then
      let check := mkApp predicate entry.item
      let tested ← withTransparency .all <| whnf check
      let result := tested == mkConst ``Bool.true
      let checked ← DocumentFacts.equation check (toExpr result)
      let same ← DocumentFacts.equation (mkApp key entry.item) literal
      let fact ← mkAppM ``select_at #[sorted, predicate, literal, keyOfHit, mkNatLit cut,
        entry.item, entry.proof, toExpr result, checked, same]
      let value ← if result then mkAppM ``Option.some #[entry.item]
        else mkAppOptM ``Option.none #[some node.element]
      return (value, fact)
  let noneValue ← mkAppOptM ``Option.none #[some node.element]
  let (leftValue, before) ← if cut == 0 then pure (noneValue, ← mkEqRefl (mkNatLit 0)) else do
    let entry ← getEntry key source (cut - 1)
    let lt ← checkedKeyLt entry.key wanted
    let same ← DocumentFacts.equation (mkApp key entry.item) (toExpr entry.key)
    let lt ← withLocalDeclD `key (mkConst ``Key) fun value => do
      let hyp ← mkLambdaFVars #[value] (← mkLt value literal)
      mkAppM ``Eq.mpr #[← mkCongrArg hyp same, lt]
    pure (← mkAppM ``Option.some #[entry.item], ← mkAppM ``And.intro #[entry.proof, lt])
  let (rightValue, after) ← match right with
    | none =>
      let cast ← DocumentFacts.equation node.length (mkNatLit cut)
      pure (noneValue, ← mkEqTrans node.lengthEquation cast)
    | some entry => do
      let lt ← checkedKeyLt wanted entry.key
      let same ← DocumentFacts.equation (mkApp key entry.item) (toExpr entry.key)
      let lt ← withLocalDeclD `key (mkConst ``Key) fun value => do
        let hyp ← mkLambdaFVars #[value] (← mkLt literal value)
        mkAppM ``Eq.mpr #[← mkCongrArg hyp same, lt]
      pure (← mkAppM ``Option.some #[entry.item], ← mkAppM ``And.intro #[entry.proof, lt])
  let fact ← mkAppM ``miss_between #[sorted, predicate, literal, keyOfHit, mkNatLit cut,
    leftValue, rightValue, before, after]
  return (noneValue, fact)

private def elabSource (source : Syntax) : Elab.Term.TermElabM Expr := do
  let source ← Elab.Term.elabTerm source none
  Elab.Term.synthesizeSyntheticMVarsNoPostponing
  instantiateMVars source

elab "achates_tv_order_key " source:term:max position:num : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let source ← elabSource source
    prepareKey (← projection source) source position.getNat

elab "achates_tv_order_merge " source:term:max first:num width:num : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let source ← elabSource source
    mergeKeys (← projection source) source first.getNat width.getNat

elab "achates_tv_order " source:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let source ← elabSource source
    prepare (← projection source) source

end AchatesProof.Tv.SourceOrder
