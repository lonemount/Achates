import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCastKt#const128()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "-128")))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCastKt#const200()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "-56")))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCastKt#const256()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "0")))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCastKt#constFF()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "-1")))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCastKt#constMinus129()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "127")))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCastKt#fromInt(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2b" (.load (.local "x")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCastKt#fromIntRet(I)B", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "toByte" (.conv "i2b" (.load (.local "x"))))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCastKt#fromLong(J)I", params := [{ name := "v", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2b" (.conv "l2i" (.load (.local "v"))))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCastKt#roundTrips(I)Z", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpne" (.conv "i2b" (.load (.local "x"))) (.load (.local "x"))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCastKt#signOfLowByte(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpge" (.conv "i2b" (.load (.local "x"))) (.const .I "0")) [(.assign "s0" (.const .I "1") false)] [(.assign "s0" (.const .I "-1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCastKt#widenAgain(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b", ty := .I }], body := [(.assign "b" (.conv "i2b" (.load (.local "x"))) false), (.ret (some (.binop "iadd" (.load (.local "b")) (.const .I "1000"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "0e508f016e3e2d3edcacbc0c7f9305356b252e68605dcb794bda4db4cca5a096"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitByteCastKt#const128()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCastKt#const200()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCastKt#const256()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCastKt#constFF()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCastKt#constMinus129()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCastKt#fromInt(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCastKt#fromIntRet(I)B", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCastKt#fromLong(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCastKt#roundTrips(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCastKt#signOfLowByte(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCastKt#widenAgain(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
