import Lean
/-! Reviewer tool (M12-T9, the build's review): writes hand-made `.olean` files with the toolchain's own
`saveModuleData`. Safe code: every stored object is an honest value, and no declaration in a file was ever
seen by a kernel (the design's second writer, 11.1: "anyone who writes a file after the build").
Usage: Plant.lean (<kind> <out.olean> <argument or ->)...: one file for each three words, in one process.
The argument is the honest `.olean` to start from (`again*`). A helper: it judges nothing. -/
open Lean

def save (out : String) (imports : Array Name) (cs : Array ConstantInfo) (isModule := false) : IO Unit :=
  saveModuleData out `Plant { isModule, imports := imports.map fun m => { module := m }, constNames := cs.map (·.name), constants := cs, extraConstNames := #[], entries := #[] }

def thm (n : Name) (type value : Expr) (lps : List Name := []) : ConstantInfo :=
  .thmInfo { name := n, levelParams := lps, type, value, all := [n] }
def defn (n : Name) (type value : Expr) : ConstantInfo :=
  .defnInfo { name := n, levelParams := [], type, value, hints := .abbrev, safety := .safe, all := [n] }
def ind (n : Name) (ctors : List Name) (all : List Name) (isUnsafe := false) : ConstantInfo :=
  .inductInfo { name := n, levelParams := [], type := .sort (.succ .zero), numParams := 0, numIndices := 0, all, ctors, numNested := 0, isRec := false, isUnsafe, isReflexive := false }
def ctor (n induct : Name) : ConstantInfo :=
  .ctorInfo { name := n, levelParams := [], type := mkConst induct, induct, cidx := 0, numParams := 0, numFields := 0, isUnsafe := false }

def tru := mkConst ``True
def triv := mkConst ``True.intro
def fls := mkConst ``False

/-- `addComm`: a theorem of the library's closure (`Nat.add_comm`, of `Init`). `lake`: a theorem of a toolchain
module that the library's closure lacks (the first that `Lake.Util.String` declares). -/
def write (addComm lake : TheoremVal) (kind out arg : String) : IO Bool := do
  match kind with
  -- a library theorem's name and statement, the proof ill-typed; the same with the library's own proof
  | "dupbase-bad" => save out #[`Init] #[.thmInfo { addComm with value := triv }]
  | "dupbase-good" => save out #[`Init] #[.thmInfo addComm]
  | "dupbase-type" => save out #[`Init] #[thm ``Nat.add_comm tru triv]
  | "dupbase-def" => save out #[`Init] #[defn ``Nat.add_comm tru triv]
  -- the same against a toolchain module that the library's closure lacks (the program's additional import)
  | "dupextra-bad" => save out #[`Lake.Util.String] #[.thmInfo { lake with value := triv }]
  | "dupextra-good" => save out #[`Lake.Util.String] #[.thmInfo lake]
  | "dupextra-def" => save out #[`Lake.Util.String] #[defn lake.name tru triv]
  -- a name that the kernel makes itself, held by another kind
  | "rec-thm" => save out #[`Init] #[thm `rvp.I.rec tru triv, ind `rvp.I [`rvp.I.mk] [`rvp.I], ctor `rvp.I.mk `rvp.I, thm `rvp.uses tru (mkConst `rvp.I.rec)]
  | "rec-def" => save out #[`Init] #[ind `rvp.I [`rvp.I.mk] [`rvp.I], ctor `rvp.I.mk `rvp.I, defn `rvp.I.rec tru triv]
  -- the kinds that the replay does not send to the kernel
  | "unsafe-ind" => save out #[`Init] #[ind `rvp.I [`rvp.I.mk] [`rvp.I] (isUnsafe := true), ctor `rvp.I.mk `rvp.I]
  | "ctor-alone" => save out #[`Init] #[ctor `rvp.I.mk ``Nat]
  | "rec-alone" => save out #[`Init] #[.recInfo { name := `rvp.I.rec, levelParams := [], type := fls, all := [`rvp.I], numParams := 0, numIndices := 0, numMotives := 1, numMinors := 0, rules := [], k := false, isUnsafe := false }]
  | "quot" => save out #[`Init] #[.quotInfo { name := `rvp.q, levelParams := [], type := fls, kind := .type }]
  | "selfless" => save out #[`Init] #[ind `rvp.A [] [`rvp.B], ind `rvp.B [] [`rvp.B]]
  | "ctor-missing" => save out #[`Init] #[ind `rvp.I [`rvp.I.mk] [`rvp.I]]
  | "ctor-kind" => save out #[`Init] #[ind `rvp.I [`rvp.I.mk] [`rvp.I], defn `rvp.I.mk (mkConst `rvp.I) (mkConst `rvp.I.mk)]
  -- a proof of False from a constant that the replay does not add
  | "axiom-unsafe" => save out #[`Init] #[.axiomInfo { name := `rvp.ax, levelParams := [], type := fls, isUnsafe := true }, thm `rvp.bad fls (mkConst `rvp.ax)]
  | "partial-def" => save out #[`Init] #[.defnInfo { name := `rvp.p, levelParams := [], type := fls, value := mkConst `rvp.p, hints := .«opaque», safety := .«partial», all := [`rvp.p] }, thm `rvp.bad fls (mkConst `rvp.p)]
  -- terms that only the kernel refuses
  | "mvar" => save out #[`Init] #[thm `rvp.m tru (.mvar ⟨`m⟩)]
  | "fvar" => save out #[`Init] #[thm `rvp.f tru (.fvar ⟨`f⟩)]
  | "loose" => save out #[`Init] #[thm `rvp.l tru (.bvar 0)]
  | "levelmvar" => save out #[`Init] #[defn `rvp.lm (.sort (.succ (.mvar ⟨`u⟩))) (.sort (.mvar ⟨`u⟩))]
  | "typeintype" => save out #[`Init] #[defn `rvp.U (.sort (.succ .zero)) (.sort (.succ .zero))]
  -- imports
  | "cycle-a" => save out #[`Init, `Zb] #[]
  | "cycle-b" => save out #[`Init, `Za] #[]
  | "self" => save out #[`Init, `Za] #[]
  | "numimport" => save out #[`Init, .num `Za 1] #[]
  | "anonimport" => save out #[`Init, .anonymous] #[]
  | "dotdot" => save out #[`Init, .str (.str .anonymous "..") "Zb"] #[]
  | "module-flag" => save out #[`Init] #[thm `rvp.t tru triv] (isModule := true)
  -- controls: accepted
  | "empty" => save out #[`Init] #[]
  | "good" => save out #[`Init] #[thm `rvp.t tru triv]
  -- the honest file, read and written again (a control: this writer's files are accepted as Lean's are)
  | "again" =>
    let (data, _) ← readModuleData arg
    save out (data.imports.map (·.module)) data.constants
  -- the honest Funs, its function partial; the honest Tv, each theorem's proof replaced
  | "again-partial" =>
    let (data, _) ← readModuleData arg
    save out (data.imports.map (·.module)) <| data.constants.map fun
      | .defnInfo d => .defnInfo { d with safety := .«partial» }
      | c => c
  | "again-proof" =>
    let (data, _) ← readModuleData arg
    save out (data.imports.map (·.module)) <| data.constants.map fun
      | .thmInfo t => .thmInfo { t with value := triv }
      | c => c
  | _ => IO.eprintln s!"Plant.lean: unknown plant {kind}"; return false
  return true

partial def each (addComm lake : TheoremVal) : List String → IO Bool
  | kind :: out :: arg :: rest => do
    if ← write addComm lake kind out arg then each addComm lake rest else return false
  | [] => return true
  | _ => do IO.eprintln "Plant.lean: the arguments are not groups of three"; return false

def main (args : List String) : IO UInt32 := do
  searchPathRef.set [(← IO.appDir).parent.get! / "lib/lean"]
  let env ← importModules #[{ module := `Init }, { module := `Lake.Util.String }] {} (loadExts := false)
  let some (.thmInfo addComm) := env.find? ``Nat.add_comm | throw (IO.userError "Plant.lean: no Nat.add_comm")
  let some idx := env.getModuleIdx? `Lake.Util.String | throw (IO.userError "Plant.lean: no Lake.Util.String")
  let some lake := env.header.moduleData[idx.toNat]!.constants.findSome? fun
      | .thmInfo t => some t
      | _ => none
    | throw (IO.userError "Plant.lean: no theorem in Lake.Util.String")
  if args == ["--lake-name"] then
    IO.println lake.name
    return 0
  return if ← each addComm lake args then 0 else 2
