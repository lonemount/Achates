import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.MutualBoundRefLoopBodyKt#entry([III)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "t1" (.call "ownership.MutualBoundRefLoopBodyKt#run([III)I" [(.load (.local "a")), (.load (.local "n")), (.load (.local "c"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.MutualBoundRefLoopBodyKt#run([III)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }, { name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t4", ty := .I }, { name := "t5", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t6", ty := .I }, { name := "t7", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNewsize (.const .I "4")), (.assign "t1" (.newarray (.arr .I) (.const .I "4")) false), (.assign "t" (.load (.local "t1")) false), (.assign "s" (.load (.local "c")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.ite (.cmp "icmpne" (.binop "iand" (.load (.local "i")) (.const .I "1")) (.const .I "0")) [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "1")), (.assign "t4" (.load (.elem (.local "a") (.const .I "1"))) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "1")), (.assign "t5" (.load (.elem (.local "t") (.const .I "1"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "1")), (.store (.elem (.local "a") (.const .I "1")) (.binop "iadd" (.load (.local "t4")) (.load (.local "t5")))), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "2")) false)] [(.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t") (.const .I "0"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t3" (.load (.elem (.local "a") (.const .I "0"))) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.store (.elem (.local "t") (.const .I "0")) (.binop "iadd" (.load (.local "t2")) (.load (.local "t3")))), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "1")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.assign "t6" (.load (.elem (.local "t") (.const .I "0"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "1")), (.assign "t7" (.load (.elem (.local "a") (.const .I "1"))) false), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "s")) (.load (.local "t6"))) (.load (.local "t7")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "b003201961dc5482fc5a1db2f1166f1741ca946bdf0ff7ed007cf3ad649ceb18"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.MutualBoundRefLoopBodyKt#entry([III)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.MutualBoundRefLoopBodyKt#run([III)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
