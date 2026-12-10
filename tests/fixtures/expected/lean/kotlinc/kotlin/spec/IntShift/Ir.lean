import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IntShiftKt#rotl(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ior" (.binop "ishl" (.load (.local "a")) (.load (.local "n"))) (.binop "iushr" (.load (.local "a")) (.unop "ineg" (.load (.local "n")))))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IntShiftKt#rotr(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ior" (.binop "iushr" (.load (.local "a")) (.load (.local "n"))) (.binop "ishl" (.load (.local "a")) (.unop "ineg" (.load (.local "n")))))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IntShiftKt#shiftOfSum(III)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishr" (.load (.local "a")) (.binop "iadd" (.load (.local "n")) (.load (.local "m"))))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IntShiftKt#shl(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishl" (.load (.local "a")) (.load (.local "n")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IntShiftKt#shlTwice(III)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishl" (.binop "ishl" (.load (.local "a")) (.load (.local "n"))) (.load (.local "m")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IntShiftKt#shr(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishr" (.load (.local "a")) (.load (.local "n")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IntShiftKt#ushr(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iushr" (.load (.local "a")) (.load (.local "n")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "b5a44016dcfa6979aac20324651599f825442b997d242490f574678dba6a0c1e"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.IntShiftKt#rotl(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IntShiftKt#rotr(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IntShiftKt#shiftOfSum(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IntShiftKt#shl(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IntShiftKt#shlTwice(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IntShiftKt#shr(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IntShiftKt#ushr(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
