import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shape#boolParamCaller(ZI)I" [{ code := "IRREDUCIBLE_CFG", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Shape#c(I)C", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "toChar" (.conv "i2c" (.load (.local "p0"))))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shape#callBeforeCycle(I)I" [{ code := "IRREDUCIBLE_CFG", detail := none }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shape#d()D" [{ code := "FLOAT", detail := (some "D") }, { code := "FLOAT", detail := (some "dconst_0") }, { code := "FLOAT", detail := (some "dreturn") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shape#doubleArg(I)I" [{ code := "IRREDUCIBLE_CFG", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "review.Shape#d()D") }, { code := "UNKNOWN_EXTERNAL", detail := (some "review.Shape#takeD(D)V") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shape#doubleDropped(I)I" [{ code := "IRREDUCIBLE_CFG", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "review.Shape#d()D") }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shape#doubleHeld(I)I" [{ code := "IRREDUCIBLE_CFG", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "review.Shape#d()D") }])

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shape#dup2x2OverRefs(I)I" [{ code := "IRREDUCIBLE_CFG", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "review.Shape#d()D") }])

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Shape#emptyBlockThreads(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpeq" (.load (.local "p0")) (.const .I "0")) [] []), (.loop 0 [(.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false), (.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.brk 0)] [])]), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shape#f()F" [{ code := "FLOAT", detail := (some "F") }, { code := "FLOAT", detail := (some "fconst_0") }, { code := "FLOAT", detail := (some "freturn") }])

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shape#floatToFloat(I)I" [{ code := "IRREDUCIBLE_CFG", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "review.Shape#f()F") }, { code := "UNKNOWN_EXTERNAL", detail := (some "review.Shape#takeF(F)V") }])

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Shape#i(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shape#iincKeepsBlock(I)I" [{ code := "IRREDUCIBLE_CFG", detail := none }])

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shape#intKeepsBlock(I)I" [{ code := "IRREDUCIBLE_CFG", detail := none }])

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shape#narrowResult(I)I" [{ code := "IRREDUCIBLE_CFG", detail := none }])

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Shape#nothing()V", params := [], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Shape#r()[I", params := [], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const (.arr .I) "null")))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Shape#reducibleVoid(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.loop 0 [(.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.brk 0)] []), (.call "review.Shape#nothing()V" [] none), (.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false)]), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shape#refAcrossBlocks(I)I" [{ code := "IRREDUCIBLE_CFG", detail := none }])

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shape#refDropped(I)I" [{ code := "IRREDUCIBLE_CFG", detail := none }])

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shape#takeD(D)V" [{ code := "FLOAT", detail := (some "D") }])

def «#method21» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shape#takeF(F)V" [{ code := "FLOAT", detail := (some "F") }])

def «#method22» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shape#twoVoidCalls(I)I" [{ code := "IRREDUCIBLE_CFG", detail := none }])

def «#method23» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shape#voidKeepsBlock(I)I" [{ code := "IRREDUCIBLE_CFG", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20», «#method21», «#method22», «#method23»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "2c178660181afe2840f72d5a2b9200f571732508492c28720a73c272e94dfee6"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Shape#c(I)C", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Shape#emptyBlockThreads(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Shape#i(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Shape#nothing()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Shape#reducibleVoid(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
