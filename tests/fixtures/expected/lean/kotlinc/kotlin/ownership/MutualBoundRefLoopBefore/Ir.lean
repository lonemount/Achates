import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.MutualBoundRefLoopBeforeKt#entry([III)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "t1" (.call "ownership.MutualBoundRefLoopBeforeKt#run([III)I" [(.load (.local "a")), (.load (.local "n")), (.load (.local "c"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.MutualBoundRefLoopBeforeKt#run([III)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }, { name := "i", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }, { name := "t5", ty := .I }, { name := "t6", ty := .I }, { name := "t7", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "s" (.const .I "0") false), (.ite (.cmp "icmple" (.load (.local "c")) (.const .I "0")) [(.assign "s" (.binop "isub" (.const .I "1") (.load (.local "c"))) false)] [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "2")), (.store (.elem (.local "a") (.const .I "2")) (.load (.local "c"))), (.assign "s" (.load (.local "c")) false)]), (.checkNewsize (.const .I "4")), (.assign "t1" (.newarray (.arr .I) (.const .I "4")) false), (.assign "t" (.load (.local "t1")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.binop "iand" (.load (.local "i")) (.const .I "3"))), (.assign "t2" (.load (.elem (.local "t") (.binop "iand" (.load (.local "i")) (.const .I "3")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t3" (.load (.elem (.local "a") (.const .I "0"))) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.binop "iand" (.load (.local "i")) (.const .I "3"))), (.store (.elem (.local "t") (.binop "iand" (.load (.local "i")) (.const .I "3"))) (.binop "iadd" (.binop "iadd" (.load (.local "t2")) (.load (.local "t3"))) (.load (.local "s")))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "1")), (.assign "t4" (.load (.elem (.local "a") (.const .I "1"))) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.assign "t5" (.load (.elem (.local "t") (.const .I "0"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "1")), (.store (.elem (.local "a") (.const .I "1")) (.binop "iadd" (.load (.local "t4")) (.load (.local "t5")))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.assign "t6" (.load (.elem (.local "t") (.const .I "0"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "1")), (.assign "t7" (.load (.elem (.local "a") (.const .I "1"))) false), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "s")) (.load (.local "t6"))) (.load (.local "t7")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "92f6138ef16d8855a5200a4563b2cfeea75457afe2776eb5b4f14953ea26276b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.MutualBoundRefLoopBeforeKt#entry([III)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.MutualBoundRefLoopBeforeKt#run([III)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
