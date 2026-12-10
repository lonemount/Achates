import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvL2I#highWord(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "l2i" (.binop "lushr" (.load (.local "x")) (.const .I "32")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvL2I#highWordSigned(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "l2i" (.binop "lshr" (.load (.local "x")) (.const .I "32")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvL2I#narrow(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "l2i" (.load (.local "x")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvL2I#narrowConst(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "l2i" (.binop "lor" (.load (.local "x")) (.const .J "4294967296")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvL2I#narrowMul(JI)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "l2i" (.binop "lmul" (.load (.local "a")) (.conv "i2l" (.load (.local "b")))))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvL2I#narrowSum(JJ)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "l2i" (.binop "ladd" (.load (.local "a")) (.load (.local "b"))))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvL2I#roundTrip(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "l2i" (.conv "i2l" (.load (.local "x"))))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvL2I#sumNarrow(JJ)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.conv "l2i" (.load (.local "a"))) (.conv "l2i" (.load (.local "b"))))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "708a9a18cb082afc7b4423f7803b2925ee9e9d82ad5fc2eb440304edacb6548b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ConvL2I#highWord(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvL2I#highWordSigned(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvL2I#narrow(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvL2I#narrowConst(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvL2I#narrowMul(JI)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvL2I#narrowSum(JJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvL2I#roundTrip(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvL2I#sumNarrow(JJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
