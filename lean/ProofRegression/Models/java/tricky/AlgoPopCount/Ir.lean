import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace ProofRegression.Models.java.tricky.AlgoPopCount.Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoPopCount#popKernighan(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }], body := [(.assign "c" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpeq" (.load (.local "x")) (.const .I "0")) [(.brk 0)] []), (.assign "x" (.binop "iand" (.load (.local "x")) (.binop "isub" (.load (.local "x")) (.const .I "1"))) false), (.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoPopCount#popLong(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }], body := [(.assign "c" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpeq" (.binop "lcmp" (.load (.local "x")) (.const .J "0")) (.const .I "0")) [(.brk 0)] []), (.assign "c" (.binop "iadd" (.load (.local "c")) (.conv "l2i" (.binop "land" (.load (.local "x")) (.const .J "1")))) false), (.assign "x" (.binop "lushr" (.load (.local "x")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoPopCount#popLongTricks(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "x" (.binop "lsub" (.load (.local "x")) (.binop "land" (.binop "lushr" (.load (.local "x")) (.const .I "1")) (.const .J "6148914691236517205"))) false), (.assign "x" (.binop "ladd" (.binop "land" (.load (.local "x")) (.const .J "3689348814741910323")) (.binop "land" (.binop "lushr" (.load (.local "x")) (.const .I "2")) (.const .J "3689348814741910323"))) false), (.assign "x" (.binop "land" (.binop "ladd" (.load (.local "x")) (.binop "lushr" (.load (.local "x")) (.const .I "4"))) (.const .J "1085102592571150095")) false), (.ret (some (.conv "l2i" (.binop "lushr" (.binop "lmul" (.load (.local "x")) (.const .J "72340172838076673")) (.const .I "56")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoPopCount#popLoop(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }], body := [(.assign "c" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpeq" (.load (.local "x")) (.const .I "0")) [(.brk 0)] []), (.assign "c" (.binop "iadd" (.load (.local "c")) (.binop "iand" (.load (.local "x")) (.const .I "1"))) false), (.assign "x" (.binop "iushr" (.load (.local "x")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoPopCount#popTricks(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "x" (.binop "isub" (.load (.local "x")) (.binop "iand" (.binop "iushr" (.load (.local "x")) (.const .I "1")) (.const .I "1431655765"))) false), (.assign "x" (.binop "iadd" (.binop "iand" (.load (.local "x")) (.const .I "858993459")) (.binop "iand" (.binop "iushr" (.load (.local "x")) (.const .I "2")) (.const .I "858993459"))) false), (.assign "x" (.binop "iand" (.binop "iadd" (.load (.local "x")) (.binop "iushr" (.load (.local "x")) (.const .I "4"))) (.const .I "252645135")) false), (.ret (some (.binop "iushr" (.binop "imul" (.load (.local "x")) (.const .I "16843009")) (.const .I "24"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoPopCount#sameCount(II)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t1" (.call "tricky.AlgoPopCount#popKernighan(I)I" [(.load (.local "a"))] none)), (.assign "t2" (.call "tricky.AlgoPopCount#popTricks(I)I" [(.load (.local "b"))] none)), (.ite (.cmp "icmpne" (.load (.local "t1")) (.load (.local "t2"))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "b6965089214c764bc3af72b37faa5c540d00fe593294f00293176ff42c4bcc11"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.AlgoPopCount#popKernighan(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoPopCount#popLong(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoPopCount#popLongTricks(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoPopCount#popLoop(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoPopCount#popTricks(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoPopCount#sameCount(II)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end ProofRegression.Models.java.tricky.AlgoPopCount.Ir
