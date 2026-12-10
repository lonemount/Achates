import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ladd" (.load (.local "x")) (.const .J "-9223372036854775808"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitHexLiteralSignKt#addMinLiteral(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "x")) (.const .I "-2147483648"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "land" (.load (.local "x")) (.const .J "-1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitHexLiteralSignKt#andIntMin(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "land" (.load (.local "x")) (.const .J "-2147483648"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitHexLiteralSignKt#andLongBit31(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "land" (.load (.local "x")) (.const .J "2147483648"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitHexLiteralSignKt#andLongLow32(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "land" (.load (.local "x")) (.const .J "4294967295"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitHexLiteralSignKt#andMax(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iand" (.load (.local "x")) (.const .I "2147483647"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitHexLiteralSignKt#intAllOnesWidened()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .J "-1")))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitHexLiteralSignKt#intMinWidened()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .J "-2147483648")))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitHexLiteralSignKt#longLow32()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .J "4294967295")))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitHexLiteralSignKt#orMin(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ior" (.load (.local "x")) (.const .I "-2147483648"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitHexLiteralSignKt#xorAllOnes(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ixor" (.load (.local "x")) (.const .I "-1"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lxor" (.load (.local "x")) (.const .J "-1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "c24c8b8698f6ce4ec402dbf44d53d5117bd0d333584f6e9539446ebc5c5f0d35"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitHexLiteralSignKt#addMinLiteral(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitHexLiteralSignKt#andIntMin(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitHexLiteralSignKt#andLongBit31(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitHexLiteralSignKt#andLongLow32(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitHexLiteralSignKt#andMax(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitHexLiteralSignKt#intAllOnesWidened()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitHexLiteralSignKt#intMinWidened()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitHexLiteralSignKt#longLow32()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitHexLiteralSignKt#orMin(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitHexLiteralSignKt#xorAllOnes(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
