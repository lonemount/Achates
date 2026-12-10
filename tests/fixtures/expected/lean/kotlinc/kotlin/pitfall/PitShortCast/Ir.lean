import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShortCastKt#const32768()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "-32768")))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShortCastKt#const40000()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "-25536")))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShortCastKt#const65536()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "0")))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShortCastKt#constFFFF()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "-1")))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShortCastKt#fromByte(B)I", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ret (some (.conv "i2s" (.load (.local "b_1")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShortCastKt#fromChar(C)I", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.ret (some (.conv "i2s" (.load (.local "c_1")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShortCastKt#fromInt(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2s" (.load (.local "x")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShortCastKt#fromIntRet(I)S", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "toShort" (.conv "i2s" (.load (.local "x"))))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShortCastKt#fromLong(J)I", params := [{ name := "v", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2s" (.conv "l2i" (.load (.local "v"))))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShortCastKt#product(SS)I", params := [{ name := "a", ty := .S, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }], body := [(.assign "a_1" (.conv "ofShort" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofShort" (.load (.local "b"))) false), (.ret (some (.conv "i2s" (.binop "imul" (.load (.local "a_1")) (.load (.local "b_1"))))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShortCastKt#productWide(SS)I", params := [{ name := "a", ty := .S, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }], body := [(.assign "a_1" (.conv "ofShort" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofShort" (.load (.local "b"))) false), (.ret (some (.binop "imul" (.load (.local "a_1")) (.load (.local "b_1")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShortCastKt#roundTrips(I)Z", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpne" (.conv "i2s" (.load (.local "x"))) (.load (.local "x"))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "43046d14d24fb4b3d032ffb8b3b7bc11506864cafcfba3e99a8070632284e822"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitShortCastKt#const32768()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShortCastKt#const40000()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShortCastKt#const65536()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShortCastKt#constFFFF()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShortCastKt#fromByte(B)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShortCastKt#fromChar(C)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShortCastKt#fromInt(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShortCastKt#fromIntRet(I)S", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShortCastKt#fromLong(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShortCastKt#product(SS)I", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShortCastKt#productWide(SS)I", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShortCastKt#roundTrips(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
