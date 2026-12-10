import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesLeanKeywordParams#atFrom(JJ)J", params := [{ name := "at", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "from", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lsub" (.load (.local "at")) (.binop "lmul" (.const .J "5") (.load (.local "from"))))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesLeanKeywordParams#defLet(II)I", params := [{ name := "def", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "let", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.binop "imul" (.load (.local "def")) (.const .I "3")) (.load (.local "let")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesLeanKeywordParams#endFun(II)I", params := [{ name := "end", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "fun", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "isub" (.load (.local "end")) (.binop "imul" (.const .I "2") (.load (.local "fun"))))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesLeanKeywordParams#instanceStructure(III)I", params := [{ name := "instance", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "structure", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "namespace", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.binop "isub" (.load (.local "instance")) (.load (.local "structure"))) (.binop "imul" (.const .I "2") (.load (.local "namespace"))))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesLeanKeywordParams#keywordDivision(II)I", params := [{ name := "end", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "fun", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "fun"))), (.ret (some (.binop "idiv" (.load (.local "end")) (.load (.local "fun")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J", params := [{ name := "end", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "fun", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "fun"))), (.ret (some (.binop "ldiv" (.load (.local "end")) (.load (.local "fun")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesLeanKeywordParams#keywordLocals(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "end", ty := .J }, { name := "fun", ty := .J }, { name := "let", ty := .J }], body := [(.assign "end" (.binop "lmul" (.load (.local "a")) (.const .J "3")) false), (.assign "fun" (.binop "lsub" (.load (.local "b")) (.load (.local "end"))) false), (.assign "let" (.binop "lxor" (.load (.local "end")) (.load (.local "fun"))) false), (.ret (some (.binop "ladd" (.load (.local "let")) (.load (.local "a")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesLeanKeywordParams#keywordRem(II)I", params := [{ name := "end", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "fun", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "fun"))), (.ret (some (.binop "irem" (.load (.local "end")) (.load (.local "fun")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesLeanKeywordParams#keywordRemLong(JJ)J", params := [{ name := "end", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "fun", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "fun"))), (.ret (some (.binop "lrem" (.load (.local "end")) (.load (.local "fun")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesLeanKeywordParams#matchWith(II)I", params := [{ name := "match", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "with", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.binop "isub" (.load (.local "match")) (.load (.local "with"))) (.const .I "7"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesLeanKeywordParams#openTheorem(II)I", params := [{ name := "open", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "theorem", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.binop "ixor" (.load (.local "open")) (.load (.local "theorem"))) (.load (.local "open")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesLeanKeywordParams#typeSortProp(III)I", params := [{ name := "Type", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "Sort", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "Prop", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.binop "iadd" (.binop "imul" (.load (.local "Type")) (.const .I "100")) (.binop "imul" (.load (.local "Sort")) (.const .I "10"))) (.load (.local "Prop")))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesLeanKeywordParams#whereThen(II)I", params := [{ name := "where", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "then", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "show", ty := .I }], body := [(.assign "show" (.binop "iadd" (.load (.local "where")) (.load (.local "then"))) false), (.ret (some (.binop "isub" (.load (.local "show")) (.binop "imul" (.load (.local "then")) (.const .I "2")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "f9d92357d285cd6287db5176d000e09f78104e31acb9d15539360e9e8bd271e3"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.NamesLeanKeywordParams#atFrom(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesLeanKeywordParams#defLet(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesLeanKeywordParams#endFun(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesLeanKeywordParams#instanceStructure(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesLeanKeywordParams#keywordDivision(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesLeanKeywordParams#keywordLocals(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesLeanKeywordParams#keywordRem(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesLeanKeywordParams#keywordRemLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesLeanKeywordParams#matchWith(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesLeanKeywordParams#openTheorem(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesLeanKeywordParams#typeSortProp(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesLeanKeywordParams#whereThen(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
