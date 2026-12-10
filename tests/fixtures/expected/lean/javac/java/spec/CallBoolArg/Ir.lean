import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallBoolArg#both(ZZ)Z", params := [{ name := "f", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "g", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "f_1", ty := .I }, { name := "g_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "f_1" (.conv "ofBool" (.load (.local "f"))) false), (.assign "g_1" (.conv "ofBool" (.load (.local "g"))) false), (.block 0 [(.ite (.cmp "icmpne" (.load (.local "f_1")) (.const .I "0")) [(.ite (.cmp "icmpne" (.load (.local "g_1")) (.const .I "0")) [(.assign "s0" (.const .I "1") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "0") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallBoolArg#callPick(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "spec.CallBoolArg#isPos(I)Z" [(.load (.local "a"))] none)), (.assign "t2" (.call "spec.CallBoolArg#pick(ZII)I" [(.load (.local "t1")), (.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallBoolArg#isPos(I)Z", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "x")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallBoolArg#pick(ZII)I", params := [{ name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.load (.local "a")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallBoolArg#viaAnd(ZZII)I", params := [{ name := "f", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "g", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "f_1", ty := .I }, { name := "g_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "f_1" (.conv "ofBool" (.load (.local "f"))) false), (.assign "g_1" (.conv "ofBool" (.load (.local "g"))) false), (.assign "t1" (.call "spec.CallBoolArg#pick(ZII)I" [(.binop "iand" (.load (.local "f_1")) (.load (.local "g_1"))), (.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallBoolArg#viaCall(ZZII)I", params := [{ name := "f", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "g", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "f_1", ty := .I }, { name := "g_1", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "f_1" (.conv "ofBool" (.load (.local "f"))) false), (.assign "g_1" (.conv "ofBool" (.load (.local "g"))) false), (.assign "t1" (.call "spec.CallBoolArg#both(ZZ)Z" [(.load (.local "f_1")), (.load (.local "g_1"))] none)), (.assign "t2" (.call "spec.CallBoolArg#pick(ZII)I" [(.load (.local "t1")), (.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallBoolArg#viaCompare(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "t1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "a")) (.load (.local "b"))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.assign "t1" (.call "spec.CallBoolArg#pick(ZII)I" [(.load (.local "s0")), (.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallBoolArg#viaConst(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "spec.CallBoolArg#pick(ZII)I" [(.const .I "1"), (.load (.local "a")), (.load (.local "b"))] none)), (.assign "t2" (.call "spec.CallBoolArg#pick(ZII)I" [(.const .I "0"), (.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "t1")) (.const .I "10")) (.load (.local "t2")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallBoolArg#viaFlags([ZIII)I", params := [{ name := "flags", ty := (.arr .Z), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "flags")), (.checkIndex (.local "flags") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "flags") (.load (.local "i")))) false), (.assign "t2" (.call "spec.CallBoolArg#pick(ZII)I" [(.load (.local "t1")), (.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallBoolArg#viaNot(ZII)I", params := [{ name := "f", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "f_1", ty := .I }, { name := "s0", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "f_1" (.conv "ofBool" (.load (.local "f"))) false), (.ite (.cmp "icmpne" (.load (.local "f_1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.assign "t1" (.call "spec.CallBoolArg#pick(ZII)I" [(.load (.local "s0")), (.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallBoolArg#viaParam(ZII)I", params := [{ name := "f", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "f_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "f_1" (.conv "ofBool" (.load (.local "f"))) false), (.assign "t1" (.call "spec.CallBoolArg#pick(ZII)I" [(.load (.local "f_1")), (.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "7233474733483a7a82e55b88c9b7f83d2cf162a0e1b3a0b477912d08b3420c1f"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.CallBoolArg#both(ZZ)Z", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallBoolArg#callPick(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallBoolArg#isPos(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallBoolArg#pick(ZII)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallBoolArg#viaAnd(ZZII)I", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallBoolArg#viaCall(ZZII)I", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallBoolArg#viaCompare(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallBoolArg#viaConst(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallBoolArg#viaFlags([ZIII)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallBoolArg#viaNot(ZII)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallBoolArg#viaParam(ZII)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
