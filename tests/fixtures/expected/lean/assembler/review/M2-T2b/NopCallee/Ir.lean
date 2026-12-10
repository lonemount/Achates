import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.NopCallee#callsDeadNopCallee(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "review.NopCallee#deadNopCallee(I)I") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopCallee#callsNopCallee(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.NopCallee#nopCallee(I)I" [(.load (.local "p0"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "p0")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.NopCallee#deadNopCallee(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "nop") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopCallee#nopCallee(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "p0")) (.const .I "3"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.NopCallee#nopHeadedShape(I)I" [{ code := "IRREDUCIBLE_CFG", detail := none }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopCallee#voidCallee(I)V", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "14e3db4e23dc3dfb189045efa18d8e2707a8131a0bd1ffe24a6e79aa2aa8cd4c"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.NopCallee#callsNopCallee(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopCallee#nopCallee(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopCallee#voidCallee(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
