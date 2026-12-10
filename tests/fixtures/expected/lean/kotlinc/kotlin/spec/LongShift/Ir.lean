import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongShiftKt#highWord(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lushr" (.load (.local "a")) (.const .I "32"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongShiftKt#rotl(JI)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lor" (.binop "lshl" (.load (.local "a")) (.load (.local "n"))) (.binop "lushr" (.load (.local "a")) (.unop "ineg" (.load (.local "n")))))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongShiftKt#rotr(JI)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lor" (.binop "lushr" (.load (.local "a")) (.load (.local "n"))) (.binop "lshl" (.load (.local "a")) (.unop "ineg" (.load (.local "n")))))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongShiftKt#shiftOfSum(JII)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshr" (.load (.local "a")) (.binop "iadd" (.load (.local "n")) (.load (.local "m"))))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongShiftKt#shl(JI)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshl" (.load (.local "a")) (.load (.local "n")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongShiftKt#shr(JI)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshr" (.load (.local "a")) (.load (.local "n")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongShiftKt#ushr(JI)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lushr" (.load (.local "a")) (.load (.local "n")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "1ac314a0c287c1b51faaac92d0a86ffd6e392493f1bdfd9e6863f9611a98b4f5"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.LongShiftKt#highWord(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongShiftKt#rotl(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongShiftKt#rotr(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongShiftKt#shiftOfSum(JII)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongShiftKt#shl(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongShiftKt#shr(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongShiftKt#ushr(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
