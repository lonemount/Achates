import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnMutableStaticClinitOk#narrow(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.OwnMutableStaticClinitOk" "B" .B)) false), (.ret (some (.binop "iadd" (.load (.local "x")) (.load (.local "t1")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnMutableStaticClinitOk#scale(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.OwnMutableStaticClinitOk" "N" .I)) false), (.ret (some (.binop "imul" (.load (.local "x")) (.load (.local "t1")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnMutableStaticClinitOk#widen(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.load (.static "ownership.OwnMutableStaticClinitOk" "BIG" .J)) false), (.ret (some (.binop "ladd" (.load (.local "x")) (.load (.local "t1")))))], outlines := [] })

def «#constantd85827d5cb7f789e267a80f3ce89a4ede01f4821dcf0cd2b589d6c7a5052e0d9» : _root_.Sem.Ir.Constant :=
  (.scalar "ownership.OwnMutableStaticClinitOk" "B" .B "-56")

def «#constantd026fc6fa60d0d99f6a586cb423c897bfd64b694ceacc2e30dae29c3108efef6» : _root_.Sem.Ir.Constant :=
  (.scalar "ownership.OwnMutableStaticClinitOk" "BIG" .J "1099511627776")

def «#constantfe0e732a286c5d81714dbe62abdb7eabcbed775f0f4e41f160ecd84abd1ab66d» : _root_.Sem.Ir.Constant :=
  (.scalar "ownership.OwnMutableStaticClinitOk" "N" .I "12")

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := [«#constantd85827d5cb7f789e267a80f3ce89a4ede01f4821dcf0cd2b589d6c7a5052e0d9», «#constantd026fc6fa60d0d99f6a586cb423c897bfd64b694ceacc2e30dae29c3108efef6», «#constantfe0e732a286c5d81714dbe62abdb7eabcbed775f0f4e41f160ecd84abd1ab66d»]
}

def sha256 : _root_.String := "bec426d9497ffd2153f0835af28838ea32ff67aa12fdbfa098fb02e804c9b1ae"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnMutableStaticClinitOk#narrow(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnMutableStaticClinitOk#scale(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnMutableStaticClinitOk#widen(J)J", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
