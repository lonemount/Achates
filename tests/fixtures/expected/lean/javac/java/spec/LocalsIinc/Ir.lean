import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIinc#addM128(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "-128")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIinc#dec1(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "-1")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIinc#decM128(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "-128")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIinc#inc1(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIinc#inc127(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "127")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIinc#incWithLong(JI)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.assign "a" (.binop "ladd" (.load (.local "a")) (.conv "i2l" (.load (.local "i")))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "2")) false), (.ret (some (.binop "ladd" (.load (.local "a")) (.conv "i2l" (.load (.local "i"))))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIinc#onLocal(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "y", ty := .I }], body := [(.assign "y" (.load (.local "x")) false), (.assign "y" (.binop "iadd" (.load (.local "y")) (.const .I "3")) false), (.assign "y" (.binop "iadd" (.load (.local "y")) (.const .I "-4")) false), (.assign "y" (.binop "iadd" (.load (.local "y")) (.const .I "1")) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "y")) (.const .I "2")) (.load (.local "x")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIinc#postPre(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "a", ty := .I }, { name := "b", ty := .I }], body := [(.assign "t1" (.load (.local "x")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "a" (.load (.local "t1")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "b" (.load (.local "x")) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "a")) (.const .I "100")) (.load (.local "b")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIinc#postThenRead(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "a", ty := .I }], body := [(.assign "t1" (.load (.local "x")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "a" (.load (.local "t1")) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "a")) (.const .I "1000")) (.load (.local "x")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIinc#postValue(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.load (.local "x")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIinc#preThenRead(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a", ty := .I }], body := [(.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "a" (.load (.local "x")) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "a")) (.const .I "1000")) (.load (.local "x")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIinc#preValue(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIinc#repeated(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "5")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "5")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "5")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "5")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIinc#sub127(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "-127")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIinc#twoCounters(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "y" (.binop "iadd" (.load (.local "y")) (.const .I "-1")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.load (.local "y"))) false), (.assign "y" (.binop "iadd" (.load (.local "y")) (.load (.local "x"))) false), (.ret (some (.binop "ixor" (.load (.local "x")) (.load (.local "y")))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIinc#upAndDown(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "100")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "-100")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "-1")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "9d25b8b35221bf831f4e43ea658bc8dc1570fb228fdfb3f70cefdf9981f3aae3"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.LocalsIinc#addM128(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIinc#dec1(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIinc#decM128(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIinc#inc1(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIinc#inc127(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIinc#incWithLong(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIinc#onLocal(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIinc#postPre(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIinc#postThenRead(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIinc#postValue(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIinc#preThenRead(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIinc#preValue(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIinc#repeated(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIinc#sub127(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIinc#twoCounters(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIinc#upAndDown(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
