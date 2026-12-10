import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionOverflowFactKt#factInt(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "1")) [(.ret (some (.const .I "1")))] []), (.assign "t1" (.call "tricky.RecursionOverflowFactKt#factInt(I)I" [(.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.ret (some (.binop "imul" (.load (.local "n")) (.load (.local "t1")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionOverflowFactKt#factLong(I)J", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "1")) [(.ret (some (.const .J "1")))] []), (.assign "t1" (.call "tricky.RecursionOverflowFactKt#factLong(I)J" [(.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.ret (some (.binop "lmul" (.conv "i2l" (.load (.local "n"))) (.load (.local "t1")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionOverflowFactKt#factLongArg(J)J", params := [{ name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.ite (.cmp "icmple" (.binop "lcmp" (.load (.local "n")) (.const .J "1")) (.const .I "0")) [(.ret (some (.const .J "1")))] []), (.assign "t1" (.call "tricky.RecursionOverflowFactKt#factLongArg(J)J" [(.binop "lsub" (.load (.local "n")) (.const .J "1"))] none)), (.ret (some (.binop "lmul" (.load (.local "n")) (.load (.local "t1")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionOverflowFactKt#factSat(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "r", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "1")) [(.ret (some (.const .I "1")))] []), (.assign "t1" (.call "tricky.RecursionOverflowFactKt#factSat(I)I" [(.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.assign "r" (.load (.local "t1")) false), (.checkDivisor (.load (.local "n"))), (.ite (.cmp "icmple" (.load (.local "r")) (.binop "idiv" (.const .I "2147483647") (.load (.local "n")))) [(.ret (some (.binop "imul" (.load (.local "r")) (.load (.local "n")))))] []), (.ret (some (.const .I "2147483647")))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "b1a75d4ce25c4687a858d884dc7486beba5ece5df6eb422cbf6cd0dd203c21ca"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.RecursionOverflowFactKt#factInt(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.RecursionOverflowFactKt#factLong(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.RecursionOverflowFactKt#factLongArg(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.RecursionOverflowFactKt#factSat(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
