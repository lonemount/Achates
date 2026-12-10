import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I", params := [{ name := "dst", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "src", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "src")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "src"))) [(.brk 0)] []), (.checkNonnull (.local "src")), (.checkIndex (.local "src") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "src") (.load (.local "i")))) false), (.checkNonnull (.local "dst")), (.checkIndex (.local "dst") (.load (.local "i"))), (.store (.elem (.local "dst") (.load (.local "i"))) (.load (.local "t1"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.checkNonnull (.local "dst")), (.ret (some (.alen (.local "dst"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.binop "iadd" (.load (.local "i")) (.const .I "1"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsWriteThenThrow#incrementAll([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "done", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "done" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.binop "iadd" (.load (.local "t1")) (.const .I "1"))), (.assign "done" (.binop "iadd" (.load (.local "done")) (.const .I "1")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "done"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t1"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "j", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "j"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "j")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.load (.local "t2"))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "j"))), (.store (.elem (.local "a") (.load (.local "j"))) (.load (.local "t"))), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsWriteThenThrow#writeForever([BI)V", params := [{ name := "a", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "from", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }], body := [(.assign "i" (.load (.local "from")) false), (.loop 0 [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.const .I "0")), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)])], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.load (.local "i"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "n"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "n")))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "01fa35c4d7bc6940318f7f42fd3d7b1ab81e37532d94f377241af55d7799eac3"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsWriteThenThrow#incrementAll([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsWriteThenThrow#writeForever([BI)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
