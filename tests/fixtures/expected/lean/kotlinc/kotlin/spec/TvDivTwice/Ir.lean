import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvDivTwiceKt#constant(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .I "2")), (.checkDivisor (.const .I "3")), (.ret (some (.binop "iadd" (.binop "idiv" (.load (.local "a")) (.const .I "2")) (.binop "irem" (.load (.local "a")) (.const .I "3")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvDivTwiceKt#guarded(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.block 0 [(.ite (.cmp "icmpne" (.load (.local "b")) (.const .I "0")) [(.checkDivisor (.load (.local "b"))), (.ite (.cmp "icmpgt" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) (.const .I "1")) [(.assign "s0" (.const .I "1") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvDivTwiceKt#thrice(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.checkDivisor (.load (.local "b"))), (.ret (some (.binop "idiv" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) (.load (.local "b")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvDivTwiceKt#twice(III)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.checkDivisor (.load (.local "b"))), (.ret (some (.binop "iadd" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) (.binop "irem" (.load (.local "c")) (.load (.local "b"))))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvDivTwiceKt#two(IIII)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.checkDivisor (.load (.local "d"))), (.ret (some (.binop "iadd" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) (.binop "idiv" (.load (.local "c")) (.load (.local "d"))))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvDivTwiceKt#twoLong(JJJJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.checkDivisor (.load (.local "d"))), (.ret (some (.binop "lsub" (.binop "ldiv" (.load (.local "a")) (.load (.local "b"))) (.binop "lrem" (.load (.local "c")) (.load (.local "d"))))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvDivTwiceKt#viaCond(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.checkDivisor (.load (.local "b"))), (.ite (.cmp "icmple" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.checkDivisor (.load (.local "b"))), (.assign "s0" (.binop "irem" (.load (.local "a")) (.load (.local "b"))) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "9a1057958c8fdf3ceb6be9b686d6423ce2606ba3ca7e8a72f7dd3208420fba83"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.TvDivTwiceKt#constant(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvDivTwiceKt#guarded(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvDivTwiceKt#thrice(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvDivTwiceKt#twice(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvDivTwiceKt#two(IIII)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvDivTwiceKt#twoLong(JJJJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvDivTwiceKt#viaCond(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
