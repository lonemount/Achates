import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallRecursion#gcd(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmpeq" (.load (.local "b")) (.const .I "0")) [(.ret (some (.load (.local "a"))))] []), (.checkDivisor (.load (.local "b"))), (.assign "t1" (.call "spec.CallRecursion#gcd(II)I" [(.load (.local "b")), (.binop "irem" (.load (.local "a")) (.load (.local "b")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallRecursion#gcdLong(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.ite (.cmp "icmpeq" (.binop "lcmp" (.load (.local "b")) (.const .J "0")) (.const .I "0")) [(.ret (some (.load (.local "a"))))] []), (.checkDivisor (.load (.local "b"))), (.assign "t1" (.call "spec.CallRecursion#gcdLong(JJ)J" [(.load (.local "b")), (.binop "lrem" (.load (.local "a")) (.load (.local "b")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallRecursion#pow(JI)J", params := [{ name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "e", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.ite (.cmp "icmple" (.load (.local "e")) (.const .I "0")) [(.ret (some (.const .J "1")))] []), (.assign "t1" (.call "spec.CallRecursion#pow(JI)J" [(.load (.local "b")), (.binop "isub" (.load (.local "e")) (.const .I "1"))] none)), (.ret (some (.binop "lmul" (.load (.local "b")) (.load (.local "t1")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallRecursion#sumTo(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.assign "t1" (.call "spec.CallRecursion#sumTo(I)I" [(.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.ret (some (.binop "iadd" (.load (.local "n")) (.load (.local "t1")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "38e55661c640bb27721327c1f031c1ab1331e66452d644d321cd043fd7eae4f3"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.CallRecursion#gcd(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallRecursion#gcdLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallRecursion#pow(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallRecursion#sumTo(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
