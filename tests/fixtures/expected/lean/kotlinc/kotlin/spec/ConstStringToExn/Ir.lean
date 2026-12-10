import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstStringToExnKt#check(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpge" (.load (.local "n")) (.const .I "0")) [(.ret (some (.load (.local "n"))))] []), (.throw "java.lang.IllegalArgumentException")], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstStringToExnKt#emptyMessage(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpne" (.load (.local "n")) (.const .I "0")) [(.ret (some (.load (.local "n"))))] []), (.throw "java.lang.IllegalStateException")], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstStringToExnKt#inLoop([I)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "i" (.const .I "0") false), (.block 0 [(.loop 1 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 1)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.ite (.cmp "icmplt" (.load (.local "t1")) (.const .I "0")) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret none)]), (.throw "java.lang.ArrayIndexOutOfBoundsException")], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstStringToExnKt#noMessage(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpne" (.load (.local "n")) (.const .I "0")) [(.ret (some (.load (.local "n"))))] []), (.throw "java.lang.IllegalArgumentException")], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstStringToExnKt#oddText(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpeq" (.load (.local "n")) (.const .I "1")) [(.throw "java.lang.UnsupportedOperationException")] []), (.ite (.cmp "icmpeq" (.load (.local "n")) (.const .I "2")) [(.throw "java.lang.ArithmeticException")] []), (.ite (.cmp "icmpeq" (.load (.local "n")) (.const .I "3")) [(.throw "java.lang.IllegalStateException")] []), (.ite (.cmp "icmpeq" (.load (.local "n")) (.const .I "4")) [(.throw "java.lang.IndexOutOfBoundsException")] []), (.ite (.cmp "icmpne" (.load (.local "n")) (.const .I "5")) [(.ret (some (.load (.local "n"))))] []), (.throw "java.lang.NullPointerException")], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstStringToExnKt#sameTextTwice(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpeq" (.load (.local "n")) (.const .I "1")) [(.throw "java.lang.UnsupportedOperationException")] []), (.ite (.cmp "icmpne" (.load (.local "n")) (.const .I "2")) [(.ret (some (.load (.local "n"))))] []), (.throw "java.lang.RuntimeException")], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstStringToExnKt#twoMessages(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmplt" (.load (.local "a")) (.const .I "0")) [(.throw "java.lang.IllegalArgumentException")] []), (.ite (.cmp "icmpge" (.load (.local "b")) (.const .I "0")) [(.ret (some (.binop "iadd" (.load (.local "a")) (.load (.local "b")))))] []), (.throw "java.lang.IllegalStateException")], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "db7b425f7bd60fc687057bf88695f05e33cd6cc9e81f2be92b7156f8ef698dd4"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ConstStringToExnKt#check(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstStringToExnKt#emptyMessage(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstStringToExnKt#inLoop([I)V", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstStringToExnKt#noMessage(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstStringToExnKt#oddText(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstStringToExnKt#sameTextTwice(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstStringToExnKt#twoMessages(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
