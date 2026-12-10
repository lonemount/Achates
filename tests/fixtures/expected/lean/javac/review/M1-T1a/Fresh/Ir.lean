import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Fresh#addPost(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.local "x")) false), (.assign "t2" (.load (.local "x")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "x" (.binop "iadd" (.load (.local "t1")) (.load (.local "t2"))) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Fresh#addSelf(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.load (.local "x")) false), (.assign "x" (.const .I "5") false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "5"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Fresh#chain3(JJJJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "e", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.assign "c" (.binop "ladd" (.load (.local "e")) (.const .J "1")) false), (.assign "b" (.binop "ladd" (.load (.local "e")) (.const .J "1")) false), (.assign "a" (.binop "ladd" (.load (.local "e")) (.const .J "1")) false), (.ret (some (.binop "ladd" (.binop "ladd" (.load (.local "a")) (.load (.local "b"))) (.load (.local "c")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Fresh#divAssign(III)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "b" (.load (.local "c")) false), (.checkDivisor (.load (.local "c"))), (.ret (some (.binop "idiv" (.load (.local "a")) (.load (.local "c")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Fresh#divByL2i(IJ)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.conv "l2i" (.load (.local "b")))), (.ret (some (.binop "idiv" (.load (.local "a")) (.conv "l2i" (.load (.local "b"))))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Fresh#divPost(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.load (.local "b")) false), (.assign "b" (.binop "iadd" (.load (.local "b")) (.const .I "1")) false), (.checkDivisor (.load (.local "t1"))), (.ret (some (.binop "idiv" (.load (.local "a")) (.load (.local "t1")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Fresh#divSelf(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkDivisor (.load (.local "b"))), (.assign "t1" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) false), (.assign "a" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) false), (.checkDivisor (.load (.local "a"))), (.ret (some (.binop "idiv" (.load (.local "t1")) (.load (.local "a")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Fresh#divThenPost(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkDivisor (.load (.local "b"))), (.assign "t1" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) false), (.assign "t2" (.load (.local "b")) false), (.assign "b" (.binop "iadd" (.load (.local "b")) (.const .I "1")) false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Fresh#dupDiv(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "y", ty := .I }, { name := "z", ty := .I }], body := [(.checkDivisor (.load (.local "b"))), (.assign "y" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) false), (.assign "z" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) false), (.ret (some (.binop "iadd" (.load (.local "z")) (.load (.local "y")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Fresh#ldivLate(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.checkDivisor (.load (.local "b"))), (.assign "t1" (.binop "ldiv" (.load (.local "a")) (.load (.local "b"))) false), (.assign "b" (.const .J "0") false), (.ret (some (.binop "ladd" (.load (.local "t1")) (.const .J "0"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Fresh#lmulEmbed(J)J", params := [{ name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "y", ty := .J }], body := [(.assign "t1" (.binop "ladd" (.load (.local "l")) (.const .J "1")) false), (.assign "l" (.binop "ladd" (.load (.local "l")) (.const .J "1")) false), (.assign "y" (.binop "lmul" (.load (.local "t1")) (.load (.local "l"))) false), (.ret (some (.load (.local "y"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Fresh#mulEmbed(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "y", ty := .I }], body := [(.assign "t1" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "y" (.binop "imul" (.load (.local "t1")) (.load (.local "x"))) false), (.ret (some (.load (.local "y"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Fresh#nestedDiv(III)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkDivisor (.load (.local "c"))), (.checkDivisor (.binop "idiv" (.load (.local "b")) (.load (.local "c")))), (.assign "t1" (.binop "idiv" (.load (.local "a")) (.binop "idiv" (.load (.local "b")) (.load (.local "c")))) false), (.assign "c" (.const .I "0") false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "0"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Fresh#postTwice(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.local "x")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "t2" (.load (.local "x")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Fresh#remZero(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "b" (.const .I "0") false), (.checkDivisor (.const .I "0")), (.ret (some (.binop "irem" (.load (.local "a")) (.const .I "0"))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Fresh#selfPost(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.load (.local "x")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "x" (.load (.local "t1")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Fresh#shiftPost(IJ)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.load (.local "n")) false), (.assign "n" (.binop "ladd" (.load (.local "n")) (.const .J "1")) false), (.ret (some (.binop "ishl" (.load (.local "a")) (.conv "l2i" (.load (.local "t1"))))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Fresh#twoChecks(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.checkDivisor (.load (.local "b"))), (.ret (some (.binop "iadd" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) (.binop "idiv" (.load (.local "a")) (.load (.local "b"))))))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Fresh#widenPost(I)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .I }], body := [(.assign "t1" (.conv "i2l" (.load (.local "x"))) false), (.assign "t2" (.load (.local "x")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.ret (some (.binop "ladd" (.load (.local "t1")) (.conv "i2l" (.load (.local "t2"))))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "ad3e7a47bcbb68a62315407fe625d205fa4fd3548cdd862f1a4bd34bda37dc82"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Fresh#addPost(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Fresh#addSelf(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Fresh#chain3(JJJJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Fresh#divAssign(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Fresh#divByL2i(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Fresh#divPost(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Fresh#divSelf(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Fresh#divThenPost(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Fresh#dupDiv(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Fresh#ldivLate(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Fresh#lmulEmbed(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Fresh#mulEmbed(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Fresh#nestedDiv(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Fresh#postTwice(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Fresh#remZero(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Fresh#selfPost(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Fresh#shiftPost(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Fresh#twoChecks(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Fresh#widenPost(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
