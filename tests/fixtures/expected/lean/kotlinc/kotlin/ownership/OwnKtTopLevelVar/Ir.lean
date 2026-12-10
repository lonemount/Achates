import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnKtTopLevelVarKt#bump(I)I" [{ code := "MUTABLE_STATIC", detail := none }, { code := "MUTABLE_STATIC", detail := none }, { code := "MUTABLE_STATIC", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtTopLevelVarKt#capped(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.OwnKtTopLevelVarKt" "limit" .I)) false), (.ite (.cmp "icmple" (.load (.local "n")) (.load (.local "t1"))) [(.assign "s0" (.load (.local "n")) false)] [(.assign "t2" (.load (.static "ownership.OwnKtTopLevelVarKt" "limit" .I)) false), (.assign "s0" (.load (.local "t2")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnKtTopLevelVarKt#peek()I" [{ code := "MUTABLE_STATIC", detail := none }])

def «#constant64f737f3c2752ccaa57275e4553315456bf752f85611ded6511dccf499bbddca» : _root_.Sem.Ir.Constant :=
  (.scalar "ownership.OwnKtTopLevelVarKt" "limit" .I "100")

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := [«#constant64f737f3c2752ccaa57275e4553315456bf752f85611ded6511dccf499bbddca»]
}

def sha256 : _root_.String := "efadbe3469b99b186dbfd3c1e511e8a5a1ed37a063a4fbc0e27817f7a4dcecf7"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnKtTopLevelVarKt#capped(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
