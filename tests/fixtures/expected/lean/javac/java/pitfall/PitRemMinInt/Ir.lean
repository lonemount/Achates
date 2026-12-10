import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitRemMinInt#minRemBy(I)I", params := [{ name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "irem" (.const .I "-2147483648") (.load (.local "b")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitRemMinInt#rem(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "irem" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitRemMinInt#remByNegOne(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .I "-1")), (.ret (some (.binop "irem" (.load (.local "a")) (.const .I "-1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "eae64248314c78f16ea7681df28ff8df572f9ed20ddd94b01265a79a0412b4c0"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitRemMinInt#minRemBy(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitRemMinInt#rem(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitRemMinInt#remByNegOne(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
