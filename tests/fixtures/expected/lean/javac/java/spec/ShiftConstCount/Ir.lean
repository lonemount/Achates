import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#ishl0(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishl" (.load (.local "x")) (.const .I "0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#ishl1(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishl" (.load (.local "x")) (.const .I "1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#ishl31(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishl" (.load (.local "x")) (.const .I "31"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#ishl32(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishl" (.load (.local "x")) (.const .I "32"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#ishl33(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishl" (.load (.local "x")) (.const .I "33"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#ishl63(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishl" (.load (.local "x")) (.const .I "63"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#ishl64(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishl" (.load (.local "x")) (.const .I "64"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#ishlMinus1(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishl" (.load (.local "x")) (.const .I "-1"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#ishr0(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishr" (.load (.local "x")) (.const .I "0"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#ishr1(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishr" (.load (.local "x")) (.const .I "1"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#ishr31(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishr" (.load (.local "x")) (.const .I "31"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#ishr32(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishr" (.load (.local "x")) (.const .I "32"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#ishr33(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishr" (.load (.local "x")) (.const .I "33"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#ishr63(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishr" (.load (.local "x")) (.const .I "63"))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#ishr64(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishr" (.load (.local "x")) (.const .I "64"))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#ishrMinus1(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishr" (.load (.local "x")) (.const .I "-1"))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#iushr0(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iushr" (.load (.local "x")) (.const .I "0"))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#iushr1(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iushr" (.load (.local "x")) (.const .I "1"))))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#iushr31(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iushr" (.load (.local "x")) (.const .I "31"))))], outlines := [] })

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#iushr32(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iushr" (.load (.local "x")) (.const .I "32"))))], outlines := [] })

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#iushr33(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iushr" (.load (.local "x")) (.const .I "33"))))], outlines := [] })

def «#method21» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#iushr63(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iushr" (.load (.local "x")) (.const .I "63"))))], outlines := [] })

def «#method22» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#iushr64(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iushr" (.load (.local "x")) (.const .I "64"))))], outlines := [] })

def «#method23» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#iushrMinus1(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iushr" (.load (.local "x")) (.const .I "-1"))))], outlines := [] })

def «#method24» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#lshl0(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshl" (.load (.local "x")) (.const .I "0"))))], outlines := [] })

def «#method25» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#lshl1(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshl" (.load (.local "x")) (.const .I "1"))))], outlines := [] })

def «#method26» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#lshl31(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshl" (.load (.local "x")) (.const .I "31"))))], outlines := [] })

def «#method27» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#lshl32(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshl" (.load (.local "x")) (.const .I "32"))))], outlines := [] })

def «#method28» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#lshl33(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshl" (.load (.local "x")) (.const .I "33"))))], outlines := [] })

def «#method29» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#lshl63(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshl" (.load (.local "x")) (.const .I "63"))))], outlines := [] })

def «#method30» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#lshl64(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshl" (.load (.local "x")) (.const .I "64"))))], outlines := [] })

def «#method31» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#lshlMinus1(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshl" (.load (.local "x")) (.const .I "-1"))))], outlines := [] })

def «#method32» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#lshr0(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshr" (.load (.local "x")) (.const .I "0"))))], outlines := [] })

def «#method33» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#lshr1(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshr" (.load (.local "x")) (.const .I "1"))))], outlines := [] })

def «#method34» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#lshr31(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshr" (.load (.local "x")) (.const .I "31"))))], outlines := [] })

def «#method35» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#lshr32(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshr" (.load (.local "x")) (.const .I "32"))))], outlines := [] })

def «#method36» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#lshr33(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshr" (.load (.local "x")) (.const .I "33"))))], outlines := [] })

def «#method37» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#lshr63(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshr" (.load (.local "x")) (.const .I "63"))))], outlines := [] })

def «#method38» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#lshr64(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshr" (.load (.local "x")) (.const .I "64"))))], outlines := [] })

def «#method39» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#lshrMinus1(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshr" (.load (.local "x")) (.const .I "-1"))))], outlines := [] })

def «#method40» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#lushr0(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lushr" (.load (.local "x")) (.const .I "0"))))], outlines := [] })

def «#method41» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#lushr1(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lushr" (.load (.local "x")) (.const .I "1"))))], outlines := [] })

def «#method42» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#lushr31(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lushr" (.load (.local "x")) (.const .I "31"))))], outlines := [] })

def «#method43» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#lushr32(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lushr" (.load (.local "x")) (.const .I "32"))))], outlines := [] })

def «#method44» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#lushr33(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lushr" (.load (.local "x")) (.const .I "33"))))], outlines := [] })

def «#method45» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#lushr63(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lushr" (.load (.local "x")) (.const .I "63"))))], outlines := [] })

def «#method46» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#lushr64(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lushr" (.load (.local "x")) (.const .I "64"))))], outlines := [] })

def «#method47» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShiftConstCount#lushrMinus1(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lushr" (.load (.local "x")) (.const .I "-1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20», «#method21», «#method22», «#method23», «#method24», «#method25», «#method26», «#method27», «#method28», «#method29», «#method30», «#method31», «#method32», «#method33», «#method34», «#method35», «#method36», «#method37», «#method38», «#method39», «#method40», «#method41», «#method42», «#method43», «#method44», «#method45», «#method46», «#method47»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "c45f88fce4d6406fd6dc28194bdb39a6c52f827885532a6bf47bdcf5659cdcd2"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ShiftConstCount#ishl0(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#ishl1(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#ishl31(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#ishl32(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#ishl33(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#ishl63(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#ishl64(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#ishlMinus1(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#ishr0(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#ishr1(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#ishr31(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#ishr32(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#ishr33(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#ishr63(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#ishr64(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#ishrMinus1(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#iushr0(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#iushr1(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#iushr31(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#iushr32(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#iushr33(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#iushr63(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#iushr64(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#iushrMinus1(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#lshl0(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#lshl1(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#lshl31(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#lshl32(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#lshl33(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#lshl63(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#lshl64(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#lshlMinus1(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#lshr0(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#lshr1(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#lshr31(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#lshr32(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#lshr33(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#lshr63(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#lshr64(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#lshrMinus1(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#lushr0(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#lushr1(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#lushr31(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#lushr32(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#lushr33(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#lushr63(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#lushr64(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShiftConstCount#lushrMinus1(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
