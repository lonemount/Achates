import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Names\x53orryMethod#\x53ORRY(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lsub" (.load (.local "a")) (.const .J "1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Names\x53orryMethod#\x53orry(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "a")) (.const .I "5"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Names\x53orryMethod#not\x53orry(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ixor" (.load (.local "a")) (.const .I "-1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Names\x53orryMethod#\x73orry(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "a")) (.const .I "100"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Names\x53orryMethod#\x73orry2(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishr" (.load (.local "a")) (.const .I "2"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Names\x53orryMethod#\x73orryDiv(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "idiv" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Names\x53orryMethod#\x73orryRem(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "lrem" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Names\x53orryMethod#\x73orry\x53orry(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "isub" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "c481328c9749607611e4710da80eb472fac97eea51065a21c76510b5aaaaa5a5"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.Names\x53orryMethod#\x53ORRY(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Names\x53orryMethod#\x53orry(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Names\x53orryMethod#not\x53orry(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Names\x53orryMethod#\x73orry(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Names\x53orryMethod#\x73orry2(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Names\x53orryMethod#\x73orryDiv(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Names\x53orryMethod#\x73orryRem(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Names\x53orryMethod#\x73orry\x53orry(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
