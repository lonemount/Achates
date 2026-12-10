import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtStepUntilKt#manualFrom(II)I", params := [{ name := "lo", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "hi", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.load (.local "lo")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "hi"))) [(.brk 0)] []), (.assign "s" (.binop "iadd" (.binop "imul" (.load (.local "s")) (.const .I "7")) (.load (.local "i"))) false), (.ite (.cmp "icmple" (.binop "isub" (.load (.local "hi")) (.load (.local "i"))) (.const .I "3")) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "3")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtStepUntilKt#manualHigh(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "i", ty := .I }], body := [(.assign "c" (.const .I "0") false), (.assign "i" (.const .I "2147483638") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "c" (.binop "iadd" (.binop "imul" (.load (.local "c")) (.const .I "31")) (.load (.local "i"))) false), (.ite (.cmp "icmple" (.binop "isub" (.load (.local "n")) (.load (.local "i"))) (.const .I "4")) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "4")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtStepUntilKt#manualUntil(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "s" (.binop "iadd" (.binop "imul" (.load (.local "s")) (.const .I "5")) (.load (.local "i"))) false), (.ite (.cmp "icmple" (.binop "isub" (.load (.local "n")) (.load (.local "i"))) (.const .I "2")) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "2")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtStepUntilKt#untilStepFrom(II)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.RangesKt#until(II)Lkotlin/ranges/IntRange;") }, { code := "UNSUPPORTED_INSN", detail := (some "checkcast") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.RangesKt#step(Lkotlin/ranges/IntProgression;I)Lkotlin/ranges/IntProgression;") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.IntProgression#getFirst()I") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.IntProgression#getLast()I") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.IntProgression#getStep()I") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtStepUntilKt#untilStepHigh(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.RangesKt#until(II)Lkotlin/ranges/IntRange;") }, { code := "UNSUPPORTED_INSN", detail := (some "checkcast") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.RangesKt#step(Lkotlin/ranges/IntProgression;I)Lkotlin/ranges/IntProgression;") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.IntProgression#getFirst()I") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.IntProgression#getLast()I") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.IntProgression#getStep()I") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtStepUntilKt#untilStepLong(J)J" [{ code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.RangesKt#until(JJ)Lkotlin/ranges/LongRange;") }, { code := "UNSUPPORTED_INSN", detail := (some "checkcast") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.RangesKt#step(Lkotlin/ranges/LongProgression;J)Lkotlin/ranges/LongProgression;") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.LongProgression#getFirst()J") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.LongProgression#getLast()J") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.LongProgression#getStep()J") }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtStepUntilKt#untilStepSum(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.RangesKt#until(II)Lkotlin/ranges/IntRange;") }, { code := "UNSUPPORTED_INSN", detail := (some "checkcast") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.RangesKt#step(Lkotlin/ranges/IntProgression;I)Lkotlin/ranges/IntProgression;") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.IntProgression#getFirst()I") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.IntProgression#getLast()I") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.IntProgression#getStep()I") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "123741a5f75c1d3d46bfa958646120159001357830e48ab4e75dc80e0a74366a"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.KtStepUntilKt#manualFrom(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtStepUntilKt#manualHigh(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtStepUntilKt#manualUntil(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
