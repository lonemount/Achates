import AchatesExec.Sem.Run
import AchatesExec.Bridge.Json

namespace Sem
open Ir

/-- A boundary entry, before ordinary parameters are bound (IR §2.3). -/
structure Entry where
  args : List Val := []
  heap : Heap := {}
  statics : Statics := []

/-- cites: 2.3 ordinary: "An ordinary parameter of type"
Markers have no argument position. -/
def ordinaryParams (m : Method) : List Param := m.params.filter (·.kind == .ordinary)

def method (doc : Doc) (id : String) : Option Method :=
  match findMethod doc id with | some (.lifted m) => some m | _ => none

def isCtor (m : Method) : Bool := textContains "#<init>(".toList m.id.toList

def methodClass (m : Method) : String := String.ofList ((textSplit '#' m.id.toList).head!)

/-- IR §2.6.1 and naming, "Closed class trees": depth-first variant order, descending through intermediate nodes; cycles have no reading. -/
def variants (doc : Doc) (name : String) : Option (List String) :=
  go (doc.classes.length + 1) name
where
  go : Nat → String → Option (List String)
    | 0, _ => none
    | n + 1, name => do
      let c ← findClass doc name
      match c.sealed with
      | none => if c.kind == "final" then some [name] else none
      | some children => do
        let parts ← children.mapM (go n)
        return parts.flatten

/-- Ownership §3: the plain-class rule is independent of which methods name the class. -/
def plainClass (doc : Doc) (c : Class) : Bool :=
  (c.kind == "final" && (c.super == "java.lang.Object" || c.super == "java.lang.Record")) ||
  (c.kind == "class" && c.super == "java.lang.Object" &&
    !doc.classes.any (·.super == c.name))

/-- Ownership §3.1 Variants: a variant keeps its type even in an unsupported tree. -/
def variantClass (doc : Doc) (c : Class) : Bool :=
  c.kind == "final" && match classChain doc c.name with
  | some (_ :: parents@(_ :: _)) => parents.all fun p =>
      p.sealed.isSome && p.fields.isEmpty &&
      ((variants doc p.name).getD []).contains c.name
  | _ => false

/-- Ownership §3.1: support belongs to the whole tree, rooted just below Object. -/
def treeRoot (doc : Doc) (name : String) : Option Class := do
  let chain ← classChain doc name
  let root ← chain.getLast?
  if root.super == "java.lang.Object" then some root else none

/-- Ownership §3 and §3.1's least fixed point on the finite record graph.
The bound is the number of class records, not execution fuel: every successful
branch follows a strictly acyclic dependency path; cycles remain open. -/
def classTypeAt (doc : Doc) : Nat → Bool → String → Bool
  | 0, _, _ => false
  | n + 1, valueOnly, name =>
    if !className name then false else
    match findClass doc name with
    | none => false
    | some c =>
      match c.sealed with
      | some _ =>
        match treeRoot doc name with
        | none => false
        | some root => match variants doc root.name, variants doc name with
        | some allVariants, some vs =>
          let nodes := doc.classes.filter fun d =>
            d.name == root.name || ((classChain doc d.name).getD []).any (·.name == root.name)
          nodes.all (fun d => d.sealed.isNone || d.fields.isEmpty) &&
            allVariants.all (classTypeAt doc n false) &&
            (!valueOnly || vs.all (classTypeAt doc n true))
        | _, _ => false
      | none =>
        (plainClass doc c || variantClass doc c) && c.fields.all fun f =>
          (!valueOnly || f.isFinal) && match f.ty with
          | .I | .J | .Z | .B | .S | .C => true
          | .arr t => !valueOnly && (Ty.arr t).arrayShape.isSome
          | .cls child => classTypeAt doc n valueOnly child
          | _ => false

/-- Ownership §3 rules 1 and 2 together with §3.1; used by every footprint clause. -/
def valueClass (doc : Doc) (name : String) : Bool :=
  classTypeAt doc (doc.classes.length + 1) true name &&
    (findClass doc name).any (·.sealed.isNone)

/-- An actual heap slot, so two equal references in distinct elements still count twice. -/
inductive Slot where
  | elem (index : Nat) | field (key : InstanceKey)
  deriving DecidableEq

/-- Assumptions §1, reachability: one reference-valued element or field. -/
def Edge (h : Heap) (a : Nat) (slot : Slot) (b : Nat) : Prop :=
  match h.get a, slot with
  | some (.arr _ (.refs xs)), .elem i => xs.val[i]? = some (some b)
  | some (.obj _ fs), .field k => lookup fs k = some (.ref (some b))
  | _, _ => False

/-- Assumptions §1, reachability includes the root and every finite reference path. -/
inductive Reach (h : Heap) (root : Nat) : Nat → Prop where
  | refl : Reach h root root
  | step {a b : Nat} (prior : Reach h root a) (slot : Slot) (edge : Edge h a slot b) : Reach h root b

def reach (h : Heap) (v : Val) (n : Nat) : Prop :=
  match v with | .ref (some root) => Reach h root n | _ => False

/-- Assumptions §1, footprint: immutable value-class objects are in no footprint. -/
def fp (doc : Doc) (h : Heap) (v : Val) (n : Nat) : Prop :=
  reach h v n ∧ match h.get n with
  | some (.arr _ _) => True
  | some (.obj c _) => valueClass doc c = false
  | none => False

/-- Assumptions §2 unshared, part 1: slots are unique, and none points back to the root. -/
def Tree (doc : Doc) (h : Heap) (v : Val) : Prop :=
  (∀ a b x s t, fp doc h v a → fp doc h v b → fp doc h v x →
    Edge h a s x → Edge h b t x → a = b ∧ s = t) ∧
  (∀ a s root, v = .ref (some root) → fp doc h v a → ¬ Edge h a s root)

/- Pure syntactic traversal, including dead arms, outlines, and marker calls. -/
mutual
  def placeRefs : Place → List FieldKey × List String
    | .local _ => ([], [])
    | .static c n t => ([⟨c,n,t⟩], [])
    | .field p _ _ => placeRefs p
    | .elem p e => let a := placeRefs p; let b := exprRefs e; (a.1 ++ b.1, a.2 ++ b.2)
  termination_by structural p => p
  def exprRefs : Expr → List FieldKey × List String
    | .load p | .alen p => placeRefs p
    | .unop _ e | .conv _ e | .test _ e | .newarray _ e => exprRefs e
    | .binop _ a b => let a := exprRefs a; let b := exprRefs b; (a.1 ++ b.1, a.2 ++ b.2)
    | .call id es _ => let rs := exprRefsList es; (rs.flatMap Prod.fst, id :: rs.flatMap Prod.snd)
    | .multianewarray _ es => let rs := exprRefsList es; (rs.flatMap Prod.fst, rs.flatMap Prod.snd)
    | _ => ([], [])
  termination_by structural e => e
  def exprRefsList : List Expr → List (List FieldKey × List String)
    | [] => []
    | e :: es => exprRefs e :: exprRefsList es
  termination_by structural es => es

end

def condRefs : Cond → List FieldKey × List String
  | .cmp _ a b => let a := exprRefs a; let b := exprRefs b; (a.1 ++ b.1, a.2 ++ b.2)
  | .nullcmp _ e => exprRefs e

mutual
  def stmtRefs : Stmt → List FieldKey × List String
    | .assign _ e _ | .checkDivisor e | .checkNewsize e => exprRefs e
    | .store p e | .checkIndex p e => let a := placeRefs p; let b := exprRefs e; (a.1 ++ b.1, a.2 ++ b.2)
    | .checkNonnull p => placeRefs p
    | .ret e => (e.map exprRefs).getD ([], [])
    | .call id es _ => exprRefs (.call id es)
    | .ite c a b => let c := condRefs c; let rs := stmtRefsList a ++ stmtRefsList b
                  (c.1 ++ rs.flatMap Prod.fst, c.2 ++ rs.flatMap Prod.snd)
    | .switch e cs d => let e := exprRefs e; let rs := caseRefsList cs ++ stmtRefsList d
                         (e.1 ++ rs.flatMap Prod.fst, e.2 ++ rs.flatMap Prod.snd)
    | .loop _ b | .block _ b => let rs := stmtRefsList b; (rs.flatMap Prod.fst, rs.flatMap Prod.snd)
    | _ => ([], [])

  termination_by structural s => s

  def stmtRefsList : List Stmt → List (List FieldKey × List String)
    | [] => []
    | s :: ss => stmtRefs s :: stmtRefsList ss
  termination_by structural ss => ss

  def caseRefsList : List (List String × List Stmt) → List (List FieldKey × List String)
    | [] => []
    | (_, body) :: rest => stmtRefsList body ++ caseRefsList rest
  termination_by structural cs => cs
end

/-- Assumptions §4: the activation includes lifted callees transitively.
Each finite closure round adds all syntactic targets; recursion is visited as data,
so repeated recursive calls cannot cause an exponential traversal. -/
def activation (doc : Doc) (id : String) : List String :=
  let edges := doc.methods.filterMap fun
    | .refused _ _ => none
    | .lifted m => some (m.id, ((m.body ++ m.outlines.flatMap (·.body)).map stmtRefs).flatMap Prod.snd)
  Nat.rec [id] (fun _ active =>
    (active ++ (edges.filter (fun e => active.contains e.1)).flatMap Prod.snd).eraseDups) doc.methods.length

/-- Assumptions §2: read slots from the entire syntactic activation, including
unreachable arms and outlines. Their identities are never part of this set. -/
def reads (doc : Doc) (id : String) : List FieldKey :=
  let active := activation doc id
  (doc.methods.flatMap fun
    | .refused _ _ => []
    | .lifted m => if active.contains m.id then
        ((m.body ++ m.outlines.flatMap (·.body)).map stmtRefs).flatMap Prod.fst else []).eraseDups

/-- The manifest vocabulary, with parameter positions rather than names (assumptions §2). -/
inductive Word where
  | nonnull (p : Nat) | unshared (p : Nat) | disjoint (p q : Nat) | inRange (p : Nat)
  | clinitOk | extractedConstants | closedWorld | noStackOverflow | noOom
  deriving Repr, BEq, DecidableEq

structure WordScan where
  cha : Bool := false
  names : List String := []
  deriving Inhabited

def WordScan.merge (a b : WordScan) : WordScan := { cha := a.cha || b.cha, names := a.names ++ b.names }
def wordsMerge (xs : List WordScan) : WordScan := xs.foldl WordScan.merge {}
def wordsTypeNames : Ty → List String | .cls n => [n] | _ => []

mutual
  def wordsPlaceScan : Place → WordScan
    | .local _ | .static .. => {}
    | .field p .. => wordsPlaceScan p
    | .elem p e => (wordsPlaceScan p).merge (wordsExprScan e)
  termination_by structural p => p
  def wordsExprScan : Expr → WordScan
    | .const .. => {}
    | .load p | .alen p => wordsPlaceScan p
    | .unop _ e | .conv _ e | .test _ e | .newarray _ e => wordsExprScan e
    | .binop _ a b => (wordsExprScan a).merge (wordsExprScan b)
    | .new cls => { names := [cls] }
    | .multianewarray _ es => wordsExprListScan es
    | .call _ es dispatch => { (wordsExprListScan es) with cha := dispatch == some "cha" }
  termination_by structural e => e

  def wordsExprListScan : List Expr → WordScan
    | [] => {}
    | e :: es => (wordsExprScan e).merge (wordsExprListScan es)
  termination_by structural es => es
end

def wordsCondScan : Cond → WordScan
  | .cmp _ a b => (wordsExprScan a).merge (wordsExprScan b)
  | .nullcmp _ e => wordsExprScan e

mutual
  def wordsStmtScan : Stmt → WordScan
    | .assign _ e _ | .checkDivisor e | .checkNewsize e => wordsExprScan e
    | .store p e | .checkIndex p e => (wordsPlaceScan p).merge (wordsExprScan e)
    | .checkNonnull p => wordsPlaceScan p
    | .ret e => (e.map wordsExprScan).getD {}
    | .call _ es dispatch => { (wordsExprListScan es) with cha := dispatch == some "cha" }
    | .ite c yes no => (wordsCondScan c).merge ((wordsStmtListScan yes).merge (wordsStmtListScan no))
    | .switch e cases default => (wordsExprScan e).merge ((wordsCaseScan cases).merge (wordsStmtListScan default))
    | .loop _ body | .block _ body => wordsStmtListScan body
    | .throw _ | .brk _ | .cont _ | .outlined _ => {}
  termination_by structural s => s

  def wordsStmtListScan : List Stmt → WordScan
    | [] => {}
    | s :: ss => (wordsStmtScan s).merge (wordsStmtListScan ss)
  termination_by structural ss => ss

  def wordsCaseScan : List (List String × List Stmt) → WordScan
    | [] => {}
    | (_, body) :: rest => (wordsStmtListScan body).merge (wordsCaseScan rest)
  termination_by structural cs => cs
end

def wordsMethodScan (m : Method) : WordScan :=
  let types := (ordinaryParams m).flatMap (wordsTypeNames ·.ty) ++ m.locals.flatMap (wordsTypeNames ·.ty) ++ wordsTypeNames m.ret.ty
  let code := m.body ++ m.outlines.flatMap (·.body)
  (wordsStmtListScan code).merge { names := types }

def wordsIsLeaf (doc : Doc) (name : String) : Bool :=
  (findClass doc name).any fun c =>
    c.kind == "class" && c.super == "java.lang.Object" && !doc.classes.any (·.super == name)

def wordsClosureFuel (doc : Doc) (seeds : List String) : Nat :=
  seeds.length + doc.classes.length + doc.classes.foldl (fun n c => n + c.fields.length + (c.sealed.getD []).length) 1

def wordsNamesLeaf (doc : Doc) (seeds : List String) : Bool := go (wordsClosureFuel doc seeds) seeds []
where
  go : Nat → List String → List String → Bool
    | 0, _, _ | _, [], _ => false
    | fuel + 1, name :: rest, seen =>
      if seen.contains name then go fuel rest seen
      else if wordsIsLeaf doc name then true
      else match findClass doc name with
        | none => go fuel rest (name :: seen)
        | some c =>
          let fields := c.fields.flatMap (wordsTypeNames ·.ty)
          go fuel (rest ++ c.sealed.getD [] ++ fields) (name :: seen)

def wordsNamesNode (doc : Doc) (seeds : List String) : Bool := go (wordsClosureFuel doc seeds) seeds []
where
  go : Nat → List String → List String → Bool
    | 0, _, _ | _, [], _ => false
    | fuel + 1, name :: rest, seen =>
      if seen.contains name then go fuel rest seen
      else match findClass doc name with
        | none => go fuel rest (name :: seen)
        | some c =>
          if c.sealed.isSome then true
          else go fuel (rest ++ c.fields.flatMap (wordsTypeNames ·.ty)) (name :: seen)

def wordsRefTy : Ty → Bool | .arr _ | .cls _ => true | _ => false
def wordsNarrowTy : Ty → Bool | .Z | .B | .S | .C => true | _ => false

def wordsDisjointWords : List Nat → List Word
  | [] => []
  | i :: rest => rest.map (.disjoint i) ++ wordsDisjointWords rest

/-- Assumptions §4: the required words, in manifest order, from the IR alone.
All ordinary reference parameters except the constructor receiver require
nonnull, unshared and pairwise disjoint; narrow boundary parameters require
in_range. Every activation requires clinit_ok, no_stack_overflow and no_oom.
A syntactic static read requires extracted_constants. CHA calls, leaf classes
and closed trees in the activation's transitive type closure require
closed_world. Dead arms, outlines and marker callees participate. -/
def expectedWords (doc : Doc) (id : String) : List Word :=
  match method doc id with
  | none => []
  | some m =>
    let ps := ordinaryParams m
    let refs := (List.range ps.length).filter fun i =>
      (ps[i]?).any fun p => wordsRefTy p.ty && !(isCtor m && i == 0)
    let narrow := (List.range ps.length).filter fun i => (ps[i]?).any fun p => wordsNarrowTy p.ty
    let active := activation doc id
    let scans := doc.methods.filterMap fun
      | .lifted callee => if active.contains callee.id then some (wordsMethodScan callee) else none
      | .refused _ _ => none
    let scan := wordsMerge scans
    let globals := [.clinitOk] ++
      (if (reads doc id).isEmpty then [] else [.extractedConstants]) ++
      (if scan.cha || wordsNamesLeaf doc scan.names || wordsNamesNode doc scan.names then [.closedWorld] else []) ++
      [.noStackOverflow, .noOom]
    refs.map .nonnull ++ refs.map .unshared ++ wordsDisjointWords refs ++ narrow.map .inRange ++ globals

def slotReach (doc : Doc) (id : String) (h : Heap) (st : Statics) (n : Nat) : Prop :=
  ∃ k ∈ reads doc id, ∃ v, lookup st k = some v ∧ reach h v n

/-- Assumptions §2 nonnull, part 2: only nullable field records exempt a null edge. -/
def nonnullReach (doc : Doc) (h : Heap) (v : Val) : Prop :=
  ∀ n, reach h v n → match h.get n with
  | some (.arr _ (.refs xs)) => ∀ x ∈ xs.val, x ≠ none
  | some (.obj c fs) => ∀ fsOf k f, fieldsOf doc c = some fsOf → (k, f) ∈ fsOf →
      (match f.ty with | .arr _ | .cls _ => true | _ => false) = true → f.nullable = false → lookup fs k ≠ some (.ref none)
  | _ => True

/-- Assumptions §2 extracted_constants compares values, never array identities. -/
def constantArrayAgrees (h : Heap) (nodes : List ConstantArray) :
    Nat → Ty → Nat → Nat → Prop
  | 0, _, _, _ => False
  | fuel + 1, ty, node, identity =>
    ∃ c ∈ nodes, c.id = node ∧ c.ty = ty ∧
    ∃ elem a, ty = .arr elem ∧ h.get identity = some (.arr elem a) ∧
      a.typeOk elem = true ∧ a.values.length = c.elements.length ∧
      ∀ (i : Nat) (x : ConstantElem), c.elements[i]? = some x → match x with
      | .scalar text => ∃ v, evalConst {} elem text = some v ∧ a.values[i]? = some v
      | .ref child => ∃ next, a.values[i]? = some (.ref (some next)) ∧
          constantArrayAgrees h nodes fuel elem child next

/-- Each read constant has exactly one slot; unused constants impose no condition. -/
def constantsAgree (doc : Doc) (id : String) (e : Entry) : Prop :=
  ∀ (c : Constant), c ∈ doc.constants →
    let k : FieldKey := match c with
      | .scalar cls name ty _ | .array cls name ty _ _ => ⟨cls, name, ty⟩
    k ∈ reads doc id → (e.statics.filter (fun kv => kv.1 == k)).length = 1 ∧
    match c with
    | .scalar _ _ ty text => ∃ v, evalConst doc ty text = some v ∧ lookup e.statics k = some v
    | .array _ _ ty root nodes => ∃ n, lookup e.statics k = some (.ref (some n)) ∧
        constantArrayAgrees e.heap nodes (nodes.length + 1) ty root n

/-- The entry-state readings of assumptions §2. The True cases are properties
of this single-threaded, initializer-free, unbounded semantics (design §5). -/
def read (doc : Doc) (id : String) (w : Word) (e : Entry) : Prop :=
  match w with
  | .nonnull p => ∃ m v param, method doc id = some m ∧ e.args[p]? = some v ∧
      (ordinaryParams m)[p]? = some param ∧ (param.nullable = true ∨ v ≠ .ref none) ∧
      nonnullReach doc e.heap v
  | .unshared p => ∃ v, e.args[p]? = some v ∧ Tree doc e.heap v ∧
      ∀ n, fp doc e.heap v n → ¬ slotReach doc id e.heap e.statics n
  | .disjoint p q => ∃ a b, e.args[p]? = some a ∧ e.args[q]? = some b ∧
      ∀ n, fp doc e.heap a n → ¬ fp doc e.heap b n
  | .inRange p => ∃ m v param, method doc id = some m ∧ e.args[p]? = some v ∧
      (ordinaryParams m)[p]? = some param ∧ match param.ty, v with
      | .Z, .bool _ | .B, .byte _ | .S, .short _ | .C, .char _ => True
      | _, _ => False
  | .extractedConstants => constantsAgree doc id e
  | .clinitOk | .closedWorld | .noStackOverflow | .noOom => True

/-- The domain is exactly the manifest's listed words (soundness §3.1). -/
def A (doc : Doc) (id : String) (ws : List Word) (e : Entry) : Prop :=
  ∀ w ∈ ws, read doc id w e

end Sem
