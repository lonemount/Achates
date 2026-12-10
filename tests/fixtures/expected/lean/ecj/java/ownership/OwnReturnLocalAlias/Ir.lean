import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnReturnLocalAlias#viaCopy([I)[I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t", ty := (.arr .I) }], body := [(.assign "t" (.load (.local "a")) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.store (.elem (.local "t") (.const .I "0")) (.const .I "1")), (.ret (some (.load (.local "t"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnReturnLocalAlias#viaRow([[II)[I", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "r", ty := (.arr .I) }], body := [(.checkNonnull (.local "m")), (.checkIndex (.local "m") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "m") (.load (.local "i")))) false), (.assign "r" (.load (.local "t1")) false), (.checkNonnull (.local "r")), (.checkIndex (.local "r") (.const .I "0")), (.store (.elem (.local "r") (.const .I "0")) (.const .I "1")), (.ret (some (.load (.local "r"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "3608b416639faabf69f292bcf2566735851d8a93a9980d1e2eabe2470693e2a1"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
