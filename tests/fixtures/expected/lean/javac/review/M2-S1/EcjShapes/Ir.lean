import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#boolAndFalse(Z)Z", params := [{ name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.ret (some (.conv "toBool" (.binop "iand" (.load (.local "b_1")) (.const .I "0")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#boolAndTrue(Z)Z", params := [{ name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.ret (some (.conv "toBool" (.binop "iand" (.load (.local "b_1")) (.const .I "1")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#boolLocal(Z)Z", params := [{ name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }, { name := "c", ty := .I }], body := [(.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.assign "c" (.binop "iand" (.load (.local "b_1")) (.const .I "1")) false), (.ret (some (.conv "toBool" (.binop "ior" (.load (.local "c")) (.const .I "0")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#boolOrFalse(Z)Z", params := [{ name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.ret (some (.conv "toBool" (.binop "ior" (.load (.local "b_1")) (.const .I "0")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#boolOrTrue(Z)Z", params := [{ name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.ret (some (.conv "toBool" (.binop "ior" (.load (.local "b_1")) (.const .I "1")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#boolXorFalse(Z)Z", params := [{ name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.ret (some (.conv "toBool" (.binop "ixor" (.load (.local "b_1")) (.const .I "0")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#chain(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "y", ty := .I }, { name := "x", ty := .I }], body := [(.assign "y" (.binop "iadd" (.load (.local "a")) (.const .I "1")) false), (.assign "x" (.binop "iadd" (.load (.local "a")) (.const .I "1")) false), (.ret (some (.binop "imul" (.load (.local "x")) (.load (.local "y")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#deadAfterUsed(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }, { name := "u", ty := .I }], body := [(.assign "r" (.binop "imul" (.load (.local "a")) (.load (.local "b"))) false), (.checkDivisor (.load (.local "b"))), (.assign "u" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) false), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#deadConst(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "k", ty := .I }], body := [(.assign "k" (.const .I "5") false), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#deadConstLong(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "k", ty := .J }], body := [(.assign "k" (.const .J "5") false), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#deadDivChain(III)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "q", ty := .I }, { name := "r", ty := .I }], body := [(.checkDivisor (.load (.local "b"))), (.assign "q" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) false), (.checkDivisor (.load (.local "c"))), (.assign "r" (.binop "idiv" (.load (.local "q")) (.load (.local "c"))) false), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#deadOverwritten(III)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }], body := [(.checkDivisor (.load (.local "b"))), (.assign "x" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) false), (.assign "x" (.load (.local "c")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#divAndZero(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "iand" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) (.const .I "0"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#divAndZeroLong(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "land" (.binop "ldiv" (.load (.local "a")) (.load (.local "b"))) (.const .J "0"))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#divDead(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "q", ty := .I }], body := [(.checkDivisor (.load (.local "b"))), (.assign "q" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) false), (.ret (some (.const .I "0")))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#divDeadLong(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "q", ty := .J }], body := [(.checkDivisor (.load (.local "b"))), (.assign "q" (.binop "ldiv" (.load (.local "a")) (.load (.local "b"))) false), (.ret (some (.const .J "0")))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#divTimesZero(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "imul" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) (.const .I "0"))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#dupStore(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }, { name := "y", ty := .I }, { name := "z", ty := .I }], body := [(.assign "x" (.load (.local "a")) false), (.assign "y" (.load (.local "x")) false), (.assign "z" (.load (.local "y")) false), (.ret (some (.load (.local "z"))))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#finalDivisor(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "K", ty := .J }], body := [(.assign "K" (.const .J "4294967296") false), (.checkDivisor (.const .J "4294967296")), (.ret (some (.binop "ldiv" (.load (.local "a")) (.const .J "4294967296"))))], outlines := [] })

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#finalLocal(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "K", ty := .I }], body := [(.assign "K" (.const .I "7") false), (.ret (some (.binop "imul" (.load (.local "a")) (.const .I "7"))))], outlines := [] })

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#finalZeroDivisor(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "Z", ty := .I }], body := [(.assign "Z" (.const .I "0") false), (.checkDivisor (.const .I "0")), (.ret (some (.binop "idiv" (.load (.local "a")) (.const .I "0"))))], outlines := [] })

def «#method21» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#intAndZero(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iand" (.load (.local "a")) (.const .I "0"))))], outlines := [] })

def «#method22» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#intOrZero(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ior" (.load (.local "a")) (.const .I "0"))))], outlines := [] })

def «#method23» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#intShiftZero(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishl" (.load (.local "a")) (.const .I "0"))))], outlines := [] })

def «#method24» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#intXorZero(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ixor" (.load (.local "a")) (.const .I "0"))))], outlines := [] })

def «#method25» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#longAndZero(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "land" (.load (.local "a")) (.const .J "0"))))], outlines := [] })

def «#method26» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#longOrZero(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lor" (.load (.local "a")) (.const .J "0"))))], outlines := [] })

def «#method27» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#minusOne(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "a" (.binop "isub" (.load (.local "a")) (.const .I "1")) false), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method28» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#plusBig(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "a" (.binop "iadd" (.load (.local "a")) (.const .I "200")) false), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method29» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#plusHuge(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "a" (.binop "iadd" (.load (.local "a")) (.const .I "70000")) false), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method30» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#plusOne(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "a" (.binop "iadd" (.load (.local "a")) (.const .I "1")) false), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method31» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#postInc(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "b", ty := .I }], body := [(.assign "t1" (.load (.local "a")) false), (.assign "a" (.binop "iadd" (.load (.local "a")) (.const .I "1")) false), (.assign "b" (.load (.local "t1")) false), (.ret (some (.binop "iadd" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method32» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#remDead(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.checkDivisor (.load (.local "b"))), (.assign "r" (.binop "irem" (.load (.local "a")) (.load (.local "b"))) false), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method33» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#remDeadLong(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .J }], body := [(.checkDivisor (.load (.local "b"))), (.assign "r" (.binop "lrem" (.load (.local "a")) (.load (.local "b"))) false), (.ret (some (.const .J "1")))], outlines := [] })

def «#method34» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#remOrZero(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "ior" (.binop "irem" (.load (.local "a")) (.load (.local "b"))) (.const .I "0"))))], outlines := [] })

def «#method35» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#slotReuse(IJ)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t", ty := .I }, { name := "r", ty := .I }, { name := "t_1", ty := .J }, { name := "s", ty := .J }], body := [(.assign "t" (.binop "imul" (.load (.local "a")) (.const .I "2")) false), (.assign "r" (.binop "iadd" (.load (.local "t")) (.const .I "1")) false), (.assign "t_1" (.binop "lmul" (.load (.local "b")) (.const .J "3")) false), (.assign "s" (.binop "ladd" (.load (.local "t_1")) (.conv "i2l" (.load (.local "r")))) false), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method36» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#twoDead(III)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "q", ty := .I }, { name := "r", ty := .I }], body := [(.checkDivisor (.load (.local "b"))), (.assign "q" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) false), (.checkDivisor (.load (.local "c"))), (.assign "r" (.binop "irem" (.load (.local "a")) (.load (.local "c"))) false), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method37» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjShapes#unusedParam(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "a")) (.const .I "1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20», «#method21», «#method22», «#method23», «#method24», «#method25», «#method26», «#method27», «#method28», «#method29», «#method30», «#method31», «#method32», «#method33», «#method34», «#method35», «#method36», «#method37»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "5f351092cb080127558f907e89b1caec1610bbaa53e182e4d8c00b0c0293a410"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.EcjShapes#boolAndFalse(Z)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#boolAndTrue(Z)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#boolLocal(Z)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#boolOrFalse(Z)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#boolOrTrue(Z)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#boolXorFalse(Z)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#chain(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#deadAfterUsed(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#deadConst(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#deadConstLong(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#deadDivChain(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#deadOverwritten(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#divAndZero(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#divAndZeroLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#divDead(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#divDeadLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#divTimesZero(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#dupStore(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#finalDivisor(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#finalLocal(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#finalZeroDivisor(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#intAndZero(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#intOrZero(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#intShiftZero(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#intXorZero(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#longAndZero(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#longOrZero(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#minusOne(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#plusBig(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#plusHuge(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#plusOne(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#postInc(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#remDead(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#remDeadLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#remOrZero(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#slotReuse(IJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#twoDead(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjShapes#unusedParam(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
