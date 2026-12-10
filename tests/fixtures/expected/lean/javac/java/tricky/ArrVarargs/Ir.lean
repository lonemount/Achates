import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ArrVarargs#add([I[I)V", params := [{ name := "dst", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "src", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "dst")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "dst"))) [(.brk 0)] []), (.checkNonnull (.local "src")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "src"))) [(.brk 0)] []), (.checkNonnull (.local "dst")), (.checkIndex (.local "dst") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "dst") (.load (.local "i")))) false), (.checkNonnull (.local "src")), (.checkIndex (.local "src") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "src") (.load (.local "i")))) false), (.checkNonnull (.local "dst")), (.checkIndex (.local "dst") (.load (.local "i"))), (.store (.elem (.local "dst") (.load (.local "i"))) (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ArrVarargs#addFresh([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "3")), (.assign "t1" (.newarray (.arr .I) (.const .I "3")) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.store (.elem (.local "t1") (.const .I "0")) (.load (.local "x"))), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "1")), (.store (.elem (.local "t1") (.const .I "1")) (.load (.local "x"))), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "2")), (.store (.elem (.local "t1") (.const .I "2")) (.load (.local "x"))), (.call "tricky.ArrVarargs#add([I[I)V" [(.load (.local "a")), (.load (.local "t1"))] none), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ArrVarargs#addSame([I)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.call "tricky.ArrVarargs#add([I[I)V" [(.load (.local "a")), (.load (.local "a"))] none), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ArrVarargs#bump(I[I)I", params := [{ name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "xs", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "xs")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "xs"))) [(.brk 0)] []), (.checkNonnull (.local "xs")), (.checkIndex (.local "xs") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "xs") (.load (.local "i")))) false), (.checkNonnull (.local "xs")), (.checkIndex (.local "xs") (.load (.local "i"))), (.store (.elem (.local "xs") (.load (.local "i"))) (.binop "iadd" (.load (.local "t1")) (.load (.local "k")))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.checkNonnull (.local "xs")), (.checkIndex (.local "xs") (.const .I "0")), (.assign "t2" (.load (.elem (.local "xs") (.const .I "0"))) false), (.checkNonnull (.local "xs")), (.checkNonnull (.local "xs")), (.checkIndex (.local "xs") (.binop "isub" (.alen (.local "xs")) (.const .I "1"))), (.assign "t3" (.load (.elem (.local "xs") (.binop "isub" (.alen (.local "xs")) (.const .I "1")))) false), (.ret (some (.binop "iadd" (.load (.local "t2")) (.load (.local "t3")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ArrVarargs#callBump(III)I", params := [{ name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.checkNewsize (.const .I "2")), (.assign "t1" (.newarray (.arr .I) (.const .I "2")) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.store (.elem (.local "t1") (.const .I "0")) (.load (.local "a"))), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "1")), (.store (.elem (.local "t1") (.const .I "1")) (.load (.local "b"))), (.assign "t2" (.call "tricky.ArrVarargs#bump(I[I)I" [(.load (.local "k")), (.load (.local "t1"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ArrVarargs#callKeep(II)[I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "2")), (.assign "t1" (.newarray (.arr .I) (.const .I "2")) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.store (.elem (.local "t1") (.const .I "0")) (.load (.local "a"))), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "1")), (.store (.elem (.local "t1") (.const .I "1")) (.load (.local "b"))), (.assign "t2" (.call "tricky.ArrVarargs#keep([I)[I" [(.load (.local "t1"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ArrVarargs#callNone()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.checkNewsize (.const .I "0")), (.assign "t1" (.newarray (.arr .I) (.const .I "0")) false), (.assign "t2" (.call "tricky.ArrVarargs#sum([I)I" [(.load (.local "t1"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ArrVarargs#callPassArray([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "tricky.ArrVarargs#sum([I)I" [(.load (.local "a"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ArrVarargs#callThree(III)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.checkNewsize (.const .I "3")), (.assign "t1" (.newarray (.arr .I) (.const .I "3")) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.store (.elem (.local "t1") (.const .I "0")) (.load (.local "a"))), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "1")), (.store (.elem (.local "t1") (.const .I "1")) (.load (.local "b"))), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "2")), (.store (.elem (.local "t1") (.const .I "2")) (.load (.local "c"))), (.assign "t2" (.call "tricky.ArrVarargs#sum([I)I" [(.load (.local "t1"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ArrVarargs#keep([I)[I", params := [{ name := "xs", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "xs"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ArrVarargs#sum([I)I", params := [{ name := "xs", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "l2", ty := (.arr .I) }, { name := "l3", ty := .I }, { name := "l4", ty := .I }, { name := "t1", ty := .I }, { name := "x", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "l2" (.load (.local "xs")) false), (.checkNonnull (.local "l2")), (.assign "l3" (.alen (.local "l2")) false), (.assign "l4" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "l4")) (.load (.local "l3"))) [(.brk 0)] []), (.checkNonnull (.local "l2")), (.checkIndex (.local "l2") (.load (.local "l4"))), (.assign "t1" (.load (.elem (.local "l2") (.load (.local "l4")))) false), (.assign "x" (.load (.local "t1")) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "x"))) false), (.assign "l4" (.binop "iadd" (.load (.local "l4")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "566fc576982c2c3b3e69068bdf900781907742adb3f76734e6b8a77123562f2a"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.ArrVarargs#add([I[I)V", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ArrVarargs#addFresh([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ArrVarargs#bump(I[I)I", [1], [(.nonnull 1), (.unshared 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ArrVarargs#callBump(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ArrVarargs#callNone()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ArrVarargs#callPassArray([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ArrVarargs#callThree(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ArrVarargs#sum([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
