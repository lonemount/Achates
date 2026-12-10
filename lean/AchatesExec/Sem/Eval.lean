import AchatesExec.Sem.State
import AchatesExec.Sem.Text

namespace Sem
open Ir

/-- IR §3.2: canonical signed decimal, checked before conversion to a bit vector. -/
def literal (s : String) (lo hi : Int) : Option Int := do
  let n ← decimal s
  if lo ≤ n && n ≤ hi then some n else none

/-- cites: 3.2 const: "The constant. For"
IR §2.7 uses the same canonical strings at descriptor boundaries, with narrow carriers.
Unsupported descriptor kinds and out-of-range literals are stuck. -/
def evalConst (doc : Doc) (ty : Ty) (s : String) : Option Val :=
  match ty with
  | .Z => (literal s 0 1).map (fun n => .bool (n != 0))
  | .B => (literal s (-128) 127).map (fun n => .byte (BitVec.ofInt 8 n))
  | .S => (literal s (-32768) 32767).map (fun n => .short (BitVec.ofInt 16 n))
  | .C => (literal s 0 65535).map (fun n => .char (BitVec.ofInt 16 n))
  | .I => (literal s (-2147483648) 2147483647).map (fun n => .int (BitVec.ofInt 32 n))
  | .J => (literal s (-9223372036854775808) 9223372036854775807).map (fun n => .long (BitVec.ofInt 64 n))
  | .arr _ | .cls _ => if s == "null" then zero doc ty else none
  | _ => none

/-- cites: 3.2.1 ineg: "`0 − arg`, wrapping:"
cites: 3.2.1 lneg: "`0 − arg`, wrapping" -/
def evalUnop : String → Val → Option Val
  | "ineg", .int a => some (.int (Java.ineg a))
  | "lneg", .long a => some (.long (Java.lneg a))
  | _, _ => none

/-- IR §3.2.1: the sealed operations retain their operand widths and signed readings.
Division failures are undefined expressions, rather than throwing statements.
cites: 3.2.1 iadd: "The 32 low-order bits"
cites: 3.2.1 isub: "The 32 low-order bits"
cites: 3.2.1 imul: "The 32 low-order bits"
cites: 3.2.1 iand: "The operation is named"
cites: 3.2.1 ior: "The operation is named"
cites: 3.2.1 ixor: "The operation is named"
cites: 3.2.1 ishl: "`left` shifted by `right"
cites: 3.2.1 ishr: "`left` shifted by `right"
cites: 3.2.1 iushr: "`left` shifted by `right"
cites: 3.2.1 ladd: "The 64 low-order bits"
cites: 3.2.1 lsub: "The 64 low-order bits"
cites: 3.2.1 lmul: "The 64 low-order bits"
cites: 3.2.1 land: "The operation is named"
cites: 3.2.1 lor: "The operation is named"
cites: 3.2.1 lxor: "The operation is named"
cites: 3.2.1 lshl: "`left` shifted by `right"
cites: 3.2.1 lshr: "`left` shifted by `right"
cites: 3.2.1 lushr: "`left` shifted by `right"
cites: 3.2.1 lcmp: "`-1` when `left <"
cites: 3.2.1 idiv: "The exact quotient rounded"
cites: 3.2.1 irem: "`left − (left idiv"
cites: 3.2.1 ldiv: "As `idiv` and `irem`,"
cites: 3.2.1 lrem: "As `idiv` and `irem`," -/
def evalBinop : String → Val → Val → Option Val
  | "iadd", .int a, .int b => some (.int (Java.iadd a b))
  | "isub", .int a, .int b => some (.int (Java.isub a b))
  | "imul", .int a, .int b => some (.int (Java.imul a b))
  | "iand", .int a, .int b => some (.int (Java.iand a b))
  | "ior", .int a, .int b => some (.int (Java.ior a b))
  | "ixor", .int a, .int b => some (.int (Java.ixor a b))
  | "ishl", .int a, .int b => some (.int (Java.ishl a b))
  | "ishr", .int a, .int b => some (.int (Java.ishr a b))
  | "iushr", .int a, .int b => some (.int (Java.iushr a b))
  | "ladd", .long a, .long b => some (.long (Java.ladd a b))
  | "lsub", .long a, .long b => some (.long (Java.lsub a b))
  | "lmul", .long a, .long b => some (.long (Java.lmul a b))
  | "land", .long a, .long b => some (.long (Java.land a b))
  | "lor", .long a, .long b => some (.long (Java.lor a b))
  | "lxor", .long a, .long b => some (.long (Java.lxor a b))
  | "lshl", .long a, .int b => some (.long (Java.lshl a b))
  | "lshr", .long a, .int b => some (.long (Java.lshr a b))
  | "lushr", .long a, .int b => some (.long (Java.lushr a b))
  | "lcmp", .long a, .long b => some (.int (Java.lcmp a b))
  | "idiv", .int a, .int b => (pureValue (Java.idiv a b)).map Val.int
  | "irem", .int a, .int b => (pureValue (Java.irem a b)).map Val.int
  | "ldiv", .long a, .long b => (pureValue (Java.ldiv a b)).map Val.long
  | "lrem", .long a, .long b => (pureValue (Java.lrem a b)).map Val.long
  | _, _, _ => none

/-- IR §3.2.1: conversions distinguish instructions from descriptor boundaries.
cites: 3.2.1 i2l: "The operation is named"
cites: 3.2.1 l2i: "The 32 low-order bits"
cites: 3.2.1 i2b: "The low 8 bits"
cites: 3.2.1 i2s: "The low 16 bits"
cites: 3.2.1 i2c: "The low 16 bits"
cites: 3.2.1 ofBool: "`false ↦ 0`, `true"
cites: 3.2.1 ofByte: "The value, sign-extended, so"
cites: 3.2.1 ofShort: "The value, sign-extended, so"
cites: 3.2.1 ofChar: "The value, zero-extended, so"
cites: 3.2.1 toBool: "`true` when the low"
cites: 3.2.1 toByte: "The low 8 or"
cites: 3.2.1 toShort: "The low 8 or"
cites: 3.2.1 toChar: "The low 16 bits" -/
def evalConv : String → Val → Option Val
  | "i2l", .int a => some (.long (Java.i2l a))
  | "l2i", .long a => some (.int (Java.l2i a))
  | "i2b", .int a => some (.int (Java.i2b a))
  | "i2s", .int a => some (.int (Java.i2s a))
  | "i2c", .int a => some (.int (Java.i2c a))
  | "ofBool", .bool a => some (.int (Java.ofBool a))
  | "ofByte", .byte a => some (.int (Java.ofByte a))
  | "ofShort", .short a => some (.int (Java.ofShort a))
  | "ofChar", .char a => some (.int (Java.ofChar a))
  | "toBool", .int a => some (.bool (Java.toBool a))
  | "toByte", .int a => some (.byte (Java.toByte a))
  | "toShort", .int a => some (.short (Java.toShort a))
  | "toChar", .int a => some (.char (Java.toChar a))
  | _, _ => none

/-- A place used as an array base must be a local holding a non-null array reference. -/
def arrayAt (s : St) : Place → Option (Nat × Ty × Arr)
  | .local name => do
    let .ref (some id) ← lookup s.locals name | none
    let .arr t a ← s.heap.get id | none
    if a.typeOk t && (Ty.arr t).arrayShape.isSome then some (id, t, a) else none
  | _ => none

mutual
  /-- cites: 3.2 load: "The current value"
cites: 3.2 unop: "An expression has no effect"
cites: 3.2 binop: "An expression has no effect"
cites: 3.2 conv: "An expression has no effect"
Only local loads are pure. Heap reads and allocation belong to whole assignments. -/
  def evalE (doc : Doc) (s : St) : Expr → Option Val
    | .const t v =>
      -- IR §3.2 admits I/J and null references here; narrow carriers belong to §2.7 records.
      match t with
      | .I | .J | .arr _ | .cls _ => evalConst doc t v
      | _ => none
    | .load (.local n) => lookup s.locals n
    | .unop op a => do evalUnop op (← evalE doc s a)
    | .binop op a b => do evalBinop op (← evalE doc s a) (← evalE doc s b)
    | .conv op a => do evalConv op (← evalE doc s a)
    -- cites: 3.2 alen: "The length of the array object"
    | .alen p => do
      let (_, _, a) ← arrayAt s p
      (pureValue a.length).map Val.int
    -- cites: 3.2.4 test: "C and the tested class"
    -- cites: 4.1 test: "A `test` evaluates its operand"
    | .test cls a => do
      let _ ← findClass doc cls
      let .ref r ← evalE doc s a | none
      match r with
      | none => some (.int 0)
      | some id => do
        let .obj actual _ ← s.heap.get id | none
        let yes ← subclass doc actual cls
        return .int (Java.ofBool yes)
    | _ => none

  /-- Evaluate argument trees from left to right, before a call or allocation. -/
  def evalArgs (doc : Doc) (s : St) : List Expr → Option (List Val)
    | [] => some []
    | e :: es => do
      let v ← evalE doc s e
      let vs ← evalArgs doc s es
      return v :: vs
end

/-- cites: 3.2.2 cmp: "The condition holds when"
cites: 3.2.2 icmpeq: "For `cmp`, `op` is"
cites: 3.2.2 icmpne: "For `cmp`, `op` is"
cites: 3.2.2 icmplt: "For `cmp`, `op` is"
cites: 3.2.2 icmpge: "For `cmp`, `op` is"
cites: 3.2.2 icmpgt: "For `cmp`, `op` is"
cites: 3.2.2 icmple: "For `cmp`, `op` is"
Signed comparisons are sealed runtime operations. -/
def evalCmp : String → JInt → JInt → Option Bool
  | "icmpeq", a, b => some (Java.icmpeq a b)
  | "icmpne", a, b => some (Java.icmpne a b)
  | "icmplt", a, b => some (Java.icmplt a b)
  | "icmpge", a, b => some (Java.icmpge a b)
  | "icmpgt", a, b => some (Java.icmpgt a b)
  | "icmple", a, b => some (Java.icmple a b)
  | _, _, _ => none

/-- cites: 3.2.2 nullcmp: "The condition holds when"
cites: 3.2.2 isnull: "For `nullcmp`, `isnull` is"
cites: 3.2.2 notnull: "For `nullcmp`, `isnull` is"
A null comparison reads no object. -/
def evalC (doc : Doc) (s : St) : Cond → Option Bool
  | .cmp op a b => do
    let .int a ← evalE doc s a | none
    let .int b ← evalE doc s b | none
    evalCmp op a b
  | .nullcmp op a => do
    let .ref a ← evalE doc s a | none
    match op with
    | "isnull" => some (Java.isnull a) | "notnull" => some (Java.notnull a)
    | _ => none

/-- cites: 3.1 elem: "The element `index` of"
Loads use the sealed narrowing-aware array operations. -/
def Arr.load (a : Arr) (i : JInt) : Option Val :=
  match a with
  | .i a => (pureValue (Java.iaload (some a) i)).map Val.int
  | .j a => (pureValue (Java.laload (some a) i)).map Val.long
  | .z a => (pureValue (Java.zaload (some a) i)).map Val.int
  | .b a => (pureValue (Java.baload (some a) i)).map Val.int
  | .s a => (pureValue (Java.saload (some a) i)).map Val.int
  | .c a => (pureValue (Java.caload (some a) i)).map Val.int
  | .refs a => do
    let _ ← pureValue (Java.checkIndex (some a) i)
    (a.val[i.toNat]?).map Val.ref

/-- cites: 3.3 store: "Evaluate `value` and"
A bad raw-IR array store is stuck; only explicit checks throw. -/
def Arr.store (a : Arr) (i : JInt) (v : Val) : Option Arr :=
  match a, v with
  | .i a, .int v => (pureValue (Java.iastore (some a) i v)).map Arr.i
  | .j a, .long v => (pureValue (Java.lastore (some a) i v)).map Arr.j
  | .z a, .int v => (pureValue (Java.zastore (some a) i v)).map Arr.z
  | .b a, .int v => (pureValue (Java.bastore (some a) i v)).map Arr.b
  | .s a, .int v => (pureValue (Java.sastore (some a) i v)).map Arr.s
  | .c a, .int v => (pureValue (Java.castore (some a) i v)).map Arr.c
  | .refs a, .ref v => do
    let _ ← pureValue (Java.checkIndex (some a) i)
    return .refs (JArray.withElem a i.toNat v)
  | _, _ => none

/-- Widen a boundary field value through the sealed field operation. -/
def fieldRead : Val → Option Val
  | .bool v => (pureValue (Java.getfieldZ (some v) id)).map Val.int
  | .byte v => (pureValue (Java.getfieldB (some v) id)).map Val.int
  | .short v => (pureValue (Java.getfieldS (some v) id)).map Val.int
  | .char v => (pureValue (Java.getfieldC (some v) id)).map Val.int
  | v => pureValue (Java.getfield (some v) id)

/-- Narrow a field store by its declared descriptor, preserving reference identity. -/
def fieldWrite (ty : Ty) (old v : Val) : Option Val :=
  match ty, old, v with
  | .Z, .bool old, .int v => (pureValue (Java.putfieldZ (some old) (fun _ v => v) v)).map Val.bool
  | .B, .byte old, .int v => (pureValue (Java.putfieldB (some old) (fun _ v => v) v)).map Val.byte
  | .S, .short old, .int v => (pureValue (Java.putfieldS (some old) (fun _ v => v) v)).map Val.short
  | .C, .char old, .int v => (pureValue (Java.putfieldC (some old) (fun _ v => v) v)).map Val.char
  | .I, .int _, .int _ | .J, .long _, .long _
  | .arr _, .ref _, .ref _ | .cls _, .ref _, .ref _ =>
    pureValue (Java.putfield (some old) (fun _ v => v) v)
  | _, _, _ => none

/-- Resolve a declaring-class field on an object, including inherited and hidden fields. -/
def objectField (doc : Doc) (s : St) (p : Place) (cls name : String) :
    Option (Nat × String × List (InstanceKey × Val) × Field × Val) := do
  let .local base := p | none
  let .ref (some id) ← lookup s.locals base | none
  let .obj actual fields ← s.heap.get id | none
  if !(← subclass doc actual cls) then none else do
    let c ← findClass doc cls
    let f ← c.fields.find? (fun f => f.name == name)
    let v ← lookup fields (cls, name)
    if accepts doc s.heap f.ty v then some (id, actual, fields, f, v) else none

/-- cites: 3.1 local: "The parameter or local"
cites: 3.1 field: "The field `name` of"
cites: 3.1 static: "The field triple"
Heap loads occur exactly at the whole-assignment boundary. Narrow statics widen too. -/
def readPlace (doc : Doc) (s : St) : Place → Option Val
  | .local n => lookup s.locals n
  | .elem p index => do
    let (_, t, a) ← arrayAt s p
    let .int i ← evalE doc s index | none
    let v ← a.load i
    match t with
    | .arr _ => if accepts doc s.heap t v then some v else none
    | _ => some v
  | .field p cls name => do
    let (_, _, _, _, v) ← objectField doc s p cls name
    fieldRead v
  | .static cls name ty => do
    let v ← lookup s.statics ⟨cls, name, ty⟩
    if accepts doc s.heap ty v then fieldRead v else none

/-- A store writes only the heap, at the original identity. Statics and locals are not store targets. -/
def storePlace (doc : Doc) (s : St) (p : Place) (v : Val) : Option St := do
  match p with
  | .elem base index =>
    let (id, t, a) ← arrayAt s base
    let .int i ← evalE doc s index | none
    match t with
    | .arr _ => if !(accepts doc s.heap t v) then none else do
        let a ← a.store i v
        return { s with heap := s.heap.set id (.arr t a) }
    | _ => do
      let a ← a.store i v
      return { s with heap := s.heap.set id (.arr t a) }
  | .field base cls name =>
    let (id, actual, fields, f, old) ← objectField doc s base cls name
    let v ← fieldWrite f.ty old v
    if !(accepts doc s.heap f.ty v) then none else
      return { s with heap := s.heap.set id (.obj actual
        (fields.map fun kv => if kv.1 == (cls, name) then (kv.1, v) else kv)) }
  | _ => none

/-- cites: 3.2 newarray: "A new array object"
Negative lengths have no raw-IR allocation meaning. -/
def primitiveArray (elem : Ty) (n : JInt) : Option Arr :=
  match elem with
  | .I => (pureValue (Java.newarrayI n)).map Arr.i
  | .J => (pureValue (Java.newarrayJ n)).map Arr.j
  | .Z => (pureValue (Java.newarrayZ n)).map Arr.z
  | .B => (pureValue (Java.newarrayB n)).map Arr.b
  | .S => (pureValue (Java.newarrayS n)).map Arr.s
  | .C => (pureValue (Java.newarrayC n)).map Arr.c
  | _ => none

/-- All dimensions have been checked, even below a zero outer dimension (IR §3.2).
Recursion decreases the descriptor's dimensions; the fold allocates distinct children. -/
def allocDims (ty : Ty) (ns : List JInt) (h : Heap) : Option (Heap × Nat) := do
  let .arr elem := ty | none
  match ns with
  | [] => none
  | n :: rest =>
    if rest.isEmpty then
      let a ← primitiveArray elem n
      h.alloc (.arr elem a)
    else
      let (h, refs) ← (List.replicate n.toNat ()).foldlM
        (fun (acc : Heap × List (Option Nat)) _ => do
          let (h, id) ← allocDims elem rest acc.1
          return (h, some id :: acc.2)) (h, [])
      let refs := refs.reverse
      if bound : refs.length ≤ 2147483647 then h.alloc (.arr elem (.refs ⟨refs, bound⟩)) else none
termination_by structural ns

/-- cites: 3.2 multianewarray: "A new array object"
All count expressions and all signs are checked before constructing any dimension. -/
def allocArray (ty : Ty) (ns : List JInt) (h : Heap) : Option (Heap × Nat) := do
  let (_, dims) ← ty.arrayShape
  if dims != ns.length || !(ns.all fun n => (pureValue (Java.checkNewsize n)).isSome) then none
  else allocDims ty ns h

/-- cites: 3.2 new: "A new object"
Every superclass contributes its own keyed fields. Object and Record add no fields. -/
def allocObject (doc : Doc) (cls : String) (h : Heap) : Option (Heap × Nat) := do
  let c ← findClass doc cls
  if c.kind != "final" && c.kind != "class" then none else do
    let fs ← fieldsOf doc cls
    let fields ← fs.mapM fun kv => do
      let v ← zero doc kv.2.ty
      return (kv.1, v)
    h.alloc (.obj cls fields)

/-- Whole assignment values except calls; calls are in the interpreter's mutual block. -/
def evalAssign (doc : Doc) (s : St) : Expr → Option (St × Val)
  | .load p => do return (s, ← readPlace doc s p)
  | .new cls => do
    let (h, id) ← allocObject doc cls s.heap
    return ({ s with heap := h }, .ref (some id))
  | .newarray ty n => do
    let .int n ← evalE doc s n | none
    let (_, dims) ← ty.arrayShape
    if dims != 1 then none else do
      let (h, id) ← allocArray ty [n] s.heap
      return ({ s with heap := h }, .ref (some id))
  | .multianewarray ty es => do
    if es.length < 2 then none else do
      let vals ← evalArgs doc s es
      let ns ← vals.mapM fun | .int n => some n | _ => none
      let (h, id) ← allocArray ty ns s.heap
      return ({ s with heap := h }, .ref (some id))
  | e => do return (s, ← evalE doc s e)

end Sem
