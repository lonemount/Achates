import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIincKt#addM128(I)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }], body := [(.assign "x" (.load (.local "p")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "-128")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIincKt#dec1(I)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }], body := [(.assign "x" (.load (.local "p")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "-1")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIincKt#decM128(I)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }], body := [(.assign "x" (.load (.local "p")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "-128")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIincKt#inc1(I)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }], body := [(.assign "x" (.load (.local "p")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIincKt#inc127(I)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }], body := [(.assign "x" (.load (.local "p")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "127")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIincKt#incWithLong(JI)J", params := [{ name := "p", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "q", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "a", ty := .J }, { name := "i", ty := .I }], body := [(.assign "a" (.load (.local "p")) false), (.assign "i" (.load (.local "q")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.assign "a" (.binop "ladd" (.load (.local "a")) (.conv "i2l" (.load (.local "i")))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "2")) false), (.ret (some (.binop "ladd" (.load (.local "a")) (.conv "i2l" (.load (.local "i"))))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIincKt#onLocal(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "y", ty := .I }], body := [(.assign "y" (.load (.local "x")) false), (.assign "y" (.binop "iadd" (.load (.local "y")) (.const .I "3")) false), (.assign "y" (.binop "iadd" (.load (.local "y")) (.const .I "-4")) false), (.assign "y" (.binop "iadd" (.load (.local "y")) (.const .I "1")) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "y")) (.const .I "2")) (.load (.local "x")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIincKt#postPre(I)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }, { name := "t1", ty := .I }, { name := "a", ty := .I }, { name := "b", ty := .I }], body := [(.assign "x" (.load (.local "p")) false), (.assign "t1" (.load (.local "x")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "a" (.load (.local "t1")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "b" (.load (.local "x")) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "a")) (.const .I "100")) (.load (.local "b")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIincKt#postThenRead(I)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }, { name := "t1", ty := .I }, { name := "a", ty := .I }], body := [(.assign "x" (.load (.local "p")) false), (.assign "t1" (.load (.local "x")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "a" (.load (.local "t1")) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "a")) (.const .I "1000")) (.load (.local "x")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIincKt#postValue(I)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "x" (.load (.local "p")) false), (.assign "t1" (.load (.local "x")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIincKt#preThenRead(I)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }, { name := "a", ty := .I }], body := [(.assign "x" (.load (.local "p")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "a" (.load (.local "x")) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "a")) (.const .I "1000")) (.load (.local "x")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIincKt#preValue(I)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }], body := [(.assign "x" (.load (.local "p")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIincKt#repeated(I)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }], body := [(.assign "x" (.load (.local "p")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "5")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "5")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "5")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "5")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIincKt#sub127(I)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }], body := [(.assign "x" (.load (.local "p")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "-127")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIincKt#twoCounters(II)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "q", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }, { name := "y", ty := .I }], body := [(.assign "x" (.load (.local "p")) false), (.assign "y" (.load (.local "q")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "y" (.binop "iadd" (.load (.local "y")) (.const .I "-1")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.load (.local "y"))) false), (.assign "y" (.binop "iadd" (.load (.local "y")) (.load (.local "x"))) false), (.ret (some (.binop "ixor" (.load (.local "x")) (.load (.local "y")))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIincKt#upAndDown(I)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }], body := [(.assign "x" (.load (.local "p")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "100")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "-100")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "-1")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "94ff9131a5831dbb4dcb532be8f43e174e2436d6fc9e63673603ec4e46cc36e3"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.LocalsIincKt#addM128(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIincKt#dec1(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIincKt#decM128(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIincKt#inc1(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIincKt#inc127(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIincKt#incWithLong(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIincKt#onLocal(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIincKt#postPre(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIincKt#postThenRead(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIincKt#postValue(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIincKt#preThenRead(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIincKt#preValue(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIincKt#repeated(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIincKt#sub127(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIincKt#twoCounters(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIincKt#upAndDown(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
