import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnMutableStaticClinitOkKt#narrow(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.OwnMutableStaticClinitOkKt" "B" .B)) false), (.ret (some (.binop "iadd" (.load (.local "x")) (.load (.local "t1")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnMutableStaticClinitOkKt#scale(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.OwnMutableStaticClinitOkKt" "N" .I)) false), (.ret (some (.binop "imul" (.load (.local "x")) (.load (.local "t1")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnMutableStaticClinitOkKt#widen(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.load (.static "ownership.OwnMutableStaticClinitOkKt" "BIG" .J)) false), (.ret (some (.binop "ladd" (.load (.local "x")) (.load (.local "t1")))))], outlines := [] })

def «#constant55dd11c3915911ecfae1727a69c806b1e811b934c7c180fc0abc45f0ae9cc04a» : _root_.Sem.Ir.Constant :=
  (.scalar "ownership.OwnMutableStaticClinitOkKt" "B" .B "-56")

def «#constante1d2f512837636212771e6347723c2f6e7e1b6ca0118c1d952aaef39b67f78e5» : _root_.Sem.Ir.Constant :=
  (.scalar "ownership.OwnMutableStaticClinitOkKt" "BIG" .J "1099511627776")

def «#constantce5b1e1af54c399cf8402a4c76037f8a62e99a3646239ba86ba0cb4eed761b52» : _root_.Sem.Ir.Constant :=
  (.scalar "ownership.OwnMutableStaticClinitOkKt" "N" .I "12")

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := [«#constant55dd11c3915911ecfae1727a69c806b1e811b934c7c180fc0abc45f0ae9cc04a», «#constante1d2f512837636212771e6347723c2f6e7e1b6ca0118c1d952aaef39b67f78e5», «#constantce5b1e1af54c399cf8402a4c76037f8a62e99a3646239ba86ba0cb4eed761b52»]
}

def sha256 : _root_.String := "452a503224b8dc9809b61cc645c54cdabc61dde0b4e2b6f62d4f2e4363bc35ec"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnMutableStaticClinitOkKt#narrow(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnMutableStaticClinitOkKt#scale(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnMutableStaticClinitOkKt#widen(J)J", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
