import AchatesExec.Java.Exn

/-!
# `JResult`: the outcome of a Java computation (PLAN D2)

`ok a` is a normal return, `throw e` an exception, `div` a computation that
never ends. Loops and recursive methods are `partial_fixpoint` definitions
over `JResult`, and `partial_fixpoint` needs the `Lean.Order` instances below,
with `div` as the bottom: the model of a loop is `div` exactly when the loop
never ends.

**Every emitted `partial_fixpoint` definition must be declared with a result
type that is `JResult _` up to reducible unfolding** (an `abbrev` is fine; a
`def` synonym or a product of results is not). With any other result type
`partial_fixpoint` finds no `CCPO` instance and, without an error or a
warning, takes an arbitrary value as the bottom
(`docs/notes/partial-fixpoint.md`, `tests/fixtures/review/M0-T5/Fallback.lean`).
`AchatesProof/FixpointCheck.lean` has the check that an elaborated definition used
`instCCPO` below.

The instances name themselves (`JResult.instCCPO` and so on) so that the check
and the proofs refer to them by name. `Lean.Order` is an internal namespace of
the core ("not meant to be used otherwise"); its names are those of the pinned
toolchain (`versions.toml`) and `Spikes/D2.lean` is the file to re-run when it
moves.

The lemmas about `JResult` (inversion of a bind, admissibility for fixpoint
induction) are in `AchatesProof/Result.lean`: this library holds definitions
only (PLAN D7).
-/

universe u

/-- The result of a Java computation: a value, an exception, or divergence. -/
inductive JResult (α : Type u) : Type u where
  | ok (a : α)
  | throw (e : JExn)
  | div
  deriving Repr, DecidableEq

namespace JResult

open Lean.Order

variable {α : Type u}

instance instMonad : Monad JResult where
  pure := ok
  bind x f := match x with
    | ok a => f a
    | throw e => throw e
    | div => div

instance instLawfulMonad : LawfulMonad JResult := LawfulMonad.mk'
  (id_map := by intro α x; cases x <;> rfl)
  (pure_bind := by intros; rfl)
  (bind_assoc := by intro α β γ x f g; cases x <;> rfl)
  (bind_pure_comp := by intro α β f x; cases x <;> rfl)

/-- The flat order: `div` is below every result, and `ok a` and `throw e` are related
only to themselves. It is the construction the core uses for `Option`, with `none` at the
bottom. -/
instance instPartialOrder : PartialOrder (JResult α) :=
  inferInstanceAs (PartialOrder (FlatOrder (JResult.div : JResult α)))

/-- The chain-complete order `partial_fixpoint` computes least fixpoints in; its bottom is
`div`. -/
instance instCCPO : CCPO (JResult α) :=
  inferInstanceAs (CCPO (FlatOrder (JResult.div : JResult α)))

instance instMonoBind : MonoBind JResult where
  bind_mono_left h := by
    cases h
    · exact FlatOrder.rel.bot
    · exact FlatOrder.rel.refl
  bind_mono_right h := by
    cases ‹JResult _›
    · exact h _
    · exact FlatOrder.rel.refl
    · exact FlatOrder.rel.refl

end JResult
