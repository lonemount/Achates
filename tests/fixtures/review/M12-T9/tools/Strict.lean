import AchatesProof.TvCheck.Decode
/-! Reviewer tool (M12-T9, the build's review): the product's decoder (`OLean.readModule`) against the
toolchain's own reader (`readModuleData`) on the same file, field by field. Expressions are compared with
`Expr.equal` (binder names and binder information included), after each `mdata` node's map is written into
the term as a string so that `Expr.equal` sees it; every other field with `==` on its own type. The builder's
probe (`docs/notes/m12-t9-build/decode-equals-import.lean`) compares with `==` on `ConstantInfo`, which
ignores binder names and binder information. A helper: it prints, `run.sh` judges. Usage:
  Strict.lean <file.olean>...            the comparison; `DIFFER …` lines, then the summary line
  Strict.lean --stored <file.olean>...   the decoder alone, with the suite mode's comparison of stored fields
                                         (`readModule bytes true`): `<the file's directory>⇥refused⇥<reason>` or `…⇥accepted` -/
open Lean AchatesProof.TvCheck

def dv : DataValue → String
  | .ofString s => s!"S{s.quote}" | .ofBool b => s!"B{b}" | .ofName n => s!"N{repr n}"
  | .ofNat n => s!"n{n}" | .ofInt i => s!"i{i}" | .ofSyntax s => s!"X{repr s}"

partial def enc (e : Expr) : Expr :=
  e.replace fun
    | .mdata d b => some (mkApp2 (mkConst `«mdata») (mkStrLit (toString (d.entries.map fun (n, v) => s!"{repr n}={dv v}"))) (enc b))
    | _ => none

def eqE (a b : Expr) : Bool := Expr.equal (enc a) (enc b)
def eqV (a b : ConstantVal) : Bool := a.name == b.name && a.levelParams == b.levelParams && eqE a.type b.type

def eqC : ConstantInfo → ConstantInfo → Bool
  | .axiomInfo a, .axiomInfo b => eqV a.toConstantVal b.toConstantVal && a.isUnsafe == b.isUnsafe
  | .defnInfo a, .defnInfo b => eqV a.toConstantVal b.toConstantVal && eqE a.value b.value && a.hints == b.hints &&
      a.safety == b.safety && a.all == b.all
  | .thmInfo a, .thmInfo b => eqV a.toConstantVal b.toConstantVal && eqE a.value b.value && a.all == b.all
  | .opaqueInfo a, .opaqueInfo b => eqV a.toConstantVal b.toConstantVal && eqE a.value b.value && a.isUnsafe == b.isUnsafe && a.all == b.all
  | .quotInfo a, .quotInfo b => eqV a.toConstantVal b.toConstantVal && (match a.kind, b.kind with
      | .type, .type | .ctor, .ctor | .lift, .lift | .ind, .ind => true | _, _ => false)
  | .inductInfo a, .inductInfo b => eqV a.toConstantVal b.toConstantVal && a.numParams == b.numParams && a.numIndices == b.numIndices &&
      a.all == b.all && a.ctors == b.ctors && a.numNested == b.numNested && a.isRec == b.isRec && a.isUnsafe == b.isUnsafe &&
      a.isReflexive == b.isReflexive
  | .ctorInfo a, .ctorInfo b => eqV a.toConstantVal b.toConstantVal && a.induct == b.induct && a.cidx == b.cidx &&
      a.numParams == b.numParams && a.numFields == b.numFields && a.isUnsafe == b.isUnsafe
  | .recInfo a, .recInfo b => eqV a.toConstantVal b.toConstantVal && a.all == b.all && a.numParams == b.numParams &&
      a.numIndices == b.numIndices && a.numMotives == b.numMotives && a.numMinors == b.numMinors && a.k == b.k &&
      a.isUnsafe == b.isUnsafe && a.rules.length == b.rules.length &&
      (a.rules.zip b.rules).all fun (x, y) => x.ctor == y.ctor && x.nfields == y.nfields && eqE x.rhs y.rhs
  | _, _ => false

def stored (files : List String) : IO UInt32 := do
  for file in files do
    let dir := ((System.FilePath.mk file).parent.bind (·.fileName)).getD file
    match OLean.readModule (← IO.FS.readBinFile file) true with
    | .ok _ => IO.println s!"{dir}\taccepted"
    | .error e => IO.println s!"{dir}\trefused\t{e}"
  return 0

def main (args : List String) : IO UInt32 := do
  if args.head? == some "--stored" then return ← stored args.tail!
  let mut bad := 0
  let mut files := 0
  let mut constants := 0
  let mut binders := 0
  for file in args do
    let (data, _) ← readModuleData file
    match OLean.readModule (← IO.FS.readBinFile file) true with
    | .error e => IO.println s!"DIFFER {file}: the decoder refuses: {e}"; bad := bad + 1
    | .ok m =>
      let imports := m.imports.size == data.imports.size && (m.imports.zip data.imports).all fun (a, b) =>
        a.module == b.module && a.importAll == b.importAll && a.isExported == b.isExported && a.isMeta == b.isMeta
      unless imports do IO.println s!"DIFFER {file}: imports"; bad := bad + 1
      unless m.constants.size == data.constants.size do IO.println s!"DIFFER {file}: {m.constants.size} constants, the toolchain reads {data.constants.size}"; bad := bad + 1
      for a in m.constants, b in data.constants do
        unless eqC a b do IO.println s!"DIFFER {file}: {b.name}"; bad := bad + 1
        -- the control: the comparison sees a changed binder (a count of the binders it would tell apart)
        if (b.type.find? fun e => e.isForall || e.isLambda).isSome then binders := binders + 1
      files := files + 1
      constants := constants + data.constants.size
  -- the comparison must tell apart what `==` does not: binder information and an mdata's map
  let x := Expr.lam `x (mkConst ``Nat) (.bvar 0) .default
  let y := Expr.lam `x (mkConst ``Nat) (.bvar 0) .implicit
  let z := Expr.lam `y (mkConst ``Nat) (.bvar 0) .default
  let m1 := Expr.mdata (KVMap.empty.insert `a (.ofInt (-1))) x
  let m2 := Expr.mdata (KVMap.empty.insert `a (.ofInt 1)) x
  let control := x == y && !eqE x y && !eqE x z && !eqE m1 m2 && eqE m1 m1
  unless control do IO.println "DIFFER the control: the comparison does not tell a binder or an mdata map apart"; bad := bad + 1
  IO.println s!"strict: {files} files, {constants} constants, {binders} with a binder in the type, {bad} differ"
  return if bad == 0 then 0 else 1
