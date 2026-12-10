import AchatesProof.Tv.WordReach
import AchatesProof.Tv.CheckedNameSet
import AchatesProof.Tv.PreparedWordScan
import AchatesProof.Tv.PreparedClassWords

namespace Sem.Tv.WordClosure
open Sem Sem.Ir Sem.Tv.WordReach

open AchatesProof.Tv.CheckedNameSet

def Outside (positive : Names) (name : String) : Prop := contains positive name = false

def ClosedClass (search : Search) (doc : Doc) (Z : String → Prop) (c : Class) : Prop :=
  Z c.name → search.hit doc c.name = false ∧ ∀ n ∈ search.next doc c.name, Z n

theorem closed_classes (search : Search) (doc : Doc) (Z : String → Prop)
    (covered : ∀ c ∈ doc.classes, ClosedClass search doc Z c)
    (name : String) (member : Z name) :
    search.hit doc name = false ∧ ∀ n ∈ search.next doc name, Z n := by
  cases found : findClass doc name with
  | none =>
    cases search <;>
      simp [Search.hit, Search.next, wordsIsLeaf, found]
  | some c =>
    have picked : doc.classes.find? (fun row => row.name == name) = some c := found
    have key : (c.name == name) = true :=
      List.find?_some (p := fun row : Class => row.name == name) (a := c) picked
    have same : c.name = name := eq_of_beq key
    rw [← same] at member ⊢
    exact covered c (List.mem_of_find?_eq_some picked) member

theorem closed_positive (s : Search) (doc : Doc) (positive : Names) (c : Class)
    (inside : contains positive c.name = true) : ClosedClass s doc (Outside positive) c := by
  intro h
  simp [Outside, inside] at h

theorem closed_negative (s : Search) (doc : Doc) (positive : Names) (c : Class)
    (hit : s.hit doc c.name = false) (edges : List String)
    (next : s.next doc c.name = edges) (closed : ∀ n ∈ edges, Outside positive n) :
    ClosedClass s doc (Outside positive) c := fun _ => ⟨hit, next ▸ closed⟩

theorem next_selected (s : Search) (doc : Doc) (name : String) (c : Class)
    (selected : findClass doc name = some c) : s.next doc name = s.edges c := by
  simp [Search.next, selected]

theorem edge_of_contains {s : Search} {doc : Doc} {name child : String} {next : List String}
    (edges : s.next doc name = next) (checked : next.contains child = true) :
    child ∈ s.next doc name := edges.symm ▸ List.contains_iff_mem.mp checked

theorem node_selected (doc : Doc) (name : String) (c : Class)
    (selected : findClass doc name = some c) :
    Search.node.hit doc name = c.sealed.isSome := by
  simp [Search.hit, selected]

inductive Outcome (search : Search) (doc : Doc) (Z : String → Prop) :
    List String → Bool → Prop where
  | negative {seeds : List String} (covered : ∀ n ∈ seeds, Z n) :
      Outcome search doc Z seeds false
  | positive {seeds : List String} (reached : ∃ n ∈ seeds, Reaches search doc n) :
      Outcome search doc Z seeds true

theorem empty (search : Search) (doc : Doc) (Z : String → Prop) :
    Outcome search doc Z [] false := .negative (by simp)

theorem append {search : Search} {doc : Doc} {Z : String → Prop} {left right : List String}
    {a b : Bool} (first : Outcome search doc Z left a) (last : Outcome search doc Z right b) :
    Outcome search doc Z (left ++ right) (a || b) := by
  cases first with
  | negative covered =>
    cases last with
    | negative other =>
      exact .negative fun n member => (List.mem_append.mp member).elim (covered n) (other n)
    | positive found =>
      obtain ⟨n, member, path⟩ := found
      exact .positive ⟨n, List.mem_append_right _ member, path⟩
  | positive found =>
    obtain ⟨n, member, path⟩ := found
    exact .positive ⟨n, List.mem_append_left _ member, path⟩

theorem single_negative (s : Search) (doc : Doc) (positive : Names) (name : String)
    (outside : Outside positive name) : Outcome s doc (Outside positive) [name] false := by
  exact .negative (by simpa)

theorem single_positive (s : Search) (doc : Doc) (positive : Names) (name : String)
    (reached : Reaches s doc name) : Outcome s doc (Outside positive) [name] true := by
  exact .positive ⟨name, by simp, reached⟩

theorem prepend {s : Search} {doc : Doc} {positive : Names} {name : String}
    {xs : List String} {a b : Bool}
    (head : Outcome s doc (Outside positive) [name] a)
    (tail : Outcome s doc (Outside positive) xs b) :
    Outcome s doc (Outside positive) (name :: xs) (a || b) :=
  append head tail

theorem flatten_cons {s : Search} {doc : Doc} {positive : Names} {xs : List String}
    {parts : List (List String)} {a b : Bool}
    (head : Outcome s doc (Outside positive) xs a)
    (tail : Outcome s doc (Outside positive) parts.flatten b) :
    Outcome s doc (Outside positive) (xs :: parts).flatten (a || b) :=
  append head tail

theorem all_outside {s : Search} {doc : Doc} {positive : Names} {names : List String}
    (done : Outcome s doc (Outside positive) names false) :
    ∀ n ∈ names, Outside positive n := by
  cases done with
  | negative all => exact all

theorem search_result {search : Search} {doc : Doc} {Z : String → Prop} {seeds : List String}
    {result : Bool} (outcome : Outcome search doc Z seeds result)
    (covered : ∀ c ∈ doc.classes, ClosedClass search doc Z c) :
    search.go doc (wordsClosureFuel doc seeds) seeds [] = result := by
  cases outcome with
  | negative initial =>
    exact go_false search doc Z (fun n hn => (closed_classes search doc Z covered n hn).1)
      (fun n hn => (closed_classes search doc Z covered n hn).2) _ _ _ initial
  | positive found =>
    obtain ⟨n, seed, path⟩ := found
    exact go_true search doc seeds n seed path

theorem search_empty (search : Search) (doc : Doc) (seeds : List String)
    (length : seeds.length = 0) :
    search.go doc (wordsClosureFuel doc seeds) seeds [] = false := by
  rw [List.eq_nil_of_length_eq_zero length]
  cases search with
  | leaf => exact ExpectedWords.leaf_of_result doc [] 0 false (ExpectedWords.leaf_done doc []) (Nat.zero_le _)
  | node => exact ExpectedWords.node_of_result doc [] 0 false (ExpectedWords.node_done doc []) (Nat.zero_le _)



def Covered (search : Search) (doc : Doc) (positive : Names) (classes : List Class) : Prop :=
  ∀ c ∈ classes, ClosedClass search doc (Outside positive) c

theorem covered_nil (search : Search) (doc : Doc) (positive : Names) :
    Covered search doc positive [] := by simp [Covered]

theorem covered_cons {search : Search} {doc : Doc} {positive : Names} {row : Class}
    {rest : List Class}
    (head : ClosedClass search doc (Outside positive) row) (tail : Covered search doc positive rest) :
    Covered search doc positive (row :: rest) := by
  intro row mem
  rcases List.mem_cons.mp mem with rfl | mem
  · exact head
  · exact tail row mem

theorem covered_join {search : Search} {doc : Doc} {positive : Names} {rows : List Class}
    {parts : List (List Class)}
    (head : Covered search doc positive rows) (tail : Covered search doc positive parts.flatten) :
    Covered search doc positive (rows :: parts).flatten := by
  intro c member
  rw [List.flatten_cons, List.mem_append] at member
  exact member.elim (head c) (tail c)

theorem empty_if {search : Search} {doc : Doc} {positive : Names} {seeds : List String}
    (length : seeds.length = 0) : Outcome search doc (Outside positive) seeds false :=
  (List.eq_nil_of_length_eq_zero length).symm ▸ empty search doc (Outside positive)

theorem result_leaf {doc : Sem.Ir.Doc} {positive : Names} {seeds : List String} {result : Bool}
    (outcome : Outcome .leaf doc (Outside positive) seeds result)
    (closed : Covered .leaf doc positive doc.classes) :
    wordsNamesLeaf doc seeds = result := search_result outcome closed

theorem result_node {doc : Sem.Ir.Doc} {positive : Names} {seeds : List String} {result : Bool}
    (outcome : Outcome .node doc (Outside positive) seeds result)
    (closed : Covered .node doc positive doc.classes) :
    wordsNamesNode doc seeds = result := search_result outcome closed

end Sem.Tv.WordClosure

namespace AchatesProof.Tv.WordClosure
open Lean Meta
open Sem.Tv.WordReach
open Sem.Tv.WordClosure (Outside Outcome ClosedClass Covered)

private structure Context where
  doc : Expr
  search : Expr

private def Context.isLeaf (ctx : Context) : Bool := ctx.search.isConstOf ``Search.leaf

private def Context.key (ctx : Context) (target : Expr) : MetaM Expr :=
  mkAppM ``Search.hit #[ctx.search, ctx.doc, target]

private def classSource (doc : Expr) : MetaM Expr := mkAppM ``Sem.Ir.Doc.classes #[doc]

private initialize indexes : EnvExtension (PersistentHashMap Expr CheckedNameSet.State) ←
  registerEnvExtension (pure {}) (asyncMode := .sync)
private initialize paths : EnvExtension (ClosedMetadata.Cache Expr) ← ClosedMetadata.register Expr
private initialize rows : EnvExtension (ClosedMetadata.Cache Expr) ← ClosedMetadata.register Expr
private initialize parts : EnvExtension (ClosedMetadata.Cache Expr) ← ClosedMetadata.register Expr

private structure SeedFact where
  result : Bool
  proof : Expr

private initialize seeds : EnvExtension (ClosedMetadata.Cache SeedFact) ←
  ClosedMetadata.register SeedFact

private def indexKey (ctx : Context) : MetaM Expr := ctx.key (mkStrLit "")
private def index (ctx : Context) : MetaM CheckedNameSet.State := do
  let key ← indexKey ctx
  return ((indexes.getState (← getEnv)).find? key).getD CheckedNameSet.initial

private def getPath (ctx : Context) (name : Expr) : MetaM Expr := do
  let some path ← ClosedMetadata.find? paths (← ctx.key name)
    | throwError "tv.words.path.unprepared"
  return path

private def bool (query : Expr) : MetaM (Bool × Expr) := do
  let answer ← withTransparency .all <| whnf query
  unless answer.isConstOf ``Bool.true || answer.isConstOf ``Bool.false do
    throwError "tv.words.closure.boolean"
  return (answer.isConstOf ``Bool.true, ← DocumentFacts.equation query answer)

private def selected (fact : PreparedClassWords.ClassFact) : MetaM Expr := do
  if fact.selected.value.isAppOfArity ``Option.some 2 then return fact.selected.value.appArg!
  throwError "tv.words.closure.class"

private def hit (ctx : Context) (name : Expr) (fact : PreparedClassWords.ClassFact) :
    MetaM (Bool × Expr) := do
  if ctx.isLeaf then
    let checked := mkExpectedPropHint fact.leafEquation (← mkEq (← ctx.key name) (toExpr fact.isLeaf))
    return (fact.isLeaf, checked)
  let row ← selected fact
  let step ← mkAppM ``Sem.Tv.WordClosure.node_selected #[ctx.doc, name, row, fact.selected.equation]
  let (yes, answer) ← bool (← inferType step).getAppArgs[2]!
  return (yes, ← mkEqTrans step answer)

private def edges (ctx : Context) (name row selection : Expr) : MetaM (Expr × Expr) := do
  let next ← mkAppM ``Search.edges #[ctx.search, row]
  let value ← withTransparency .all <| Meta.reduce next
  let step ← mkAppM ``Sem.Tv.WordClosure.next_selected #[ctx.search, ctx.doc, name, row, selection]
  return (value, ← mkEqTrans step (← DocumentFacts.equation next value))

private def rememberPath (ctx : Context) (name proof : Expr) : MetaM Unit := do
  let key ← ctx.key name
  let proof ← DocumentFacts.proof proof
  let (after, _) ← CheckedNameSet.append (← index ctx) name
  ClosedMetadata.remember paths key proof
  let root ← indexKey ctx
  modifyEnv fun env => indexes.modifyState env (·.insert root after)

private def prepareDirect (ctx : Context) (name : Expr)
    (fact : PreparedClassWords.ClassFact) : MetaM Unit := do
  let (yes, checked) ← hit ctx name fact
  if yes then
    rememberPath ctx name (← mkAppOptM ``Reaches.hit #[some ctx.search, some ctx.doc, some name, some checked])

private def preparePath (ctx : Context) (name child : Expr) : MetaM Unit := do
  if (← ClosedMetadata.find? paths (← ctx.key name)).isSome then return
  let fact ← PreparedClassWords.getClass ctx.doc name
  let (next, proof) ← edges ctx name (← selected fact) fact.selected.equation
  let member ← mkAppM ``List.contains #[next, child]
  let contains ← DocumentFacts.equation member (toExpr true)
  let found ← mkAppM ``Sem.Tv.WordClosure.edge_of_contains #[proof, contains]
  rememberPath ctx name (← mkAppM ``Reaches.next #[found, ← getPath ctx child])

private def seedType (ctx : Context) (state : CheckedNameSet.State) (source : Expr)
    (result : Bool) : MetaM Expr :=
  mkAppM ``Outcome #[ctx.search, ctx.doc, mkApp (mkConst ``Outside) state.value, source, toExpr result]

private def emptySeed (ctx : Context) (state : CheckedNameSet.State) : MetaM SeedFact := do
  let proof ← mkAppM ``Sem.Tv.WordClosure.empty #[ctx.search, ctx.doc, mkApp (mkConst ``Outside) state.value]
  return {result := false, proof}

private def getSeeds (ctx : Context) (state : CheckedNameSet.State) (source : Expr) :
    MetaM SeedFact := do
  if let some checked ← ClosedMetadata.find? seeds (← seedType ctx state source false) then return checked
  let node ← Source.get source
  unless node.size == 0 do throwError "tv.words.closure.scan.unprepared"
  let proof ← mkAppOptM ``Sem.Tv.WordClosure.empty_if
    #[some ctx.search, some ctx.doc, some state.value, some source, some node.lengthEquation]
  return {result := false, proof}

private def singleton (ctx : Context) (state : CheckedNameSet.State) (name : Expr) :
    MetaM SeedFact := do
  let nameLit ← withTransparency .all <| whnf name
  let .lit (.strVal _) := nameLit | throwError "tv.words.closure.name"
  if let some path ← ClosedMetadata.find? paths (← ctx.key nameLit) then
    let proof ← mkAppM ``Sem.Tv.WordClosure.single_positive #[ctx.search, ctx.doc, state.value, name, path]
    return {result := true, proof}
  let (present, proof) ← CheckedNameSet.lookup state name
  if present then throwError "tv.words.closure.path.unprepared"
  let checked ← mkAppM ``Sem.Tv.WordClosure.single_negative #[ctx.search, ctx.doc, state.value, name, proof]
  return {result := false, proof := checked}

private def extend (theoremName : Name) (head tail : SeedFact) : MetaM SeedFact := do
  let proof ← mkAppM theoremName #[head.proof, tail.proof]
  return {result := head.result || tail.result, proof}

private def literalSeeds (ctx : Context) (state : CheckedNameSet.State) (items : Array Expr) :
    MetaM SeedFact := do
  let mut outcome ← emptySeed ctx state
  for item in items.reverse do
    let head ← singleton ctx state item
    outcome ← extend ``Sem.Tv.WordClosure.prepend head outcome
  return outcome

private def stringList (value : Expr) : MetaM (Array Expr) := do
  let mut names := #[]
  let mut rest := value
  while rest.isAppOfArity ``List.cons 3 do
    names := names.push rest.getAppArgs[1]!
    rest := rest.appArg!
  unless rest.isAppOfArity ``List.nil 1 do throwError "tv.words.closure.names"
  return names

private def prepareRow (ctx : Context) (name : Expr) : MetaM Unit := do
  let state ← index ctx
  let fact ← PreparedClassWords.getClass ctx.doc name
  let c ← selected fact
  let type ← mkAppM ``ClosedClass
    #[ctx.search, ctx.doc, mkApp (mkConst ``Outside) state.value, c]
  if (← ClosedMetadata.find? rows type).isSome then return
  let nameQuery ← mkAppM ``Sem.Ir.Class.name #[c]
  let (present, membership) ← CheckedNameSet.lookup state nameQuery
  let proof ← if present then
      mkAppM ``Sem.Tv.WordClosure.closed_positive #[ctx.search, ctx.doc, state.value, c, membership]
    else do
      let (isHit, checked) ← hit ctx name fact
      if isHit then throwError "tv.words.closure.hit-outside"
      let (values, next) ← edges ctx name c fact.selected.equation
      let outside ← literalSeeds ctx state (← stringList values)
      if outside.result then throwError "tv.words.closure.outgoing"
      let all ← mkAppM ``Sem.Tv.WordClosure.all_outside #[outside.proof]
      mkAppM ``Sem.Tv.WordClosure.closed_negative
        #[ctx.search, ctx.doc, state.value, c, checked, values, next, all]
  ClosedMetadata.remember rows type (← DocumentFacts.proof (mkExpectedPropHint proof type))

private def partKey (ctx : Context) (state : CheckedNameSet.State) (source : Expr) : MetaM Expr :=
  mkAppM ``Covered #[ctx.search, ctx.doc, state.value, source]

private def getPart (ctx : Context) (state : CheckedNameSet.State) (source : Expr) : MetaM Expr := do
  let some checked ← ClosedMetadata.find? parts (← partKey ctx state source)
    | throwError "tv.words.closure.part.unprepared"
  return checked

private def preparePart (ctx : Context) (source : Expr) : MetaM Unit := do
  let state ← index ctx
  let key ← partKey ctx state source
  if (← ClosedMetadata.find? parts key).isSome then return
  let node ← Source.getStaged source
  let empty ← mkAppM ``Sem.Tv.WordClosure.covered_nil #[ctx.search, ctx.doc, state.value]
  let checked ← match node.shape with
    | .link child => getPart ctx state child
    | .leaf items => do
      let mut checked := empty
      for item in items.reverse do
        let key ← mkAppM ``ClosedClass
          #[ctx.search, ctx.doc, mkApp (mkConst ``Outside) state.value, item]
        let some row ← ClosedMetadata.find? rows key | throwError "tv.words.closure.class.unprepared"
        checked ← mkAppM ``Sem.Tv.WordClosure.covered_cons #[row, checked]
      pure checked
    | .join children => do
      let mut checked := empty
      let mut tail ← mkListLit (← mkAppM ``List #[node.element]) []
      for child in children.reverse do
        checked ← mkAppOptM ``Sem.Tv.WordClosure.covered_join
          #[some ctx.search, some ctx.doc, some state.value, some child, some tail,
            some (← getPart ctx state child), some checked]
        tail ← mkAppM ``List.cons #[child, tail]
      pure checked
  let fn ← withLocalDeclD `classes (← inferType source) fun classes => do
    mkLambdaFVars #[classes] (← partKey ctx state classes)
  let higher ← mkCongrArg fn node.equation
  let checked ← mkEqMP (← mkEqSymm higher) (mkExpectedPropHint checked (← partKey ctx state node.body))
  ClosedMetadata.remember parts key (← DocumentFacts.proof checked)

private partial def prepareSeeds (ctx : Context) (state : CheckedNameSet.State) (source : Expr)
    (record : Bool) : MetaM SeedFact := do
  let key ← seedType ctx state source false
  if let some checked ← ClosedMetadata.find? seeds key then return checked
  let node ← Source.get source
  let read := fun child => if record then prepareSeeds ctx state child record else getSeeds ctx state child
  let checked ← match node.shape with
    | .leaf items =>
      if record || items.isEmpty then literalSeeds ctx state items
      else throwError "tv.words.closure.scan.leaf"
    | .link child => read child
    | .join children => do
      let mut checked ← emptySeed ctx state
      let mut rest ← mkListLit (← mkAppM ``List #[node.element]) []
      for child in children.reverse do
        let head ← read child
        let proof ← mkAppOptM ``Sem.Tv.WordClosure.flatten_cons
          #[some ctx.search, some ctx.doc, some state.value, some child, some rest,
            some (toExpr head.result), some (toExpr checked.result), some head.proof, some checked.proof]
        checked := {result := head.result || checked.result, proof}
        rest ← mkAppM ``List.cons #[child, rest]
      pure checked
  let fn ← withLocalDeclD `names (← inferType source) fun names => do
    mkLambdaFVars #[names] (← seedType ctx state names checked.result)
  let higher ← mkCongrArg fn node.equation
  let proof ← mkEqMP (← mkEqSymm higher)
    (mkExpectedPropHint checked.proof (← seedType ctx state node.body checked.result))
  let checked := {checked with proof := ← DocumentFacts.proof proof}
  ClosedMetadata.remember seeds key checked
  return checked

private def modes : Array Expr := #[mkConst ``Search.leaf, mkConst ``Search.node]

def prepareScanRecord (doc record : Expr) : MetaM Unit := do
  let row ← SourceRows.record record (mkConst ``Sem.Tv.SelectedRows.scanRow)
  let scan ← PreparedWordScan.get row.value
  for search in modes do
    let ctx : Context := {doc, search}
    discard <| prepareSeeds ctx (← index ctx) scan.names true

def prepareScanSource (doc source : Expr) : MetaM Unit := do
  let scan ← PreparedWordScan.get source
  for search in modes do
    let ctx : Context := {doc, search}
    discard <| prepareSeeds ctx (← index ctx) scan.names false

def prepareScanPart (doc source active : Expr) : MetaM Unit := do
  let row ← mkAppM ``Sem.Tv.SelectedRows.selected #[active, mkConst ``Sem.Tv.SelectedRows.scanRow]
  prepareScanSource doc (← SourceRows.get source row).value

def equation? (leaf : Bool) (doc source : Expr) : MetaM (Option (Bool × Expr)) := do
  let ctx : Context := {doc, search := mkConst (if leaf then ``Search.leaf else ``Search.node)}
  let state ← index ctx
  let some seeded ← ClosedMetadata.find? seeds (← seedType ctx state source false) | return none
  let key ← partKey ctx state (← classSource doc)
  let some proof ← ClosedMetadata.find? parts key | do
    let node ← Source.get source
    unless node.size == 0 do throwError "tv.words.closure.part.unprepared"
    let result ← mkAppM ``Sem.Tv.WordClosure.search_empty #[ctx.search, doc, source, node.lengthEquation]
    return some (false, ← DocumentFacts.proof result)
  let result ← mkAppM (if leaf then ``Sem.Tv.WordClosure.result_leaf else ``Sem.Tv.WordClosure.result_node)
    #[seeded.proof, proof]
  return some (seeded.result, ← DocumentFacts.proof result)

private def elaborate (doc : Syntax) (run : Expr → Elab.Term.TermElabM Unit) : Elab.Command.CommandElabM Unit :=
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    run (← instantiateMVars doc)

private def context (doc : Expr) (mode : String) : MetaM Context := do
  let search ← match mode with
    | "leaf" => pure (mkConst ``Search.leaf)
    | "node" => pure (mkConst ``Search.node)
    | _ => throwError "tv.words.search.kind"
  return {doc, search}

elab "achates_tv_word_vertex " doc:term:max name:str : command =>
  elaborate doc fun d => do
    let name := mkStrLit name.getString
    let fact ← PreparedClassWords.prepareClass d name
    for search in modes do prepareDirect {doc := d, search} name fact

elab "achates_tv_word_reaches " doc:term:max mode:str name:str child:str : command =>
  elaborate doc fun d => do
    preparePath (← context d mode.getString) (mkStrLit name.getString) (mkStrLit child.getString)

elab "achates_tv_word_class_closed " doc:term:max name:str : command =>
  elaborate doc fun d => do
    for search in modes do prepareRow {doc := d, search} (mkStrLit name.getString)

elab "achates_tv_word_closed_part " doc:term:max source:term : command =>
  elaborate doc fun d => do
    let source ← Elab.Term.elabTerm source none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    for search in modes do preparePart {doc := d, search} (← instantiateMVars source)

elab "achates_tv_word_scan_record " doc:term:max record:term : command =>
  elaborate doc fun d => do
    let record ← Elab.Term.elabTermEnsuringType record (mkConst ``Sem.Ir.MethodRecord)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    prepareScanRecord d (← instantiateMVars record)

elab "achates_tv_word_scan_part " doc:term:max source:term:max active:term : command =>
  elaborate doc fun d => do
    let source ← Elab.Term.elabTerm source none
    let active ← Elab.Term.elabTerm active none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    prepareScanPart d (← instantiateMVars source) (← instantiateMVars active)

end AchatesProof.Tv.WordClosure
