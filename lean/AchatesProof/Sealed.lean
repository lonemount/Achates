import Lean
import AchatesExec
import AchatesProof.SealedEquations

/-!
# The sealed primitives (`AchatesExec/Java/Sealed.lean`)

Every operation of `Java` or a `Jdk.<Class>` namespace is declared with `sealed def`, so that Lean's kernel cannot
unfold an application of it (a `partial_fixpoint` proof makes the kernel reduce the first argument of
a bind, and a primitive that it can open costs time and memory without bound: `docs/notes/d2-spike.md`).
This file checks, on the elaborated environment of `AchatesExec`, what the library promises about them:

1. every definition `Java.f` or `Jdk.<Class>.f` directly in its model namespace has a holder
   (an `opaque` constant), its real definition `Java.f.real`, its equation `Java.f_def` and its
   `csimp` theorem `Java.f.csimp`; a new operation that is written with a plain `def` fails here;
2. `Java.f` itself is `Sealed.val` of its holder, so the kernel's reduction of it stops there;
3. the equation and the `csimp` theorem depend on no global assumption that the real definition does not
   already depend on (`collectAxioms`: the sealing adds none);
4. the compiler replaces `Java.f` by `Java.f.real` (`Compiler.CSimp.ext`), so a model runs the real
   definition and not a call through the holder;
5. the kernel itself does not reduce a ground application of a sealed operation and does reduce the
   same application of the real definition (`Kernel.isDefEq`), which is the property that the
   operations are sealed for: ten probes, including an overlapping JDK arraycopy that tests ranges;
6. every `opaque` constant of the library (a constant of a module of `AchatesExec`, in any namespace)
   is a holder: `Java.f.holder : Java.Sealed @Java.f.real` with the value `⟨@Java.f.real, _⟩`, and the
   `Java.f` it belongs to is `Sealed.val` of it. An `opaque Java.f : T` that has no value (it computes
   `default`, and the kernel knows nothing of it) passes the first five checks, because they start from
   the definitions of the namespace and an `opaque` constant is not one; this one starts from the
   constants. (`partial def` also makes an `opaque` constant, so it fails here too.) The same scan fails
   on an axiom of the library.

The operations are directly in `Java` (the arrays of M3 included: `Java.iaload`, `Java.newarrayI`, …, and
the fields of M4: `Java.getfield`, `Java.putfieldB`, …); the plumbing they call (`JArray.loadElem`,
`JField.loadField` …) is not an operation, and the emitter never writes it. The count of the operations
is pinned below: an operation that disappears from the namespace is a change to the runtime, and the line
changes with it. M5 adds 29 models directly in `Jdk.Arrays`, `Jdk.Integer`, `Jdk.Long`, `Jdk.Math` and `Jdk.System`.
The scan includes definitions in every `Jdk.<Class>` namespace; the generic list helpers in `JArray`
are plumbing, and their public model callers are sealed. M6 adds seven unsigned
models in `Jdk.Integer` and `Jdk.Long`, and seven scalar models in `Jdk.Kotlin`.
-/

open Lean Meta Elab Term

/-- The operations of the `Java` and `Jdk.<Class>` namespaces that are definitions of the library itself. -/
private def runtimeOperations (env : Environment) : Array Name :=
  env.constants.fold (init := #[]) fun acc n info =>
    match n, info with
    | .str ns _, .defnInfo _ =>
        let modelNamespace := match ns with
          | .str (.str .anonymous "Jdk") _ => true
          | _ => ns == `Java
        if modelNamespace then acc.push n else acc
    | _, _ => acc

private def kernelEq (env : Environment) (a b : Expr) : MetaM Bool := do
  match Kernel.isDefEq env {} a b with
  | .ok r => pure r
  | .error e => throwError "kernel: {e.toMessageData (← getOptions)}"

private def elabClosed (stx : TermElabM Term) : MetaM Expr :=
  (do
    let t ← stx
    let e ← elabTerm t none
    synthesizeSyntheticMVarsNoPostponing
    instantiateMVars e : TermElabM Expr).run'

/-- Checks 1 to 4 for every operation; returns the number checked. -/
private def checkSealed : MetaM Nat := do
  let env ← getEnv
  let ops := runtimeOperations env
  let mut bad : Array String := #[]
  for n in ops do
    let holder := Name.mkStr n "holder"
    let real := Name.mkStr n "real"
    let eqn := n.appendAfter "_def"
    let csimp := Name.mkStr n "csimp"
    unless (env.find? holder).any (fun | .opaqueInfo _ => true | _ => false) do bad := bad.push s!"{n}: no opaque holder"
    unless (env.find? real).any (·.isDefinition) do bad := bad.push s!"{n}: no real definition"
    unless (env.find? eqn).any (·.isTheorem) do bad := bad.push s!"{n}: no equation theorem"
    unless (env.find? csimp).any (·.isTheorem) do bad := bad.push s!"{n}: no csimp theorem"
    match env.find? n with
    | some (.defnInfo d) =>
        unless d.value.getAppFn.isConstOf ``Java.Sealed.val && d.value.getAppArgs.back!.isConstOf holder do
          bad := bad.push s!"{n}: not the value of its holder"
    | _ => pure ()
    if (env.find? real).isSome then
      let base ← collectAxioms real
      for thm in [eqn, csimp] do
        if (env.find? thm).isSome then
          let axs ← collectAxioms thm
          unless axs.all base.contains do bad := bad.push s!"{thm}: depends on {axs}, more than {real}: {base}"
    unless ((Compiler.CSimp.ext.getState env).map.find? n).any (·.toDeclName == real) do
      bad := bad.push s!"{n}: the compiler does not replace it by {real}"
  unless bad.isEmpty do
    throwError "sealed primitives: {bad.size} problem(s):\n{"\n".intercalate bad.toList}"
  pure ops.size

/-- Check 6: every `opaque` constant of the library is a holder of the exact form, and no constant of
the library is an axiom. Returns the number of holders found, which must be the number of operations. -/
private def checkOpaque : MetaM Nat := do
  let env ← getEnv
  let mut bad : Array String := #[]
  let mut holders := 0
  for (n, ci) in env.constants.fold (init := #[]) (fun acc n ci => acc.push (n, ci)) do
    let some idx := env.getModuleIdxFor? n | continue
    unless (`AchatesExec).isPrefixOf env.header.moduleNames[idx.toNat]! do continue
    match ci with
    | .axiomInfo _ => bad := bad.push s!"{n}: an axiom in the library"
    | .opaqueInfo o =>
        let .str f "holder" := n | bad := bad.push s!"{n}: an opaque constant that is not a holder"; continue
        let real := Name.mkStr f "real"
        unless (`Java).isPrefixOf f || (`Jdk).isPrefixOf f do
          bad := bad.push s!"{n}: a holder outside the Java and Jdk namespaces"
        unless o.type.isAppOfArity ``Java.Sealed 2 && o.type.appArg!.isConstOf real do
          bad := bad.push s!"{n}: its type is not Java.Sealed @{real}"
        unless o.value.isAppOfArity ``Java.Sealed.mk 4 && (o.value.getAppArgs[2]!).isConstOf real do
          bad := bad.push s!"{n}: its value is not ⟨@{real}, _⟩"
        unless o.isUnsafe == false do bad := bad.push s!"{n}: unsafe"
        match env.find? f with
        | some (.defnInfo d) =>
            unless d.value.isAppOfArity ``Java.Sealed.val 3 && (d.value.getAppArgs[2]!).isConstOf n do
              bad := bad.push s!"{f}: not Java.Sealed.val _ _ {n}"
        | _ => bad := bad.push s!"{n}: {f} is not a definition"
        holders := holders + 1
    | _ => pure ()
  unless bad.isEmpty do
    throwError "sealed primitives: {bad.size} problem(s) among the opaque constants:\n{"\n".intercalate bad.toList}"
  pure holders

/-- Check 5: the kernel on ten ground applications, an arithmetic one, a branching one with a result
that is a `JResult`, a comparison, the divisor check (a function with an implicit argument), an array
load, which tests the reference and the index (a function whose argument is an array value), and a field
read, which takes a function as an argument (the projection of the field: M4-T1e), JDK
arraycopy, which validates ranges and saves the source before an overlapping copy (M5-T2b),
and M6's int division, long remainder and narrow Kotlin constructor. -/
private def checkKernel : MetaM Unit := do
  let env ← getEnv
  let probes : List (String × TermElabM Term × TermElabM Term × TermElabM Term) := [
    ("iadd", `(Java.iadd 1#32 2#32), `(Java.iadd.real 1#32 2#32), `(3#32)),
    ("idiv", `(Java.idiv 7#32 2#32), `(Java.idiv.real 7#32 2#32), `(JResult.ok 3#32)),
    ("icmplt", `(Java.icmplt 1#32 2#32), `(Java.icmplt.real 1#32 2#32), `(true)),
    ("checkDivisor", `(Java.checkDivisor 5#32), `(Java.checkDivisor.real 5#32), `(JResult.ok ())),
    ("iaload",
      `(Java.iaload (some ⟨[10#32, 20#32, 30#32], by decide⟩) 1#32),
      `(Java.iaload.real (some ⟨[10#32, 20#32, 30#32], by decide⟩) 1#32),
      `(JResult.ok 20#32)),
    ("getfield",
      `(Java.getfield (some 7#32) (fun c => c + 1#32)),
      `(Java.getfield.real (some 7#32) (fun c => c + 1#32)),
      `(JResult.ok 8#32)),
    ("Jdk.System.arraycopy",
      `(Jdk.System.arraycopy (some ⟨[10#32, 20#32, 30#32], by decide⟩) 0#32
        (some ⟨[10#32, 20#32, 30#32], by decide⟩) 1#32 2#32),
      `(Jdk.System.arraycopy.real (some ⟨[10#32, 20#32, 30#32], by decide⟩) 0#32
        (some ⟨[10#32, 20#32, 30#32], by decide⟩) 1#32 2#32),
      `(JResult.ok (some (⟨[10#32, 10#32, 20#32], by decide⟩ : JArray JInt)))),
    ("Jdk.Integer.divideUnsigned",
      `(Jdk.Integer.divideUnsigned 7#32 2#32),
      `(Jdk.Integer.divideUnsigned.real 7#32 2#32), `(JResult.ok 3#32)),
    ("Jdk.Long.remainderUnsigned",
      `(Jdk.Long.remainderUnsigned 7#64 2#64),
      `(Jdk.Long.remainderUnsigned.real 7#64 2#64), `(JResult.ok 1#64)),
    ("Jdk.Kotlin.ubyteConstructor",
      `(Jdk.Kotlin.ubyteConstructor 0xff#8),
      `(Jdk.Kotlin.ubyteConstructor.real 0xff#8), `(JResult.ok 0xff#8))]
  for (name, sealedStx, realStx, valueStx) in probes do
    let s ← elabClosed sealedStx
    let r ← elabClosed realStx
    let v ← elabClosed valueStx
    if (← kernelEq env s v) then
      throwError "the kernel reduces the sealed operation {name} on a ground application"
    unless (← kernelEq env r v) do
      throwError "the kernel does not reduce {name}.real on a ground application: the probe is wrong"

/-- info: sealed primitives checked: 130 -/
#guard_msgs in
#eval show MetaM Unit from do
  let n ← checkSealed
  let h ← checkOpaque
  unless h == n do throwError "sealed primitives: {n} operations in the Java and Jdk model namespaces but {h} holders in the library"
  checkKernel
  logInfo m!"sealed primitives checked: {n}"
