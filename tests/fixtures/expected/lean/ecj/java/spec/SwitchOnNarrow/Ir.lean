import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.SwitchOnNarrow#fallThrough(B)I", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }, { name := "r", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.block 0 [(.block 1 [(.assign "r" (.const .I "0") false), (.switch (.load (.local "b_1")) [(["1"], [(.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "1")) false), (.brk 1)]), (["2"], [(.brk 1)]), (["3"], [(.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "4")) false)])] []), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "8")) false), (.brk 0)]), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "2")) false)]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.SwitchOnNarrow#onByteDense(B)I", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.switch (.load (.local "b_1")) [(["-2"], [(.ret (some (.const .I "20")))]), (["-1"], [(.ret (some (.const .I "21")))]), (["0"], [(.ret (some (.const .I "22")))]), (["1"], [(.ret (some (.const .I "23")))]), (["2"], [(.ret (some (.const .I "24")))])] [(.ret (some (.const .I "-1")))])], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.SwitchOnNarrow#onByteSparse(B)I", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.switch (.load (.local "b_1")) [(["-128"], [(.ret (some (.const .I "1")))]), (["-1"], [(.ret (some (.const .I "2")))]), (["0"], [(.ret (some (.const .I "3")))]), (["127"], [(.ret (some (.const .I "4")))])] [(.ret (some (.const .I "0")))])], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.SwitchOnNarrow#onCharDense(C)I", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.switch (.load (.local "c_1")) [(["97"], [(.ret (some (.const .I "10")))]), (["98"], [(.ret (some (.const .I "11")))]), (["99"], [(.ret (some (.const .I "12")))]), (["100"], [(.ret (some (.const .I "13")))])] [(.ret (some (.const .I "-1")))])], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.SwitchOnNarrow#onCharSparse(C)I", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.switch (.load (.local "c_1")) [(["0"], [(.ret (some (.const .I "3")))]), (["97"], [(.ret (some (.const .I "1")))]), (["122"], [(.ret (some (.const .I "2")))]), (["65535"], [(.ret (some (.const .I "4")))])] [(.ret (some (.const .I "0")))])], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.SwitchOnNarrow#onShort(S)I", params := [{ name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s_1", ty := .I }], body := [(.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.switch (.load (.local "s_1")) [(["-32768"], [(.ret (some (.const .I "1")))]), (["0"], [(.ret (some (.const .I "2")))]), (["255"], [(.ret (some (.const .I "3")))]), (["32767"], [(.ret (some (.const .I "4")))])] [(.ret (some (.const .I "0")))])], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "af24b720f12e1cf079b9d258c7ef0ab00d2bbb500cff2edb2d08a8cc6576ca12"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.SwitchOnNarrow#fallThrough(B)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.SwitchOnNarrow#onByteDense(B)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.SwitchOnNarrow#onByteSparse(B)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.SwitchOnNarrow#onCharDense(C)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.SwitchOnNarrow#onCharSparse(C)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.SwitchOnNarrow#onShort(S)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
