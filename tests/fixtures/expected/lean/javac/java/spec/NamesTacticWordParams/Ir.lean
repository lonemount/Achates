import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesTacticWordParams#applyTrivial(JJ)J", params := [{ name := "apply", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "trivial", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lsub" (.load (.local "apply")) (.binop "lmul" (.load (.local "trivial")) (.const .J "7")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesTacticWordParams#decideRfl(II)I", params := [{ name := "decide", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "rfl", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "isub" (.binop "ixor" (.load (.local "decide")) (.load (.local "rfl"))) (.load (.local "rfl")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesTacticWordParams#divSimp(II)I", params := [{ name := "simp", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "omega", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "omega"))), (.ret (some (.binop "idiv" (.load (.local "simp")) (.load (.local "omega")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesTacticWordParams#inductionSplit(II)I", params := [{ name := "induction", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "split", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "skip", ty := .I }], body := [(.assign "skip" (.binop "imul" (.load (.local "induction")) (.const .I "2")) false), (.ret (some (.binop "isub" (.load (.local "skip")) (.load (.local "split")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesTacticWordParams#introOmega(II)I", params := [{ name := "intro", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "omega", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.binop "imul" (.load (.local "intro")) (.const .I "5")) (.load (.local "omega")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesTacticWordParams#remDecide(JJ)J", params := [{ name := "decide", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "exact", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "exact"))), (.ret (some (.binop "lrem" (.load (.local "decide")) (.load (.local "exact")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesTacticWordParams#rwCases(II)I", params := [{ name := "rw", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "cases", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "rw")) (.binop "imul" (.const .I "2") (.load (.local "cases"))))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesTacticWordParams#simpExact(II)I", params := [{ name := "simp", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "exact", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "isub" (.load (.local "simp")) (.binop "imul" (.const .I "3") (.load (.local "exact"))))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "70de14b8874606cc1b380aeb40410edbcdb691ab417e237a45df909c2658aa9c"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.NamesTacticWordParams#applyTrivial(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesTacticWordParams#decideRfl(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesTacticWordParams#divSimp(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesTacticWordParams#inductionSplit(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesTacticWordParams#introOmega(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesTacticWordParams#remDecide(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesTacticWordParams#rwCases(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesTacticWordParams#simpExact(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
