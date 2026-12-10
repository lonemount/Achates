import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.SwitchOnNarrowKt#onByteDense(B)I", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }, { name := "l1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "l1" (.load (.local "b_1")) false), (.ite (.cmp "icmpne" (.load (.local "l1")) (.const .I "-2")) [(.ite (.cmp "icmpne" (.load (.local "l1")) (.const .I "-1")) [(.ite (.cmp "icmpne" (.load (.local "l1")) (.const .I "0")) [(.ite (.cmp "icmpne" (.load (.local "l1")) (.const .I "1")) [(.ite (.cmp "icmpne" (.load (.local "l1")) (.const .I "2")) [(.assign "s0" (.const .I "-1") false)] [(.assign "s0" (.const .I "24") false)])] [(.assign "s0" (.const .I "23") false)])] [(.assign "s0" (.const .I "22") false)])] [(.assign "s0" (.const .I "21") false)])] [(.assign "s0" (.const .I "20") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.SwitchOnNarrowKt#onByteSparse(B)I", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }, { name := "l1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "l1" (.load (.local "b_1")) false), (.ite (.cmp "icmpne" (.load (.local "l1")) (.const .I "-128")) [(.ite (.cmp "icmpne" (.load (.local "l1")) (.const .I "-1")) [(.ite (.cmp "icmpne" (.load (.local "l1")) (.const .I "0")) [(.ite (.cmp "icmpne" (.load (.local "l1")) (.const .I "127")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "4") false)])] [(.assign "s0" (.const .I "3") false)])] [(.assign "s0" (.const .I "2") false)])] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.SwitchOnNarrowKt#onCharDense(C)I", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.switch (.load (.local "c_1")) [(["97"], [(.assign "s0" (.const .I "10") false)]), (["98"], [(.assign "s0" (.const .I "11") false)]), (["99"], [(.assign "s0" (.const .I "12") false)]), (["100"], [(.assign "s0" (.const .I "13") false)])] [(.assign "s0" (.const .I "-1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.SwitchOnNarrowKt#onCharSparse(C)I", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.switch (.load (.local "c_1")) [(["0"], [(.assign "s0" (.const .I "3") false)]), (["97"], [(.assign "s0" (.const .I "1") false)]), (["122"], [(.assign "s0" (.const .I "2") false)]), (["65535"], [(.assign "s0" (.const .I "4") false)])] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.SwitchOnNarrowKt#onShort(S)I", params := [{ name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s_1", ty := .I }, { name := "l1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.assign "l1" (.load (.local "s_1")) false), (.ite (.cmp "icmpne" (.load (.local "l1")) (.const .I "-32768")) [(.ite (.cmp "icmpne" (.load (.local "l1")) (.const .I "0")) [(.ite (.cmp "icmpne" (.load (.local "l1")) (.const .I "255")) [(.ite (.cmp "icmpne" (.load (.local "l1")) (.const .I "32767")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "4") false)])] [(.assign "s0" (.const .I "3") false)])] [(.assign "s0" (.const .I "2") false)])] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "1c18da3649981c13ae8983ea4c25df469e1306767de6a8d38d261a9ba684cdf1"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.SwitchOnNarrowKt#onByteDense(B)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.SwitchOnNarrowKt#onByteSparse(B)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.SwitchOnNarrowKt#onCharDense(C)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.SwitchOnNarrowKt#onCharSparse(C)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.SwitchOnNarrowKt#onShort(S)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
