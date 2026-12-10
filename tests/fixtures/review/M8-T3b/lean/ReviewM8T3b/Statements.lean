import AchatesProof
import AchatesProof.Array
import ProofRegression.PopTricks
import ProofRegression.Crc32Step
import ProofRegression.Adler32
import ProofRegression.Crc32ExnFree
import ReviewM8T3b.Specs

/-! The reviewer's statements of M8-T3b's four theorems, each proved by the prover's theorem and nothing else
(`docs/reviews/M8-T3b.md`). A proof term `thm …` checks here only when the theorem's elaborated type is, up to
definitional unfolding of the reviewer's names, the statement written here: a statement weakened on the branch (a narrower
`pre`, a `spec` that restates the model's operations, another model) stops this module from building.

The specifications (`popSpec`, `crcStepSpec`, `crc32Spec`, `adlerSpec`) are the reviewer's, in `Specs.lean`; `Oracle.lean`
evaluates them against the JDK and the JVM. -/

open AchatesProof

namespace ReviewM8T3b

/-! ## 1. Each theorem proves the reviewer's statement, with the weakest `pre` -/

/-- popcount: on every `int`, no precondition. -/
theorem popTricks_is_popcount : ∀ x : JInt, tricky.AlgoPopCount.popTricks x = .ok (popSpec x) :=
  fun x => ProofRegression.PopTricks.popTricks_counts_set_bits x trivial

/-- The CRC step: on every state and every byte, no precondition. -/
theorem crc32Step_is_step : ∀ (crc : JInt) (x : JByte), tricky.AlgoCrcStep.crc32Step crc x = .ok (crcStepSpec crc x) :=
  fun crc x => ProofRegression.Crc32Step.crc32Step_is_crc32_byte_step crc x trivial

/-- Adler-32: on every array that is not `null`, whatever its length and bytes. -/
theorem adler32_is_adler : ∀ arr : JArray JByte, tricky.AlgoAdler.adler32 (some arr) = .ok (adlerSpec arr.val) :=
  fun arr => ProofRegression.Adler32.adler32_is_rfc1950_adler32 (some arr) rfl

/-- `crc32` returns on every array that is not `null`. -/
theorem crc32_returns : ∀ arr : JArray JByte, ∃ r, tricky.AlgoCrcStep.crc32 (some arr) = .ok r :=
  fun arr => ProofRegression.Crc32ExnFree.crc32_returns_on_every_array (some arr) rfl

/-! ## 2. The two `pre` on an array exclude exactly the input on which the model throws

`∃ r, model d = .ok r` holds exactly when `d` is not `null`: the precondition is the domain of normal return, so the
`exnFree` and the Adler `funCorrect` leave out no input on which the model returns. -/

theorem crc32_none : tricky.AlgoCrcStep.crc32 none = .throw JExn.nullPointerException := by
  unfold tricky.AlgoCrcStep.crc32
  dsimp only
  rw [tricky.AlgoCrcStep.crc32.loop0.eq_1]
  simp [Java.checkNonnull_def]

theorem adler32_none : tricky.AlgoAdler.adler32 none = .throw JExn.nullPointerException := by
  unfold tricky.AlgoAdler.adler32
  dsimp only
  rw [tricky.AlgoAdler.adler32.loop0.eq_1]
  simp [Java.checkNonnull_def]

theorem crc32_ok_iff (d : JArrayRef JByte) : (∃ r, tricky.AlgoCrcStep.crc32 d = .ok r) ↔ d.isSome = true := by
  cases d with
  | none => simp [crc32_none]
  | some arr => simpa using crc32_returns arr

theorem adler32_ok_iff (d : JArrayRef JByte) : (∃ r, tricky.AlgoAdler.adler32 d = .ok r) ↔ d.isSome = true := by
  cases d with
  | none => simp [adler32_none]
  | some arr => simpa using ⟨_, adler32_is_adler arr⟩

/-! ## 3. The published values, through the theorems (the model's value, by the prover's theorem and `decide`) -/

example : tricky.AlgoPopCount.popTricks 0#32 = .ok 0#32 := (popTricks_is_popcount _).trans (by decide)
example : tricky.AlgoPopCount.popTricks (-1#32) = .ok 32#32 := (popTricks_is_popcount _).trans (by decide)
example : tricky.AlgoPopCount.popTricks 0x80000000#32 = .ok 1#32 := (popTricks_is_popcount _).trans (by decide)
example : tricky.AlgoPopCount.popTricks 0x7FFFFFFF#32 = .ok 31#32 := (popTricks_is_popcount _).trans (by decide)
example : tricky.AlgoPopCount.popTricks 0x12345678#32 = .ok 13#32 := (popTricks_is_popcount _).trans (by decide)
example : tricky.AlgoPopCount.popTricks 0xF0F0F0F0#32 = .ok 16#32 := (popTricks_is_popcount _).trans (by decide)

-- The entries 1, 128 and 255 of the CRC-32 table: the step from state 0.
example : tricky.AlgoCrcStep.crc32Step 0#32 1#8 = .ok 0x77073096#32 := (crc32Step_is_step _ _).trans (by decide)
example : tricky.AlgoCrcStep.crc32Step 0#32 128#8 = .ok 0xEDB88320#32 := (crc32Step_is_step _ _).trans (by decide)
example : tricky.AlgoCrcStep.crc32Step 0#32 255#8 = .ok 0x2D02EF8D#32 := (crc32Step_is_step _ _).trans (by decide)

/-- "123456789" in ASCII. -/
def check9 : List JByte := [0x31#8, 0x32#8, 0x33#8, 0x34#8, 0x35#8, 0x36#8, 0x37#8, 0x38#8, 0x39#8]

-- The CRC-32 check value of "123456789": the model's step, folded, by the theorem.
example : ((~~~ ·) <$> check9.foldlM (m := JResult) tricky.AlgoCrcStep.crc32Step (~~~ 0#32)) = .ok 0xCBF43926#32 := by
  simp only [check9, List.foldlM, crc32Step_is_step, JResult.ok_bind]
  decide +kernel

/-- "Wikipedia" in ASCII. -/
def wikipedia : JArray JByte :=
  ⟨[0x57#8, 0x69#8, 0x6B#8, 0x69#8, 0x70#8, 0x65#8, 0x64#8, 0x69#8, 0x61#8], by decide⟩

-- Adler-32 of "Wikipedia" (the RFC's worked example in every reference): 0x11E60398.
example : tricky.AlgoAdler.adler32 (some wikipedia) = .ok 0x11E60398#32 := (adler32_is_adler _).trans (by decide)
-- Adler-32 of the empty array is 1.
example : tricky.AlgoAdler.adler32 (some ⟨[], by decide⟩) = .ok 1#32 := (adler32_is_adler _).trans (by decide)

/-! ## 4. The templates and the witnesses

Each theorem carries the template the request names, and its module holds exactly one witness, of that theorem. -/

open Lean Elab Command in
run_cmd do
  let env ← getEnv
  let want : List (Name × String × Name) := [
    (`ProofRegression.PopTricks.popTricks_counts_set_bits, "funCorrect", `ProofRegression.PopTricks),
    (`ProofRegression.Crc32Step.crc32Step_is_crc32_byte_step, "funCorrect", `ProofRegression.Crc32Step),
    (`ProofRegression.Adler32.adler32_is_rfc1950_adler32, "funCorrect", `ProofRegression.Adler32),
    (`ProofRegression.Crc32ExnFree.crc32_returns_on_every_array, "exnFree", `ProofRegression.Crc32ExnFree)]
  for (thm, kind, mod) in want do
    match AchatesProof.templateOf? env thm with
    | some (k, _) => unless k == kind do throwError "{thm}: template {k}, want {kind}"
    | none => throwError "{thm}: no Achates template"
    let some idx := env.getModuleIdx? mod | throwError "{mod} is not imported"
    let ws := env.constants.fold (init := #[]) fun acc n _ =>
      if env.getModuleIdxFor? n == some idx then
        match AchatesProof.witnessOf? env n with
        | some t => acc.push t
        | none => acc
      else acc
    unless ws == #[thm] do throwError "{mod}: the witnesses name {ws}, want exactly one, of {thm}"

end ReviewM8T3b
