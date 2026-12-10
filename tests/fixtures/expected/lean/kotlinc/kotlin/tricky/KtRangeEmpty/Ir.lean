import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtRangeEmptyKt#closedMax(II)I", params := [{ name := "start", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "end", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "i", ty := .I }], body := [(.block 0 [(.assign "c" (.const .I "0") false), (.assign "i" (.load (.local "start")) false), (.ite (.cmp "icmple" (.load (.local "i")) (.load (.local "end"))) [(.loop 1 [(.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false), (.ite (.cmp "icmpgt" (.load (.local "c")) (.const .I "20")) [(.brk 0)] []), (.ite (.cmp "icmpeq" (.load (.local "i")) (.load (.local "end"))) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)])] [])]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtRangeEmptyKt#downToMin(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "i", ty := .I }], body := [(.assign "c" (.const .I "0") false), (.assign "i" (.const .I "-2147483645") false), (.loop 0 [(.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false), (.ite (.cmp "icmpeq" (.load (.local "i")) (.const .I "-2147483648")) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "-1")) false)]), (.ret (some (.binop "iadd" (.load (.local "c")) (.load (.local "a")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtRangeEmptyKt#emptyDownTo(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "i", ty := .I }, { name := "l3", ty := .I }], body := [(.assign "c" (.const .I "0") false), (.assign "i" (.const .I "3") false), (.loop 0 [(.ite (.cmp "icmpge" (.const .I "6") (.load (.local "i"))) [(.brk 0)] []), (.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "100")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "-1")) false)]), (.block 1 [(.assign "i" (.load (.local "a")) false), (.assign "l3" (.binop "iadd" (.load (.local "a")) (.const .I "1")) false), (.ite (.cmp "icmple" (.load (.local "l3")) (.load (.local "i"))) [(.loop 2 [(.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "100")) false), (.ite (.cmp "icmpeq" (.load (.local "i")) (.load (.local "l3"))) [(.brk 1)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "-1")) false)])] [])]), (.ret (some (.binop "iadd" (.load (.local "c")) (.load (.local "a")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtRangeEmptyKt#emptyUntil(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "i", ty := .I }], body := [(.assign "c" (.const .I "0") false), (.assign "i" (.const .I "5") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "5")) [(.brk 0)] []), (.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "100")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.assign "i" (.const .I "0") false), (.loop 1 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "0")) [(.brk 1)] []), (.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "100")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.assign "i" (.load (.local "a")) false), (.loop 2 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "a"))) [(.brk 2)] []), (.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "100")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.binop "iadd" (.load (.local "c")) (.load (.local "a")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtRangeEmptyKt#reversedBounds(II)I", params := [{ name := "lo", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "hi", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "i", ty := .I }], body := [(.block 0 [(.assign "c" (.const .I "0") false), (.ite (.cmp "icmpgt" (.load (.local "lo")) (.load (.local "hi"))) [(.assign "i" (.load (.local "lo")) false), (.loop 1 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "hi"))) [(.brk 1)] []), (.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.assign "i" (.load (.local "lo")) false), (.ite (.cmp "icmple" (.load (.local "i")) (.load (.local "hi"))) [(.loop 2 [(.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false), (.ite (.cmp "icmpeq" (.load (.local "i")) (.load (.local "hi"))) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)])] [])] [])]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtRangeEmptyKt#toMax(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "c" (.const .I "0") false), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "2147483644") false), (.loop 0 [(.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.binop "isub" (.load (.local "i")) (.load (.local "a")))) false), (.ite (.cmp "icmpeq" (.load (.local "i")) (.const .I "2147483647")) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "c")) (.const .I "1000")) (.binop "iand" (.load (.local "s")) (.const .I "255")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtRangeEmptyKt#untilMax(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "i", ty := .I }], body := [(.assign "c" (.const .I "0") false), (.assign "i" (.load (.local "a")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "2147483647")) [(.brk 0)] []), (.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false), (.ite (.cmp "icmpgt" (.load (.local "c")) (.const .I "9")) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtRangeEmptyKt#untilMaxLong(J)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "i", ty := .J }], body := [(.block 0 [(.assign "c" (.const .I "0") false), (.assign "i" (.const .J "9223372036854775805") false), (.ite (.cmp "icmple" (.binop "lcmp" (.load (.local "i")) (.const .J "9223372036854775807")) (.const .I "0")) [(.loop 1 [(.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false), (.ite (.cmp "icmpeq" (.binop "lcmp" (.load (.local "i")) (.const .J "9223372036854775807")) (.const .I "0")) [(.brk 0)] []), (.assign "i" (.binop "ladd" (.load (.local "i")) (.const .J "1")) false)])] [])]), (.ret (some (.binop "iadd" (.load (.local "c")) (.conv "l2i" (.binop "land" (.load (.local "a")) (.const .J "1"))))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "8363c05e7e58e4ee763b5c2bba6ac87663023012fb9ae339aea486c840c7b951"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.KtRangeEmptyKt#closedMax(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtRangeEmptyKt#downToMin(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtRangeEmptyKt#emptyDownTo(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtRangeEmptyKt#emptyUntil(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtRangeEmptyKt#reversedBounds(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtRangeEmptyKt#toMax(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtRangeEmptyKt#untilMax(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtRangeEmptyKt#untilMaxLong(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
