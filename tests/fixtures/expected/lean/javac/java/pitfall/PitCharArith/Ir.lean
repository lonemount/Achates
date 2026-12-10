import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharArith#average(CC)I", params := [{ name := "a", ty := .C, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }], body := [(.assign "a_1" (.conv "ofChar" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofChar" (.load (.local "b"))) false), (.checkDivisor (.const .I "2")), (.ret (some (.binop "idiv" (.binop "iadd" (.load (.local "a_1")) (.load (.local "b_1"))) (.const .I "2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharArith#diff(CC)I", params := [{ name := "a", ty := .C, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }], body := [(.assign "a_1" (.conv "ofChar" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofChar" (.load (.local "b"))) false), (.ret (some (.binop "isub" (.load (.local "a_1")) (.load (.local "b_1")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharArith#digit(I)C", params := [{ name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "toChar" (.conv "i2c" (.binop "iadd" (.const .I "48") (.load (.local "d")))))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharArith#digitValue(C)I", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.ret (some (.binop "isub" (.load (.local "c_1")) (.const .I "48"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharArith#hash([C)I", params := [{ name := "a", ty := (.arr .C), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "h", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "h" (.const .I "7") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "h" (.binop "iadd" (.binop "imul" (.load (.local "h")) (.const .I "31")) (.load (.local "t1"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "h"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharArith#minusOneChar(C)C", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.ret (some (.conv "toChar" (.conv "i2c" (.binop "isub" (.load (.local "c_1")) (.const .I "1"))))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharArith#minusOneInt(C)I", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.ret (some (.binop "isub" (.load (.local "c_1")) (.const .I "1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharArith#plusOneChar(C)C", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.ret (some (.conv "toChar" (.conv "i2c" (.binop "iadd" (.load (.local "c_1")) (.const .I "1"))))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharArith#plusOneInt(C)I", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.ret (some (.binop "iadd" (.load (.local "c_1")) (.const .I "1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharArith#product(CC)I", params := [{ name := "a", ty := .C, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }], body := [(.assign "a_1" (.conv "ofChar" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofChar" (.load (.local "b"))) false), (.ret (some (.binop "imul" (.load (.local "a_1")) (.load (.local "b_1")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharArith#sumChars(CC)C", params := [{ name := "a", ty := .C, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }], body := [(.assign "a_1" (.conv "ofChar" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofChar" (.load (.local "b"))) false), (.ret (some (.conv "toChar" (.conv "i2c" (.binop "iadd" (.load (.local "a_1")) (.load (.local "b_1")))))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharArith#toUpper(C)C", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.block 0 [(.ite (.cmp "icmpge" (.load (.local "c_1")) (.const .I "97")) [(.ite (.cmp "icmple" (.load (.local "c_1")) (.const .I "122")) [(.assign "s0" (.binop "isub" (.load (.local "c_1")) (.const .I "32")) false), (.brk 0)] [])] []), (.assign "s0" (.load (.local "c_1")) false)]), (.ret (some (.conv "toChar" (.conv "i2c" (.load (.local "s0"))))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "af444a787dd88f74034418205e01dd63b8d63e62869736bbf1ff2b1dc1299137"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitCharArith#average(CC)I", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharArith#diff(CC)I", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharArith#digit(I)C", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharArith#digitValue(C)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharArith#hash([C)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharArith#minusOneChar(C)C", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharArith#minusOneInt(C)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharArith#plusOneChar(C)C", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharArith#plusOneInt(C)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharArith#product(CC)I", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharArith#sumChars(CC)C", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharArith#toUpper(C)C", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
