import AchatesExec.Sem.Abs

namespace Sem
open Ir
variable {α β R F : Type}

/-- A result component is compared at its declared boundary, including nullability. -/
abbrev Component := Ty × Bool × Val

/-- Naming, "The result": Unit has no component, and products associate to the right. -/
class AbsRes (R : Type) where
  descrs : List Descr
  agrees : Doc → Heap → List Component → R → Prop

instance : AbsRes Unit where
  descrs := []
  agrees _ _ xs _ := xs = []

instance (priority := low) [Abs α] : AbsRes α where
  descrs := [Abs.descr (α := α)]
  agrees doc h xs value := ∃ ty nullable v, xs = [(ty, nullable, v)] ∧
    carrierMatches ty (Abs.descr (α := α)).ty = true ∧ abstract doc h nullable v = some value

instance [Abs α] [AbsRes β] : AbsRes (α × β) where
  descrs := Abs.descr (α := α) :: AbsRes.descrs (R := β)
  agrees doc h xs value := ∃ ty nullable v rest, xs = (ty, nullable, v) :: rest ∧
    carrierMatches ty (Abs.descr (α := α)).ty = true ∧
    abstract doc h nullable v = some value.1 ∧ AbsRes.agrees doc h rest value.2

/-- Library-only function application, with the position supplied by recursion.
Parameter zero of a constructor uses only the immediate receiver placeholders. -/
class Fn (F : Type) where
  Result : Type
  resultAbs : AbsRes Result
  params : List Descr
  applyAt : F → Doc → Method → Entry → Nat → Option (JResult Result)
  unchangedAt : Doc → Method → Entry → Heap → List Nat → Nat → Prop
attribute [instance_reducible, instance] Fn.resultAbs

instance [AbsRes R] : Fn (JResult R) where
  Result := R
  resultAbs := inferInstance
  params := []
  applyAt f _ m e i :=
    if i == e.args.length && i == (ordinaryParams m).length then some f else none
  unchangedAt _ _ _ _ _ _ := True

/-- The emitter's dummy argument of a nullary function (naming, "Loops and outlined blocks"): no JVM parameter and no descriptor. -/
instance [AbsRes R] : Fn (Unit → JResult R) where
  Result := R
  resultAbs := inferInstance
  params := []
  applyAt f doc m e i := Fn.applyAt (f ()) doc m e i
  unchangedAt _ _ _ _ _ _ := True

/-- Reference rows alone participate in unwritten-parameter equality. -/
def Ty.isRef : Ty → Bool
  | .arr _ | .cls _ => true | _ => false

instance [Abs α] [Fn F] : Fn (α → F) where
  Result := Fn.Result F
  resultAbs := Fn.resultAbs (F := F)
  params := Abs.descr (α := α) :: Fn.params (F := F)
  applyAt f doc m e i := do
    let p ← (ordinaryParams m)[i]?
    let v ← e.args[i]?
    if !(accepts doc e.heap p.ty v) then none else do
      let a ← abstract doc e.heap p.nullable v (isCtor m && i == 0)
      Fn.applyAt (f a) doc m e (i + 1)
  unchangedAt doc m e h writes i :=
    (∀ p v, (ordinaryParams m)[i]? = some p → e.args[i]? = some v →
      p.ty.isRef = true → i ∉ writes → (isCtor m = false ∨ i ≠ 0) →
      abstract (α := α) doc h p.nullable v = abstract doc e.heap p.nullable v) ∧
    Fn.unchangedAt (F := F) doc m e h writes (i + 1)

/-- Function signature metadata comes entirely from library instances. -/
def sigOfFn (F : Type) [Fn F] : List Descr × List Descr :=
  (Fn.params (F := F), AbsRes.descrs (R := Fn.Result F))

def Fn.apply [Fn F] (fn : F) (doc : Doc) (id : String) (e : Entry) : Option (JResult (Fn.Result F)) := do
  let m ← method doc id
  Fn.applyAt fn doc m e 0

/-- Every reached structure lists all record fields, their order and flags;
a node lists exactly naming's flattened permitted traversal. An exact-class
structure is a type only for a class with a row in same-behavior §2: a final
class or a leaf class (ownership §3, plainClass) or a variant (§3.1,
variantClass). An abstract class that is no node has no object of its own
(JVMS §6.5 new), and a class with another superclass is no leaf class
(assumptions §1), so no word puts its subclasses outside A. -/
def shapeOk (doc : Doc) : Shape → Bool
  | .object cls fields =>
    match findClass doc cls, fieldsOf doc cls with
    | some c, some fs => (plainClass doc c || variantClass doc c) &&
        fields.length == fs.length && (fields.zip fs).all fun (a, (_, b)) =>
          a.name == b.name && carrierMatches a.ty b.ty && a.nullable == b.nullable && a.unsigned == b.unsigned
    | _, _ => false
  | .node cls vs => match variants doc cls with
    | some expected => (findClass doc cls).any (·.sealed.isSome) && vs == expected
    | none => false

/-- The expected return row of a constructor is the object built, despite its V descriptor. -/
def resultTy (m : Method) : Option (Ty × Bool) :=
  if isCtor m then some (.cls (methodClass m), false)
  else if m.ret.ty == .V then none else some (m.ret.ty, m.ret.nullable)

/-- Assumptions §2: a word with impossible parameter kinds cannot hide a bad signature. -/
def wordOk (m : Method) : Word → Bool
  | .nonnull i | .unshared i => ((ordinaryParams m)[i]?).any (·.ty.isRef)
  | .disjoint i j => i != j && ((ordinaryParams m)[i]?).any (·.ty.isRef) &&
      ((ordinaryParams m)[j]?).any (·.ty.isRef)
  | .inRange i => ((ordinaryParams m)[i]?).any fun p =>
      match p.ty with | .Z | .B | .S | .C => true | _ => false
  | _ => true

/-- The signature check after selecting the method. Keeping this body
separate lets proof-side selection facts avoid repeating a document lookup. -/
def sigOkMethod (doc : Doc) (m : Method) (writes : List Nat) (ws : List Word)
    (sig : List Descr × List Descr) : Bool :=
  let ps := ordinaryParams m
  let rets := (resultTy m).toList.map Prod.fst ++ (writes.filterMap fun i => ps[i]?.map (·.ty))
  sig.1.length == ps.length && sig.2.length == rets.length &&
  (sig.1.zip ps).all (fun (a,b) => carrierMatches a.ty b.ty) &&
  (sig.2.zip rets).all (fun (a,b) => carrierMatches a.ty b) &&
  (writes.zip (writes.drop 1)).all (fun (a,b) => a < b) &&
  writes.all (fun i => ps[i]?.any (fun p => p.ty.isRef && !(isCtor m && i == 0))) &&
  ws == expectedWords doc m.id && ws.all (wordOk m) &&
  (sig.1 ++ sig.2).all (fun d => d.valid && d.shapes.all (shapeOk doc))

/-- Design §7 (i–iii): signature, written positions, well-kinded words and
transitive class metadata are checked before the heap quantifier. -/
def sigOk (doc : Doc) (id : String) (writes : List Nat) (ws : List Word)
    (sig : List Descr × List Descr) : Bool :=
  match method doc id with
  | none => false
  | some m => sigOkMethod doc m writes ws sig

/-- An IR-marked node is abstract (IR §2.6.1), so it cannot be an object's
dynamic class (JVMS §6.5 new, InstantiationError). The mark certifies the
complete permitted tree, including every possible concrete dynamic class.
Unmarked classes are deliberately unrestricted: imposing concreteness on
their incomplete record graph could erase an unanalysed subclass's entry.
This fact does not change accepts or the raw semantics' value domain. -/
def Heap.closedTags (doc : Doc) (h : Heap) : Prop :=
  ∀ n actual fs c, h.get n = some (.obj actual fs) → findClass doc actual = some c →
    c.kind = "abstract" → c.sealed.isSome = false

/-- L33's class-wide early-store refusal, from JVMS §4.10.1.9 and §6.5 new:
at entry to this class's constructor its own reference fields are still null.
An earlier scalar store, or a subclass's own field, is unrestricted. Keys
retain their declaring class. This is an entry fact, not a raw-run check. -/
def ctorFields (doc : Doc) (cls : String) (h : Heap) (v : Val) : Prop :=
  ∀ n actual fs decls f, v = .ref (some n) → h.get n = some (.obj actual fs) →
    fieldsOf doc cls = some decls → ((cls,f.name),f) ∈ decls → f.ty.isRef = true →
      lookup fs (cls,f.name) = some (.ref none)

/-- IR §1 and Run.bindParams: exactly the ordinary parameters, with each
argument accepted at its descriptor type. Markers consume no argument.
JVMS §2.6.1 passes invocation arguments into the parameter locals; §4.10.1.2
and §4.10.1.9 check their types. The additional entry facts are precisely
closedTags and L33's immediate receiver placeholders, justified above;
unmarked abstract tags, incomplete layouts and scalar stores are retained.
Nullability and ownership remain in A. -/
def argsTyped (doc : Doc) (id : String) (e : Entry) : Prop :=
  match method doc id with
  | none => False
  | some m => e.args.length = (ordinaryParams m).length ∧
      (∀ (i : Nat) (p : Param), (ordinaryParams m)[i]? = some p →
        ∃ v, e.args[i]? = some v ∧ accepts doc e.heap p.ty v = true) ∧
      e.heap.closedTags doc ∧ (isCtor m = true → ∀ v, e.args[0]? = some v →
        ctorFields doc (methodClass m) e.heap v)

/-- IR §2.6 may omit an ancestor's record, so an incomplete layout must not
erase a JVM entry. Complete layouts retain the exact declared storage check.
For an incomplete layout, stored reference edges still name allocated objects
(IR §1 identities and §4 State); no missing declaration or type is invented.
Unknown fields that no IR place can access may be omitted from the heap view. -/
def Heap.fieldsTyped (doc : Doc) (h : Heap) (cls : String)
    (fs : List (InstanceKey × Val)) : Prop :=
  (∃ decls, fieldsOf doc cls = some decls ∧ fs.map Prod.fst = decls.map Prod.fst ∧
      ∀ k f, (k,f) ∈ decls → ∃ v, lookup fs k = some v ∧ accepts doc h f.ty v = true) ∨
  (fieldsOf doc cls = none ∧ ∀ k n, lookup fs k = some (.ref (some n)) → ∃ obj, h.get n = some obj)

/-- Well-formed heap identities and field storage. The fresh counter is above
all allocated identities; no assumption about ownership or acyclicity is made.
An absent class/ancestor layout is an overapproximation, not an empty domain. -/
def Heap.typed (doc : Doc) (h : Heap) : Prop :=
  (h.objs.map Prod.fst).Nodup ∧
  ∀ n obj, (n, obj) ∈ h.objs → n < h.next ∧ match obj with
  | .arr elem a => a.typeOk elem = true ∧ ∀ v ∈ a.values, accepts doc h elem v = true
  | .obj cls fs => h.fieldsTyped doc cls fs

/-- same-behavior §3.4 and design §6: an uninitialized constructor receiver
is a separate root, unreachable from declared arguments or read slots. -/
def ctorEntry (doc : Doc) (id : String) (e : Entry) : Prop :=
  match method doc id with
  | none => False
  | some m => if !isCtor m then True else
    ∃ n actual fs, e.args[0]? = some (.ref (some n)) ∧ e.heap.get n = some (.obj actual fs) ∧
      subclass doc actual (methodClass m) = some true ∧
      (∀ v ∈ e.args.drop 1, ¬ reach e.heap v n) ∧
      ¬ slotReach doc id e.heap e.statics n ∧ Tree doc e.heap (.ref (some n)) ∧
      (∀ v ∈ e.args.drop 1, ∀ x, fp doc e.heap (.ref (some n)) x → ¬ fp doc e.heap v x) ∧
      (∀ x, fp doc e.heap (.ref (some n)) x → ¬ slotReach doc id e.heap e.statics x)

abbrev RunResult := JResult (Out (Heap × Statics × Option Val))

/-- Design §7's two preservation clauses, beside agreement: unchanged read-slot
objects outside arguments, and every entry value-class object except the receiver. -/
def keepsReads (doc : Doc) (id : String) (e : Entry) : RunResult → Prop
  | .ok (.fine (h, _, _)) =>
    (∀ n, slotReach doc id e.heap e.statics n →
      (∀ v ∈ e.args, ¬ reach e.heap v n) → h.get n = e.heap.get n) ∧
    (∀ n cls fs, e.heap.get n = some (.obj cls fs) → valueClass doc cls = true →
      (∀ m, method doc id = some m → isCtor m = true → e.args[0]? ≠ some (.ref (some n))) →
      h.get n = e.heap.get n)
  | _ => True

/-- Reference identities at entry, excluding the constructor receiver as an argument. -/
def declaredArgs (m : Method) (e : Entry) : List Val :=
  if isCtor m then e.args.drop 1 else e.args

/-- same-behavior §3.1 item 4 (a,b,c), scoped to the activation's read slots
as approved by M12-T1 §6 (the wording alignment belongs to M12-T7). -/
def shape (doc : Doc) (m : Method) (e : Entry) (h : Heap) (st : Statics) (result : Option Val) : Prop :=
  let args := declaredArgs m e
  let roots := args ++ result.toList
  (∀ v ∈ roots, Tree doc h v) ∧
  roots.Pairwise (fun a b => ∀ n, fp doc h a n → ¬ fp doc h b n) ∧
  (∀ r ∈ result.toList, ∀ n, fp doc h r n →
    (∀ a ∈ args, ¬ reach e.heap a n) ∧ ¬ slotReach doc m.id e.heap e.statics n) ∧
  (∀ v ∈ roots, ∀ n, reach h v n → slotReach doc m.id h st n →
    slotReach doc m.id e.heap e.statics n)

/-- Components are split by the IR record, not by an inferred product shape. -/
def components (m : Method) (writes : List Nat) (e : Entry) (returned : Option Val) : Option (List Component) := do
  let result ← match resultTy m with
    | none => some []
    | some (ty, nullable) => do
      let v ← if isCtor m then e.args[0]? else returned
      pure [(ty, nullable, v)]
  let post ← writes.mapM fun i => do
    let p ← (ordinaryParams m)[i]?
    let v ← e.args[i]?
    pure (p.ty, p.nullable, v)
  return result ++ post

/-- soundness §2: return agreement, exception class alone, or divergence.
Every pair containing stuck disagrees. -/
def Agree [Fn F] (doc : Doc) (id : String) (writes : List Nat) (e : Entry) :
    RunResult → JResult (Fn.Result F) → Prop
  | .ok (.fine (h, st, v)), .ok r => ∃ m cs, method doc id = some m ∧
      components m writes e v = some cs ∧ AbsRes.agrees doc h cs r ∧
      Fn.unchangedAt (F := F) doc m e h writes 0 ∧
      shape doc m e h st (if isCtor m then e.args[0]? else v)
  | .throw a, .throw b => a.cls = b.cls
  | .div, .div => True
  | _, _ => False

/-- Per-method translation validation (design §7). No lifting or ownership
correctness hypothesis occurs here; the model must prove the relation on the IR. -/
def tv (doc : Doc) (id : String) [Fn F] (fn : F) (writes : List Nat) (ws : List Word) : Prop :=
  sigOk doc id writes ws (sigOfFn F) = true ∧
  ∀ e : Entry, A doc id ws e → ctorEntry doc id e → Heap.typed doc e.heap →
    argsTyped doc id e →
    keepsReads doc id e (run doc id e.args e.heap e.statics) ∧
    (∃ r, Fn.apply fn doc id e = some r) ∧
    ∀ r, Fn.apply fn doc id e = some r → Agree (F := F) doc id writes e (run doc id e.args e.heap e.statics) r

end Sem
