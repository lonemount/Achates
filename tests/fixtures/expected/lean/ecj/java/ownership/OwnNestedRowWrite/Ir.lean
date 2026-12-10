import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnNestedRowWrite#cube([[[IIIII)V", params := [{ name := "c", ty := (.arr (.arr (.arr .I))), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "j", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }], body := [(.checkNonnull (.local "c")), (.checkIndex (.local "c") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "c") (.load (.local "i")))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "j"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "j")))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "k"))), (.store (.elem (.local "t2") (.load (.local "k"))) (.load (.local "x"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnNestedRowWrite#rowAdd([[IIII)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "j", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "m")), (.checkIndex (.local "m") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "m") (.load (.local "i")))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "j"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "j")))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "j"))), (.store (.elem (.local "t1") (.load (.local "j"))) (.binop "iadd" (.load (.local "t2")) (.load (.local "x")))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnNestedRowWrite#rowWrite([[IIII)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "j", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "m")), (.checkIndex (.local "m") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "m") (.load (.local "i")))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "j"))), (.store (.elem (.local "t1") (.load (.local "j"))) (.load (.local "x"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "1790765a9d583e9a2e63a3aaa727a68c38f8ef432eac8fa11b0b78d6e00b09fa"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnNestedRowWrite#cube([[[IIIII)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnNestedRowWrite#rowAdd([[IIII)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnNestedRowWrite#rowWrite([[IIII)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
