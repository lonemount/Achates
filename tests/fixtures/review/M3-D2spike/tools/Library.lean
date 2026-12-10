import Lean
import AchatesExec
import AchatesProof.SealedEquations

/-!
Review M3-D2spike: the shape of the trusted library after sealing, checked on the elaborated environment of `AchatesExec`
(every constant that one of its modules declares), beside `AchatesProof/Sealed.lean`, which looks at the definitions
directly under `Java` only.

1. Every `opaque` constant of the library is `Java.f.holder : Java.Sealed @Java.f.real` with the value `⟨@Java.f.real, _⟩`,
   and `Java.f` is `Java.Sealed.val _ _ Java.f.holder`: no opaque constant stands for anything but a sealed definition (an
   `opaque c : T` without a value computes `default` and the kernel knows nothing of it; the keyword check does not see it).
2. No axiom. Every theorem of the library is one of: `Java.f.csimp` of exactly the type `@Java.f = @Java.f.real` for a sealed
   `f`; `Java.Sealed.eq` (the projection); a proof the elaborator abstracted (`_proof_<n>`); a lemma Lean derives for an
   inductive type (`inj`, `injEq`, `sizeOf_spec`, `ofNat_ctorIdx`); a `Prop`-valued instance (`LawfulMonad`, `MonoBind`).
   So D7's "definitions only" keeps the reading it had on `main` (the instances and the derived lemmas were there), plus the
   one `csimp` theorem for each operation.
3. For every sealed `f`: the compiler's table maps `Java.f` to `Java.f.real`; and, on a ground application built from the
   binder types (`7#w`, `3#w`, `true`), the kernel does not reduce `Java.f args` to the normal form of `Java.f.real args`
   (nor to `Java.f.real args`), while it does reduce `Java.f.real args` to it: the property every operation is sealed for,
   checked on all of them and not on four (six since M4-T1e).
4. The count of sealed operations is printed with the summary (36 at the spike, 77 at M3-T2, 87 at M4-T1e, 116 at M5-T2b, 130 at
   M6-T2b); the sealed
   set must include every `_root_.Java.<name>` and `_root_.Jdk.<Class>.<name>` the emitter writes (`run.sh` compares it with the goldens).
5. Since M5-T2b (the JDK models, `docs/naming.md`, "JDK models (M5)"): a holder is in `Java` or exactly in one of the five namespaces
   `Jdk.Arrays`, `Jdk.Integer`, `Jdk.Long`, `Jdk.Math`, `Jdk.System`, and a `Jdk.<Class>` holder is declared by the module
   `AchatesExec.Jdk.<Class>` (one module per class, PLAN §5). Every constant under `Jdk` is a sealed model `Jdk.<Class>.f`, one of
   its companions `.real`, `.holder`, `.csimp`, or a name Lean makes below one of them (`_proof_<n>`, `match_<n>`, `_sparseCasesOn_<n>`):
   no plain definition sits in the namespace that generated code calls (the plumbing is in `JArray`, as for the arrays of M3). The
   elaborator's `reduce` of `Jdk.Integer.numberOfTrailingZeros.real 7#32` (`BitVec.ctz`, a reversal bit by bit) recurses deeper
   than the default `maxRecDepth` of 512; the check runs under 4096 (1024 suffices on the pinned toolchain), a limit of the
   elaborator's recursion and not a comparison.
6. Since M6-T2b's reviewer step (`docs/naming.md`, "Unsigned boundaries and external rows (M6)"; PLAN §5's `AchatesExec/Jdk/Kotlin.lean`):
   the namespaces are six, M5's five classes and `Jdk.Kotlin`, whose module is `AchatesExec.Jdk.Kotlin`. Its seven models, and the
   seven new ones of `Jdk.Integer` and `Jdk.Long`, are held to every rule above, as the 29 of M5 are: nothing else changes.
-/

open Lean Meta Elab Term

/-- A name Lean makes for an inductive type or a proof it abstracts: a component that starts with `_` (`_proof_<n>`,
`_sizeOf_<n>_eq`), the course-of-values recursors (`brecOn`, `below`, `binductionOn`) and the derived lemmas. -/
private def isGenerated (n : Name) : Bool :=
  n.components.any (fun c => let s := c.toString; s.startsWith "_" || s.startsWith "brecOn" || s.startsWith "below" || s.startsWith "binductionOn")
  || (match n with
      | .str _ s => s ∈ ["inj", "injEq", "sizeOf_spec", "ofNat_ctorIdx", "noConfusion", "noConfusionType"]
      | _ => false)

private def kernelEq (env : Environment) (a b : Expr) : MetaM Bool := do
  match Kernel.isDefEq env {} a b with
  | .ok r => pure r
  | .error e => throwError "kernel: {e.toMessageData (← getOptions)}"

/-- A ground element of an element type, the `k`-th of an array: `k#w` for bit vectors (so the elements differ and a load
can be told from its neighbours), `true` for even `k`, an array of three elements for a `JArray` (a row of an array of arrays)
and, for a reference (`Option`), `some` of that for even `k` and `none` for odd (a `null` row). -/
private partial def groundElem (ty : Expr) (k : Nat) : MetaM Expr := do
  let ty ← whnfR ty
  if ty.isConstOf ``Bool then return toExpr (k % 2 == 0)
  if ty.isConstOf ``Nat then return mkNatLit k
  if ty.isAppOfArity ``BitVec 1 then
    let w ← whnf ty.appArg!
    return mkApp2 (mkConst ``BitVec.ofNat) w (mkNatLit k)
  if ty.isAppOfArity ``Option 1 then
    let inner := ty.appArg!
    if k % 2 == 0 then return (← mkSome inner (← groundElem inner k))
    else return (← mkNone inner)
  if ty.isAppOfArity ``Subtype 2 then return ← groundArray ty 3 k
  throwError "no ground element for the type {ty}"
where
  /-- A `JArray` (a `Subtype` over `List X` after `whnfR`) of `n` elements, `groundElem X (k + j)` for `j < n`, with the
  bound proved by `decide`. -/
  groundArray (ty : Expr) (n k : Nat) : MetaM Expr := do
    let args := ty.getAppArgs
    let listTy ← whnfR args[0]!
    unless listTy.isAppOfArity ``List 1 do throwError "a Subtype binder that is not over a List: {ty}"
    let elemTy := listTy.appArg!
    let u ← getDecLevel elemTy
    let mut l := mkApp (mkConst ``List.nil [u]) elemTy
    for j in (List.range n).reverse do
      l := mkApp3 (mkConst ``List.cons [u]) elemTy (← groundElem elemTy (k + j)) l
    let prop := (mkApp args[1]! l).headBeta
    let proof ← mkDecideProof prop
    return mkApp4 (mkConst ``Subtype.mk [u]) listTy args[1]! l proof

/-- A ground argument for a binder type: `7#w` then `3#w` for bit vectors, `true` for `Bool`, `32` for `Nat`; since M3-T2
(the arrays): `JInt` for a type binder (`{α : Type}` of `aaload`, `checkNonnull`, …), `some` of a ground array for a reference
(`JArrayRef T`: an `Option` after `whnfR`), an array of eight elements for a `JArray` (so the indices 7 and 3 are in range and
the load reads a distinct element), `some 7#w` for an `Option` of a scalar (`checkNonnull`, `isnull`), and `[3#32]` for the
counts `rest : List JInt` of `multianewarray` (so `multianewarrayT 7 [3]` makes 7 rows of 3). Since M4-T1e (the fields): a
**function** for a binder of a function type, the projection `f : C → α` and the update `set : C → α → C` of a field: a lambda
over the binder's own arguments whose body is the last argument of the result's type when there is one (`fun c => c` for
`JInt → JInt`, `fun c v => v` for `JInt → JInt → JInt`), else the ground argument of the result type (`fun c => true` for
`JInt → Bool`, `fun c v => c` for `JInt → Bool → JInt`); the type binders `{C α : Type}` are `JInt` as before, so the object of
`getfield (some 7#32) (fun c => c)` is the scalar 7 and the kernel's answer for `.real` is `ok 7`. -/
private partial def groundArg (ty : Expr) (i : Nat) : MetaM Expr := do
  let ty ← whnfR ty
  if ty.isSort then return mkConst ``JInt
  if ty.isForall then
    return ← forallTelescope ty fun xs body => do
      let mut r? : Option Expr := none
      for x in xs do
        if ← isDefEq (← inferType x) body then r? := some x
      let r ← match r? with
        | some x => pure x
        | none => groundArg body i
      mkLambdaFVars xs r
  if ty.isConstOf ``Bool then return mkConst ``Bool.true
  if ty.isConstOf ``Nat then return mkNatLit 32
  if ty.isAppOfArity ``BitVec 1 then
    let w ← whnf ty.appArg!
    return mkApp2 (mkConst ``BitVec.ofNat) w (mkNatLit (if i == 0 then 7 else 3))
  if ty.isAppOfArity ``Option 1 then
    let inner ← whnfR ty.appArg!
    if inner.isAppOfArity ``Subtype 2 then return ← mkSome ty.appArg! (← groundElem.groundArray inner 8 0)
    return ← mkSome ty.appArg! (← groundArg inner i)
  if ty.isAppOfArity ``Subtype 2 then return ← groundElem.groundArray ty 8 0
  if ty.isAppOfArity ``List 1 then
    let elemTy := ty.appArg!
    let u ← getDecLevel elemTy
    return mkApp3 (mkConst ``List.cons [u]) elemTy (← groundArg elemTy 1) (mkApp (mkConst ``List.nil [u]) elemTy)
  throwError "no ground argument for the binder type {ty}"

/-- The namespaces of `docs/naming.md`'s JDK tables, one namespace `Jdk.<Class>` and one module `AchatesExec.Jdk.<Class>` each: the
five classes of "JDK models (M5)" and, since M6-T2b, `Kotlin` ("Unsigned boundaries and external rows (M6)": the seven K rows). -/
private def jdkClasses : List String := ["Arrays", "Integer", "Long", "Math", "System", "Kotlin"]

/-- A name under `Jdk` that a sealed model accounts for: `Jdk.<Class>.f` itself, `.real`, `.holder`, `.csimp`, or a name Lean makes
below one of those three (`_proof_<n>`, `match_<n>`, `_sparseCasesOn_<n>`); `f` must have a holder (checked by the caller). -/
private def jdkModelPart (env : Environment) (n : Name) : Option String :=
  match n.components with
  | [`Jdk, .str .anonymous c, .str .anonymous f] =>
      if c ∈ jdkClasses then if (env.find? (`Jdk ++ .mkSimple c ++ .mkSimple f ++ `holder)).isSome then none else some "no holder"
      else some s!"not one of the six namespaces"
  | `Jdk :: .str .anonymous c :: .str .anonymous f :: comp :: rest =>
      if !(c ∈ jdkClasses) then some "not one of the six namespaces"
      else if !(env.find? (`Jdk ++ .mkSimple c ++ .mkSimple f ++ `holder)).isSome then some "below a name that has no holder"
      else if !(comp == `real || comp == `holder || comp == `csimp) then some s!"below Jdk.{c}.{f}, not one of real, holder, csimp"
      else if rest.all (fun r => let t := r.toString; t.startsWith "_" || t.startsWith "match_") then none
      else some "a name below a companion that Lean does not make"
  | _ => some "not of the form Jdk.<Class>.<f>"

private def checkLibrary : MetaM Unit := do
  let env ← getEnv
  let mut bad : Array String := #[]
  let mut holders : Array Name := #[]
  let mut thms := 0
  let mut opaques := 0
  -- the constants of the AchatesExec modules, from each module's own list (M3-capfix: a fold over every constant of the
  -- environment, Lean's included, cost 7 CPU seconds for the same set)
  let mut names : Array Name := #[]
  for i in [:env.header.moduleNames.size] do
    if (`AchatesExec).isPrefixOf env.header.moduleNames[i]! then
      names := names ++ env.header.moduleData[i]!.constNames
  for n in names.qsort Name.lt do
    let some ci := env.find? n | bad := bad.push s!"{n}: listed by its module but not in the environment"; continue
    -- 5. nothing under `Jdk` but the sealed models and their companions
    if (`Jdk).isPrefixOf n then
      if let some why := jdkModelPart env n then bad := bad.push s!"{n}: a constant under Jdk that is no sealed model's part: {why}"
    match ci with
    | .axiomInfo _ => bad := bad.push s!"{n}: an axiom in the library"
    | .quotInfo _ => bad := bad.push s!"{n}: a quotient primitive in the library"
    | .opaqueInfo o =>
        opaques := opaques + 1
        let .str f "holder" := n | bad := bad.push s!"{n}: an opaque constant that is not a holder"; continue
        let real := Name.mkStr f "real"
        -- the type is `Java.Sealed @f.real`
        let okType := o.type.isAppOfArity ``Java.Sealed 2 && o.type.appArg!.isConstOf real
        unless okType do bad := bad.push s!"{n}: its type is not Java.Sealed @{real}: {o.type}"
        -- the value is `Java.Sealed.mk _ _ @f.real _`
        let v := o.value
        unless v.isAppOfArity ``Java.Sealed.mk 4 && (v.getAppArgs[2]!).isConstOf real do
          bad := bad.push s!"{n}: its value is not ⟨@{real}, _⟩: {v}"
        -- `Java` (any depth, as before M5) or exactly `Jdk.<Class>.f` for the six namespaces, declared by `AchatesExec.Jdk.<Class>`
        match f with
        | .str (.str (.str .anonymous "Jdk") c) _ =>
            unless c ∈ jdkClasses do bad := bad.push s!"{n}: a holder in Jdk.{c}, not one of the six namespaces of docs/naming.md"
            let m := (env.getModuleIdxFor? n).map (fun i => env.header.moduleNames[i.toNat]!)
            unless m == some (Name.mkStr `AchatesExec.Jdk c) do bad := bad.push s!"{n}: declared by {m}, not AchatesExec.Jdk.{c}"
        | _ => unless (`Java).isPrefixOf f do bad := bad.push s!"{n}: a holder outside the Java namespace and the six Jdk.<Class> namespaces"
        unless o.isUnsafe == false do bad := bad.push s!"{n}: unsafe"
        -- f is the holder's val
        match env.find? f with
        | some (.defnInfo d) =>
            unless d.value.isAppOfArity ``Java.Sealed.val 3 && (d.value.getAppArgs[2]!).isConstOf n do
              bad := bad.push s!"{f}: not Java.Sealed.val _ _ {n}: {d.value}"
        | _ => bad := bad.push s!"{f}: not a definition"
        holders := holders.push f
    | .thmInfo t =>
        thms := thms + 1
        if n == ``Java.Sealed.eq || isGenerated n then continue
        if ← isInstance n then continue
        let .str f "csimp" := n | bad := bad.push s!"{n}: a theorem of the library that is not a csimp theorem"; continue
        let real := Name.mkStr f "real"
        -- exactly `@f = @f.real`
        match t.type.eq? with
        | some (_, lhs, rhs) =>
            unless lhs.isConstOf f && rhs.isConstOf real do bad := bad.push s!"{n}: not @{f} = @{real}: {t.type}"
        | none => bad := bad.push s!"{n}: not an equation: {t.type}"
        unless (env.find? (Name.mkStr f "holder")).isSome do bad := bad.push s!"{n}: a csimp theorem without a holder"
    | _ => pure ()
  -- 3. the table and the kernel, for every holder
  for f in holders.qsort Name.lt do
    let real := Name.mkStr f "real"
    unless ((Compiler.CSimp.ext.getState env).map.find? f).any (·.toDeclName == real) do
      bad := bad.push s!"{f}: the compiler's table does not map it to {real}"
    let some ci := env.find? real | continue
    let args ← forallTelescopeReducing ci.type fun xs _ => do
      let mut out : Array Expr := #[]
      let mut i := 0
      for x in xs do
        let ty ← inferType x
        -- `BitVec w` with `w` a bound variable: the earlier argument was `32`
        let ty := ty.replaceFVars (xs.extract 0 out.size) out
        out := out.push (← groundArg ty i)
        if (← whnfR ty).isAppOfArity ``BitVec 1 then i := i + 1
      pure out
    let sealedApp := mkAppN (mkConst f) args
    let realApp := mkAppN (mkConst real) args
    let nf ← reduce realApp
    if nf.getAppFn.isConstOf real then bad := bad.push s!"{real}: the elaborator does not reduce {realApp}"
    if ← kernelEq env sealedApp nf then bad := bad.push s!"{f}: the kernel reduces {sealedApp} to {nf}"
    if ← kernelEq env sealedApp realApp then bad := bad.push s!"{f}: the kernel sees {sealedApp} and {realApp} as equal"
    unless ← kernelEq env realApp nf do bad := bad.push s!"{real}: the kernel does not reduce {realApp} to {nf}"
    -- the kernel's whnf of the sealed application stops at the holder
    match Kernel.whnf env {} sealedApp with
    | .ok w =>
        let head := w.getAppFn
        let stuck := match head with
          | .proj ``Java.Sealed 0 (.const h _) => h == Name.mkStr f "holder"
          | .const ``Java.Sealed.val _ => (w.getAppArgs[2]!).isConstOf (Name.mkStr f "holder")
          | _ => false
        unless stuck do bad := bad.push s!"{f}: the kernel's whnf of {sealedApp} is {w}, not stuck on the holder"
    | .error e => bad := bad.push s!"{f}: kernel whnf: {← (e.toMessageData (← getOptions)).toString}"
    -- the equation exists in AchatesProof and is stated on f with real's body
    let eqn := f.appendAfter "_def"
    unless (env.find? eqn).any (·.isTheorem) do bad := bad.push s!"{f}: no {eqn}"
  unless bad.isEmpty do throwError "M3-D2spike Library: {bad.size} problem(s):\n{"\n".intercalate bad.toList}"
  IO.println s!"M3-D2spike Library: ok, {holders.size} sealed operations, {opaques} opaque constants, {thms} theorems in the library"
  for f in holders.qsort Name.lt do IO.println s!"sealed {f}"

set_option maxRecDepth 4096 in
#eval checkLibrary
