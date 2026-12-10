import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IfIcmpKt#clamp(III)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "lo", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "hi", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmplt" (.load (.local "x")) (.load (.local "lo"))) [(.ret (some (.load (.local "lo"))))] []), (.ite (.cmp "icmple" (.load (.local "x")) (.load (.local "hi"))) [(.ret (some (.load (.local "x"))))] []), (.ret (some (.load (.local "hi"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IfIcmpKt#cmp3(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmplt" (.load (.local "a")) (.load (.local "b"))) [(.ret (some (.const .I "-1")))] []), (.ite (.cmp "icmple" (.load (.local "a")) (.load (.local "b"))) [(.ret (some (.const .I "0")))] []), (.ret (some (.const .I "1")))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IfIcmpKt#constLeft(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpgt" (.const .I "7") (.load (.local "x"))) [(.ret (some (.const .I "0")))] []), (.ret (some (.const .I "1")))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IfIcmpKt#constRight(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpgt" (.load (.local "x")) (.const .I "100000")) [(.ret (some (.const .I "1")))] []), (.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "-100000")) [(.ret (some (.const .I "0")))] []), (.ret (some (.const .I "-1")))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IfIcmpKt#diffLess(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpge" (.binop "isub" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.ret (some (.const .I "1")))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IfIcmpKt#eq(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpne" (.load (.local "a")) (.load (.local "b"))) [(.ret (some (.const .I "20")))] []), (.ret (some (.const .I "10")))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IfIcmpKt#exprBoth(III)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpgt" (.binop "iadd" (.load (.local "a")) (.load (.local "b"))) (.binop "iadd" (.load (.local "b")) (.load (.local "c")))) [(.ret (some (.const .I "1")))] []), (.ite (.cmp "icmpne" (.binop "imul" (.load (.local "a")) (.const .I "2")) (.load (.local "c"))) [(.ret (some (.const .I "3")))] []), (.ret (some (.const .I "2")))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IfIcmpKt#ge(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmplt" (.load (.local "a")) (.load (.local "b"))) [(.ret (some (.const .I "20")))] []), (.ret (some (.const .I "10")))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IfIcmpKt#gt(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmple" (.load (.local "a")) (.load (.local "b"))) [(.ret (some (.const .I "20")))] []), (.ret (some (.const .I "10")))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IfIcmpKt#le(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpgt" (.load (.local "a")) (.load (.local "b"))) [(.ret (some (.const .I "20")))] []), (.ret (some (.const .I "10")))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IfIcmpKt#lt(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpge" (.load (.local "a")) (.load (.local "b"))) [(.ret (some (.const .I "20")))] []), (.ret (some (.const .I "10")))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IfIcmpKt#max(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "m", ty := .I }], body := [(.assign "m" (.load (.local "a")) false), (.ite (.cmp "icmpgt" (.load (.local "b")) (.load (.local "a"))) [(.assign "m" (.load (.local "b")) false)] []), (.ret (some (.load (.local "m"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IfIcmpKt#ne(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpeq" (.load (.local "a")) (.load (.local "b"))) [(.ret (some (.const .I "20")))] []), (.ret (some (.const .I "10")))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "d929c79d093c57a390b0774df3ce45e547ef6f8f1326c5d82e5ddd3e05c01833"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.IfIcmpKt#clamp(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IfIcmpKt#cmp3(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IfIcmpKt#constLeft(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IfIcmpKt#constRight(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IfIcmpKt#diffLess(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IfIcmpKt#eq(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IfIcmpKt#exprBoth(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IfIcmpKt#ge(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IfIcmpKt#gt(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IfIcmpKt#le(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IfIcmpKt#lt(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IfIcmpKt#max(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IfIcmpKt#ne(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
