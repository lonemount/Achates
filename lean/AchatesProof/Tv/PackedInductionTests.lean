import AchatesProof.Tv.PackedInduction
import AchatesExec
import Lean

namespace AchatesProof.Tv.PackedInductionTests
open Lean Meta Elab Command Lean.Order PackedInduction

-- Different binder orders and actual universe levels must survive induction
-- on the compiler's joint fixed point. The argument changes on every edge.
mutual
  def a.{u} (α : Type u) (x : α) (n : JInt) : JResult α :=
    b (Java.isub n 1#32) α x
  partial_fixpoint
  def b.{u} (n : JInt) (α : Type u) (x : α) : JResult α :=
    c α (Java.isub n 1#32) x
  partial_fixpoint
  def c.{u} (α : Type u) (n : JInt) (x : α) : JResult α :=
    a α x (Java.isub n 1#32)
  partial_fixpoint
end

private def divergent.{u} (α : Type u) : Observation (JInt → JResult α) where
  holds f := ∀ n, f n = .div
  admissible := admissible_pi_apply (fun (_ : JInt) (result : JResult α) => result = .div)
    fun _ => admissible_flatOrder _ rfl

private def audit (type proof : Expr) : MetaM Unit := do
  let type ← instantiateMVars type
  let proof ← instantiateMVars proof
  if #[type,proof].any (fun e => e.hasFVar || e.hasMVar || e.hasLevelMVar || e.hasLooseBVars) then
    throwError "packed induction proof is not closed"
  let name ← withOptions (Elab.async.set · false) <| mkAuxLemma [] type proof (cache := false)
  unless (← collectAxioms name).all
      (fun n => [``propext, ``Classical.choice, ``Quot.sound].contains n) do
    throwError "packed induction has unexpected axioms"

private def assertCold (names : Array Name) : MetaM Unit := do
  for name in names do
    for suffix in [`fixpoint_induct, `mutual_fixpoint_induct] do
      if (← getEnv).contains (name ++ suffix) then
        throwError "standard component principle was realized"

-- This small test deliberately enumerates its three members to construct a
-- complete test certificate. The product library's binary operations do not.
-- No standard fixpoint_induct is realized, even during fresh kernel checking.
run_cmd liftTermElabM do
  for level in [Level.zero, Level.one] do
    for rootName in [``a, ``b, ``c] do
      let root := mkConst rootName [level]
      let some info := PartialFixpoint.eqnInfoExt.find? (← getEnv) rootName
        | throwError "test model has no fixed-point metadata"
      assertCold info.declNames
      let first ← getConstInfoDefn info.declNames[0]!
      let firstType := first.type.instantiateLevelParams first.levelParams [level]
      let firstValue := first.value.instantiateLevelParams first.levelParams [level]
      let perm := info.fixedParamPerms.perms[0]!
      perm.forallTelescope firstType fun fixed => do
        let body ← perm.instantiateLambda firstValue fixed
        let some joint ← whnfUntil (PProdN.stripProjs body.eta) ``fix
          | throwError "test model is not a joint least fixed point"
        let_expr fix packed inst F hmono := joint | throwError "invalid joint fixed point"
        let types ← PProdN.unpack packed 3
        unless types.size == 3 do throwError "wrong test component size"
        let projections ← withLocalDeclD `joint packed fun joint => do
          info.declNames.mapIdxM fun i _ => do
            let get ← mkLambdaFVars #[joint] (PProdN.proj 3 i packed joint)
            -- Build the checked transport one product at a time. The last
            -- member is unwrapped, not another first projection.
            let projection ← if i == 0 then
                mkAppOptM ``Projection.first
                  #[some types[0]!,some (← mkPProd types[1]! types[2]!),none,none]
              else
                let parent ← mkAppOptM ``Projection.second
                  #[some types[0]!,some (← mkPProd types[1]! types[2]!),none,none]
                let suffix ← mkAppOptM (if i == 1 then ``Projection.first else ``Projection.second)
                  #[some types[1]!,some types[2]!,none,none]
                mkAppM ``Projection.compose #[parent,suffix]
            unless ← isDefEq (← mkAppM ``Projection.get #[projection]) get do
              throwError "projection changed metadata order"
            return projection
        let observations ← projections.mapM fun projection => do
          let type ← whnf (← inferType projection)
          let β := type.getAppArgs[1]!
          forallTelescope β fun _ result => do
            let_expr JResult α := result | throwError "test member has wrong result"
            mkAppM ``Observation.along #[← mkAppM ``divergent #[α],projection]
        let tail ← mkAppM ``Observation.and #[observations[1]!,observations[2]!]
        let observed ← mkAppM ``Observation.and #[observations[0]!,tail]
        -- An unused sibling has the trivial observation and its own rule.
        -- The predicate tree need not have the model's product shape.
        let unused ← mkAppOptM ``Observation.trivial #[packed,inst]
        let whole ← mkAppM ``Observation.and #[observed,unused]
        let source ← mkAppM ``Observation.holds #[whole]
        let rules ← info.declNames.mapIdxM fun i name => do
          let some ownInfo := PartialFixpoint.eqnInfoExt.find? (← getEnv) name
            | throwError "missing member metadata"
          let some next := ownInfo.value.getUsedConstants.find? info.declNames.contains
            | throwError "test member has no direct recursive edge"
          let j := info.declNames.idxOf next
          withLocalDeclD `joint packed fun joint => do
            withLocalDeclD `ih (mkApp source joint) fun ih => do
              let observedIH ← mkAppM ``And.left #[ih]
              let ihs := #[← mkAppM ``And.left #[observedIH],
                ← mkAppM ``And.left #[← mkAppM ``And.right #[observedIH]],
                ← mkAppM ``And.right #[← mkAppM ``And.right #[observedIH]]]
              let direct ← mkAppM ``Observation.holds #[observations[j]!]
              let select ← mkLambdaFVars #[joint,ih] ihs[j]!
              let directRule ← withLocalDeclD `directIH (mkApp direct joint) fun directIH => do
                let rule ← withLocalDeclD `n (mkConst ``JInt) fun n => do
                  let one := mkApp2 (mkConst ``BitVec.ofNat) (mkNatLit 32) (mkNatLit 1)
                  let arg ← mkAppM ``Java.isub #[n,one]
                  mkLambdaFVars #[n] (mkApp directIH arg)
                mkLambdaFVars #[joint,directIH] rule
              let rule ← mkAppOptM ``Rule.weaken
                #[packed,inst,F,source,direct,observations[i]!,select,directRule]
              let expected ← mkAppM ``Rule #[F,source,observations[i]!]
              unless ← isDefEq (← inferType rule) expected do
                throwError "direct member rule lost an IH or changed its model body"
              -- The current member's IH cannot replace its callee's IH.
              let wrong ← mkLambdaFVars #[joint,ih] ihs[i]!
              unless i != j do throwError "test edge is not cross-member"
              if ← isDefEq (← inferType wrong) (← inferType select) then
                throwError "incorrect direct-IH routing passed the type comparison"
              return rule
        let tailRule ← mkAppOptM ``Rule.and
          #[packed,inst,F,source,observations[1]!,observations[2]!,rules[1]!,rules[2]!]
        let observedRule ← mkAppOptM ``Rule.and
          #[packed,inst,F,source,observations[0]!,tail,rules[0]!,tailRule]
        let unusedRule ← mkAppOptM ``Rule.trivial #[packed,inst,F,source]
        let rule ← mkAppOptM ``Rule.and
          #[packed,inst,F,source,observed,unused,observedRule,unusedRule]
        let proof ← mkAppM ``prove #[hmono,whole,rule]
        let i := info.declNames.idxOf rootName
        let proof ← PProdN.projM 3 i (← mkAppM ``And.left #[proof])
        -- Compare with the original model in the member's canonical fixed
        -- permutation. This is checked against the real compiler definition.
        let own ← getConstInfoDefn rootName
        let ownType := own.type.instantiateLevelParams own.levelParams [level]
        let ownPerm := info.fixedParamPerms.perms[i]!
        let expected ← forallTelescope (← ownPerm.instantiateForall ownType fixed) fun xs _ => do
          let actual := mkAppN root (ownPerm.buildArgs fixed xs)
          let_expr JResult α := (← inferType actual) | throwError "invalid member result"
          mkForallFVars xs (← mkEq actual (← mkAppOptM ``JResult.div #[α]))
        unless ← withTransparency .all <| isDefEq (← inferType proof) expected do
          throwError "packed induction does not prove {rootName}:\nactual: {← inferType proof}\nexpected: {expected}"
        -- Kernel-check with the original model in the declared type, not
        -- merely with the generic packed conclusion inferred from the term.
        audit (← mkForallFVars fixed expected) (← mkLambdaFVars fixed proof)
      assertCold info.declNames

end AchatesProof.Tv.PackedInductionTests
