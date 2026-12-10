import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDownToKt#downLong(J)J", params := [{ name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .J }, { name := "i", ty := .J }], body := [(.assign "s" (.const .J "0") false), (.assign "i" (.load (.local "n")) false), (.loop 0 [(.ite (.cmp "icmpge" (.binop "lcmp" (.const .J "0") (.load (.local "i"))) (.const .I "0")) [(.brk 0)] []), (.assign "s" (.binop "ladd" (.load (.local "s")) (.load (.local "i"))) false), (.assign "i" (.binop "ladd" (.load (.local "i")) (.const .J "-1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDownToKt#downToOne(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "1") false), (.assign "i" (.load (.local "n")) false), (.loop 0 [(.ite (.cmp "icmpge" (.const .I "0") (.load (.local "i"))) [(.brk 0)] []), (.assign "s" (.binop "iadd" (.binop "imul" (.load (.local "s")) (.const .I "3")) (.load (.local "i"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "-1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDownToKt#downVar(II)I", params := [{ name := "lo", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "hi", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.block 0 [(.assign "s" (.const .I "0") false), (.assign "i" (.load (.local "hi")) false), (.ite (.cmp "icmple" (.load (.local "lo")) (.load (.local "i"))) [(.loop 1 [(.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "i"))) false), (.ite (.cmp "icmpeq" (.load (.local "i")) (.load (.local "lo"))) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "-1")) false)])] [])]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDownToKt#firstDivisible(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }], body := [(.assign "i" (.load (.local "n")) false), (.block 0 [(.loop 1 [(.ite (.cmp "icmpge" (.const .I "0") (.load (.local "i"))) [(.brk 1)] []), (.checkDivisor (.const .I "7")), (.ite (.cmp "icmpeq" (.binop "irem" (.load (.local "i")) (.const .I "7")) (.const .I "0")) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "-1")) false)]), (.ret (some (.const .I "-1")))]), (.ret (some (.load (.local "i"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDownToKt#sumDown(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.load (.local "n")) false), (.loop 0 [(.ite (.cmp "icmpge" (.const .I "-1") (.load (.local "i"))) [(.brk 0)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "i"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "-1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "441e59fd53a932df56ed8c532e4e8b54879fc66c44c97e62ac67e7dad68ca6ea"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.KtDownToKt#downLong(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDownToKt#downToOne(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDownToKt#downVar(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDownToKt#firstDivisible(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDownToKt#sumDown(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
