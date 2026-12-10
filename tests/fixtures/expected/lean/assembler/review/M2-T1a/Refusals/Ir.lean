import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Refusals#afterReturnTarget(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.ret (some (.unop "ineg" (.load (.local "p0")))))] []), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#deadAfterGoto(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "iload") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#deadNotReported(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "iload") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#deadSwitchArm(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "iconst_m1") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#innerIrreducible(I)I" [{ code := "IRREDUCIBLE_CFG", detail := none }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#lowestBlock(I)I" [{ code := "IRREDUCIBLE_CFG", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "e08b78ddc12fe4d396e9a68ac99f2a79e26c4cce6aa9e941e463597e6345b6e6"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Refusals#afterReturnTarget(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
