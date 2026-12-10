import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtWhenElseKt#asArgument(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "s1", ty := .I }], body := [(.assign "s0" (.const .I "3") false), (.switch (.load (.local "x")) [(["0"], [(.assign "s1" (.const .I "1") false)]), (["1"], [(.assign "s1" (.const .I "2") false)])] [(.assign "s1" (.const .I "7") false)]), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "s0")) (.load (.local "s1"))) (.const .I "1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtWhenElseKt#nested(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.switch (.load (.local "a")) [(["0"], [(.switch (.load (.local "b")) [(["0"], [(.assign "s0" (.const .I "1") false)]), (["1"], [(.assign "s0" (.const .I "2") false)])] [(.assign "s0" (.const .I "3") false)])]), (["1"], [(.assign "s0" (.const .I "4") false)])] [(.assign "s0" (.const .I "5") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtWhenElseKt#pick(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.switch (.load (.local "x")) [(["1"], [(.assign "s0" (.const .I "10") false)]), (["2"], [(.assign "s0" (.const .I "20") false)])] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtWhenElseKt#pickLong(I)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .J }], body := [(.switch (.load (.local "x")) [(["1"], [(.assign "s0" (.const .J "10") false)]), (["2"], [(.assign "s0" (.const .J "4294967296") false)])] [(.assign "s0" (.const .J "-1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtWhenElseKt#returnedInBranch(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "v", ty := .I }], body := [(.switch (.load (.local "x")) [(["0"], [(.ret (some (.const .I "-100")))]), (["1"], [(.assign "s0" (.const .I "5") false)]), (["2"], [(.assign "s0" (.const .I "6") false)])] [(.assign "s0" (.const .I "7") false)]), (.assign "v" (.load (.local "s0")) false), (.ret (some (.binop "imul" (.load (.local "v")) (.const .I "2"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "b91ed13d627eca8409a4bea6a9989383a23aaaf6eab06df71146045aab7e2b6d"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.KtWhenElseKt#asArgument(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtWhenElseKt#nested(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtWhenElseKt#pick(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtWhenElseKt#pickLong(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtWhenElseKt#returnedInBranch(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
