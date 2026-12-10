import AchatesProof.Tv.TotalReader
import AchatesProof.Tv.Reference
import AchatesProof.Tv.Entry
import AchatesProof.Tv.DocumentFacts

/-! Total application is proved before using an application equation in a
simulation. Each parameter law concerns the actual decoder instance. -/
namespace Sem.Tv
open Ir

def EntryTotal {F : Type} [Fn F] (doc : Doc) (id : String) (fn : F) (ws : List Word) : Prop :=
  ∀ e, A doc id ws e → ctorEntry doc id e → e.heap.typed doc → argsTyped doc id e →
    ∃ r, Fn.apply fn doc id e = some r

theorem total_dummy {R : Type} [AbsRes R] (model : Unit → JResult R) (doc : Doc)
    (m : Method) (e : Entry) (i : Nat)
    (arity : e.args.length = (ordinaryParams m).length)
    (done : i = (ordinaryParams m).length) :
    ∃ r, Fn.applyAt model doc m e i = some r :=
  total_result (model ()) doc m e i arity done

theorem total_argument {α F : Type} [Abs α] [Fn F] (model : α → F) (doc : Doc)
    (id : String) (m : Method) (e : Entry) (i : Nat) (p : Param)
    (selected : method doc id = some m) (typed : argsTyped doc id e)
    (atParam : (ordinaryParams m)[i]? = some p)
    (decoder : ∀ v, e.args[i]? = some v → accepts doc e.heap p.ty v = true →
      ∃ a : α, abstract doc e.heap p.nullable v (isCtor m && i == 0) = some a)
    (next : ∀ a, ∃ r, Fn.applyAt (model a) doc m e (i+1) = some r) :
    ∃ r, Fn.applyAt model doc m e i = some r := by
  obtain ⟨v,atValue,accepted⟩ := args_typed_at doc id m e selected typed i p atParam
  exact total_step model doc m e i p v atParam atValue accepted
    (decoder v atValue accepted) next

theorem total_reference_ready (doc : Doc) (id : String) (m : Method) (e : Entry)
    (ws : List Word) (i : Nat) (p : Param) (v : Val)
    (selected : method doc id = some m) (atParam : (ordinaryParams m)[i]? = some p)
    (atValue : e.args[i]? = some v) (member : Word.nonnull i ∈ ws) (assumed : A doc id ws e) :
    (p.nullable = true ∨ v ≠ .ref none) ∧ nonnullReach doc e.heap v := by
  obtain ⟨m',v',p',hm,hv,hp,nonnull,below⟩ := entry_nonnull doc id ws e i member assumed
  have same : m' = m := Option.some.inj (hm.symm.trans selected)
  subst m'
  have same : v' = v := Option.some.inj (hv.symm.trans atValue)
  subst v'
  have same : p' = p := Option.some.inj (hp.symm.trans atParam)
  subst p'
  exact ⟨nonnull,below⟩

theorem total_scalar_ready (doc : Doc) (h : Heap) (ty : Ty) (v : Val) (nullable : Bool)
    (scalar : ty.isRef = false) (accepted : accepts doc h ty v = true) :
    (nullable = true ∨ v ≠ .ref none) ∧ nonnullReach doc h v := by
  cases ty <;> cases v <;> simp_all [Ty.isRef,accepts,nonnullReach,reach]

theorem total_ctor_decoder {α : Type} [Abs α] (doc : Doc) (id : String) (m : Method)
    (e : Entry) (p : Param) (v : Val)
    (selected : method doc id = some m) (typed : e.heap.typed doc)
    (arguments : argsTyped doc id e) (ctor : ctorEntry doc id e)
    (isConstructor : isCtor m = true) (receiverTy : p.ty = .cls (methodClass m))
    (total : CtorTotal doc (methodClass m) α) (atValue : e.args[0]? = some v)
    (accepted : accepts doc e.heap p.ty v = true) :
    ∃ a : α, abstract doc e.heap p.nullable v (isCtor m && 0 == 0) = some a := by
  have placeholders := args_ctor_fields doc id m e selected arguments isConstructor v atValue
  simp only [ctorEntry,selected,isConstructor,Bool.not_true] at ctor
  obtain ⟨n,_,_,atReceiver,_⟩ := ctor
  have same : v = .ref (some n) := Option.some.inj (atValue.symm.trans atReceiver)
  subst v
  rw [receiverTy] at accepted
  obtain ⟨a,ha⟩ := total e.heap (.ref (some n)) typed accepted (by intro impossible; cases impossible) placeholders
  exact ⟨a,by simp only [abstract,show (Val.ref (some n) == Val.ref none) = false from rfl,
    Bool.false_eq_true,ite_false,isConstructor,Bool.true_and,beq_self_eq_true,ite_true,ha]⟩

end Sem.Tv

namespace AchatesProof.Tv.TotalEntry
open Lean Meta

private structure Context where
  doc : Expr
  id : Expr
  method : Expr
  words : Expr
  entry : Expr
  selected : Expr
  assumed : Expr
  constructor : Expr
  typed : Expr
  arguments : Expr
  closed : Expr
  arity : Expr

private def checked (proof expected : Expr) : MetaM Expr := do
  unless ← isDefEq (← inferType proof) expected do
    throwError "total application requires the actual library function instance"
  return mkExpectedPropHint proof expected

private def applicationType (model doc method entry index : Expr) : MetaM Expr := do
  let application ← mkAppM ``Sem.Fn.applyAt #[model,doc,method,entry,index]
  let resultType ← whnf (← inferType application)
  withLocalDeclD `result resultType.appArg! fun result => do
    let equation ← mkEq application (← mkAppM ``Option.some #[result])
    mkAppM ``Exists #[← mkLambdaFVars #[result] equation]

private def wordMember (words : Expr) (index : Nat) : MetaM Expr := do
  let word ← mkAppM ``Sem.Word.nonnull #[mkNatLit index]
  let mut rest := words
  let mut earlier := #[]
  repeat
    rest ← ClassFacts.value rest
    unless rest.isAppOfArity ``List.cons 3 do throwError "total application is missing nonnull {index}"
    let head := rest.getAppArgs[1]!
    let tail := rest.getAppArgs[2]!
    if ← isDefEq head word then
      let mut proof := mkAppN (mkConst ``List.mem_cons_self [Level.zero]) #[mkConst ``Sem.Word,word,tail]
      for prior in earlier.reverse do
        proof ← mkAppM ``List.mem_cons_of_mem #[prior,proof]
      return proof
    earlier := earlier.push head
    rest := tail
  throwError "unreachable word traversal"

private partial def atIndex (c : Context) (model : Expr) (index : Nat) : MetaM Expr := do
  let i := mkNatLit index
  let expected ← applicationType model c.doc c.method c.entry i
  let type ← whnf (← inferType model)
  let ps ← mkAppM ``Sem.ordinaryParams #[c.method]
  let count ← mkAppM ``List.length #[ps]
  let proof ← if type.isAppOfArity ``JResult 1 then do
      mkAppM ``Sem.Tv.total_result #[model,c.doc,c.method,c.entry,i,c.arity,← ClassFacts.eq i count]
    else if type.isForall && type.bindingDomain!.isConstOf ``Unit then do
      mkAppM ``Sem.Tv.total_dummy #[model,c.doc,c.method,c.entry,i,c.arity,← ClassFacts.eq i count]
    else do
      unless type.isForall do throwError "total application has an unsupported function carrier"
      let carrier := type.bindingDomain!
      let inst ← synthInstance (← mkAppM ``Sem.Abs #[carrier])
      let atParam ← mkAppM ``getElem? #[ps,i]
      let row ← ClassFacts.value atParam
      unless row.isAppOfArity ``Option.some 2 do throwError "total application has too many arguments"
      let param := row.appArg!
      let hp ← ClassFacts.eq atParam row
      let ty ← mkAppM ``Sem.Ir.Param.ty #[param]
      let nullable ← mkAppM ``Sem.Ir.Param.nullable #[param]
      let heap ← mkAppM ``Sem.Entry.heap #[c.entry]
      let args ← mkAppM ``Sem.Entry.args #[c.entry]
      let rawAt ← mkAppM ``getElem? #[args,i]
      let ctor ← ClassFacts.value (← mkAppM ``Sem.isCtor #[c.method])
      let decoder ← withLocalDeclD `value (mkConst ``Sem.Val) fun v => do
        withLocalDeclD `atValue (← mkEq rawAt (← mkAppM ``Option.some #[v])) fun hv => do
          let accepted ← mkAppM ``Sem.accepts #[c.doc,heap,ty,v]
          withLocalDeclD `accepted (← mkEq accepted (mkConst ``Bool.true)) fun ha => do
            let proof ← if ctor.isConstOf ``Bool.true && index == 0 then do
                let total ← TotalReader.buildCtor c.doc ty carrier inst
                let cls ← mkAppM ``Sem.methodClass #[c.method]
                let classTy ← mkAppM ``Sem.Ty.cls #[cls]
                mkAppM ``Sem.Tv.total_ctor_decoder #[c.doc,c.id,c.method,c.entry,param,v,
                  c.selected,c.typed,c.arguments,c.constructor,
                  ← ClassFacts.eq (← mkAppM ``Sem.isCtor #[c.method]) (mkConst ``Bool.true),
                  ← ClassFacts.eq ty classTy,total,hv,ha]
              else do
                let total ← TotalReader.build c.doc ty carrier inst
                let nullValue ← TotalReader.nullValue carrier inst nullable
                let isRef ← ClassFacts.value (← mkAppM ``Sem.Ty.isRef #[ty])
                let ready ← if isRef.isConstOf ``Bool.true then
                    mkAppM ``Sem.Tv.total_reference_ready #[c.doc,c.id,c.method,c.entry,c.words,i,param,v,
                      c.selected,hp,hv,← wordMember c.words index,c.assumed]
                  else mkAppM ``Sem.Tv.total_scalar_ready #[c.doc,heap,ty,v,nullable,
                    ← ClassFacts.eq (← mkAppM ``Sem.Ty.isRef #[ty]) (mkConst ``Bool.false),ha]
                mkAppM ``Sem.Tv.abstract_total #[c.doc,ty,total,heap,v,nullable,nullValue,c.typed,
                  c.closed,ha,← mkAppM ``And.left #[ready],← mkAppM ``And.right #[ready]]
            mkLambdaFVars #[v,hv,ha] proof
      let next ← withLocalDeclD `value carrier fun value => do
        mkLambdaFVars #[value] (← atIndex c (mkApp model value) (index+1))
      mkAppM ``Sem.Tv.total_argument #[model,c.doc,c.id,c.method,c.entry,i,param,
        c.selected,c.arguments,hp,decoder,next]
  checked proof expected

/-- Prove the entire entry obligation independently of successful application.
The final type includes the Fn instance of the supplied goal. -/
def build (goal : MVarId) (doc id method model words lookup : Expr) : MetaM Unit := goal.withContext do
  let selected ← DocumentFacts.proof (← mkAppM ``Sem.Tv.method_of_findMethod #[lookup])
  let type ← goal.getType
  let proof ← forallTelescopeReducing type fun facts _ => do
    unless facts.size == 5 do throwError "total application expected the five entry premises"
    let entry := facts[0]!
    let arguments := facts[4]!
    let closed ← mkAppM ``Sem.Tv.args_closed #[doc,id,method,entry,selected,arguments]
    let arity ← mkAppM ``Sem.Tv.args_typed_length #[doc,id,method,entry,selected,arguments]
    let c : Context := {
      doc := doc
      id := id
      method := method
      words := words
      entry := entry
      selected := selected
      assumed := facts[1]!
      constructor := facts[2]!
      typed := facts[3]!
      arguments := arguments
      closed := closed
      arity := arity }
    let application ← atIndex c model 0
    let proof ← mkAppM ``Sem.Tv.total_selected #[model,doc,id,method,entry,selected,application]
    mkLambdaFVars facts proof
  goal.assign (← checked proof type)

private initialize prepared : EnvExtension (ClosedMetadata.Cache Expr) ←
  ClosedMetadata.register Expr

def prove (type doc id method model words lookup : Expr) : MetaM Expr := do
  let goal ← mkFreshExprMVar type
  build goal.mvarId! doc id method model words lookup
  instantiateMVars goal

def prepare (doc id method model words lookup : Expr) : MetaM Unit := do
  let proof ← withLocalDeclD `fn (← inferType model) fun fn => do
    let type ← mkAppM ``Sem.Tv.EntryTotal #[doc, id, fn, words]
    mkLambdaFVars #[fn] (← prove type doc id method fn words lookup)
  ClosedMetadata.remember prepared (mkApp doc id) (← DocumentFacts.proof proof)

def get (type doc id model : Expr) : MetaM Expr := do
  let some proof ← ClosedMetadata.find? prepared (mkApp doc id)
    | throwError "tv.scalar.entry.unprepared"
  checked (mkApp proof model) type

end AchatesProof.Tv.TotalEntry
