-- Reviewer witness for M12-T9 step 0, round 2 (NOT an achates-fixture: a tool run by run.sh).
-- Usage: lean --run Round2.lean <the checkout's library build> <a package build directory>
-- The package directory holds ForgeP.olean (tools/ForgeP.lean) and EscTv.olean, which run.sh
-- compiles from the two-line source
--     import Lean.«<the package directory>/ForgeP»
--     def W.{u} : Type u := ForgeP.U.{0}
-- It prints one line per fact; run.sh reads them. `rebuild` copies a term through the toolchain's
-- constructors, as the design's decoder is to build every constant of a package (note, 11.2): it
-- stands for a decoded constant. A constant that is not rebuilt is as `importModules` maps it.
import Lean
import Lean.Replay
open Lean

def rebuildL : Level → Level
  | .zero => .zero | .succ l => .succ (rebuildL l) | .max a b => .max (rebuildL a) (rebuildL b)
  | .imax a b => .imax (rebuildL a) (rebuildL b) | .param n => .param n | .mvar m => .mvar m
def rebuildE : Expr → Expr
  | .sort l => .sort (rebuildL l) | .const n ls => .const n (ls.map rebuildL)
  | .app f a => .app (rebuildE f) (rebuildE a) | .lam n t b bi => .lam n (rebuildE t) (rebuildE b) bi
  | .forallE n t b bi => .forallE n (rebuildE t) (rebuildE b) bi
  | .letE n t v b nd => .letE n (rebuildE t) (rebuildE v) (rebuildE b) nd
  | .mdata d e => .mdata d (rebuildE e) | .proj s i e => .proj s i (rebuildE e) | e => e
def rebuildDef (d : DefinitionVal) : ConstantInfo := .defnInfo
  { name := d.name, levelParams := d.levelParams, type := rebuildE d.type, value := rebuildE d.value,
    hints := d.hints, safety := d.safety, all := d.all }

def replayOnto (base : Kernel.Environment) (n : Std.HashMap Name ConstantInfo) :
    IO (Except String Kernel.Environment) := do
  try return .ok (← base.replay n) catch e => return .error (toString e)
def verdict : Except String Kernel.Environment → String
  | .ok _ => "ACCEPTED" | .error _ => "REFUSED"

/-- The entry of `sp` that the toolchain's rule gives a module (`Lean/Util/Path.lean`, `findWithExt`):
the first one that holds the module's root. -/
def rootEntry (sp : SearchPath) (m : Name) : IO (Option System.FilePath) := do
  let pkg := m.getRoot.toString (escape := false)
  sp.findM? fun p => (p / pkg).isDir <||> ((p / pkg).addExtension "olean").pathExists

def under (f dir : System.FilePath) : IO Bool := do
  return (← IO.FS.realPath f).toString.startsWith ((← IO.FS.realPath dir).toString ++ "/")

def main (args : List String) : IO UInt32 := do
  let [checkout, pkg] := args | do IO.eprintln "usage: Round2 <checkout build> <package build>"; return 2
  let sys ← getBuiltinSearchPath (← findSysroot)
  let sl : SearchPath := sys ++ [System.FilePath.mk checkout]   -- the design's SL
  searchPathRef.set sl
  let L ← importModules #[{ module := `AchatesProof }] {} (loadExts := false)
  let Lk := L.toKernelEnv

  -- F2. The compiled package module's own import list names a module whose root is `Lean`.
  let (tv, _) ← readModuleData (System.FilePath.mk pkg / "EscTv.olean")
  let some esc := (tv.imports.map (·.module)).find? (fun m => m.getRoot == `Lean && m != `Lean)
    | do IO.println "F2 import: ABSENT"; return 1
  IO.println s!"F2 import: root {esc.getRoot}, {esc.components.length} components"
  let lean := Name.mkSimple "Lean"
  let up := (((← IO.FS.realPath sys.head!).toString.splitOn "/").drop 1).foldl
    (fun (n : Name) _ => Name.str n "..") lean
  let forms : List (String × Name) :=
    [("abs", esc), ("absroot", Name.str (Name.mkSimple pkg) "ForgeP"),
     ("dots", Name.str (Name.str up "..") ((pkg.drop 1).toString ++ "/ForgeP"))]
  for (tag, m) in forms do
    let entry? ← rootEntry sl m
    let side := match entry? with
      | some e => if sys.contains e then "toolchain" else "checkout"
      | none => "none"
    let some f ← SearchPath.findWithExt sl "olean" m | do IO.println s!"F2 form {tag}: NOT-FOUND"; return 1
    let inEntry ← match entry? with | some e => under f e | none => pure false
    IO.println s!"F2 form {tag}: root-entry {side}; file-under-that-entry {inEntry}; file-in-package {← under f (System.FilePath.mk pkg)}"
  -- The base import of that name, under SL, as 11.4 imports a module that resolves to the toolchain.
  let E ← importModules #[{ module := `AchatesProof }, { module := esc }] {} (loadExts := false)
  let baseBeyondL : Std.HashMap Name ConstantInfo :=
    E.constants.map₁.fold (fun acc k ci => if L.contains k then acc else acc.insert k ci) {}
  let some (.defnInfo u) := baseBeyondL[`ForgeP.U]? | do IO.println "F2 forged constant: ABSENT"; return 1
  IO.println s!"F2 forged-word-kept: {!u.type.hasLevelParam && (rebuildE u.type).hasLevelParam}"
  let some (.defnInfo w0) := tv.constants.find? (·.name == `W) | do IO.println "F2 W: ABSENT"; return 1
  let w := rebuildDef w0                                  -- the package's own module: decoded
  IO.println s!"F2 replay (ForgeP a base module, W decoded): {verdict (← replayOnto Lk (baseBeyondL.insert `W w))}"
  IO.println s!"F2 control (ForgeP decoded, W decoded): {verdict (← replayOnto Lk ((baseBeyondL.insert `ForgeP.U (rebuildDef u)).insert `W w))}"

  -- F3. The same file seen as the suite mode sees a file of the checkout's build (decoded) and as the
  -- package mode's L holds it (imported).
  let alone : Std.HashMap Name ConstantInfo := ({} : Std.HashMap Name ConstantInfo).insert `ForgeP.U (rebuildDef u)
  IO.println s!"F3 suite-mode view (the file decoded, replayed): {verdict (← replayOnto Lk alone)}"
  IO.println s!"F3 imported word equals decoded word: {u.type.data == (rebuildE u.type).data}"

  -- F4. A `quotInfo` of any name and type: the replay returns, and its result lacks the constant.
  let q : ConstantInfo := .quotInfo { name := `Fake.q, levelParams := [], type := .const `False [], kind := .type }
  match ← replayOnto Lk (({} : Std.HashMap Name ConstantInfo).insert `Fake.q q) with
  | .ok r => IO.println s!"F4 quotInfo Fake.q : False: ACCEPTED; in R: {(r.find? `Fake.q).isSome}"
  | .error e => IO.println s!"F4 quotInfo Fake.q : False: REFUSED {(e.replace "\n" " ").take 80}"

  -- An inductive that its own `all` does not name: its block is added, it is not (either orientation).
  let ind (n : Name) (all : List Name) : ConstantInfo := .inductInfo
    { name := n, levelParams := [], type := .sort (.succ .zero), numParams := 0, numIndices := 0, all := all,
      ctors := [], numNested := 0, isRec := false, isUnsafe := false, isReflexive := false }
  let mut dropped := false
  for (a, b) in [(`Rv9.A, `Rv9.B), (`Rv9.B, `Rv9.A)] do
    let n := (({} : Std.HashMap Name ConstantInfo).insert a (ind a [b])).insert b (ind b [b])
    if let .ok r ← replayOnto Lk n then
      if (r.find? a).isNone && (r.find? b).isSome then dropped := true
  IO.println s!"F4 inductive absent from its own all: ACCEPTED and not in R: {dropped}"

  -- F5. Names that two modules of the checkout's library build both declare.
  let mut seen : Std.HashMap Name ConstantInfo := {}
  let mut dups := 0
  let mut same := 0
  let mut sameValue := 0
  for m in L.header.moduleNames, d in L.header.moduleData do
    let f ← findOLean m
    if ← under f (System.FilePath.mk checkout) then
      for c in d.constants do
        match seen[c.name]? with
        | some c0 =>
          dups := dups + 1
          let thm := match c, c0 with | .thmInfo _, .thmInfo _ => true | _, _ => false
          -- Round 3: round 2 compared `c.value?`, which is `none` for a theorem unless `allowOpaque` is set, so
          -- its "equal value" was vacuous. The statement (level parameters and type) is what every copy shares.
          if thm && c.levelParams == c0.levelParams && c.type == c0.type then
            same := same + 1
            if c.value? (allowOpaque := true) == c0.value? (allowOpaque := true) then sameValue := sameValue + 1
        | none => seen := seen.insert c.name c
  IO.println s!"F5 copies beyond the first of a name that two checkout modules of L declare: {dups}; theorems with equal level parameters and type: {same}; of those, with a value equal to the first copy's: {sameValue}"

  -- F6. A module compiled under build/ (the self-tests' plants) is not on SL.
  IO.println s!"F6 module of the package directory found under SL: {(← SearchPath.findWithExt sl "olean" `ForgeP).isSome}"

  -- F7. A refused declaration whose name holds a line break: the replay's message carries the line.
  let bad : Name := Name.str .anonymous "x\nok\tdemo.M#m()I"
  let d : ConstantInfo := .defnInfo
    { name := bad, levelParams := [], type := .sort (.succ .zero),
      value := .const `Nat.zero [], hints := .abbrev, safety := .safe, all := [bad] }
  match ← replayOnto Lk (({} : Std.HashMap Name ConstantInfo).insert bad d) with
  | .ok _ => IO.println "F7 line in the message: ACCEPTED?"
  | .error e =>
    let injected := (e.splitOn "\n").any (·.startsWith "ok\tdemo.M#m()I")
    IO.println s!"F7 a line of the replay's message is an ok line for a method: {injected}"
  return 0
