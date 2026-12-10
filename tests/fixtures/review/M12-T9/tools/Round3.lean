-- Reviewer witness for M12-T9 step 0, round 3 (NOT an achates-fixture: a tool run by run.sh).
-- Usage: lean --run Round3.lean [--deep | --deep-all] <the checkout's library build> <the checkout's lean/> <root module>...
-- The root modules are the ones that step 5a of scripts/proofs.sh gives the product's replay (the suite's and the
-- library's, scripts/proof-suite.sh; run.sh passes them). The replay's inputs are those roots and every module
-- of the checkout's build that they import, directly or not: R3-dup and --deep-all read exactly these. A file of
-- the build outside them (the conformance executable's root, a stale file) is in no replay and in no claim of
-- 12.6; R3-inputs names each one.
-- It prints one line per fact; run.sh reads the lines of the plain run. Each fact is one that the
-- design's round 3 (note, section 12) rests on and that the built files or the pinned kernel decide:
--   R3-build    the files of the build's listing, and those gone when read (a build at work beside the driver)
--   R3-inputs   the replay's inputs among the build's files, and the files outside them
--   R3-dup      12.6: the names that two modules of the replay's inputs both declare; as a control, the rule
--               on two definitions of one name (`main` of the replay program and of the conformance executable)
--   R3-fresh    12.6: a copy that is not kept, checked under a fresh name (and, as a control, under its own)
--   R3-kernel   12.9: what the kernel refuses of a decoded term (metavariables, an unsafe or partial constant)
--   R3-fields   12.3: `constNames`, the imports' flags and names, `isModule`, as the pinned toolchain wrote them
--   R3-models   12.2: what the suite's models import of the checkout's modules. The models are the roots' (a
--               directory of the suite with a `Tv` and a `Funs` module) and their imports are their sources'
--               (`<the checkout's lean/>/<module>.lean`, the toolchain's own header parser), so the line is the
--               same whether a model has been built or not (M12-T7h: a gate that ran this set before `make
--               proofs` had built the suite found no model in the build); a model that is built is read from
--               its file as well, as before.
-- With --deep or --deep-all (run by hand, not by run.sh: half a minute and several minutes of CPU) it also runs
-- the rules of 12.3, 12.5 and 12.6 as the suite mode is to run them, on honest files: --deep on the checkout
-- modules of L's header (`--replay-modules AchatesProof`, the deep worker's run), --deep-all on every module of
-- the replay's inputs, each after its imports, the roots in name order (step 5a's run):
--   R3-deep-fields   every stored `Expr.data`, `Level.data` and `Name.hash` of L's checkout modules equals
--                    the word that the constructor computes
--   R3-deep-replay   N (first copy per name), the pre-check, no quotient constant, the replay onto the
--                    toolchain, the post-check, and every other copy replayed under a fresh name
import Lean
import Lean.Replay
open Lean

def replayOnto (base : Kernel.Environment) (n : Std.HashMap Name ConstantInfo) :
    IO (Except String Kernel.Environment) := do
  try return .ok (← base.replay n) catch e => return .error (toString e)
def verdict : Except String Kernel.Environment → String
  | .ok _ => "ACCEPTED" | .error _ => "REFUSED"

def kindOf : ConstantInfo → Nat
  | .axiomInfo _ => 0 | .defnInfo _ => 1 | .thmInfo _ => 2 | .opaqueInfo _ => 3
  | .quotInfo _ => 4 | .inductInfo _ => 5 | .ctorInfo _ => 6 | .recInfo _ => 7

/-- The toolchain's rule for two theorems (`finalizeImport`'s `subsumesInfo`, its theorem arm). -/
def oneStatement (a b : ConstantInfo) : Bool :=
  match a, b with
  | .thmInfo x, .thmInfo y =>
    x.name == y.name && x.type == y.type && x.levelParams == y.levelParams && x.all == y.all
  | _, _ => false

def sameValue (a b : ConstantInfo) : Bool :=
  match a, b with
  | .thmInfo x, .thmInfo y => x.value == y.value
  | _, _ => false

/-- The design's N1 (12.1). -/
def n1 : Name → Bool
  | .anonymous => false
  | n => go n
where go : Name → Bool
  | .anonymous => true
  | .num .. => false
  | .str p s => s != "" && s != "." && s != ".." &&
      !s.any (fun c => c == '/' || c == '\\' || c.val < 0x20) && go p

partial def oleans (dir : System.FilePath) (mod : Name) : IO (Array (Name × System.FilePath)) := do
  let mut out := #[]
  for ent in ← dir.readDir do
    if ← ent.path.isDir then out := out ++ (← oleans ent.path (Name.str mod ent.fileName))
    else if ent.path.extension == some "olean" then
      out := out.push (Name.str mod (ent.path.fileStem.getD ""), ent.path)
  return out

/-- A file of the listing, read; `none` when it is gone (M12-S7). The gate runs `make proofs` beside the set that
runs this driver, and Lake removes a stale module's product before it compiles the module again (measured: `DELETE
B.olean`, then `B.olean.tmp.<n>` written and renamed to `B.olean`). So a file that is there is whole, the listing
never names one that is being written (`oleans` takes the extension `olean`), and a file of the listing may be
gone a moment later: that one is no file of the build. A file that is there and cannot be read is the driver's
failure, as before; one that came back between the two looks is read. -/
unsafe def readBuilt (f : System.FilePath) : IO (Option ModuleData) := do
  try return some (← readModuleData f).1
  catch first =>
    unless ← f.pathExists do return none
    try return some (← readModuleData f).1
    catch _ => if ← f.pathExists then throw first else return none

/-- A copy that is not kept, as 12.6 replays it: one theorem under a name the environment lacks. -/
def renamed (t : TheoremVal) (fresh : Name) : Std.HashMap Name ConstantInfo :=
  ({} : Std.HashMap Name ConstantInfo).insert fresh
    (.thmInfo { name := fresh, levelParams := t.levelParams, type := t.type, value := t.value, all := [fresh] })

def isThm (env : Kernel.Environment) (n : Name) : Bool :=
  match env.find? n with | some (.thmInfo _) => true | _ => false

structure Cmp where
  seenE : Std.HashSet USize := {}
  seenL : Std.HashSet USize := {}
  seenN : Std.HashSet USize := {}
  badE : Nat := 0
  badL : Nat := 0
  badN : Nat := 0

unsafe def cmpName (n : Name) : StateM Cmp Unit := do
  let a := ptrAddrUnsafe n
  if (← get).seenN.contains a then return
  modify fun s => { s with seenN := s.seenN.insert a }
  let n' ← match n with
    | .anonymous => pure Name.anonymous
    | .str p s => do cmpName p; pure (Name.mkStr p s)
    | .num p k => do cmpName p; pure (Name.mkNum p k)
  if n'.hash != n.hash then modify fun s => { s with badN := s.badN + 1 }

unsafe def cmpLevel (l : Level) : StateM Cmp Unit := do
  let a := ptrAddrUnsafe l
  if (← get).seenL.contains a then return
  modify fun s => { s with seenL := s.seenL.insert a }
  let l' ← match l with
    | .zero => pure Level.zero
    | .succ x => do cmpLevel x; pure (Level.succ x)
    | .max x y => do cmpLevel x; cmpLevel y; pure (Level.max x y)
    | .imax x y => do cmpLevel x; cmpLevel y; pure (Level.imax x y)
    | .param n => do cmpName n; pure (Level.param n)
    | .mvar m => pure (Level.mvar m)
  let w : UInt64 := l.data
  let w' : UInt64 := l'.data
  if w != w' then modify fun s => { s with badL := s.badL + 1 }

unsafe def cmpExpr (e : Expr) : StateM Cmp Unit := do
  let a := ptrAddrUnsafe e
  if (← get).seenE.contains a then return
  modify fun s => { s with seenE := s.seenE.insert a }
  let e' ← match e with
    | .bvar i => pure (Expr.bvar i)
    | .fvar f => pure (Expr.fvar f)
    | .mvar m => pure (Expr.mvar m)
    | .sort l => do cmpLevel l; pure (Expr.sort l)
    | .const n ls => do cmpName n; ls.forM cmpLevel; pure (Expr.const n ls)
    | .app f x => do cmpExpr f; cmpExpr x; pure (Expr.app f x)
    | .lam n t b bi => do cmpName n; cmpExpr t; cmpExpr b; pure (Expr.lam n t b bi)
    | .forallE n t b bi => do cmpName n; cmpExpr t; cmpExpr b; pure (Expr.forallE n t b bi)
    | .letE n t v b nd => do cmpName n; cmpExpr t; cmpExpr v; cmpExpr b; pure (Expr.letE n t v b nd)
    | .lit v => pure (Expr.lit v)
    | .mdata d x => do cmpExpr x; pure (Expr.mdata d x)
    | .proj s i x => do cmpName s; cmpExpr x; pure (Expr.proj s i x)
  let w : UInt64 := e.data
  let w' : UInt64 := e'.data
  if w != w' then modify fun s => { s with badE := s.badE + 1 }

unsafe def cmpConst (c : ConstantInfo) : StateM Cmp Unit := do
  cmpName c.name
  cmpExpr c.type
  if let some v := c.value? (allowOpaque := true) then cmpExpr v
  if let .recInfo r := c then r.rules.forM fun rule => cmpExpr rule.rhs

unsafe def main (args : List String) : IO UInt32 := do
  let deep := args.head? == some "--deep"
  let deepAll := args.head? == some "--deep-all"
  let rest := if deep || deepAll then args.drop 1 else args
  let checkout :: sources :: rootArgs := rest
    | do IO.eprintln "usage: Round3 [--deep | --deep-all] <checkout build> <checkout lean/> <root module>..."; return 2
  if rootArgs.isEmpty || rootArgs.any (·.startsWith "--") || !(← System.FilePath.isDir sources) then
    IO.eprintln "usage: Round3 [--deep | --deep-all] <checkout build> <checkout lean/> <root module>..."; return 2
  let roots := (rootArgs.map fun s => (s.splitOn ".").foldl Name.str Name.anonymous).toArray.qsort
    (fun a b => a.toString < b.toString)
  let sys ← getBuiltinSearchPath (← findSysroot)
  let lib := System.FilePath.mk checkout
  searchPathRef.set (sys ++ [lib])   -- the design's SL
  let L ← importModules #[{ module := `AchatesProof }] {} (loadExts := false)
  let Lk := L.toKernelEnv
  let inL : NameSet := L.header.moduleNames.foldl (fun s m => s.insert m) {}
  let files := (← oleans lib .anonymous).qsort (fun a b => a.1.toString < b.1.toString)
  -- The build's files are the ones that are there to be read: a build beside this driver may be at work (M12-S7).
  let mut datas : Array (Name × ModuleData) := #[]
  let mut gone : Array Name := #[]
  for (m, f) in files do
    match ← readBuilt f with
    | some d => datas := datas.push (m, d)
    | none => gone := gone.push m
  let checkoutMods : NameSet := datas.foldl (fun s p => s.insert p.1) {}
  IO.println s!"R3-build files of the listing: {files.size}; gone when read (a build beside this driver removed them): {gone.size} {gone}"

  -- R3-inputs. The replay's inputs: the roots in name order, each module after its imports, the imports in their
  -- written order, a module at its first visit (12.6's order); only files of the checkout's build.
  let byMod : Std.HashMap Name ModuleData := datas.foldl (fun h p => h.insert p.1 p.2) {}
  let mut inputs : Array (Name × ModuleData) := #[]
  let mut inInputs : NameSet := {}
  let mut rootsNotBuilt := 0
  for root in roots do
    unless byMod.contains root do rootsNotBuilt := rootsNotBuilt + 1
    -- an explicit stack: (module, next import index)
    let mut stack : Array (Name × Nat) := #[(root, 0)]
    while !stack.isEmpty do
      let (m, i) := stack.back!
      stack := stack.pop
      if inInputs.contains m then continue
      let some d := byMod[m]? | continue
      if h : i < d.imports.size then
        stack := stack.push (m, i + 1)
        let dep := d.imports[i].module
        if byMod.contains dep && !inInputs.contains dep then stack := stack.push (dep, 0)
      else
        inInputs := inInputs.insert m
        inputs := inputs.push (m, d)
  let outside := datas.filter (fun p => !inInputs.contains p.1)
  let mut inputNames : NameSet := {}
  for (_, d) in inputs do
    for c in d.constants do inputNames := inputNames.insert c.name
  let mut shared : Array Name := #[]
  for (_, d) in outside do
    for c in d.constants do
      if inputNames.contains c.name && !shared.contains c.name then shared := shared.push c.name
  IO.println s!"R3-inputs roots: {roots.size}, without a built file: {rootsNotBuilt}; modules of the build that the replay reads (the roots and what they import of it): {inputs.size} of {datas.size} files; files outside them: {outside.size} {outside.map (·.1)}; names of the inputs that such a file also declares: {shared.size} {shared.qsort (fun a b => a.toString < b.toString)}"

  -- R3-fields. What the pinned toolchain wrote into the checkout's files (12.3's honest side).
  let mut oddFlags := 0
  let mut metaInit := 0
  let mut isMod := 0
  let mut badNames := 0
  let mut constNamesBad := 0
  for (_, d) in datas do
    if d.isModule then isMod := isMod + 1
    for i in d.imports do
      if i.module == `Init && i.isMeta && !i.importAll && i.isExported then metaInit := metaInit + 1
      else if i.importAll || !i.isExported || i.isMeta then oddFlags := oddFlags + 1
      unless n1 i.module do badNames := badNames + 1
    if d.constNames.size != d.constants.size then constNamesBad := constNamesBad + 1
    else
      for n in d.constNames, c in d.constants do
        if n != c.name then constNamesBad := constNamesBad + 1
  IO.println s!"R3-fields files: {datas.size}; in the module system: {isMod}; files that name Init twice (`import Init` and `meta import Init`): {metaInit}; other imports with a flag that is not the default: {oddFlags}; import names that fail N1: {badNames}; constNames entries that differ from the constant's name: {constNamesBad}"

  -- R3-dup. The names that two modules of the replay's inputs both declare (12.6).
  let mut byName : Std.HashMap Name (Array (Name × ConstantInfo)) := {}
  for (m, d) in inputs do
    for c in d.constants do
      byName := byName.insert c.name ((byName.getD c.name #[]).push (m, c))
  let mut names := 0
  let mut extra := 0
  let mut notOne := 0
  let mut valDiff := 0
  let mut namesL := 0
  let mut valDiffL := 0
  let mut most := 0
  for (_, cs) in byName do
    if cs.size > 1 then
      names := names + 1
      if cs.size > most then most := cs.size
      extra := extra + (cs.size - 1)
      let c0 := cs[0]!.2
      unless cs.all (fun p => oneStatement p.2 c0) do notOne := notOne + 1
      let diff := cs.any (fun p => !sameValue p.2 c0)
      if diff then valDiff := valDiff + 1
      if cs.all (fun p => inL.contains p.1) then
        namesL := namesL + 1
        if diff then valDiffL := valDiffL + 1
  IO.println s!"R3-dup names declared by two modules of the replay's inputs: {names} ({extra} copies beyond the first, at most {most} copies of one name); not one statement by the toolchain's rule for two theorems: {notOne}; with values that differ: {valDiff}; inside L's closure: {namesL}, with values that differ: {valDiffL}"
  -- The control: the rule answers no for two definitions of one name. `main` of the replay program (an input:
  -- a module of the library) and of the conformance executable's root (no input: nothing of the suite or the
  -- library imports it; lean/lakefile.toml, `root = "Conformance.Main"`).
  let mainOf (m : Name) : Option ConstantInfo := do
    let d ← byMod[m]?
    d.constants.find? (·.name == `main)
  match mainOf `AchatesProof.TvCheck.Main, mainOf `Conformance.Main with
  | some a, some b =>
    IO.println s!"R3-dup control, `main` of AchatesProof.TvCheck.Main (an input: {inInputs.contains `AchatesProof.TvCheck.Main}) and of Conformance.Main (an input: {inInputs.contains `Conformance.Main}), two definitions: one statement by the rule: {oneStatement a b}"
  | _, _ => IO.println "R3-dup control: `main` of AchatesProof.TvCheck.Main or of Conformance.Main is not built"

  -- R3-fresh. 12.6's second replay: a copy under a fresh name is checked; under its own name it is not.
  let some (.thmInfo honest) := Lk.find? `Nat.add_comm
    | do IO.println "R3-fresh: no Nat.add_comm"; return 1
  let fresh := Name.num (Name.mkSimple "_achates_dup") 0
  let bad : TheoremVal := { honest with value := .const `True.intro [] }
  let good ← replayOnto Lk (renamed honest fresh)
  let goodIn := match good with | .ok r => isThm r fresh | .error _ => false
  IO.println s!"R3-fresh an honest copy under a fresh name: {verdict good}; the result holds it as a theorem: {goodIn}"
  IO.println s!"R3-fresh an ill-typed copy under a fresh name: {verdict (← replayOnto Lk (renamed bad fresh))}"
  IO.println s!"R3-fresh control, the ill-typed copy under its own name (the replay's duplicate-theorem branch): {verdict (← replayOnto Lk (({} : Std.HashMap Name ConstantInfo).insert honest.name (.thmInfo bad)))}"

  -- R3-kernel. Refusals that 12.9's rows rest on and that rounds 1 and 2 did not run.
  let nat := Expr.const `Nat []
  let defn (n : Name) (type value : Expr) (safety : DefinitionSafety := .safe) : ConstantInfo :=
    .defnInfo { name := n, levelParams := [], type, value, hints := .abbrev, safety, all := [n] }
  let one (n : Name) (c : ConstantInfo) := ({} : Std.HashMap Name ConstantInfo).insert n c
  IO.println s!"R3-kernel a metavariable in a value: {verdict (← replayOnto Lk (one `R3.a (defn `R3.a nat (.mvar ⟨`m⟩))))}"
  IO.println s!"R3-kernel a level metavariable: {verdict (← replayOnto Lk (one `R3.b (defn `R3.b (.sort (.succ (.succ (.mvar ⟨`u⟩)))) (.sort (.succ (.mvar ⟨`u⟩))))))}"
  let falseC := Expr.const `False []
  let viaCast := mkApp3 (.const `unsafeCast [.succ .zero, .zero]) nat falseC (.const `Nat.zero [])
  let unsafeBase := match Lk.find? `unsafeCast with | some c => c.isUnsafe | none => false
  let thm (n : Name) (type value : Expr) : ConstantInfo :=
    .thmInfo { name := n, levelParams := [], type, value, all := [n] }
  IO.println s!"R3-kernel the base's unsafeCast is unsafe: {unsafeBase}; a safe theorem of False that uses it: {verdict (← replayOnto Lk (one `R3.c (thm `R3.c falseC viaCast)))}"
  let viaPartial := (one `R3.p (defn `R3.p nat (.const `Nat.zero []) .partial)).insert `R3.d
    (defn `R3.d nat (.const `R3.p []))
  IO.println s!"R3-kernel a safe definition that uses a partial constant of N: {verdict (← replayOnto Lk viaPartial)}"
  let mut basePartial : Option Name := none
  for (n, c) in Lk.constants.toList do
    if c.isPartial && basePartial.isNone then
      if c.levelParams.isEmpty then basePartial := some n
  match basePartial with
  | none => IO.println "R3-kernel a safe definition that uses a partial constant of the base: no such constant without level parameters in L"
  | some p =>
    let some pc := Lk.find? p | return 1
    IO.println s!"R3-kernel a safe definition that uses a partial constant of the base: {verdict (← replayOnto Lk (one `R3.e (defn `R3.e pc.type (.const p []))))}"

  -- R3-models. A model's imports of the checkout's modules, outside its own directory, are L's modules (12.2).
  -- By the sources: the models are the roots' and their imports are their headers', whatever has been built.
  -- A checkout module is a root, a file of the build, or a source under the checkout's lean/.
  let src := System.FilePath.mk sources
  let rootSet : NameSet := roots.foldl (fun s m => s.insert m) {}
  let beyondOf : Name → Array Import → IO Nat := fun group imports => do
    let mut n := 0
    for i in imports do
      let ofCheckout := rootSet.contains i.module || checkoutMods.contains i.module
        || (← (modToFilePath src i.module "lean").pathExists)
      if ofCheckout && i.module.getPrefix != group && !inL.contains i.module then n := n + 1
    return n
  let mut models := 0
  let mut unread := 0
  let mut beyond := 0
  let mut groups : Array Name := #[]
  for m in roots do
    let group := m.getPrefix
    if !inL.contains m && rootSet.contains (group ++ `Tv) && rootSet.contains (group ++ `Funs) then
      if m == group ++ `Tv then
        models := models + 1
        groups := groups.push group
      let file := modToFilePath src m "lean"
      let mut imports : Array Import := #[]
      try
        imports := (← Lean.parseImports' (← IO.FS.readFile file) file.toString).imports
      catch _ => unread := unread + 1
      beyond := beyond + (← beyondOf group imports)
  -- The control: the same rule on two headers of this driver's own, for the first model in name order.
  if h : 1 < groups.size then
    let other ← beyondOf groups[0] (← Lean.parseImports' s!"import {groups[1] ++ `Funs}\nimport AchatesExec\n" "<control>").imports
    let own ← beyondOf groups[0] (← Lean.parseImports' s!"import {groups[0] ++ `Types}\nimport AchatesExec\n" "<control>").imports
    IO.println s!"R3-models control, a header that imports another model's Funs and a library module: beyond by the rule: {other}; one that imports the model's own Types and the library module: {own}"
  else IO.println "R3-models control: fewer than two models to try"
  -- By the build, for each model that is built (the check as it was filed).
  let mut built := 0
  for (m, d) in datas do
    let group := m.getPrefix
    if !inL.contains m && checkoutMods.contains (group ++ `Tv) && checkoutMods.contains (group ++ `Funs) then
      if m == group ++ `Tv then built := built + 1
      for i in d.imports do
        if checkoutMods.contains i.module && i.module.getPrefix != group && !inL.contains i.module then
          beyond := beyond + 1
  IO.println s!"R3-models models of the suite, by their sources: {models}; sources not read: {unread}; of them in the build: {built}; imports of a checkout module that is neither the model's nor L's: {beyond}; AchatesProof.Compare is built: {checkoutMods.contains `AchatesProof.Compare}, in L: {inL.contains `AchatesProof.Compare}"

  unless deep || deepAll do return 0

  -- The modules of the run, each after its imports.
  let mut mods : Array (Name × ModuleData) := #[]
  if deepAll then mods := inputs
  else
    for m in L.header.moduleNames, d in L.header.moduleData do
      if checkoutMods.contains m then mods := mods.push (m, d)
  let label := if deepAll then "every module of the replay's inputs" else "L's checkout modules"

  -- R3-deep-fields. 12.3 on honest files: the stored words are the constructors' words.
  let mut st : Cmp := {}
  let mut consts := 0
  for (_, d) in mods do
    for c in d.constants do
      consts := consts + 1
      st := (cmpConst c |>.run st).2
  IO.println s!"R3-deep-fields {label}: {mods.size} modules, {consts} constants; Expr objects: {st.seenE.size}, stored data differs from computed: {st.badE}; Level objects: {st.seenL.size}, differs: {st.badL}; Name objects: {st.seenN.size}, stored hash differs: {st.badN}"

  -- R3-deep-replay. 12.5 and 12.6 on the library, onto the toolchain.
  let mut tcSet : NameSet := {}
  for (_, d) in mods do
    for i in d.imports do
      unless checkoutMods.contains i.module do tcSet := tcSet.insert i.module
  let B ← importModules (tcSet.toArray.map fun m => { module := m }) {} (loadExts := false)
  let Bk := B.toKernelEnv
  let mut N : Std.HashMap Name ConstantInfo := {}
  let mut dropped : Array TheoremVal := #[]
  let mut twice := 0
  let mut inBase := 0
  for (_, d) in mods do
    for c in d.constants do
      if (Bk.find? c.name).isSome then inBase := inBase + 1
      match N[c.name]? with
      | none => N := N.insert c.name c
      | some c0 =>
        match c with
        | .thmInfo t => if oneStatement c c0 then dropped := dropped.push t else twice := twice + 1
        | _ => twice := twice + 1
  let mut quot := 0
  let mut preBad := 0
  for (n, c) in N do
    match c with
    | .quotInfo _ => quot := quot + 1
    | .inductInfo v =>
      unless v.all.contains n do preBad := preBad + 1
      for a in v.all do
        match N[a]? with
        | some (.inductInfo w) =>
          for k in w.ctors do
            match N[k]? with | some (.ctorInfo _) => pure () | _ => preBad := preBad + 1
        | _ => preBad := preBad + 1
    | _ => pure ()
  IO.println s!"R3-deep-replay N: {N.size} constants; names the toolchain holds: {inBase}; declared twice otherwise: {twice}; quotient constants: {quot}; inductives the pre-check refuses: {preBad}; copies not kept: {dropped.size}"
  match ← replayOnto Bk N with
  | .error e => IO.println s!"R3-deep-replay the replay: REFUSED: {(e.splitOn "\n").head!}"; return 1
  | .ok R =>
    let mut notAdded := 0
    let mut skipped := 0
    for (n, c) in N do
      if c.isUnsafe || c.isPartial then skipped := skipped + 1
      else match R.find? n with
        | some c' => if kindOf c' != kindOf c then notAdded := notAdded + 1
        | none => notAdded := notAdded + 1
    let mut dupBad := 0
    let mut k := 0
    for t in dropped do
      let f := Name.num (Name.mkSimple "_achates_dup") k
      k := k + 1
      match ← replayOnto R (renamed t f) with
      | .ok r => unless isThm r f do dupBad := dupBad + 1
      | .error _ => dupBad := dupBad + 1
    IO.println s!"R3-deep-replay the replay: ACCEPTED; safe constants of N not in R with N's kind: {notAdded}; unsafe or partial not added: {skipped}; copies refused under a fresh name: {dupBad}"
  return 0
