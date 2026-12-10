import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJoinIndexOnly#sameIndex([[IIZ)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "t2", ty := (.arr .I) }, { name := "s0", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [(.checkNonnull (.local "m")), (.checkIndex (.local "m") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "m") (.load (.local "i")))) false), (.assign "s0" (.load (.local "t2")) false)] [(.checkNonnull (.local "m")), (.checkIndex (.local "m") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "m") (.load (.local "i")))) false), (.assign "s0" (.load (.local "t1")) false)]), (.assign "t" (.load (.local "s0")) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.store (.elem (.local "t") (.const .I "0")) (.const .I "1")), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "34eb964d0869f2331dc430d1904bddabb97a10efef4dfb8128fc94c561a8687c"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnJoinIndexOnly#sameIndex([[IIZ)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 2), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
