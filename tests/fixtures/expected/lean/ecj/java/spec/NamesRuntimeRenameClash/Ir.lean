import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesRuntimeRenameClash#boolPair(II)I", params := [{ name := "Bool", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "Bool_", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "isub" (.load (.local "Bool")) (.binop "imul" (.load (.local "Bool_")) (.const .I "4")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesRuntimeRenameClash#bothLocals(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "Java", ty := .I }, { name := "Java_", ty := .I }], body := [(.assign "Java" (.binop "iadd" (.load (.local "a")) (.const .I "7")) false), (.assign "Java_" (.binop "isub" (.load (.local "b")) (.const .I "7")) false), (.ret (some (.binop "isub" (.binop "imul" (.load (.local "Java")) (.const .I "2")) (.load (.local "Java_")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J", params := [{ name := "Bridge", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "Bridge_", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "Bridge__", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ladd" (.binop "ladd" (.load (.local "Bridge")) (.binop "lmul" (.const .J "2") (.load (.local "Bridge_")))) (.binop "lmul" (.const .J "3") (.load (.local "Bridge__"))))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesRuntimeRenameClash#javaDivision(II)I", params := [{ name := "Java", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "Java_", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "Java_"))), (.ret (some (.binop "idiv" (.load (.local "Java")) (.load (.local "Java_")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesRuntimeRenameClash#javaPair(II)I", params := [{ name := "Java", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "Java_", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.binop "imul" (.load (.local "Java")) (.const .I "5")) (.load (.local "Java_")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesRuntimeRenameClash#javaTriple(III)I", params := [{ name := "Java", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "Java_", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "Java__", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.binop "isub" (.load (.local "Java")) (.binop "imul" (.load (.local "Java_")) (.const .I "2"))) (.binop "imul" (.load (.local "Java__")) (.const .I "3")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesRuntimeRenameClash#localAndParam(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "Java_", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "Java", ty := .J }], body := [(.assign "Java" (.binop "lmul" (.load (.local "a")) (.const .J "3")) false), (.ret (some (.binop "lsub" (.load (.local "Java")) (.binop "lmul" (.load (.local "Java_")) (.const .J "2")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "0bdcd4d10fdfaf2378bc80297f3cb90899949d217cbe0b1e21eac8456fcddd4e"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.NamesRuntimeRenameClash#boolPair(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesRuntimeRenameClash#bothLocals(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesRuntimeRenameClash#javaDivision(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesRuntimeRenameClash#javaPair(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesRuntimeRenameClash#javaTriple(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesRuntimeRenameClash#localAndParam(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
