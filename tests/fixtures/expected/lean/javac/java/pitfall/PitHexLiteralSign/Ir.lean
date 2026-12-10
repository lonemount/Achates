import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitHexLiteralSign#addLongMinLiteral(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ladd" (.load (.local "x")) (.const .J "-9223372036854775808"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitHexLiteralSign#addMinLiteral(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "x")) (.const .I "-2147483648"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitHexLiteralSign#andIntAllOnes(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "land" (.load (.local "x")) (.const .J "-1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitHexLiteralSign#andIntMin(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "land" (.load (.local "x")) (.const .J "-2147483648"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitHexLiteralSign#andLongBit31(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "land" (.load (.local "x")) (.const .J "2147483648"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitHexLiteralSign#andLongLow32(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "land" (.load (.local "x")) (.const .J "4294967295"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitHexLiteralSign#andMax(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iand" (.load (.local "x")) (.const .I "2147483647"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitHexLiteralSign#intAllOnesWidened()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .J "-1")))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitHexLiteralSign#intMinWidened()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .J "-2147483648")))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitHexLiteralSign#longLow32()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .J "4294967295")))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitHexLiteralSign#orMin(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ior" (.load (.local "x")) (.const .I "-2147483648"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitHexLiteralSign#xorAllOnes(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ixor" (.load (.local "x")) (.const .I "-1"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitHexLiteralSign#xorLongAllOnes(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lxor" (.load (.local "x")) (.const .J "-1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "e4761a16e189a6db37b55da4569fb8ab53d5befc55d2b0058a3b32fc2d1db0fd"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitHexLiteralSign#addLongMinLiteral(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitHexLiteralSign#addMinLiteral(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitHexLiteralSign#andIntAllOnes(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitHexLiteralSign#andIntMin(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitHexLiteralSign#andLongBit31(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitHexLiteralSign#andLongLow32(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitHexLiteralSign#andMax(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitHexLiteralSign#intAllOnesWidened()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitHexLiteralSign#intMinWidened()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitHexLiteralSign#longLow32()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitHexLiteralSign#orMin(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitHexLiteralSign#xorAllOnes(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitHexLiteralSign#xorLongAllOnes(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
