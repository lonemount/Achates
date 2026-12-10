import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace ProofRegression.Models.java.tricky.RecursionGcd.Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionGcd#gcd(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmpeq" (.load (.local "b")) (.const .I "0")) [(.ret (some (.load (.local "a"))))] []), (.checkDivisor (.load (.local "b"))), (.assign "t1" (.call "tricky.RecursionGcd#gcd(II)I" [(.load (.local "b")), (.binop "irem" (.load (.local "a")) (.load (.local "b")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionGcd#gcdAbs(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmplt" (.load (.local "a")) (.const .I "0")) [(.assign "a" (.unop "ineg" (.load (.local "a"))) false)] []), (.ite (.cmp "icmplt" (.load (.local "b")) (.const .I "0")) [(.assign "b" (.unop "ineg" (.load (.local "b"))) false)] []), (.assign "t1" (.call "tricky.RecursionGcd#gcd(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionGcd#gcdLong(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.ite (.cmp "icmpeq" (.binop "lcmp" (.load (.local "b")) (.const .J "0")) (.const .I "0")) [(.ret (some (.load (.local "a"))))] []), (.checkDivisor (.load (.local "b"))), (.assign "t1" (.call "tricky.RecursionGcd#gcdLong(JJ)J" [(.load (.local "b")), (.binop "lrem" (.load (.local "a")) (.load (.local "b")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionGcd#lcm(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "g", ty := .I }], body := [(.assign "t1" (.call "tricky.RecursionGcd#gcd(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.assign "g" (.load (.local "t1")) false), (.ite (.cmp "icmpeq" (.load (.local "g")) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.checkDivisor (.load (.local "g"))), (.ret (some (.binop "imul" (.binop "idiv" (.load (.local "a")) (.load (.local "g"))) (.load (.local "b")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "0b07e98f1e5e345996b4d831f6f2686e8806fabaaec252ba9fbfb96fdce5a691"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.RecursionGcd#gcd(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.RecursionGcd#gcdAbs(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.RecursionGcd#gcdLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.RecursionGcd#lcm(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end ProofRegression.Models.java.tricky.RecursionGcd.Ir
