import AchatesExec

/-! A stand-in for the library additions of M4-T4b (scratch: the names are `B2.*` where the library's are `Bridge.*`). -/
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
  | .obj _ _ => Unit   -- scratch: the typed layer by `Ty` has no Lean type for an object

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

def CompsF.toVals : (fs : List Fmt) → CompsF fs → List Val
  | [], _ => []
  | [f], x => [f.toVal x]
  | f :: g :: fs, (x, r) => f.toVal x :: CompsF.toVals (g :: fs) r

def ArgsF.ofVals : (fs : List Fmt) → List Val → Option (ArgsF fs)
  | [], [] => some ()
  | f :: fs, v :: vs => do
    let a ← f.ofVal v
    let r ← ArgsF.ofVals fs vs
    pure (a, r)
  | _, _ => none

/-- scratch: values in, values out (no JSON). -/
def respondF (ps : List Fmt) (ret : Option Fmt) (ws : List Fmt)
    (f : ArgsF ps → JResult (CompsF (ret.toList ++ ws))) (vals : List Val) : Option (JResult (List Val)) :=
  match ArgsF.ofVals ps vals with
  | none => none
  | some a => some (match f a with
      | .ok c => .ok (CompsF.toVals (ret.toList ++ ws) c)
      | .throw e => .throw e
      | .div => .div)

end B2
