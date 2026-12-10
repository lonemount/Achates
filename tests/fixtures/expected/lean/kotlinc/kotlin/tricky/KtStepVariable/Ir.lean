import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtStepVariableKt#manualDown(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "k")) (.const .I "0")) [(.throw "java.lang.IllegalArgumentException")] []), (.assign "s" (.const .I "0") false), (.assign "i" (.load (.local "n")) false), (.loop 0 [(.ite (.cmp "icmplt" (.load (.local "i")) (.const .I "0")) [(.brk 0)] []), (.assign "s" (.binop "iadd" (.binop "imul" (.load (.local "s")) (.const .I "3")) (.load (.local "i"))) false), (.ite (.cmp "icmplt" (.load (.local "i")) (.load (.local "k"))) [(.brk 0)] []), (.assign "i" (.binop "isub" (.load (.local "i")) (.load (.local "k"))) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtStepVariableKt#manualUp(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "k")) (.const .I "0")) [(.throw "java.lang.IllegalArgumentException")] []), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpgt" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "s" (.binop "iadd" (.binop "imul" (.load (.local "s")) (.const .I "3")) (.load (.local "i"))) false), (.ite (.cmp "icmplt" (.binop "isub" (.load (.local "n")) (.load (.local "i"))) (.load (.local "k"))) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.load (.local "k"))) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtStepVariableKt#variableDown(II)I" [{ code := "INVOKEDYNAMIC", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.internal.ProgressionUtilKt#getProgressionLastElement(III)I") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtStepVariableKt#variableLong(JJ)J" [{ code := "INVOKEDYNAMIC", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.internal.ProgressionUtilKt#getProgressionLastElement(JJJ)J") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtStepVariableKt#variableUntil(II)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.RangesKt#until(II)Lkotlin/ranges/IntRange;") }, { code := "UNSUPPORTED_INSN", detail := (some "checkcast") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.RangesKt#step(Lkotlin/ranges/IntProgression;I)Lkotlin/ranges/IntProgression;") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.IntProgression#getFirst()I") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.IntProgression#getLast()I") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.IntProgression#getStep()I") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtStepVariableKt#variableUp(II)I" [{ code := "INVOKEDYNAMIC", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.internal.ProgressionUtilKt#getProgressionLastElement(III)I") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "271e21c3d5baaff878f55e9ebb214302d323d746dcd72fe85ffb9196a624922b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.KtStepVariableKt#manualDown(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtStepVariableKt#manualUp(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
