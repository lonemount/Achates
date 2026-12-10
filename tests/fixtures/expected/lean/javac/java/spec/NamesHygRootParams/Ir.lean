import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesHygRootParams#both(II)I", params := [{ name := "_hyg", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "_root_", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "isub" (.load (.local "_hyg")) (.load (.local "_root_")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesHygRootParams#divHyg(JJ)J", params := [{ name := "_hyg", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "d"))), (.ret (some (.binop "ldiv" (.load (.local "_hyg")) (.load (.local "d")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesHygRootParams#divRoot(II)I", params := [{ name := "_root_", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "d"))), (.ret (some (.binop "idiv" (.load (.local "_root_")) (.load (.local "d")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesHygRootParams#hyg(II)I", params := [{ name := "_hyg", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "isub" (.load (.local "_hyg")) (.binop "imul" (.const .I "3") (.load (.local "a"))))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesHygRootParams#hygPair(II)I", params := [{ name := "_hyg", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "_hyg_", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.binop "imul" (.load (.local "_hyg")) (.const .I "5")) (.load (.local "_hyg_")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesHygRootParams#locals(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "_hyg", ty := .J }, { name := "_root_", ty := .J }], body := [(.assign "_hyg" (.binop "lmul" (.load (.local "a")) (.const .J "3")) false), (.assign "_root_" (.binop "lsub" (.load (.local "b")) (.load (.local "_hyg"))) false), (.ret (some (.binop "lxor" (.load (.local "_root_")) (.load (.local "_hyg")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesHygRootParams#remRoot(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "_root_", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "_root_"))), (.ret (some (.binop "irem" (.load (.local "a")) (.load (.local "_root_")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesHygRootParams#root(II)I", params := [{ name := "_root_", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.binop "imul" (.load (.local "_root_")) (.const .I "2")) (.load (.local "a")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesHygRootParams#rootPair(II)I", params := [{ name := "_root_", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "_root__", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "isub" (.load (.local "_root_")) (.binop "imul" (.load (.local "_root__")) (.const .I "2")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "f87ac32a47dba73cbfeb28fc0cb76acd6464b6dee7c5e148552d66692e94c29e"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.NamesHygRootParams#both(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesHygRootParams#divHyg(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesHygRootParams#divRoot(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesHygRootParams#hyg(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesHygRootParams#hygPair(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesHygRootParams#locals(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesHygRootParams#remRoot(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesHygRootParams#root(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesHygRootParams#rootPair(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
