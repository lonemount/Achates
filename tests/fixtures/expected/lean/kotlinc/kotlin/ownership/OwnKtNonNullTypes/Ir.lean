import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtNonNullTypesKt#addInto([I[I)V", params := [{ name := "dst", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "src", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "dst")), (.checkNonnull (.local "src")), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "dst")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "dst"))) [(.brk 0)] []), (.checkNonnull (.local "src")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "src"))) [(.brk 0)] []), (.checkNonnull (.local "dst")), (.checkIndex (.local "dst") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "dst") (.load (.local "i")))) false), (.checkNonnull (.local "src")), (.checkIndex (.local "src") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "src") (.load (.local "i")))) false), (.checkNonnull (.local "dst")), (.checkIndex (.local "dst") (.load (.local "i"))), (.store (.elem (.local "dst") (.load (.local "i"))) (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtNonNullTypesKt#duplicate([I)[I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "r", ty := (.arr .I) }, { name := "i", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkNewsize (.alen (.local "a"))), (.assign "t1" (.newarray (.arr .I) (.alen (.local "a"))) false), (.assign "r" (.load (.local "t1")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "r")), (.checkIndex (.local "r") (.load (.local "i"))), (.store (.elem (.local "r") (.load (.local "i"))) (.load (.local "t2"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtNonNullTypesKt#rowSum([[II)I", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "t1", ty := (.arr .I) }, { name := "l3", ty := (.arr .I) }, { name := "l4", ty := .I }, { name := "l5", ty := .I }, { name := "t2", ty := .I }, { name := "x", ty := .I }], body := [(.checkNonnull (.local "m")), (.assign "s" (.const .I "0") false), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "m") (.load (.local "i")))) false), (.assign "l3" (.load (.local "t1")) false), (.assign "l4" (.const .I "0") false), (.checkNonnull (.local "l3")), (.assign "l5" (.alen (.local "l3")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "l4")) (.load (.local "l5"))) [(.brk 0)] []), (.checkNonnull (.local "l3")), (.checkIndex (.local "l3") (.load (.local "l4"))), (.assign "t2" (.load (.elem (.local "l3") (.load (.local "l4")))) false), (.assign "x" (.load (.local "t2")) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "x"))) false), (.assign "l4" (.binop "iadd" (.load (.local "l4")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtNonNullTypesKt#setRowCell([[IIII)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "j", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "m")), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "m") (.load (.local "i")))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "j"))), (.store (.elem (.local "t1") (.load (.local "j"))) (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtNonNullTypesKt#sumTwo([I[I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "l3", ty := .I }, { name := "l4", ty := .I }, { name := "t1", ty := .I }, { name := "x", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.assign "s" (.const .I "0") false), (.assign "l3" (.const .I "0") false), (.checkNonnull (.local "a")), (.assign "l4" (.alen (.local "a")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "l3")) (.load (.local "l4"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "l3"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "l3")))) false), (.assign "x" (.load (.local "t1")) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "x"))) false), (.assign "l3" (.binop "iadd" (.load (.local "l3")) (.const .I "1")) false)]), (.assign "l3" (.const .I "0") false), (.checkNonnull (.local "b")), (.assign "l4" (.alen (.local "b")) false), (.loop 1 [(.ite (.cmp "icmpge" (.load (.local "l3")) (.load (.local "l4"))) [(.brk 1)] []), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.load (.local "l3"))), (.assign "t2" (.load (.elem (.local "b") (.load (.local "l3")))) false), (.assign "x" (.load (.local "t2")) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "x"))) false), (.assign "l3" (.binop "iadd" (.load (.local "l3")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtNonNullTypesKt#totalOfCopy([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "c", ty := (.arr .I) }, { name := "s", ty := .I }, { name := "l3", ty := .I }, { name := "l4", ty := .I }, { name := "t2", ty := .I }, { name := "x", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "t1" (.call "ownership.OwnKtNonNullTypesKt#duplicate([I)[I" [(.load (.local "a"))] none)), (.assign "c" (.load (.local "t1")) false), (.assign "s" (.const .I "0") false), (.assign "l3" (.const .I "0") false), (.checkNonnull (.local "c")), (.assign "l4" (.alen (.local "c")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "l3")) (.load (.local "l4"))) [(.brk 0)] []), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.load (.local "l3"))), (.assign "t2" (.load (.elem (.local "c") (.load (.local "l3")))) false), (.assign "x" (.load (.local "t2")) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "x"))) false), (.assign "l3" (.binop "iadd" (.load (.local "l3")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "2d309d4937f720a2dfe6d8dc76dc3f5b08b38cd7d02e5359f93469fdb4ea8155"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnKtNonNullTypesKt#addInto([I[I)V", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnKtNonNullTypesKt#duplicate([I)[I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnKtNonNullTypesKt#rowSum([[II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnKtNonNullTypesKt#setRowCell([[IIII)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnKtNonNullTypesKt#sumTwo([I[I)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnKtNonNullTypesKt#totalOfCopy([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
