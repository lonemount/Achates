import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoPopCountKt#popKernighan(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "y", ty := .I }, { name := "c", ty := .I }], body := [(.assign "y" (.load (.local "x")) false), (.assign "c" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpeq" (.load (.local "y")) (.const .I "0")) [(.brk 0)] []), (.assign "y" (.binop "iand" (.load (.local "y")) (.binop "isub" (.load (.local "y")) (.const .I "1"))) false), (.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoPopCountKt#popLong(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "y", ty := .J }, { name := "c", ty := .I }], body := [(.assign "y" (.load (.local "x")) false), (.assign "c" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpeq" (.binop "lcmp" (.load (.local "y")) (.const .J "0")) (.const .I "0")) [(.brk 0)] []), (.assign "c" (.binop "iadd" (.load (.local "c")) (.conv "l2i" (.binop "land" (.load (.local "y")) (.const .J "1")))) false), (.assign "y" (.binop "lushr" (.load (.local "y")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoPopCountKt#popLongTricks(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "y", ty := .J }], body := [(.assign "y" (.load (.local "x")) false), (.assign "y" (.binop "lsub" (.load (.local "y")) (.binop "land" (.binop "lushr" (.load (.local "y")) (.const .I "1")) (.const .J "6148914691236517205"))) false), (.assign "y" (.binop "ladd" (.binop "land" (.load (.local "y")) (.const .J "3689348814741910323")) (.binop "land" (.binop "lushr" (.load (.local "y")) (.const .I "2")) (.const .J "3689348814741910323"))) false), (.assign "y" (.binop "land" (.binop "ladd" (.load (.local "y")) (.binop "lushr" (.load (.local "y")) (.const .I "4"))) (.const .J "1085102592571150095")) false), (.ret (some (.conv "l2i" (.binop "lushr" (.binop "lmul" (.load (.local "y")) (.const .J "72340172838076673")) (.const .I "56")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoPopCountKt#popLoop(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "y", ty := .I }, { name := "c", ty := .I }], body := [(.assign "y" (.load (.local "x")) false), (.assign "c" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpeq" (.load (.local "y")) (.const .I "0")) [(.brk 0)] []), (.assign "c" (.binop "iadd" (.load (.local "c")) (.binop "iand" (.load (.local "y")) (.const .I "1"))) false), (.assign "y" (.binop "iushr" (.load (.local "y")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoPopCountKt#popTricks(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "y", ty := .I }], body := [(.assign "y" (.load (.local "x")) false), (.assign "y" (.binop "isub" (.load (.local "y")) (.binop "iand" (.binop "iushr" (.load (.local "y")) (.const .I "1")) (.const .I "1431655765"))) false), (.assign "y" (.binop "iadd" (.binop "iand" (.load (.local "y")) (.const .I "858993459")) (.binop "iand" (.binop "iushr" (.load (.local "y")) (.const .I "2")) (.const .I "858993459"))) false), (.assign "y" (.binop "iand" (.binop "iadd" (.load (.local "y")) (.binop "iushr" (.load (.local "y")) (.const .I "4"))) (.const .I "252645135")) false), (.ret (some (.binop "iushr" (.binop "imul" (.load (.local "y")) (.const .I "16843009")) (.const .I "24"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoPopCountKt#sameCount(II)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t1" (.call "tricky.AlgoPopCountKt#popKernighan(I)I" [(.load (.local "a"))] none)), (.assign "t2" (.call "tricky.AlgoPopCountKt#popTricks(I)I" [(.load (.local "b"))] none)), (.ite (.cmp "icmpne" (.load (.local "t1")) (.load (.local "t2"))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "1b626234ed735991709938d80e92ac1b378632f3803f8e2836eaf0eb9379b287"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.AlgoPopCountKt#popKernighan(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoPopCountKt#popLong(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoPopCountKt#popLongTricks(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoPopCountKt#popLoop(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoPopCountKt#popTricks(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoPopCountKt#sameCount(II)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
