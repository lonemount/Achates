import AchatesExec.Sem.Jdk

namespace Sem
open Ir

/-- The parameter-count rule of IR §2.3, independent of the receiver's local name. -/
def skipDescriptor : List Char → Option (List Char)
  | '[' :: cs => skipDescriptor cs
  | 'L' :: cs => match (cs.dropWhile (· != ';')) with
    | ';' :: rest => some rest
    | _ => none
  | 'I' :: cs | 'J' :: cs | 'Z' :: cs | 'B' :: cs | 'S' :: cs | 'C' :: cs
  | 'F' :: cs | 'D' :: cs => some cs
  | _ => none

def descriptorArity (id : String) : Option Nat := do
  let [_, desc] := textSplit '(' id.toList | none
  go (desc.length + 1) desc
where
  go : Nat → List Char → Option Nat
    | 0, _ => none
    | _ + 1, ')' :: _ => some 0
    | n + 1, cs => do
      let rest ← skipDescriptor cs
      let count ← go n rest
      return count + 1

/-- Static parameters may be named `this`; only the descriptor count identifies a receiver. -/
def isInstance (m : Method) : Option Bool := do
  let n ← descriptorArity m.id
  if m.params.length == n then some false
  else if m.params.length == n + 1 then some true
  else none

/-- cites: 2.3 ordinary: "An ordinary parameter of type"
cites: 2.3 marker: "It is absent from the IR state"
cites: 2.3 unsigned: "`unsigned` changes no JVM type"
cites: 4 nullable: "A flag that is false proves no non-nullness"
Entry preserves the descriptor values; call entry narrows int expressions first.
Markers consume neither an argument nor a binding. Flags do not change execution. -/
def bindParams (doc : Doc) (h : Heap) (fromCall : Bool) :
    List Param → List Val → Option Locals
  | [], [] => some []
  | p :: ps, args =>
    if p.kind == .marker then bindParams doc h fromCall ps args
    else match args with
      | [] => none
      | v :: vs => do
        let v ← if fromCall then narrow p.ty v else some v
        if !(accepts doc h p.ty v) then none else do
          let rest ← bindParams doc h fromCall ps vs
          return (p.name, v) :: rest
  | _, _ => none

/-- IR §3.3: a call cannot enter an instance method on null; constructor calls use an object too. -/
def callEntry (doc : Doc) (s : St) (m : Method) (vs : List Val) : Option St := do
  let instanceCall ← isInstance m
  if instanceCall then
    match vs.head? with
    | some (.ref (some _)) => pure ()
    | _ => none
  let locals ← bindParams doc s.heap true m.params vs
  return { locals, heap := s.heap, statics := s.statics }

def returnOk (doc : Doc) (s : St) (m : Method) (v : Option Val) : Bool :=
  match m.ret.ty, v with
  | .V, none => true
  | .V, some _ | _, none => false
  | ty, some v => accepts doc s.heap ty v

/-- Call completion restores caller locals; only a whole-assignment call binds a return. -/
def finishCall (caller after : St) (destination : Option String) (v : Option Val) :
    Out (St × Compl) :=
  let after := { caller with heap := after.heap, statics := after.statics }
  match destination with
  | none => .fine (after, .normal)
  | some name => match v with
    | none => .stuck
    | some v => .fine (after.bind name (widen v), .normal)

def callNode : Stmt → Option (Option String × String × List Expr)
  | .assign name (.call target args _) _ => some (some name, target, args)
  | .call target args _ => some (none, target, args)
  | _ => none

def selectCase (value : JInt) (default : List Stmt) :
    List (List String × List Stmt) → Option (List Stmt)
  | [] => some default
  | (keys, body) :: cs => do
    let ks ← keys.mapM fun k => (literal k (-2147483648) 2147483647).map (BitVec.ofInt 32)
    if ks.contains value then some body else selectCase value default cs

/- IR §4 Completions: statements execute in array order and stop at the first non-normal completion.
All four recursive entries use the existing JResult order, whose bottom is div. -/
mutual
  def runStmts (doc : Doc) (m : Method) (s : St) (body : List Stmt) :
      JResult (Out (St × Compl)) :=
    match body with
    | [] => .ok (.fine (s, .normal))
    | stmt :: rest => do
      let out ← runStmt doc m s stmt
      match out with
      | .stuck => return .stuck
      | .fine (s, .normal) => runStmts doc m s rest
      | .fine other => return .fine other
  partial_fixpoint

  /-- IR §3.3 and §4: effects are ordered only by the statement arrays.
Undefined raw-IR cases are stuck; only explicit checks, throw and calls throw. -/
  def runStmt (doc : Doc) (m : Method) (s : St) (stmt : Stmt) :
      JResult (Out (St × Compl)) :=
    match callNode stmt with
    -- cites: 3.3 call: "Evaluate the `args`, left to right"
    -- IR §7.2: a refused record cannot be bypassed by a runtime model.
    | some (destination, target, args) =>
      match evalArgs doc s args with
      | none => .ok .stuck
      | some vs =>
        match findMethod doc target with
        | some (.refused _ _) => .ok .stuck
        | some (.lifted callee) =>
          match callEntry doc s callee vs with
          | none => .ok .stuck
          | some entry => do
            let out ← runMethod doc entry callee
            match out with
            | .stuck => return .stuck
            | .fine (heap, statics, v) =>
              return finishCall s { s with heap, statics } destination v
        | none => do
          let out ← runJdk s target vs
          match out with
          | .stuck => return .stuck
          | .fine (after, v) => return finishCall s after destination v
    | none =>
      match stmt with
      -- cites: 3.3 assign: "Evaluate `value`, then set"
      -- cites: 3.3 narrow: "An `assign` can have"
      -- cites: 4.1 narrow: "A `narrow: true` assignment denotes the same object"
      | .assign name e _ =>
        match evalAssign doc s e with
        | none => .ok .stuck
        | some (s, v) => .ok (.fine (s.bind name v, .normal))
      -- cites: 3.3 store: "Evaluate `value` and"
      | .store p e =>
        match evalE doc s e >>= storePlace doc s p with
        | none => .ok .stuck
        | some s => .ok (.fine (s, .normal))
      -- cites: 3.3 check.divisor: "Evaluate `divisor`. If it"
      | .checkDivisor e =>
        match evalE doc s e with
        | some (.int d) => do
          let _ ← Java.checkDivisor d
          return .fine (s, .normal)
        | some (.long d) => do
          let _ ← Java.checkDivisor d
          return .fine (s, .normal)
        | _ => .ok .stuck
      -- cites: 3.3 check.nonnull: "Evaluate `place`. If it"
      | .checkNonnull (.local n) =>
        match lookup s.locals n with
        | some (.ref r) => do
          let _ ← Java.checkNonnull r
          return .fine (s, .normal)
        | _ => .ok .stuck
      -- cites: 3.3 check.index: "Evaluate `array` and `index`"
      | .checkIndex p e =>
        match arrayAt s p, evalE doc s e with
        | some (_, _, a), some (.int i) => do
          let _ ← a.checkIndex i
          return .fine (s, .normal)
        | _, _ => .ok .stuck
      -- cites: 3.3 check.newsize: "Evaluate `length`. If it"
      | .checkNewsize e =>
        match evalE doc s e with
        | some (.int n) => do
          let _ ← Java.checkNewsize n
          return .fine (s, .normal)
        | _ => .ok .stuck
      -- cites: 3.3 return: "Evaluate `value`, if there"
      | .ret none => .ok (.fine (s, .ret none))
      | .ret (some e) =>
        match evalE doc s e with
        | none => .ok .stuck
        | some v => .ok (.fine (s, .ret (some v)))
      -- cites: 3.3 throw: "The method ends by throwing"
      | .throw cls =>
        match exnOf doc cls with
        | none => .ok .stuck
        | some exn => .throw exn
      -- cites: 3.3 if: "Evaluate `cond`. Run `then`"
      | .ite c yes no =>
        match evalC doc s c with
        | none => .ok .stuck
        | some b => runStmts doc m s (if b then yes else no)
      -- cites: 3.3 switch: "Evaluate `selector`. Run the"
      | .switch e cs default =>
        match evalE doc s e with
        | some (.int v) =>
          match selectCase v default cs with
          | none => .ok .stuck
          | some body => runStmts doc m s body
        | _ => .ok .stuck
      -- cites: 3.3 loop: "Run `body`, and again"
      | .loop id body => runLoop doc m s id body
      -- cites: 3.3 block: "Run `body`. A `break`"
      | .block id body => do
        let out ← runStmts doc m s body
        match out with
        | .fine (s, .brk t) => return .fine (s, if t == id then .normal else .brk t)
        | other => return other
      -- cites: 3.3 break: "Leave every statement up"
      | .brk t => .ok (.fine (s, .brk t))
      -- cites: 3.3 continue: "Leave every statement up"
      | .cont t => .ok (.fine (s, .cont t))
      -- cites: 3.3 outlined: "Run the `body` of"
      | .outlined id =>
        match m.outlines.find? (fun o => o.id == id) with
        | none => .ok .stuck
        | some outline => runStmts doc m s outline.body
      | _ => .ok .stuck
  partial_fixpoint

  /-- cites: 3.3 loop: "Run `body`, and again"
Normal completion and this loop's continue repeat; its break becomes normal.
All other completions, including jumps to outer labels, propagate. -/
  def runLoop (doc : Doc) (m : Method) (s : St) (id : Nat) (body : List Stmt) :
      JResult (Out (St × Compl)) := do
    let out ← runStmts doc m s body
    match out with
    | .fine (s, .normal) => runLoop doc m s id body
    | .fine (s, .cont target) =>
      if target == id then runLoop doc m s id body else return .fine (s, .cont target)
    | .fine (s, .brk target) =>
      return .fine (s, if target == id then .normal else .brk target)
    | other => return other
  partial_fixpoint

  /-- IR §4 Calls and Completions: only a return completes a method successfully.
Normal fall-through and unhandled jumps are undefined. -/
  def runMethod (doc : Doc) (s : St) (m : Method) :
      JResult (Out (Heap × Statics × Option Val)) := do
    let out ← runStmts doc m s m.body
    match out with
    | .fine (s, .ret v) =>
      if returnOk doc s m v then return .fine (s.heap, s.statics, v) else return .stuck
    | _ => return .stuck
  partial_fixpoint
end

/-- IR §4 State: arguments are descriptor values, ordinary locals start unassigned,
and supplied heaps may contain aliases. There is no ownership or word hypothesis.
Refusals and missing method records have no execution. -/
def run (doc : Doc) (id : String) (args : List Val) (heap : Heap := {}) (statics : Statics := []) :
    JResult (Out (Heap × Statics × Option Val)) :=
  match findMethod doc id with
  | some (.lifted m) =>
    match bindParams doc heap false m.params args with
    | none => .ok .stuck
    | some locals => runMethod doc { locals, heap, statics } m
  | _ => .ok .stuck

/-- Pure expression entry; whole assignments are interpreted by exec. -/
abbrev eval := evalE

/-- Execute a statement array in a method's outline environment. -/
abbrev exec := runStmts

end Sem
