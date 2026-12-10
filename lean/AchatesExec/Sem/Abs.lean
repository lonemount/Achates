import AchatesExec.Sem.Words

namespace Sem
open Ir
variable {α : Type}

/-- The declared field row; mutability is a record property, not a Lean carrier property. -/
structure FieldDescr where
  name : String
  ty : Ty
  nullable : Bool
  unsigned : Bool
  deriving BEq, Repr

inductive Shape where
  | object (name : String) (fields : List FieldDescr)
  | node (name : String) (variants : List String)
  deriving BEq, Repr

/-- A carrier's row and the transitive class declarations reached through its fields. -/
structure Descr where
  ty : Ty
  shapes : List Shape := []
  valid : Bool := true
  deriving BEq, Repr

/-- same-behavior §2, one abstraction per library carrier. ctorAbs differs only
at the receiver's immediate reference fields (naming, "The zero object"). -/
class Abs (α : Type) where
  abs : Doc → Heap → Val → Option α
  ctorAbs : Doc → Heap → Val → Option α := abs
  nul : Option α := none
  descr : Descr

/-- same-behavior §2 T?: a flag at this boundary, never an Option instance. -/
def abstract [Abs α] (doc : Doc) (h : Heap) (nullable : Bool) (v : Val)
    (ctor : Bool := false) : Option α :=
  if v == .ref none then if nullable then Abs.nul else none
  else if ctor then Abs.ctorAbs doc h v else Abs.abs doc h v

/-- same-behavior §2 int: the same bits. -/
instance : Abs JInt where
  abs _ _ | .int x => some x | _ => none
  descr := { ty := .I }
/-- same-behavior §2 long: the same bits. -/
instance : Abs JLong where
  abs _ _ | .long x => some x | _ => none
  descr := { ty := .J }
/-- same-behavior §2 byte: the carrier value, already in its range. -/
instance : Abs JByte where
  abs _ _ | .byte x => some x | _ => none
  descr := { ty := .B }
/-- same-behavior §2 short and char: both are BitVec 16 in the existing runtime.
The boundary record distinguishes their signed reading; abstraction keeps the bits. -/
instance : Abs (BitVec 16) where
  abs _ _ | .short x | .char x => some x | _ => none
  descr := { ty := .S }
/-- same-behavior §2 boolean: false and true at the descriptor boundary. -/
instance : Abs Bool where
  abs _ _ | .bool x => some x | _ => none
  descr := { ty := .Z }

/-- Descriptor equality modulo the runtime's definitional alias JShort = JChar. -/
def carrierTy : Ty → Ty
  | .C => .S
  | .arr t => .arr (carrierTy t)
  | t => t

def carrierMatches (a b : Ty) : Bool := carrierTy a == carrierTy b

/-- same-behavior §2 array: pairwise abstraction in index order; identity and
sharing are read only by the separate shape relation. -/
instance [Abs α] : Abs (JArrayRef α) where
  abs doc h v := do
    let .ref (some n) := v | none
    let .arr elem a ← h.get n | none
    if !carrierMatches elem (Abs.descr (α := α)).ty || !a.typeOk elem then none else do
      let xs ← a.values.mapM (Abs.abs doc h)
      if bound : xs.length ≤ 2147483647 then some (some ⟨xs, bound⟩) else none
  nul := some none
  descr := { ty := .arr (Abs.descr (α := α)).ty, shapes := (Abs.descr (α := α)).shapes, valid := (Abs.descr (α := α)).valid }

/-- same-behavior §2 object: the exact class and its record-ordered fields. -/
def objectFields (h : Heap) (cls : String) : Val → Option (List (InstanceKey × Val))
  | .ref (some n) => match h.get n with
    | some (.obj actual fs) => if actual == cls then some fs else none
    | _ => none
  | _ => none

/-- same-behavior §2 field row; a constructor permits a placeholder at this
immediate field only. Nested objects still use their ordinary field rows. -/
def absField [Abs α] (doc : Doc) (h : Heap) (fs : List (InstanceKey × Val))
    (cls name : String) (nullable ctor : Bool) : Option α := do
  let v ← lookup fs (cls, name)
  abstract doc h (nullable || ctor) v

/-- Naming rules 1 and 3 for fields: the emitted component begins with #.
The split literals keep the runtime keyword audit independent of Java names. -/
def leanField (name : String) : String :=
  "#" ++ go name.toList
where
  go : List Char → String
    | [] => ""
    | c :: cs =>
      let all := c :: cs
      let forbidden := ["so" ++ "rry", "ax" ++ "iom", "im" ++ "plemented_by", "un" ++ "safe"]
      if forbidden.any (fun w => w.toList.isPrefixOf (all.map Char.toLower)) then
        match cs with
        | [] => String.singleton c
        | d :: rest => String.singleton c ++ String.singleton d ++ "_" ++ go rest
      else String.singleton c ++ go cs

end Sem

/- A declaration and its abstraction are generated from the very same binders.
No projection table supplied by the emitter can swap the fields. -/
declare_syntax_cat semField
syntax "(" str " : " term ")" : semField
syntax "(" str " : " term ", " term ", " term ")" : semField
syntax "achates_class " str ident semField* : command
syntax "achates_node " str ident ("(" str ident ")")* : command

open Lean in
macro_rules
  | `(achates_class $cls:str $name:ident $binders:semField*) => do
    let mut names : Array (TSyntax `str) := #[]
    let mut tys : Array (TSyntax `term) := #[]
    let mut nulls : Array (TSyntax `term) := #[]
    let mut unsigneds : Array (TSyntax `term) := #[]
    let mut ids : Array (TSyntax `ident) := #[]
    for b in binders do
      let (n, ty, nullable, unsigned) ← match b with
        | `(semField| ($n:str : $ty:term)) => pure (n, ty, ← `(false), ← `(false))
        | `(semField| ($n:str : $ty:term, $nullable:term, $unsigned:term)) => pure (n, ty, nullable, unsigned)
        | _ => Macro.throwUnsupported
      let id := mkIdentFrom n (Name.mkSimple (Sem.leanField n.getString))
      names := names.push n
      tys := tys.push ty
      nulls := nulls.push nullable
      unsigneds := unsigneds.push unsigned
      ids := ids.push id
    let ctor := mkIdentFrom name (name.getId ++ `mk)
    let mut body ← `($ctor $ids*)
    body ← `(some $body)
    for i in (List.range ids.size).reverse do
      let n := names[i]!
      let ty := tys[i]!
      let id := ids[i]!
      let nullable := nulls[i]!
      body ← `(Sem.absField (α := $ty) doc heap fs $cls $n $nullable isCtor >>= fun $id => $body)
    let mut descs : Array (TSyntax `term) := #[]
    let mut deps : Array (TSyntax `term) := #[]
    let mut checks : Array (TSyntax `term) := #[]
    for i in List.range ids.size do
      let n := names[i]!
      let ty := tys[i]!
      let nullable := nulls[i]!
      let unsigned := unsigneds[i]!
      descs := descs.push (← `(Sem.FieldDescr.mk $n (Sem.Abs.descr (α := $ty)).ty $nullable $unsigned))
      deps := deps.push (← `((Sem.Abs.descr (α := $ty)).shapes))
      checks := checks.push (← `((Sem.Abs.descr (α := $ty)).valid))
    let reader ← `(fun doc heap value isCtor => do
      let fs ← Sem.objectFields heap $cls value
      ($body))
    `(structure $name where
        $[$ids:ident : $tys:term]*
      instance : Sem.Abs (Option $name) where
        abs doc heap value := ($reader doc heap value false).map some
        ctorAbs doc heap value := ($reader doc heap value true).map some
        nul := some none
        descr := { ty := .cls $cls, shapes := .object $cls [$descs,*] :: ([$deps,*].flatten), valid := ([$checks,*] : List Bool).all id })
  | `(achates_node $cls:str $name:ident $[($vcls:str $vty:ident)]*) => do
    let mut ids : Array (TSyntax `ident) := #[]
    let mut descs : Array (TSyntax `term) := #[]
    let mut checks : Array (TSyntax `term) := #[]
    let mut body ← `(none)
    for i in List.range vcls.size do
      let id := mkIdentFrom name (Name.mkSimple ("#v" ++ toString i))
      let ty := vty[i]!
      ids := ids.push id
      descs := descs.push (← `((Sem.Abs.descr (α := Option $ty)).shapes))
      let vc := vcls[i]!
      checks := checks.push (← `((Sem.Abs.descr (α := Option $ty)).valid && (Sem.Abs.descr (α := Option $ty)).ty == Sem.Ty.cls $vc))
    for i in (List.range vcls.size).reverse do
      let full := mkIdentFrom name (name.getId ++ Name.mkSimple ("#v" ++ toString i))
      let ty := vty[i]!
      let vc := vcls[i]!
      body ← `(if actual == $vc then do
        let some payload ← Sem.Abs.abs (α := Option $ty) doc heap value | none
        some (some ($full payload))
        else $body)
    `(inductive $name where
        $[| $ids:ident (value : $vty)]*
      instance : Sem.Abs (Option $name) where
        abs doc heap value := do
          let .ref (some n) := value | none
          let .obj actual _ ← heap.get n | none
          ($body)
        nul := some none
        descr := { ty := .cls $cls, shapes := .node $cls [$vcls,*] :: ([$descs,*].flatten), valid := ([$checks,*] : List Bool).all id })
