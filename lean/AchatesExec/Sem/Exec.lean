import AchatesExec.Sem.Tv
import AchatesExec.Bridge.Serve

namespace Sem
open Ir

/-- The value format's finite schemas, derived from the IR records. The depth
bound covers the finite class graph and the IR's at most 255 array dimensions. -/
def bridgeTy (doc : Doc) (ty : Ty) : Option Bridge.Ty := go (doc.classes.length + 256) ty
where
  go : Nat → Ty → Option Bridge.Ty
    | 0, _ => none
    | _ + 1, .I => some .int | _ + 1, .J => some .long
    | _ + 1, .Z => some .bool | _ + 1, .B => some .byte
    | _ + 1, .S => some .short | _ + 1, .C => some .char
    | n + 1, .arr t => (go n t).map .arr
    | n + 1, .cls name => do
      let c ← findClass doc name
      match c.sealed with
      | some _ => do
        let vs ← variants doc name
        let tys ← vs.mapM fun v => do return (v, ← go n (.cls v))
        return .node name tys
      | none => do
        let fs ← fieldsOf doc name
        let fs ← fs.mapM fun (_, f) => do return (f.name, ← go n f.ty)
        return .obj name fs
    | _, _ => none

/-- Inverse of the descriptor-only part of bridgeTy. -/
def fromBridgeTy : Bridge.Ty → Ty
  | .int => .I | .long => .J | .bool => .Z | .byte => .B | .short => .S | .char => .C
  | .arr t => .arr (fromBridgeTy t)
  | .obj cls _ | .node cls _ => .cls cls

private def bounded {α : Type} (xs : List α) : Option (JArray α) :=
  if h : xs.length ≤ 2147483647 then some ⟨xs, h⟩ else none

/-- Store descriptor values without narrowing a second time. -/
def Arr.ofValues (elem : Ty) (xs : List Val) : Option Arr :=
  match elem with
  | .I => (xs.mapM fun | Val.int x => some x | _ => none).bind fun xs => (bounded xs).map .i
  | .J => (xs.mapM fun | Val.long x => some x | _ => none).bind fun xs => (bounded xs).map .j
  | .Z => (xs.mapM fun | Val.bool x => some x | _ => none).bind fun xs => (bounded xs).map .z
  | .B => (xs.mapM fun | Val.byte x => some x | _ => none).bind fun xs => (bounded xs).map .b
  | .S => (xs.mapM fun | Val.short x => some x | _ => none).bind fun xs => (bounded xs).map .s
  | .C => (xs.mapM fun | Val.char x => some x | _ => none).bind fun xs => (bounded xs).map .c
  | .arr _ => (xs.mapM fun | Val.ref x => some x | _ => none).bind fun xs => (bounded xs).map .refs
  | _ => none

mutual
  /-- A fresh identity for each occurrence: value-format inputs encode forests,
  never shared or cyclic heaps (design §8's stated differential-test limit). -/
  def ofVal (doc : Doc) (ty : Bridge.Ty) (v : Bridge.Val) : StateT Heap Option Val :=
    match ty, v with
    | .int, .int x => pure (.int x) | .long, .long x => pure (.long x)
    | .bool, .bool x => pure (.bool x) | .byte, .byte x => pure (.byte x)
    | .short, .short x => pure (.short x) | .char, .char x => pure (.char x)
    | .arr t, .null actual => if t == actual then pure (.ref none) else failure
    | .obj cls fs, .nullObj actual gs | .node cls fs, .nullObj actual gs =>
        if cls == actual && fs == gs then pure (.ref none) else failure
    | .arr t, .arr actual xs => do
        if t != actual then failure else do
          let vs ← xs.mapM (fun x => ofVal doc t x)
          let some arr := Arr.ofValues (fromBridgeTy t) vs | failure
          let h ← get
          let some (h, id) := h.alloc (.arr (fromBridgeTy t) arr) | failure
          set h
          pure (.ref (some id))
    | .obj cls fs, .obj members => do
        let some decls := fieldsOf doc cls | failure
        if fs.length != members.length || fs.map Prod.fst != decls.map (·.2.name) then failure else do
          let values ← ofFields doc fs members
          let fields := (decls.zip values).map fun ((key, _), value) => (key, value)
          let h ← get
          let some (h, id) := h.alloc (.obj cls fields) | failure
          set h
          pure (.ref (some id))
    | .node _ variants, .obj [(cls, payload)] => ofNode doc variants cls payload
    | _, _ => failure
  termination_by structural ty

  /-- Structural schema walk; each field allocates before the next field. -/
  def ofFields (doc : Doc) (fs : List (String × Bridge.Ty)) (members : List (String × Bridge.Val)) :
      StateT Heap Option (List Val) :=
    match fs with
    | [] => pure []
    | (name, ty) :: rest => do
      let some v := lookup members name | failure
      let value ← ofVal doc ty v
      let values ← ofFields doc rest members
      pure (value :: values)
  termination_by structural fs

  def ofNode (doc : Doc) (vs : List (String × Bridge.Ty)) (cls : String) (payload : Bridge.Val) :
      StateT Heap Option Val :=
    match vs with
    | [] => failure
    | (name, ty) :: rest => if name == cls then ofVal doc ty payload else ofNode doc rest cls payload
  termination_by structural vs
end

mutual
  /-- Graph expansion follows a schema's finite shape. A shared subtree prints
  once per path, as in the model; ownership is checked by tv, not here. -/
  def toVal (doc : Doc) (h : Heap) (ty : Bridge.Ty) (v : Val) : Option Bridge.Val :=
    match ty, v with
    | .int, .int x => some (.int x) | .long, .long x => some (.long x)
    | .bool, .bool x => some (.bool x) | .byte, .byte x => some (.byte x)
    | .short, .short x => some (.short x) | .char, .char x => some (.char x)
    | .arr t, .ref none => some (.null t)
    | .obj cls fs, .ref none | .node cls fs, .ref none => some (.nullObj cls fs)
    | .arr t, .ref (some n) => do
        let .arr elem a ← h.get n | none
        if elem != fromBridgeTy t || !a.typeOk elem then none else do
          return .arr t (← a.values.mapM (fun x => toVal doc h t x))
    | .obj cls fs, .ref (some n) => do
        let .obj actual fields ← h.get n | none
        if actual != cls then none else do
          let decls ← fieldsOf doc cls
          if decls.length != fs.length then none else
            return .obj (← toFields doc h fs decls fields)
    | .node _ variants, .ref (some n) => do
        let .obj cls _ ← h.get n | none
        return .obj [(cls, ← toNode doc h variants cls v)]
    | _, _ => none
  termination_by structural ty

  def toFields (doc : Doc) (h : Heap) (fs : List (String × Bridge.Ty))
      (decls : List (InstanceKey × Field)) (values : List (InstanceKey × Val)) :
      Option (List (String × Bridge.Val)) :=
    match fs with
    | [] => some []
    | (name, ty) :: rest => do
      let (key, _) ← decls.find? (fun (_, field) => field.name == name)
      let v ← lookup values key
      let value ← toVal doc h ty v
      let values ← toFields doc h rest decls values
      return (name, value) :: values
  termination_by structural fs

  def toNode (doc : Doc) (h : Heap) (vs : List (String × Bridge.Ty)) (cls : String) (v : Val) : Option Bridge.Val :=
    match vs with
    | [] => none
    | (name, ty) :: rest => if name == cls then toVal doc h ty v else toNode doc h rest cls v
  termination_by structural vs
end

/-- Reconstruct every extracted array occurrence by value. Repeated constant
node ids intentionally allocate distinct copies; the word makes no identity claim. -/
def constantValue (nodes : List ConstantArray) : Nat → Ty → Nat → Option Bridge.Val
  | 0, _, _ => none
  | n + 1, ty, root => do
    let a ← nodes.find? (·.id == root)
    if a.ty != ty then none else do
      let .arr elem := ty | none
      let bt ← bridgeTy {} elem
      let xs ← a.elements.mapM fun
        | .scalar text => do
          let value ← evalConst {} elem text
          toVal {} {} bt value
        | .ref child => constantValue nodes n elem child
      return .arr bt xs

/-- IR §4 Statics: the entry holds extracted values; no initializer is run. -/
def constantSlots (doc : Doc) : StateT Heap Option Statics :=
  doc.constants.mapM fun c => do
    match c with
    | .scalar cls name ty text =>
      let some v := evalConst doc ty text | failure
      pure (⟨cls,name,ty⟩, v)
    | .array cls name ty root nodes =>
      let some bt := bridgeTy doc ty | failure
      let some value := constantValue nodes (nodes.length + 1) ty root | failure
      let value ← ofVal doc bt value
      pure (⟨cls,name,ty⟩, value)

/-- A decoded line's fresh input forest plus the extracted constant forest. -/
def forestEntry (doc : Doc) (m : Method) (values : List Bridge.Val) : Option Entry := do
  let ps := if isCtor m then (ordinaryParams m).drop 1 else ordinaryParams m
  if ps.length != values.length then none else do
    let tys ← ps.mapM (bridgeTy doc ·.ty)
    let (args, h) ← ((tys.zip values).mapM fun (t,v) => ofVal doc t v).run {}
    -- same-behavior §3.4: the line omits the fresh, zero-initialized receiver.
    let (args, h) ← if isCtor m then do
      let (h, receiver) ← allocObject doc (methodClass m) h
      pure (.ref (some receiver) :: args, h)
      else pure (args, h)
    let (statics, h) ← (constantSlots doc).run h
    return ⟨args, h, statics⟩

/-- The bridge reports undefined raw IR as a crash, with the detail "stuck". -/
def stuckLine : String := Bridge.encodeOutcome (.fail .crash)

/-- Diagnostic detail for the raw stuck tag; the closed value format has no detail member. -/
def stuckDetail : String := "stuck"

/-- Encode the return and written parameters read through their entry identities. -/
def encodeRun (doc : Doc) (m : Method) (writes : List Nat) (e : Entry) : RunResult → String
  | .ok .stuck => stuckLine
  | .ok (.fine (h, _, value)) =>
    match components m writes e value with
    | none => stuckLine
    | some cs =>
      match cs.mapM (fun (ty, _, v) => do toVal doc h (← bridgeTy doc ty) v) with
      | none => stuckLine
      | some values =>
        let hasRet := (resultTy m).isSome
        Bridge.encodeOutcome (.ok (if hasRet then values.head? else none) (if hasRet then values.drop 1 else values))
  | .throw ex => Bridge.encodeOutcome (.throw ex.cls)
  | .div => Bridge.encodeOutcome .div

/-- design §8: the semantics' Bridge.Entry, alongside the raw-heap Sem.run.
Divergent compiled runs do not reach encodeRun; the harness enforces its timeout. -/
def entry (doc : Doc) (id : String) (writes : List Nat) : Bridge.Entry := fun line => do
  let m ← match method doc id with
    | some m => pure m | none => Bridge.fail .typeMismatch "unknown semantics method"
  let params := if isCtor m then (ordinaryParams m).drop 1 else ordinaryParams m
  let ps ← match params.mapM (bridgeTy doc ·.ty) with
    | some ps => pure ps | none => Bridge.fail .typeMismatch "unsupported semantics signature"
  let values ← Bridge.decodeInput ps line
  let e ← match forestEntry doc m values with
    | some e => pure e | none => Bridge.fail .typeMismatch "cannot allocate semantics input"
  pure (encodeRun doc m writes e (run doc id e.args e.heap e.statics))

end Sem
