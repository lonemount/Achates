import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesLeanKeywordMethods#Prop(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lsub" (.load (.local "a")) (.const .J "11"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesLeanKeywordMethods#Sort(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lxor" (.load (.local "a")) (.const .J "85"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesLeanKeywordMethods#Type(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lmul" (.load (.local "a")) (.const .J "7"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesLeanKeywordMethods#at(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.unop "ineg" (.load (.local "a")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesLeanKeywordMethods#def(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "isub" (.load (.local "a")) (.const .I "3"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesLeanKeywordMethods#end(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "a")) (.const .I "1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesLeanKeywordMethods#from(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iand" (.load (.local "a")) (.const .I "12"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesLeanKeywordMethods#fun(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "a")) (.const .I "2"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesLeanKeywordMethods#instance(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "idiv" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesLeanKeywordMethods#let(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ixor" (.load (.local "a")) (.const .I "5"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesLeanKeywordMethods#match(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishl" (.load (.local "a")) (.const .I "1"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesLeanKeywordMethods#open(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "a")) (.load (.local "a")))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesLeanKeywordMethods#show(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iushr" (.load (.local "a")) (.const .I "3"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesLeanKeywordMethods#structure(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "irem" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesLeanKeywordMethods#then(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ixor" (.load (.local "a")) (.const .I "-1"))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesLeanKeywordMethods#theorem(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ladd" (.load (.local "a")) (.const .J "100"))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesLeanKeywordMethods#where(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ior" (.load (.local "a")) (.const .I "3"))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesLeanKeywordMethods#with(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishr" (.load (.local "a")) (.const .I "1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "1b3e59756c0ada87d1e434e95e0ac4036868f18e7e89f6f0acb3d0075d4c35f6"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.NamesLeanKeywordMethods#Prop(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesLeanKeywordMethods#Sort(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesLeanKeywordMethods#Type(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesLeanKeywordMethods#at(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesLeanKeywordMethods#def(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesLeanKeywordMethods#end(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesLeanKeywordMethods#from(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesLeanKeywordMethods#fun(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesLeanKeywordMethods#instance(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesLeanKeywordMethods#let(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesLeanKeywordMethods#match(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesLeanKeywordMethods#open(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesLeanKeywordMethods#show(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesLeanKeywordMethods#structure(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesLeanKeywordMethods#then(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesLeanKeywordMethods#theorem(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesLeanKeywordMethods#where(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesLeanKeywordMethods#with(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
