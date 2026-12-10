import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesUnderscore#a__b(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "a")) (.const .I "6"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesUnderscore#locals(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "_x", ty := .J }, { name := "__y", ty := .J }], body := [(.assign "_x" (.binop "lmul" (.load (.local "a")) (.const .J "3")) false), (.assign "__y" (.binop "lsub" (.load (.local "b")) (.load (.local "_x"))) false), (.ret (some (.binop "lxor" (.load (.local "__y")) (.load (.local "_x")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesUnderscore#params(III)I", params := [{ name := "_a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "__", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "_1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.binop "isub" (.load (.local "_a")) (.binop "imul" (.const .I "2") (.load (.local "__")))) (.binop "imul" (.const .I "3") (.load (.local "_1"))))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesUnderscore#trailing(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "a")) (.const .I "1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesUnderscore#trailing_(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "isub" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec._1#f(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.unop "ineg" (.load (.local "a")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec._C#f(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ixor" (.load (.local "a")) (.const .I "51"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.__#f(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "idiv" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "6b37faefea79dc8396c64f7ab9f7c69e87ff55d1652302d938134ca780432835"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.NamesUnderscore#a__b(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesUnderscore#locals(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesUnderscore#params(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesUnderscore#trailing(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesUnderscore#trailing_(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec._1#f(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec._C#f(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.__#f(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
