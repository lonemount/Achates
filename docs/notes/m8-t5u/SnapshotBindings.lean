import ProofRegression.Adler32
import ProofRegression.AlgoBinSearchSearch
import ProofRegression.AlgoNestedLoopsTriSum
import ProofRegression.AlgoPreconditionDotPrefix
import ProofRegression.Crc32ExnFree
import ProofRegression.Crc32Step
import ProofRegression.GcdIter
import ProofRegression.GcdRec
import ProofRegression.GcdSubtract
import ProofRegression.Models.java.tricky.AlgoAdler.Consts
import ProofRegression.Models.java.tricky.AlgoAdler.Funs
import ProofRegression.Models.java.tricky.AlgoAdler.Types
import ProofRegression.Models.java.tricky.AlgoBinSearch.Consts
import ProofRegression.Models.java.tricky.AlgoBinSearch.Funs
import ProofRegression.Models.java.tricky.AlgoBinSearch.Types
import ProofRegression.Models.java.tricky.AlgoCrcStep.Consts
import ProofRegression.Models.java.tricky.AlgoCrcStep.Funs
import ProofRegression.Models.java.tricky.AlgoCrcStep.Types
import ProofRegression.Models.java.tricky.AlgoGcdIter.Consts
import ProofRegression.Models.java.tricky.AlgoGcdIter.Funs
import ProofRegression.Models.java.tricky.AlgoGcdIter.Types
import ProofRegression.Models.java.tricky.AlgoNestedLoops.Consts
import ProofRegression.Models.java.tricky.AlgoNestedLoops.Funs
import ProofRegression.Models.java.tricky.AlgoNestedLoops.Types
import ProofRegression.Models.java.tricky.AlgoPopCount.Consts
import ProofRegression.Models.java.tricky.AlgoPopCount.Funs
import ProofRegression.Models.java.tricky.AlgoPopCount.Types
import ProofRegression.Models.java.tricky.AlgoPrecondition.Consts
import ProofRegression.Models.java.tricky.AlgoPrecondition.Funs
import ProofRegression.Models.java.tricky.AlgoPrecondition.Types
import ProofRegression.Models.java.tricky.AlgoWrapSum.Consts
import ProofRegression.Models.java.tricky.AlgoWrapSum.Funs
import ProofRegression.Models.java.tricky.AlgoWrapSum.Types
import ProofRegression.Models.java.tricky.RecursionGcd.Consts
import ProofRegression.Models.java.tricky.RecursionGcd.Funs
import ProofRegression.Models.java.tricky.RecursionGcd.Types
import ProofRegression.PopTricks
import ProofRegression.WrapSum

open Lean Elab Command
run_cmd liftTermElabM do
  let env ← getEnv
  let mut verified := #[]
  let mut statements : Nat := 0
  let mut witnesses : Nat := 0
  for (n, _) in env.constants.toList do
    unless (`ProofRegression).isPrefixOf (AchatesProof.Templates.moduleOf env n) do continue
    let statement := (AchatesProof.Templates.templateAttr.getParam? env n).isSome
    let witness := (AchatesProof.Templates.witnessAttr.getParam? env n).isSome
    if statement || witness then
      AchatesProof.Templates.verify n
      verified := verified.push n
      if statement then statements := statements + 1
      if witness then witnesses := witnesses + 1
  let failures := AchatesProof.Templates.checkBindings env verified
  unless statements == 12 && witnesses == 12 && failures.isEmpty do
    throwError "wrong snapshot bindings: {statements} statements, {witnesses} witnesses, {repr failures}"
  logInfo "snapshot bindings: 12 statements, 12 witnesses, 0 failures"
