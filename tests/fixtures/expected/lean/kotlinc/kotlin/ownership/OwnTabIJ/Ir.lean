import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnTabIJKt#tab([III)V", params := [{ name := "t", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "j", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "t")), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.load (.local "j"))), (.assign "t1" (.load (.elem (.local "t") (.load (.local "j")))) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.load (.local "i"))), (.store (.elem (.local "t") (.load (.local "i"))) (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnTabIJKt#tab2([[III)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "j", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "m")), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "m") (.load (.local "i")))) false), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.load (.local "j"))), (.assign "t2" (.load (.elem (.local "m") (.load (.local "j")))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "0")), (.assign "t3" (.load (.elem (.local "t2") (.const .I "0"))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.store (.elem (.local "t1") (.const .I "0")) (.load (.local "t3"))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnTabIJKt#tabLong([JII)V", params := [{ name := "t", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "j", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.checkNonnull (.local "t")), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.load (.local "j"))), (.assign "t1" (.load (.elem (.local "t") (.load (.local "j")))) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.load (.local "i"))), (.store (.elem (.local "t") (.load (.local "i"))) (.load (.local "t1"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "324f900f399b1de0d5e3cb063e406ebf1d381e5196a898346da5d0f9623e2c39"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnTabIJKt#tab([III)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnTabIJKt#tab2([[III)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnTabIJKt#tabLong([JII)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
