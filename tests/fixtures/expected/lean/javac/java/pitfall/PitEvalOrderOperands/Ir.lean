import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitEvalOrderOperands#aliasWrite([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t", ty := (.arr .I) }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t" (.load (.local "a")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.store (.elem (.local "t") (.const .I "0")) (.const .I "3")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t2" (.load (.elem (.local "a") (.const .I "0"))) false), (.ret (some (.binop "iadd" (.binop "iadd" (.binop "imul" (.load (.local "t1")) (.const .I "10")) (.const .I "3")) (.load (.local "t2")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitEvalOrderOperands#bothSides([I[I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.const .I "1")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.const .I "0")), (.store (.elem (.local "b") (.const .I "0")) (.binop "iadd" (.load (.local "t1")) (.const .I "1"))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t2" (.load (.elem (.local "a") (.const .I "0"))) false), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.const .I "0")), (.assign "t3" (.load (.elem (.local "b") (.const .I "0"))) false), (.ret (some (.binop "iadd" (.binop "iadd" (.binop "iadd" (.const .I "1") (.binop "iadd" (.load (.local "t1")) (.const .I "1"))) (.load (.local "t2"))) (.load (.local "t3")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitEvalOrderOperands#byteOperand([BI)I", params := [{ name := "a", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.conv "i2b" (.load (.local "x")))), (.ret (some (.binop "iadd" (.load (.local "t1")) (.conv "i2b" (.load (.local "x"))))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitEvalOrderOperands#condWrite([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t2", ty := .I }, { name := "s0", ty := .I }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.load (.local "x"))), (.ite (.cmp "icmple" (.load (.local "x")) (.const .I "0")) [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t2" (.load (.elem (.local "a") (.const .I "0"))) false), (.assign "s0" (.unop "ineg" (.load (.local "t2"))) false)] [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.assign "s0" (.load (.local "t1")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitEvalOrderOperands#divisorWrite([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.binop "isub" (.load (.local "x")) (.const .I "1"))), (.checkDivisor (.binop "isub" (.load (.local "x")) (.const .I "1"))), (.ret (some (.binop "idiv" (.load (.local "x")) (.binop "isub" (.load (.local "x")) (.const .I "1")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitEvalOrderOperands#longOperand([JJ)J", params := [{ name := "a", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.load (.local "x"))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t2" (.load (.elem (.local "a") (.const .I "0"))) false), (.ret (some (.binop "ladd" (.load (.local "t1")) (.binop "lmul" (.load (.local "x")) (.load (.local "t2"))))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitEvalOrderOperands#postIncElem([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.binop "iadd" (.load (.local "t1")) (.const .I "1"))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "i")))) false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitEvalOrderOperands#preIncElem([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.binop "iadd" (.load (.local "t1")) (.const .I "1"))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "i")))) false), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "t1")) (.const .I "1")) (.load (.local "t2")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitEvalOrderOperands#productWrite([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.const .I "4")), (.ret (some (.binop "imul" (.load (.local "t1")) (.const .I "4"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitEvalOrderOperands#readThenWrite([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.const .I "5")), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "5"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitEvalOrderOperands#storeInOperand([I[II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.load (.local "i"))), (.store (.elem (.local "b") (.load (.local "i"))) (.binop "iadd" (.load (.local "t1")) (.const .I "1"))), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "b") (.load (.local "i")))) false), (.ret (some (.binop "iadd" (.binop "imul" (.binop "iadd" (.load (.local "t1")) (.const .I "1")) (.const .I "2")) (.load (.local "t2")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitEvalOrderOperands#writeThenRead([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.const .I "5")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.ret (some (.binop "iadd" (.const .I "5") (.load (.local "t1")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "c79e1ad4418b01265073eff4ebbc5fccba125cdd3e39be14de03e854958c5c79"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitEvalOrderOperands#aliasWrite([I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitEvalOrderOperands#bothSides([I[I)I", [0, 1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitEvalOrderOperands#byteOperand([BI)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitEvalOrderOperands#condWrite([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitEvalOrderOperands#divisorWrite([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitEvalOrderOperands#longOperand([JJ)J", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitEvalOrderOperands#postIncElem([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitEvalOrderOperands#preIncElem([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitEvalOrderOperands#productWrite([I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitEvalOrderOperands#readThenWrite([I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitEvalOrderOperands#storeInOperand([I[II)I", [1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitEvalOrderOperands#writeThenRead([I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
