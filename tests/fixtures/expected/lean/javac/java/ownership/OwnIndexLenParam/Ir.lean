import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnIndexLenParam#last([[II)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "m")), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.binop "isub" (.alen (.local "m")) (.const .I "1"))), (.assign "t1" (.load (.elem (.local "m") (.binop "isub" (.alen (.local "m")) (.const .I "1")))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.store (.elem (.local "t1") (.const .I "0")) (.load (.local "x"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnIndexLenParam#lenOfParam([[I[II)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.binop "iand" (.alen (.local "a")) (.const .I "1"))), (.assign "t1" (.load (.elem (.local "m") (.binop "iand" (.alen (.local "a")) (.const .I "1")))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.store (.elem (.local "t1") (.const .I "0")) (.load (.local "x"))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnIndexLenParam#twoParams([[I[I[II)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "x", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }], body := [(.assign "x" (.load (.local "a")) false), (.ite (.cmp "icmpne" (.binop "iand" (.load (.local "c")) (.const .I "1")) (.const .I "0")) [(.assign "x" (.load (.local "b")) false), (.checkNonnull (.local "x")), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.binop "iand" (.alen (.local "x")) (.const .I "1"))), (.assign "t2" (.load (.elem (.local "m") (.binop "iand" (.alen (.local "x")) (.const .I "1")))) false), (.assign "t" (.load (.local "t2")) false)] [(.checkNonnull (.local "x")), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.binop "iand" (.alen (.local "x")) (.const .I "1"))), (.assign "t1" (.load (.elem (.local "m") (.binop "iand" (.alen (.local "x")) (.const .I "1")))) false), (.assign "t" (.load (.local "t1")) false)]), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.store (.elem (.local "t") (.const .I "0")) (.const .I "7")), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "db17e104b602f2765d38b08428766b62cb65163c4d87e519d9fb05536322495c"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnIndexLenParam#last([[II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnIndexLenParam#lenOfParam([[I[II)V", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnIndexLenParam#twoParams([[I[I[II)V", [0], [(.nonnull 0), (.nonnull 1), (.nonnull 2), (.unshared 0), (.unshared 1), (.unshared 2), (.disjoint 0 1), (.disjoint 0 2), (.disjoint 1 2), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
