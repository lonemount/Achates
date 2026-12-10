import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoPopNegativeKt#parity(I)I", params := [{ name := "x0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }], body := [(.assign "x" (.load (.local "x0")) false), (.assign "x" (.binop "ixor" (.load (.local "x")) (.binop "iushr" (.load (.local "x")) (.const .I "16"))) false), (.assign "x" (.binop "ixor" (.load (.local "x")) (.binop "iushr" (.load (.local "x")) (.const .I "8"))) false), (.assign "x" (.binop "ixor" (.load (.local "x")) (.binop "iushr" (.load (.local "x")) (.const .I "4"))) false), (.assign "x" (.binop "ixor" (.load (.local "x")) (.binop "iushr" (.load (.local "x")) (.const .I "2"))) false), (.assign "x" (.binop "ixor" (.load (.local "x")) (.binop "iushr" (.load (.local "x")) (.const .I "1"))) false), (.ret (some (.binop "iand" (.load (.local "x")) (.const .I "1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoPopNegativeKt#popAgree(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }, { name := "s0", ty := .I }], body := [(.block 0 [(.assign "t1" (.call "tricky.AlgoPopNegativeKt#popLoop(I)I" [(.load (.local "x"))] none)), (.assign "t2" (.call "tricky.AlgoPopNegativeKt#popSwar(I)I" [(.load (.local "x"))] none)), (.ite (.cmp "icmpeq" (.load (.local "t1")) (.load (.local "t2"))) [(.assign "t3" (.call "tricky.AlgoPopNegativeKt#popSwar(I)I" [(.load (.local "x"))] none)), (.assign "t4" (.call "tricky.AlgoPopNegativeKt#popLib(I)I" [(.load (.local "x"))] none)), (.ite (.cmp "icmpeq" (.load (.local "t3")) (.load (.local "t4"))) [(.assign "s0" (.const .I "1") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoPopNegativeKt#popArray([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "c" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "t2" (.call "tricky.AlgoPopNegativeKt#popKernighan(I)I" [(.load (.local "t1"))] none)), (.assign "c" (.binop "iadd" (.load (.local "c")) (.load (.local "t2"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoPopNegativeKt#popKernighan(I)I", params := [{ name := "x0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }, { name := "c", ty := .I }], body := [(.assign "x" (.load (.local "x0")) false), (.assign "c" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpeq" (.load (.local "x")) (.const .I "0")) [(.brk 0)] []), (.assign "x" (.binop "iand" (.load (.local "x")) (.binop "isub" (.load (.local "x")) (.const .I "1"))) false), (.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoPopNegativeKt#popKernighanLong(J)I", params := [{ name := "x0", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .J }, { name := "c", ty := .I }], body := [(.assign "x" (.load (.local "x0")) false), (.assign "c" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpeq" (.binop "lcmp" (.load (.local "x")) (.const .J "0")) (.const .I "0")) [(.brk 0)] []), (.assign "x" (.binop "land" (.load (.local "x")) (.binop "lsub" (.load (.local "x")) (.const .J "1"))) false), (.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoPopNegativeKt#popLib(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#bitCount(I)I" [(.load (.local "x"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoPopNegativeKt#popLoop(I)I", params := [{ name := "x0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }, { name := "c", ty := .I }], body := [(.assign "x" (.load (.local "x0")) false), (.assign "c" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpeq" (.load (.local "x")) (.const .I "0")) [(.brk 0)] []), (.assign "c" (.binop "iadd" (.load (.local "c")) (.binop "iand" (.load (.local "x")) (.const .I "1"))) false), (.assign "x" (.binop "iushr" (.load (.local "x")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoPopNegativeKt#popLoopLong(J)I", params := [{ name := "x0", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .J }, { name := "c", ty := .I }], body := [(.assign "x" (.load (.local "x0")) false), (.assign "c" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpeq" (.binop "lcmp" (.load (.local "x")) (.const .J "0")) (.const .I "0")) [(.brk 0)] []), (.assign "c" (.binop "iadd" (.load (.local "c")) (.conv "l2i" (.binop "land" (.load (.local "x")) (.const .J "1")))) false), (.assign "x" (.binop "lushr" (.load (.local "x")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoPopNegativeKt#popSwar(I)I", params := [{ name := "x0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }], body := [(.assign "x" (.load (.local "x0")) false), (.assign "x" (.binop "isub" (.load (.local "x")) (.binop "iand" (.binop "iushr" (.load (.local "x")) (.const .I "1")) (.const .I "1431655765"))) false), (.assign "x" (.binop "iadd" (.binop "iand" (.load (.local "x")) (.const .I "858993459")) (.binop "iand" (.binop "iushr" (.load (.local "x")) (.const .I "2")) (.const .I "858993459"))) false), (.assign "x" (.binop "iand" (.binop "iadd" (.load (.local "x")) (.binop "iushr" (.load (.local "x")) (.const .I "4"))) (.const .I "252645135")) false), (.ret (some (.binop "iushr" (.binop "imul" (.load (.local "x")) (.const .I "16843009")) (.const .I "24"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoPopNegativeKt#popSwarLong(J)I", params := [{ name := "x0", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .J }], body := [(.assign "x" (.load (.local "x0")) false), (.assign "x" (.binop "lsub" (.load (.local "x")) (.binop "land" (.binop "lushr" (.load (.local "x")) (.const .I "1")) (.const .J "6148914691236517205"))) false), (.assign "x" (.binop "ladd" (.binop "land" (.load (.local "x")) (.const .J "3689348814741910323")) (.binop "land" (.binop "lushr" (.load (.local "x")) (.const .I "2")) (.const .J "3689348814741910323"))) false), (.assign "x" (.binop "land" (.binop "ladd" (.load (.local "x")) (.binop "lushr" (.load (.local "x")) (.const .I "4"))) (.const .J "1085102592571150095")) false), (.ret (some (.conv "l2i" (.binop "lushr" (.binop "lmul" (.load (.local "x")) (.const .J "72340172838076673")) (.const .I "56")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "244c12b846c816e50664152c03f84f2e1b4177b71a41f8d46aafad3fe9ebf51e"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.AlgoPopNegativeKt#parity(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoPopNegativeKt#popAgree(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoPopNegativeKt#popArray([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoPopNegativeKt#popKernighan(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoPopNegativeKt#popKernighanLong(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoPopNegativeKt#popLib(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoPopNegativeKt#popLoop(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoPopNegativeKt#popLoopLong(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoPopNegativeKt#popSwar(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoPopNegativeKt#popSwarLong(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
