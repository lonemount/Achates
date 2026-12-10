import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyEvalOrder#assignInOperand(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.load (.local "i")) false), (.assign "i" (.const .I "3") false), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "t1")) (.const .I "3")) (.load (.local "i")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyEvalOrder#assignIndex([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.load (.local "i")) false), (.assign "i" (.const .I "2") false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "t1"))), (.store (.elem (.local "a") (.load (.local "t1"))) (.const .I "2")), (.ret (some (.load (.local "i"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyEvalOrder#assignThenUse(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "i" (.const .I "3") false), (.ret (some (.binop "iadd" (.const .I "3") (.load (.local "i")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyEvalOrder#chain(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "c", ty := .I }], body := [(.assign "b" (.binop "iadd" (.load (.local "a")) (.const .I "1")) false), (.assign "t1" (.binop "iadd" (.load (.local "a")) (.const .I "1")) false), (.assign "a" (.binop "iadd" (.load (.local "a")) (.const .I "1")) false), (.assign "c" (.load (.local "t1")) false), (.ret (some (.binop "iadd" (.binop "iadd" (.binop "imul" (.load (.local "a")) (.const .I "100")) (.binop "imul" (.load (.local "b")) (.const .I "10"))) (.load (.local "c")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyEvalOrder#compoundArray([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.const .I "3")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.binop "iadd" (.load (.local "t1")) (.const .I "3"))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyEvalOrder#compoundIndexInc([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.local "i")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "t1"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "t1")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "t1"))), (.store (.elem (.local "a") (.load (.local "t1"))) (.binop "iadd" (.load (.local "t2")) (.const .I "10"))), (.ret (some (.load (.local "i"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyEvalOrder#indexThenRhs([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.local "i")) false), (.assign "i" (.const .I "1") false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "1")), (.assign "t2" (.load (.elem (.local "a") (.const .I "1"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "t1"))), (.store (.elem (.local "a") (.load (.local "t1"))) (.binop "iadd" (.load (.local "t2")) (.load (.local "i")))), (.ret (some (.load (.local "i"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyEvalOrder#longOrder(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.load (.local "x")) false), (.assign "x" (.binop "ladd" (.load (.local "x")) (.const .J "1")) false), (.ret (some (.binop "ladd" (.load (.local "t1")) (.load (.local "x")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyEvalOrder#plusAssignOrder(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.local "i")) false), (.assign "t2" (.load (.local "i")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.assign "i" (.binop "iadd" (.load (.local "t1")) (.binop "iadd" (.load (.local "t2")) (.load (.local "i")))) false), (.ret (some (.load (.local "i"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyEvalOrder#postPost(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.local "i")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.assign "t2" (.load (.local "i")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.ret (some (.binop "isub" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyEvalOrder#prePost(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.assign "t1" (.binop "imul" (.load (.local "i")) (.const .I "10")) false), (.assign "t2" (.load (.local "i")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyEvalOrder#selfAssign(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.load (.local "i")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.assign "i" (.load (.local "t1")) false), (.ret (some (.load (.local "i"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyEvalOrder#xorChain([III)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "j", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "j"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "j")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t3" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "j"))), (.assign "t4" (.load (.elem (.local "a") (.load (.local "j")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.binop "ixor" (.load (.local "t3")) (.load (.local "t4")))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "j"))), (.store (.elem (.local "a") (.load (.local "j"))) (.binop "ixor" (.load (.local "t2")) (.binop "ixor" (.load (.local "t3")) (.load (.local "t4"))))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.binop "ixor" (.load (.local "t1")) (.binop "ixor" (.load (.local "t2")) (.binop "ixor" (.load (.local "t3")) (.load (.local "t4")))))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "d8cce86c53cf54eb8c751457c0d934fcb65d80f0bebf4ef9e254f1a15e0998c0"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.TrickyEvalOrder#assignInOperand(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyEvalOrder#assignIndex([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyEvalOrder#assignThenUse(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyEvalOrder#chain(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyEvalOrder#compoundArray([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyEvalOrder#compoundIndexInc([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyEvalOrder#indexThenRhs([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyEvalOrder#longOrder(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyEvalOrder#plusAssignOrder(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyEvalOrder#postPost(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyEvalOrder#prePost(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyEvalOrder#selfAssign(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyEvalOrder#xorChain([III)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
