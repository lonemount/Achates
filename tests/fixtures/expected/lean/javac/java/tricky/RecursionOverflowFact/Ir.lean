import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionOverflowFact#factInt(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "1")) [(.ret (some (.const .I "1")))] []), (.assign "t1" (.call "tricky.RecursionOverflowFact#factInt(I)I" [(.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.ret (some (.binop "imul" (.load (.local "n")) (.load (.local "t1")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionOverflowFact#factLong(I)J", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "1")) [(.ret (some (.const .J "1")))] []), (.assign "t1" (.call "tricky.RecursionOverflowFact#factLong(I)J" [(.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.ret (some (.binop "lmul" (.conv "i2l" (.load (.local "n"))) (.load (.local "t1")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionOverflowFact#factLongArg(J)J", params := [{ name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.ite (.cmp "icmple" (.binop "lcmp" (.load (.local "n")) (.const .J "1")) (.const .I "0")) [(.ret (some (.const .J "1")))] []), (.assign "t1" (.call "tricky.RecursionOverflowFact#factLongArg(J)J" [(.binop "lsub" (.load (.local "n")) (.const .J "1"))] none)), (.ret (some (.binop "lmul" (.load (.local "n")) (.load (.local "t1")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionOverflowFact#factSat(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "r", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "1")) [(.ret (some (.const .I "1")))] []), (.assign "t1" (.call "tricky.RecursionOverflowFact#factSat(I)I" [(.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.assign "r" (.load (.local "t1")) false), (.checkDivisor (.load (.local "n"))), (.ite (.cmp "icmple" (.load (.local "r")) (.binop "idiv" (.const .I "2147483647") (.load (.local "n")))) [(.ret (some (.binop "imul" (.load (.local "r")) (.load (.local "n")))))] []), (.ret (some (.const .I "2147483647")))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "60ec22fe62a44ba12a1379ffee86c1402bb1ae864a1c379ecbba5160592b71d2"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.RecursionOverflowFact#factInt(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.RecursionOverflowFact#factLong(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.RecursionOverflowFact#factLongArg(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.RecursionOverflowFact#factSat(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
