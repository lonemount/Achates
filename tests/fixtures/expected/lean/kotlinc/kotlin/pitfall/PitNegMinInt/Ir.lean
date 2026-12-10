import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNegMinIntKt#neg(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.unop "ineg" (.load (.local "a")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNegMinIntKt#negMinPlusMin(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.unop "ineg" (.load (.local "a"))) (.load (.local "a")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNegMinIntKt#negNeg(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.unop "ineg" (.unop "ineg" (.load (.local "a"))))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNegMinIntKt#subFromZero(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "isub" (.const .I "0") (.load (.local "a")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "fed9110686edd6bb31cdb20545b38b4ee6f493f2120efd98a575a615bc7a4c11"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitNegMinIntKt#neg(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNegMinIntKt#negMinPlusMin(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNegMinIntKt#negNeg(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNegMinIntKt#subFromZero(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
