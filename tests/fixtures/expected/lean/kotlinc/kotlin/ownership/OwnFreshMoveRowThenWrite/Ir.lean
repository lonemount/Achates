import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnFreshMoveRowThenWriteKt#moveThenFill([[III)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }, { name := "j", ty := .I }], body := [(.checkNonnull (.local "m")), (.checkNewsize (.load (.local "k"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "k"))) false), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.load (.local "i"))), (.store (.elem (.local "m") (.load (.local "i"))) (.load (.local "t"))), (.assign "j" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "t")), (.ite (.cmp "icmpge" (.load (.local "j")) (.alen (.local "t"))) [(.brk 0)] []), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.load (.local "j"))), (.store (.elem (.local "t") (.load (.local "j"))) (.binop "iadd" (.load (.local "j")) (.const .I "1"))), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)]), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnFreshMoveRowThenWriteKt#moveThenReadBack([[II)I", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "m")), (.checkNewsize (.const .I "3")), (.assign "t1" (.newarray (.arr .I) (.const .I "3")) false), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.load (.local "i"))), (.store (.elem (.local "m") (.load (.local "i"))) (.load (.local "t"))), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "2")), (.store (.elem (.local "t") (.const .I "2")) (.const .I "8")), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "m") (.load (.local "i")))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "2")), (.assign "t3" (.load (.elem (.local "t2") (.const .I "2"))) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnFreshMoveRowThenWriteKt#moveThenWrite([[I)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }], body := [(.checkNonnull (.local "m")), (.checkNewsize (.const .I "4")), (.assign "t1" (.newarray (.arr .I) (.const .I "4")) false), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.store (.elem (.local "m") (.const .I "0")) (.load (.local "t"))), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.store (.elem (.local "t") (.const .I "0")) (.const .I "1")), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnFreshMoveRowThenWriteKt#writeThenMove([[II)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }], body := [(.checkNonnull (.local "m")), (.checkNewsize (.const .I "4")), (.assign "t1" (.newarray (.arr .I) (.const .I "4")) false), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "1")), (.store (.elem (.local "t") (.const .I "1")) (.const .I "5")), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.load (.local "i"))), (.store (.elem (.local "m") (.load (.local "i"))) (.load (.local "t"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "cc2742a4e18726bddce8918732f5ec8201faf1dc6d3704f848957ed70a96584b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnFreshMoveRowThenWriteKt#moveThenFill([[III)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnFreshMoveRowThenWriteKt#moveThenReadBack([[II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnFreshMoveRowThenWriteKt#moveThenWrite([[I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnFreshMoveRowThenWriteKt#writeThenMove([[II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
