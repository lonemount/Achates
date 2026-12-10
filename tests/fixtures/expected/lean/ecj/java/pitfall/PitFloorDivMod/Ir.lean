import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitFloorDivMod#floorDivHand(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "q", ty := .I }], body := [(.checkDivisor (.load (.local "b"))), (.assign "q" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) false), (.checkDivisor (.load (.local "b"))), (.ite (.cmp "icmpne" (.binop "irem" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.ite (.cmp "icmplt" (.binop "ixor" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.assign "q" (.binop "iadd" (.load (.local "q")) (.const .I "-1")) false)] [])] []), (.ret (some (.load (.local "q"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "pitfall.PitFloorDivMod#floorDivLib(II)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Math#floorDiv(II)I") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitFloorDivMod#floorModHand(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.checkDivisor (.load (.local "b"))), (.assign "r" (.binop "irem" (.load (.local "a")) (.load (.local "b"))) false), (.ite (.cmp "icmpne" (.load (.local "r")) (.const .I "0")) [(.ite (.cmp "icmplt" (.binop "ixor" (.load (.local "r")) (.load (.local "b"))) (.const .I "0")) [(.assign "r" (.binop "iadd" (.load (.local "r")) (.load (.local "b"))) false)] [])] []), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "pitfall.PitFloorDivMod#floorModLib(II)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Math#floorMod(II)I") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitFloorDivMod#truncDiv(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "idiv" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitFloorDivMod#truncRem(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "irem" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "d5156d4b0d9a50e300197894caeaf10ac36cbd9469fb35e522f4e1a43fe7e47a"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitFloorDivMod#floorDivHand(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitFloorDivMod#floorModHand(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitFloorDivMod#truncDiv(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitFloorDivMod#truncRem(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
