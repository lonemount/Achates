import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallCalleeThrowsKt#deep(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmpgt" (.load (.local "n")) (.const .I "0")) [(.assign "t1" (.call "spec.CallCalleeThrowsKt#deep(I)I" [(.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "1"))))] []), (.checkDivisor (.load (.local "n"))), (.ret (some (.binop "idiv" (.const .I "10") (.load (.local "n")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallCalleeThrowsKt#div(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "idiv" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallCalleeThrowsKt#divLong(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "ldiv" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallCalleeThrowsKt#guarded(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "a")) (.const .I "0")) [(.ret (some (.load (.local "a"))))] []), (.assign "t1" (.call "spec.CallCalleeThrowsKt#div(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallCalleeThrowsKt#viaCall(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.CallCalleeThrowsKt#div(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "7"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallCalleeThrowsKt#viaLong(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "spec.CallCalleeThrowsKt#divLong(JJ)J" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.binop "lsub" (.load (.local "t1")) (.const .J "1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallCalleeThrowsKt#viaTwo(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.CallCalleeThrowsKt#viaCall(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.binop "imul" (.load (.local "t1")) (.const .I "2"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "af7aa7547a25f6af32d6f13a100ad5cc9516e69833a59c38d8dbd6c8257ab3df"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.CallCalleeThrowsKt#deep(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallCalleeThrowsKt#div(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallCalleeThrowsKt#divLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallCalleeThrowsKt#guarded(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallCalleeThrowsKt#viaCall(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallCalleeThrowsKt#viaLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallCalleeThrowsKt#viaTwo(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
