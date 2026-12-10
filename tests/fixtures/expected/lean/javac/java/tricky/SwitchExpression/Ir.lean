import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchExpression#arrows(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "t", ty := .I }], body := [(.switch (.load (.local "x")) [(["0"], [(.assign "s0" (.const .I "100") false)]), (["1", "2"], [(.assign "s0" (.const .I "200") false)]), (["3"], [(.assign "t" (.binop "imul" (.load (.local "x")) (.const .I "7")) false), (.assign "s0" (.binop "iadd" (.load (.local "t")) (.const .I "1")) false)])] [(.assign "s0" (.const .I "-1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchExpression#asLong(I)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .J }, { name := "v", ty := .J }], body := [(.switch (.load (.local "x")) [(["1"], [(.assign "s0" (.const .J "10") false)]), (["2"], [(.assign "s0" (.const .J "1099511627776") false)]), (["3"], [(.assign "v" (.conv "i2l" (.load (.local "x"))) false), (.assign "s0" (.binop "lmul" (.binop "lmul" (.load (.local "v")) (.load (.local "v"))) (.const .J "1000003")) false)])] [(.assign "s0" (.const .J "-1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchExpression#nestedExpression(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.switch (.load (.local "a")) [(["0"], [(.switch (.load (.local "b")) [(["0"], [(.assign "s0" (.const .I "1") false)]), (["1"], [(.assign "s0" (.const .I "2") false)])] [(.assign "s0" (.const .I "3") false)])]), (["1"], [(.assign "s0" (.load (.local "b")) false)])] [(.assign "s0" (.binop "iadd" (.load (.local "a")) (.load (.local "b"))) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchExpression#oldStyleYield(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "y", ty := .I }], body := [(.switch (.load (.local "x")) [(["1"], [(.assign "s0" (.const .I "5") false)]), (["2"], [(.assign "s0" (.const .I "6") false)])] [(.assign "s0" (.const .I "7") false)]), (.assign "y" (.load (.local "s0")) false), (.ret (some (.binop "imul" (.load (.local "y")) (.const .I "2"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchExpression#operandOfSum(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "s1", ty := .I }], body := [(.assign "s0" (.const .I "3") false), (.switch (.load (.local "x")) [(["1"], [(.assign "s1" (.const .I "10") false)]), (["2"], [(.assign "s1" (.const .I "20") false)])] [(.assign "s1" (.const .I "0") false)]), (.ret (some (.binop "iadd" (.load (.local "s0")) (.binop "imul" (.load (.local "s1")) (.const .I "2")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "84282f1e7c0070bcbcdad2d6ac452ddbb9bd01288039a75d458fba337bb87329"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.SwitchExpression#arrows(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.SwitchExpression#asLong(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.SwitchExpression#nestedExpression(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.SwitchExpression#oldStyleYield(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.SwitchExpression#operandOfSum(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
