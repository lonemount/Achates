import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNegMinLong#neg(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.unop "lneg" (.load (.local "a")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNegMinLong#negMinPlusMin(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ladd" (.unop "lneg" (.load (.local "a"))) (.load (.local "a")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNegMinLong#negNeg(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.unop "lneg" (.unop "lneg" (.load (.local "a"))))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNegMinLong#subFromZero(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lsub" (.const .J "0") (.load (.local "a")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "277cd3ce394fbdc940a40084b0f87825ffd5d79a8039148a4a876915c7a38a03"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitNegMinLong#neg(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNegMinLong#negMinPlusMin(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNegMinLong#negNeg(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNegMinLong#subFromZero(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
