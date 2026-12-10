import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNarrowChainKt#byteOfChar(C)I", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.ret (some (.conv "i2b" (.load (.local "c_1")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNarrowChainKt#byteOfLong(J)I", params := [{ name := "v", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2b" (.conv "l2i" (.load (.local "v"))))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNarrowChainKt#byteOfShort(S)B", params := [{ name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "s_1", ty := .I }], body := [(.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.ret (some (.conv "toByte" (.conv "i2b" (.load (.local "s_1"))))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNarrowChainKt#byteShortChar(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2b" (.conv "i2s" (.conv "i2c" (.load (.local "x")))))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNarrowChainKt#charByte(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2c" (.conv "i2b" (.load (.local "x"))))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNarrowChainKt#charOfByte(B)C", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ret (some (.conv "toChar" (.conv "i2c" (.load (.local "b_1"))))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNarrowChainKt#charOfLong(J)I", params := [{ name := "v", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2c" (.conv "l2i" (.load (.local "v"))))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNarrowChainKt#charOfShort(S)C", params := [{ name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "s_1", ty := .I }], body := [(.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.ret (some (.conv "toChar" (.conv "i2c" (.load (.local "s_1"))))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNarrowChainKt#charShortByte(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2c" (.conv "i2s" (.conv "i2b" (.load (.local "x")))))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNarrowChainKt#intOfLongOfInt(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "l2i" (.conv "i2l" (.load (.local "x"))))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNarrowChainKt#shortChar(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2s" (.conv "i2c" (.load (.local "x"))))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNarrowChainKt#shortOfChar(C)S", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.ret (some (.conv "toShort" (.conv "i2s" (.load (.local "c_1"))))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNarrowChainKt#shortOfLong(J)I", params := [{ name := "v", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2s" (.conv "l2i" (.load (.local "v"))))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNarrowChainKt#widenNarrowWiden(I)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2l" (.conv "i2b" (.load (.local "x"))))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "54bccc848d0f6293fd7bccb80ba182c4e9570b571b656dce041e94e952a6a29a"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitNarrowChainKt#byteOfChar(C)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNarrowChainKt#byteOfLong(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNarrowChainKt#byteOfShort(S)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNarrowChainKt#byteShortChar(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNarrowChainKt#charByte(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNarrowChainKt#charOfByte(B)C", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNarrowChainKt#charOfLong(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNarrowChainKt#charOfShort(S)C", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNarrowChainKt#charShortByte(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNarrowChainKt#intOfLongOfInt(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNarrowChainKt#shortChar(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNarrowChainKt#shortOfChar(C)S", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNarrowChainKt#shortOfLong(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNarrowChainKt#widenNarrowWiden(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
