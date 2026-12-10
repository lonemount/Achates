import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Irreducible#afterThreading(I)I" [{ code := "IRREDUCIBLE_CFG", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Irreducible#innerEntryFromOuterLoop(I)I" [{ code := "IRREDUCIBLE_CFG", detail := none }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Irreducible#switchIntoCycle(I)I" [{ code := "IRREDUCIBLE_CFG", detail := none }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Irreducible#trivialCycleTwoEntries(I)I" [{ code := "IRREDUCIBLE_CFG", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "1f0ac5bbd60f7fb243de3ee54a5f54d65a65552908662066d31f3e2d583d651d"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
