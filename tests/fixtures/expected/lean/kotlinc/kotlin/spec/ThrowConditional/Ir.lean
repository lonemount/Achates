import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Counter#add(I)V", params := [{ name := "this", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmplt" (.load (.local "d")) (.const .I "0")) [(.throw "java.lang.IllegalArgumentException")] []), (.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Counter" "n")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Counter" "n") (.binop "iadd" (.load (.local "t1")) (.load (.local "d")))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Counter#addChecked(I)I", params := [{ name := "this", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Counter" "n")) false), (.ite (.cmp "icmpgt" (.load (.local "t1")) (.const .I "1000")) [(.throw "java.lang.UnsupportedOperationException")] []), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "spec.Counter" "n")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Counter" "n") (.binop "iadd" (.load (.local "t2")) (.load (.local "d")))), (.checkNonnull (.local "this")), (.assign "t3" (.load (.field (.local "this") "spec.Counter" "n")) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowConditionalKt#checkedStore([III)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.ite (.cmp "icmplt" (.load (.local "i")) (.const .I "0")) [(.throw "java.lang.IllegalArgumentException")] []), (.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.throw "java.lang.ArrayIndexOutOfBoundsException")] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.load (.local "v"))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowConditionalKt#clamp(III)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "lo", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "hi", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpgt" (.load (.local "lo")) (.load (.local "hi"))) [(.throw "java.lang.IllegalArgumentException")] []), (.ite (.cmp "icmplt" (.load (.local "x")) (.load (.local "lo"))) [(.ret (some (.load (.local "lo"))))] []), (.ite (.cmp "icmple" (.load (.local "x")) (.load (.local "hi"))) [(.ret (some (.load (.local "x"))))] []), (.ret (some (.load (.local "hi"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowConditionalKt#divide(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpeq" (.load (.local "b")) (.const .I "0")) [(.throw "java.lang.ArithmeticException")] []), (.checkDivisor (.load (.local "b"))), (.ret (some (.binop "idiv" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowConditionalKt#scan([I)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "i" (.const .I "0") false), (.block 0 [(.loop 1 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 1)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.ite (.cmp "icmplt" (.load (.local "t1")) (.const .I "0")) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret none)]), (.throw "java.lang.IllegalStateException")], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := [{ name := "spec.Counter", kind := "final", super := "java.lang.Object", fields := [{ name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "7ac892c83b4611083d4997af68c8f72b34bee21043924f890e126d13f2c42c31"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.Counter#add(I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Counter#addChecked(I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowConditionalKt#checkedStore([III)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowConditionalKt#clamp(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowConditionalKt#divide(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowConditionalKt#scan([I)V", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
