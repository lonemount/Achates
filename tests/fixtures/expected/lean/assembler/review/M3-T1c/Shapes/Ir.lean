import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Shapes#arr(I)[I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.load (.local "p0"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "p0"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Shapes#arrayArgReducible([II)I", params := [{ name := "p0", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.Shapes#takes([I)I" [(.load (.local "p0"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "p1")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shapes#arrayResultCycle(I)I" [{ code := "IRREDUCIBLE_CFG", detail := none }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shapes#arrayStoredCycle(I)I" [{ code := "IRREDUCIBLE_CFG", detail := none }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shapes#dbl(I)D" [{ code := "FLOAT", detail := (some "D") }, { code := "FLOAT", detail := (some "dconst_1") }, { code := "FLOAT", detail := (some "dreturn") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shapes#doubleResultCycle(I)I" [{ code := "IRREDUCIBLE_CFG", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "review.Shapes#dbl(I)D") }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shapes#floatPopBlockCycle(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "review.Shapes#flt(I)F") }, { code := "UNSUPPORTED_INSN", detail := (some "pop") }, { code := "UNKNOWN_EXTERNAL", detail := (some "review.Shapes#flt(I)F") }, { code := "UNSUPPORTED_INSN", detail := (some "pop") }])

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shapes#floatPoppedCycle(I)I" [{ code := "IRREDUCIBLE_CFG", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "review.Shapes#flt(I)F") }])

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shapes#flt(I)F" [{ code := "FLOAT", detail := (some "F") }, { code := "FLOAT", detail := (some "fconst_1") }, { code := "FLOAT", detail := (some "freturn") }])

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shapes#intResultCycle(I)I" [{ code := "IRREDUCIBLE_CFG", detail := none }])

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shapes#nullArgCycle(I)I" [{ code := "IRREDUCIBLE_CFG", detail := none }])

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Shapes#num(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shapes#obj(I)Ljava/lang/Object;" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/Object;") }])

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shapes#objectAtJoin(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "review.Shapes#obj(I)Ljava/lang/Object;") }, { code := "UNSUPPORTED_INSN", detail := (some "iinc") }, { code := "UNSUPPORTED_INSN", detail := (some "iload") }])

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shapes#objectStoredCycle(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "review.Shapes#obj(I)Ljava/lang/Object;") }, { code := "UNSUPPORTED_INSN", detail := (some "astore") }, { code := "UNKNOWN_EXTERNAL", detail := (some "review.Shapes#obj(I)Ljava/lang/Object;") }, { code := "UNSUPPORTED_INSN", detail := (some "pop") }])

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shapes#objectStoredReducible(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "review.Shapes#obj(I)Ljava/lang/Object;") }])

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shapes#rowOfObjectsCycle(I)I" [{ code := "IRREDUCIBLE_CFG", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "review.Shapes#rows(I)[Ljava/lang/String;") }])

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Shapes#rows(I)[Ljava/lang/String;" [{ code := "UNSUPPORTED_TYPE", detail := (some "[Ljava/lang/String;") }])

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Shapes#takes([I)I", params := [{ name := "p0", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "0")))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "ec0b615b571fd231dfada8bf883b4ce11c69a708851136db6168a9c2606411dc"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Shapes#arr(I)[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Shapes#arrayArgReducible([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Shapes#num(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Shapes#takes([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
