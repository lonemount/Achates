import AchatesExec.Sem.Ir
import AchatesExec.Java.Array
import AchatesExec.Java.Field
import AchatesExec.Java.Cmp
import AchatesExec.Java.Bool
import AchatesExec.Java.Conv

namespace Sem
open Ir

/-- cites: 1 values: "In a body"
Narrow values occur at descriptor boundaries; references are identities in one heap. -/
inductive Val where
  | int (value : JInt) | long (value : JLong)
  | bool (value : Bool) | byte (value : JByte)
  | short (value : JShort) | char (value : JChar)
  | ref (identity : Option Nat)
  deriving Repr, BEq, DecidableEq, Inhabited

/-- cites: 1 Arrays: "A value of an array type"
The sum keeps primitive storage typed and reference elements in the same identity space. -/
inductive Arr where
  | z (value : JArray Bool) | b (value : JArray JByte)
  | s (value : JArray JShort) | c (value : JArray JChar)
  | i (value : JArray JInt) | j (value : JArray JLong)
  | refs (value : JArray (Option Nat))
  deriving Repr, BEq

/-- The tag is the array's element type, rather than its full descriptor. -/
def Arr.typeOk : Arr → Ty → Bool
  | .z _, .Z | .b _, .B | .s _, .S | .c _, .C | .i _, .I | .j _, .J => true
  | .refs _, .arr _ => true
  | _, _ => false

/-- Descriptor values in index order, without the widening of an IR load. -/
def Arr.values : Arr → List Val
  | .z a => a.val.map Val.bool | .b a => a.val.map Val.byte
  | .s a => a.val.map Val.short | .c a => a.val.map Val.char
  | .i a => a.val.map Val.int | .j a => a.val.map Val.long
  | .refs a => a.val.map Val.ref

/-- All lengths use the sealed array operation, including arrays of references. -/
def Arr.length : Arr → JResult JInt
  | .z a => Java.arraylength (some a) | .b a => Java.arraylength (some a)
  | .s a => Java.arraylength (some a) | .c a => Java.arraylength (some a)
  | .i a => Java.arraylength (some a) | .j a => Java.arraylength (some a)
  | .refs a => Java.arraylength (some a)

/-- cites: 3.3 check.index: "Evaluate `array` and `index`"
The caller has already resolved a non-null array; a null raw-IR check is stuck. -/
def Arr.checkIndex (a : Arr) (index : JInt) : JResult Unit :=
  match a with
  | .z a => Java.checkIndex (some a) index | .b a => Java.checkIndex (some a) index
  | .s a => Java.checkIndex (some a) index | .c a => Java.checkIndex (some a) index
  | .i a => Java.checkIndex (some a) index | .j a => Java.checkIndex (some a) index
  | .refs a => Java.checkIndex (some a) index

/-- Object fields are keyed by declaring class and field name (IR §3.1). -/
abbrev InstanceKey := String × String

inductive Obj where
  | arr (elem : Ty) (value : Arr)
  | obj (cls : String) (fields : List (InstanceKey × Val))
  deriving Repr, BEq

structure Heap where
  next : Nat := 0
  objs : List (Nat × Obj) := []
  deriving Repr, BEq, Inhabited

/-- cites: 2.7 static: "A field key F"
Static slots use all three components, never just the field's name. -/
structure FieldKey where
  cls : String
  name : String
  ty : Ty
  deriving Repr, BEq, DecidableEq, Inhabited

abbrev Locals := List (String × Val)
abbrev Statics := List (FieldKey × Val)

structure St where
  locals : Locals := []
  heap : Heap := {}
  statics : Statics := []
  deriving Repr, BEq, Inhabited

inductive Compl where
  | normal | brk (target : Nat) | cont (target : Nat) | ret (value : Option Val)
  deriving Repr, BEq

/-- IR §4 gives undefined raw-IR operations no meaning. They are distinct from throws and div. -/
inductive Out (α : Type) where
  | fine (value : α)
  | stuck
  deriving Repr, BEq

def lookup {κ α : Type} [BEq κ] (xs : List (κ × α)) (key : κ) : Option α :=
  (xs.find? fun kv => kv.1 == key).map Prod.snd

def Heap.get (h : Heap) (id : Nat) : Option Obj := lookup h.objs id

/-- Replace at the same identity, so every alias observes the update (IR §4 State). -/
def Heap.set (h : Heap) (id : Nat) (obj : Obj) : Heap :=
  { h with objs := h.objs.map fun kv => if kv.1 == id then (id, obj) else kv }

/-- cites: 4 State: "An object that a run makes"
A malformed supplied next identity is refused instead of overwriting an object. -/
def Heap.alloc (h : Heap) (obj : Obj) : Option (Heap × Nat) :=
  if (h.get h.next).isSome then none
  else some ({ next := h.next + 1, objs := (h.next, obj) :: h.objs }, h.next)

/-- IR §4 State and §3.3 assign: update the first binding, or add an unassigned
name. Older duplicate bindings in a supplied raw state remain shadowed. Repeated
assignment never grows the environment, so loop-invariant loads do not scan an
assignment history. -/
def setLocal (name : String) (value : Val) : Locals → Locals
  | [] => [(name, value)]
  | (key, old) :: rest =>
    if key == name then (name, value) :: rest else (key, old) :: setLocal name value rest

def St.bind (s : St) (name : String) (value : Val) : St :=
  { s with locals := setLocal name value s.locals }

def findClass (doc : Doc) (name : String) : Option Class :=
  doc.classes.find? (fun c => c.name == name)

def Ir.MethodRecord.id : MethodRecord → String
  | .lifted m => m.id | .refused id _ => id

def findMethod (doc : Doc) (id : String) : Option MethodRecord :=
  doc.methods.find? (fun m => m.id == id)

/-- Finite-chain lookup: more than the number of records means a missing record or a cycle.
This is a bound from the document, not execution fuel. -/
def classChain (doc : Doc) (name : String) : Option (List Class) :=
  go (doc.classes.length + 1) name
where
  go : Nat → String → Option (List Class)
    | 0, _ => none
    | n + 1, name =>
      if name == "java.lang.Object" || name == "java.lang.Record" then some []
      else do
        let c ← findClass doc name
        let rest ← go n c.super
        return c :: rest

/-- IR §1 Objects and §2.6: a known prefix reaching the requested class
establishes its type, even when a later ancestor has no record. A missing
record before that point or a cycle that never reaches it remains unknown.
The bound is the finite record graph's size, not execution fuel. -/
def subclassPrefix (doc : Doc) (expected : String) : Nat → String → Option Bool
  | 0, _ => none
  | fuel + 1, actual =>
    if actual == expected then some true
    else if actual == "java.lang.Object" || actual == "java.lang.Record" then some false
    else do
      let c ← findClass doc actual
      subclassPrefix doc expected fuel c.super

/-- Complete chains use their ordinary membership check; an incomplete chain
uses only the known prefix needed by the requested type. -/
def subclass (doc : Doc) (actual expected : String) : Option Bool := do
  let _ ← findClass doc expected
  match classChain doc actual with
  | some chain => return chain.any (fun c => c.name == expected)
  | none => subclassPrefix doc expected (doc.classes.length + 1) actual

/-- A supported array has only a primitive leaf and at least one dimension. -/
def Ty.arrayShape : Ty → Option (Ty × Nat)
  | .arr t => match t with
    | .I | .J | .Z | .B | .S | .C => some (t, 1)
    | .arr _ => do
      let (leaf, dims) ← t.arrayShape
      return (leaf, dims + 1)
    | _ => none
  | _ => none

/-- A descriptor's value kind, with dynamic reference type checks and no ownership premise.
IR §1 Objects: an interface type admits an object of any class; the document
has no implements list. Ordinary class types retain their superclass check. -/
def accepts (doc : Doc) (h : Heap) (ty : Ty) (v : Val) : Bool :=
  match ty, v with
  | .I, .int _ | .J, .long _ | .Z, .bool _ | .B, .byte _ | .S, .short _ | .C, .char _ => true
  | .arr t, .ref r =>
    if ty.arrayShape.isNone then false else match r with
    | none => true
    | some id => match h.get id with
      | some (.arr actual a) => actual == t && a.typeOk t
      | _ => false
  | .cls cls, .ref r =>
    if (findClass doc cls).isNone then false else match r with
    | none => true
    | some id => match h.get id with
      | some (.obj actual _) =>
          (findClass doc cls).any (·.kind == "interface") || (subclass doc actual cls).getD false
      | _ => false
  | _, _ => false

/-- Fields from all declaring classes, preserving each record's field order. -/
def fieldsOf (doc : Doc) (cls : String) : Option (List (InstanceKey × Field)) := do
  let chain ← classChain doc cls
  return chain.flatMap fun c => c.fields.map fun f => ((c.name, f.name), f)

/-- cites: 3.2 new: "A new object"
Zeroes are boundary values; unsupported field types have no default model value. -/
def zero (doc : Doc) : Ty → Option Val
  | .I => some (.int 0) | .J => some (.long 0)
  | .Z => some (.bool false) | .B => some (.byte 0)
  | .S => some (.short 0) | .C => some (.char 0)
  | .arr t => if (Ty.arr t).arrayShape.isSome then some (.ref none) else none
  | .cls c => if (findClass doc c).isSome then some (.ref none) else none
  | _ => none

/-- cites: 3.3 throw: "The method ends by throwing"
Predefined classes have their exact constants; other classes follow the recorded super chain. -/
def exnOf (doc : Doc) (cls : String) : Option JExn :=
  go (doc.classes.length + 1) cls
where
  go : Nat → String → Option JExn
    | 0, _ => none
    | n + 1, cls =>
      match cls with
      | "java.lang.Throwable" => some JExn.throwable
      | "java.lang.Exception" => some JExn.exception
      | "java.lang.RuntimeException" => some JExn.runtimeException
      | "java.lang.NullPointerException" => some JExn.nullPointerException
      | "java.lang.ArithmeticException" => some JExn.arithmeticException
      | "java.lang.IndexOutOfBoundsException" => some JExn.indexOutOfBoundsException
      | "java.lang.ArrayIndexOutOfBoundsException" => some JExn.arrayIndexOutOfBoundsException
      | "java.lang.NegativeArraySizeException" => some JExn.negativeArraySizeException
      | "java.lang.ArrayStoreException" => some JExn.arrayStoreException
      | "java.lang.IllegalArgumentException" => some JExn.illegalArgumentException
      | "java.lang.IllegalStateException" => some JExn.illegalStateException
      | "java.lang.UnsupportedOperationException" => some JExn.unsupportedOperationException
      | _ => do
        let c ← findClass doc cls
        let parent ← go n c.super
        return JExn.sub cls parent

/-- Only an ok result of a sealed pure operation is a defined IR expression. -/
def pureValue {α : Type} : JResult α → Option α
  | .ok a => some a | _ => none

/-- cites: 3.3 call: "A call node as"
The caller observes a narrowed return widened back to an int. -/
def widen : Val → Val
  | .bool b => .int (Java.ofBool b) | .byte b => .int (Java.ofByte b)
  | .short b => .int (Java.ofShort b) | .char b => .int (Java.ofChar b)
  | v => v

/-- cites: 3.3 call: "A *call* names its callee"
Call arguments cross the descriptor boundary exactly once. -/
def narrow (ty : Ty) (v : Val) : Option Val :=
  match ty, v with
  | .Z, .int x => some (.bool (Java.toBool x))
  | .B, .int x => some (.byte (Java.toByte x))
  | .S, .int x => some (.short (Java.toShort x))
  | .C, .int x => some (.char (Java.toChar x))
  | .I, .int _ | .J, .long _ | .arr _, .ref _ | .cls _, .ref _ => some v
  | _, _ => none

end Sem
