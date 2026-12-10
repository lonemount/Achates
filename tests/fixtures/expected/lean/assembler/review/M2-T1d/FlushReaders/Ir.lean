import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.FlushReaders#cmpBothRead(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "s0" (.load (.local "p0")) false), (.loop 0 [(.assign "t1" (.load (.local "s0")) false), (.assign "t2" (.binop "iadd" (.load (.local "s0")) (.load (.local "p0"))) false), (.assign "s0" (.binop "iadd" (.load (.local "s0")) (.const .I "1")) false), (.ite (.cmp "icmplt" (.load (.local "t1")) (.load (.local "t2"))) [(.brk 0)] []), (.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false), (.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.brk 0)] [])]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.FlushReaders#selectorReads(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "s0" (.load (.local "p0")) false), (.block 0 [(.block 1 [(.loop 2 [(.assign "t1" (.load (.local "s0")) false), (.assign "s0" (.binop "iadd" (.load (.local "s0")) (.const .I "1")) false), (.switch (.load (.local "t1")) [(["0"], [(.brk 0)]), (["1"], [(.brk 1)])] [(.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false), (.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.brk 2)] [])])]), (.ret (some (.load (.local "s0"))))]), (.ret (some (.load (.local "s0"))))]), (.ret (some (.binop "iadd" (.load (.local "s0")) (.const .I "2"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.FlushReaders#twoRead(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "s1", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }, { name := "s2", ty := .I }, { name := "s3", ty := .I }], body := [(.assign "s0" (.load (.local "p0")) false), (.assign "s1" (.load (.local "p1")) false), (.ite (.cmp "icmpne" (.load (.local "p0")) (.const .I "0")) [(.assign "t1" (.load (.local "s0")) false), (.assign "s0" (.load (.local "s1")) false), (.assign "s1" (.load (.local "t1")) false)] []), (.assign "t2" (.load (.local "s0")) false), (.assign "t3" (.binop "iadd" (.load (.local "s0")) (.load (.local "s1"))) false), (.assign "s0" (.binop "iadd" (.load (.local "s0")) (.load (.local "s1"))) false), (.assign "t4" (.load (.local "s1")) false), (.assign "s1" (.load (.local "t2")) false), (.assign "s2" (.load (.local "t4")) false), (.assign "s3" (.load (.local "t3")) false), (.ret (some (.binop "isub" (.load (.local "s0")) (.binop "isub" (.load (.local "s1")) (.binop "isub" (.load (.local "s2")) (.load (.local "s3")))))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "e948e8aafd77a5d0ecce0c8f4bf86d3bd860e5411deaa72feadd9d07539b7aeb"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.FlushReaders#cmpBothRead(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.FlushReaders#selectorReads(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.FlushReaders#twoRead(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
