import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Deferred#arr(I)[I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "t1", ty := (.arr .I) }], body := [(.ite (.cmp "icmpge" (.load (.local "n")) (.const .I "0")) [(.assign "s0" (.load (.local "n")) false)] [(.assign "s0" (.const .I "0") false)]), (.checkNewsize (.load (.local "s0"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "s0"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Deferred#boolOk(Z)I", params := [{ name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.ite (.cmp "icmpeq" (.load (.local "b_1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Deferred#callsArr(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.assign "t1" (.call "review.Deferred#arr(I)[I" [(.load (.local "n"))] none)), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Deferred#callsBoolOk(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "t1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "x")) (.const .I "2")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.assign "t1" (.call "review.Deferred#boolOk(Z)I" [(.load (.local "s0"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Deferred#callsCaller(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.Deferred#callsLenOfNew(I)I" [(.load (.local "n"))] none)), (.ret (some (.binop "imul" (.load (.local "t1")) (.const .I "2"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Deferred#callsI2b(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "review.Deferred#i2bBody(I)I" [(.load (.local "x"))] none)), (.assign "t2" (.call "review.Deferred#i2bBody(I)I" [(.binop "iadd" (.load (.local "x")) (.const .I "1"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Deferred#callsLenOfNew(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.Deferred#lenOfNew(I)I" [(.load (.local "n"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Deferred#callsNullLocal(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.Deferred#nullLocal(I)I" [(.load (.local "n"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "1"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Deferred#callsPlain(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.Deferred#plain(I)I" [(.load (.local "x"))] none)), (.ret (some (.binop "isub" (.load (.local "t1")) (.const .I "1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Deferred#callsRetShort(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.Deferred#retShort(I)S" [(.load (.local "n"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Deferred#callsV(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.call "review.Deferred#v()V" [] none), (.ret (some (.load (.local "n"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Deferred#callsViaTwo(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.Deferred#viaTwo(I)I" [(.load (.local "n"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Deferred#i2bBody(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2b" (.load (.local "x")))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Deferred#lenOfNew(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "s0", ty := .I }], body := [(.ite (.cmp "icmpge" (.load (.local "n")) (.const .I "0")) [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.checkNonnull (.local "t1")), (.assign "s0" (.alen (.local "t1")) false)] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Deferred#longOnly(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lmul" (.load (.local "x")) (.const .J "2"))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Deferred#nullLocal(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.nullcmp "notnull" (.const (.arr .I) "null")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.load (.local "n")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Deferred#ofChar(C)I", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.ret (some (.binop "iadd" (.load (.local "c_1")) (.const .I "1"))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Deferred#plain(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "x")) (.const .I "1"))))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Deferred#retBool(I)Z", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "x")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Deferred#retShort(I)S", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "toShort" (.conv "i2s" (.binop "imul" (.load (.local "x")) (.const .I "3"))))))], outlines := [] })

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Deferred#v()V", params := [], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method21» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Deferred#viaTwo(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.Deferred#callsNullLocal(I)I" [(.load (.local "n"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20», «#method21»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "d746757fd6796460683ef6b4b4e5f2c252b406c133e1a30f6e837ef555591580"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Deferred#arr(I)[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Deferred#boolOk(Z)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Deferred#callsArr(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Deferred#callsBoolOk(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Deferred#callsCaller(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Deferred#callsI2b(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Deferred#callsLenOfNew(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Deferred#callsNullLocal(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Deferred#callsPlain(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Deferred#callsRetShort(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Deferred#callsV(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Deferred#callsViaTwo(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Deferred#i2bBody(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Deferred#lenOfNew(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Deferred#longOnly(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Deferred#nullLocal(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Deferred#ofChar(C)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Deferred#plain(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Deferred#retBool(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Deferred#retShort(I)S", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Deferred#v()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Deferred#viaTwo(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
