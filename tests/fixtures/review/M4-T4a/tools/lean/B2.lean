import AchatesExec

/-!
A stand-in for the library part of the bridge for objects, the table "What the generated text needs from the library" of
docs/naming.md, "The bridge for objects (M4)", which M4-T4b writes in `lean/AchatesExec/Bridge/Json.lean`. The names are `B2.*`
where the library's will be `Bridge.*`; run.sh rewrites the generated `Bridge.lean` so, line by line where it names the formats.
Taken from the builder's stand-in (docs/notes/naming-objects-m4/B2.lean) with one change: `respondF` has the type of the table
(`… → String → Except ValueError String`, the layer over lines), as a stub that answers no line, so that the generated entries and
`Main.lean` type-check against the contract as the text states it. The reader and the writer of an object, and `Ty.toType` for
`Ty.obj`, are M4-T4b's (the note, section 4).
-/
namespace B2

inductive Ty where
  | bool | byte | short | char | int | long
  | arr (elem : Ty)
  | obj (cls : String) (fields : List (String × Ty))

inductive Val where
  | bool (b : Bool)
  | byte (v : JByte)
  | short (v : JShort)
  | char (v : JChar)
  | int (v : JInt)
  | long (v : JLong)
  | arr (elem : Ty) (items : List Val)
  | null (elem : Ty)
  | obj (fields : List (String × Val))
  | nullObj (cls : String) (fields : List (String × Ty))

abbrev Ty.toType : Ty → Type
  | .bool => Bool
  | .byte => JByte
  | .short => JShort
  | .char => JChar
  | .int => JInt
  | .long => JLong
  | .arr elem => JArrayRef elem.toType
  | .obj _ _ => Unit   -- the typed layer by `Ty` has no Lean type for an object (M4-T4b chooses)

def Ty.toVal : (t : Ty) → t.toType → Val
  | .bool, b => .bool b
  | .byte, v => .byte v
  | .short, v => .short v
  | .char, v => .char v
  | .int, v => .int v
  | .long, v => .long v
  | .arr elem, r =>
    match r with
    | none => .null elem
    | some a => .arr elem (a.val.map fun x => Ty.toVal elem x)
  | .obj cls fs, _ => .nullObj cls fs

def Ty.ofVal : (t : Ty) → Val → Option t.toType
  | .bool, .bool b => some b
  | .byte, .byte v => some v
  | .short, .short v => some v
  | .char, .char v => some v
  | .int, .int v => some v
  | .long, .long v => some v
  | .arr _, .null _ => some none
  | .arr elem, .arr _ items =>
      match items.mapM (fun x => Ty.ofVal elem x) with
      | none => none
      | some l => if h : l.length ≤ 2147483647 then some (some ⟨l, h⟩) else none
  | _, _ => none

structure Fmt where
  T : Type
  ty : Ty
  toVal : T → Val
  ofVal : Val → Option T

def Ty.fmt (t : Ty) : Fmt := ⟨t.toType, t, t.toVal, t.ofVal⟩

structure FieldFmt (S : Type) where
  name : String
  fmt : Fmt
  get : S → fmt.T
  set : S → fmt.T → S

def Fmt.obj {S : Type} (cls : String) (zero : S) (fs : List (FieldFmt S)) : Fmt where
  T := Option S
  ty := Ty.obj cls (fs.map fun f => (f.name, f.fmt.ty))
  toVal := fun
    | none => Val.nullObj cls (fs.map fun f => (f.name, f.fmt.ty))
    | some c => Val.obj (fs.map fun f => (f.name, f.fmt.toVal (f.get c)))
  ofVal := fun
    | Val.nullObj _ _ => some none
    | Val.obj items => (fs.foldlM (fun (c : S) (f : FieldFmt S) => do
        let v ← items.lookup f.name
        let a ← f.fmt.ofVal v
        pure (f.set c a)) zero).map some
    | _ => none

abbrev ArgsF : List Fmt → Type
  | [] => Unit
  | f :: fs => f.T × ArgsF fs

abbrev CompsF : List Fmt → Type
  | [] => Unit
  | [f] => f.T
  | f :: g :: fs => f.T × CompsF (g :: fs)

/-- `respondOn` over formats, as the table types it; a stub: the reader and the writer of a line with objects are M4-T4b's. -/
def respondF (ps : List Fmt) (ret : Option Fmt) (ws : List Fmt)
    (f : ArgsF ps → JResult (CompsF (ret.toList ++ ws))) (line : String) : Except _root_.Bridge.ValueError String :=
  let _ := f
  let _ := line
  .error ⟨.unsupportedType, "objects cross the bridge in M4-T4b"⟩

end B2
