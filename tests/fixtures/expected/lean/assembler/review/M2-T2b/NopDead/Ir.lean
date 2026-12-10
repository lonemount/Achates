import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.NopDead#deadConstBeforeNop(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "iconst_1") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.NopDead#deadNop(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "nop") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.NopDead#deadNopAfterGoto(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "nop") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.NopDead#liveNopDeadLater(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "iconst_1") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopDead#liveNopsOnly(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopDead#nopBesideRefused(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2b" (.load (.local "p0")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "33f15f6181dd844c02307ac2eca796a4c0aef115f52579298ed294b74f14c35f"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.NopDead#liveNopsOnly(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopDead#nopBesideRefused(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
