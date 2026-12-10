import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Stores#alenAssign([I[I)I", params := [{ name := "p0", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "p0")), (.assign "t1" (.alen (.local "p0")) false), (.assign "p0" (.load (.local "p1")) false), (.checkNonnull (.local "p0")), (.ret (some (.binop "iadd" (.load (.local "t1")) (.alen (.local "p0")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Stores#alenPop([I)I", params := [{ name := "p0", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "p0")), (.ret (some (.const .I "1")))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Stores#boolParam([ZII)I", params := [{ name := "p0", ty := (.arr .Z), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p2", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "p0")), (.checkIndex (.local "p0") (.load (.local "p1"))), (.store (.elem (.local "p0") (.load (.local "p1"))) (.load (.local "p2"))), (.checkNonnull (.local "p0")), (.checkIndex (.local "p0") (.load (.local "p1"))), (.assign "t1" (.load (.elem (.local "p0") (.load (.local "p1")))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Stores#boolRet(I)Z", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "toBool" (.load (.local "p0")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Stores#boolStore(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .Z) }, { name := "t2", ty := .I }], body := [(.checkNewsize (.const .I "1")), (.assign "t1" (.newarray (.arr .Z) (.const .I "1")) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.store (.elem (.local "t1") (.const .I "0")) (.load (.local "p0"))), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Stores#byteRet(I)B", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "toByte" (.load (.local "p0")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Stores#byteStore(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .B) }, { name := "t2", ty := .I }], body := [(.checkNewsize (.const .I "1")), (.assign "t1" (.newarray (.arr .B) (.const .I "1")) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.store (.elem (.local "t1") (.const .I "0")) (.load (.local "p0"))), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Stores#charRet(I)C", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "toChar" (.load (.local "p0")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Stores#charStore(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .C) }, { name := "t2", ty := .I }], body := [(.checkNewsize (.const .I "1")), (.assign "t1" (.newarray (.arr .C) (.const .I "1")) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.store (.elem (.local "t1") (.const .I "0")) (.load (.local "p0"))), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Stores#multiClass(II)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "[[Ljava/lang/String;") }])

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Stores#multiClassFewer(I)I" [{ code := "NULL_ELEMENTS", detail := none }, { code := "UNSUPPORTED_TYPE", detail := (some "[[Ljava/lang/String;") }])

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Stores#multiFewer(I)[[I" [{ code := "NULL_ELEMENTS", detail := none }])

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Stores#multiFloat(I)I" [{ code := "FLOAT", detail := (some "multianewarray") }, { code := "NULL_ELEMENTS", detail := none }])

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Stores#multiOne(I)[I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.load (.local "p0"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "p0"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Stores#multiThree(III)[[[J", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p2", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr (.arr (.arr .J))), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr (.arr .J))) }], body := [(.checkNewsize (.load (.local "p0"))), (.checkNewsize (.load (.local "p1"))), (.checkNewsize (.load (.local "p2"))), (.assign "t1" (.multianewarray (.arr (.arr (.arr .J))) [(.load (.local "p0")), (.load (.local "p1")), (.load (.local "p2"))]) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Stores#narrowIinc(B)I", params := [{ name := "p0", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "p0_1", ty := .I }], body := [(.assign "p0_1" (.conv "ofByte" (.load (.local "p0"))) false), (.assign "p0_1" (.binop "iadd" (.load (.local "p0_1")) (.const .I "1")) false), (.ret (some (.load (.local "p0_1"))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Stores#narrowIstore(B)I", params := [{ name := "p0", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "p0_1", ty := .I }], body := [(.assign "p0_1" (.conv "ofByte" (.load (.local "p0"))) false), (.assign "p0_1" (.binop "iadd" (.load (.local "p0_1")) (.const .I "1")) false), (.ret (some (.load (.local "p0_1"))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Stores#narrowSlotReuse(BI)I", params := [{ name := "p0", ty := .B, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "p0_1", ty := .I }, { name := "l2", ty := .I }, { name := "t1", ty := (.arr .I) }, { name := "l0", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "p0_1" (.conv "ofByte" (.load (.local "p0"))) false), (.assign "l2" (.load (.local "p0_1")) false), (.checkNewsize (.const .I "2")), (.assign "t1" (.newarray (.arr .I) (.const .I "2")) false), (.assign "l0" (.load (.local "t1")) false), (.checkNonnull (.local "l0")), (.checkIndex (.local "l0") (.const .I "0")), (.store (.elem (.local "l0") (.const .I "0")) (.load (.local "l2"))), (.checkNonnull (.local "l0")), (.checkIndex (.local "l0") (.const .I "0")), (.assign "t2" (.load (.elem (.local "l0") (.const .I "0"))) false), (.ret (some (.binop "iadd" (.load (.local "t2")) (.load (.local "p1")))))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Stores#newFloat(I)I" [{ code := "FLOAT", detail := (some "newarray") }])

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Stores#newPop(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.load (.local "p0"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "p0"))) false), (.ret (some (.const .I "1")))], outlines := [] })

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Stores#readPop([II)I", params := [{ name := "p0", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "p0")), (.checkIndex (.local "p0") (.load (.local "p1"))), (.assign "t1" (.load (.elem (.local "p0") (.load (.local "p1")))) false), (.ret (some (.const .I "1")))], outlines := [] })

def «#method21» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Stores#shortRet(I)S", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "toShort" (.load (.local "p0")))))], outlines := [] })

def «#method22» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Stores#shortStore(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .S) }, { name := "t2", ty := .I }], body := [(.checkNewsize (.const .I "1")), (.assign "t1" (.newarray (.arr .S) (.const .I "1")) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.store (.elem (.local "t1") (.const .I "0")) (.load (.local "p0"))), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20», «#method21», «#method22»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "e98653cd0eb802e1f35fa5468b0e52055cff27000622d6b1deba1f1777a10151"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Stores#alenAssign([I[I)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Stores#alenPop([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Stores#boolParam([ZII)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Stores#boolRet(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Stores#boolStore(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Stores#byteRet(I)B", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Stores#byteStore(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Stores#charRet(I)C", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Stores#charStore(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Stores#multiOne(I)[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Stores#multiThree(III)[[[J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Stores#narrowIinc(B)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Stores#narrowIstore(B)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Stores#narrowSlotReuse(BI)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Stores#newPop(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Stores#readPop([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Stores#shortRet(I)S", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Stores#shortStore(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
