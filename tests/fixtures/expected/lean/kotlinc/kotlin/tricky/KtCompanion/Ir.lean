import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.Counter#access$getBASE$cp()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.load (.static "tricky.Counter" "BASE" .I)) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.Counter#inc(I)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ltricky/Counter$Companion;") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.Counter$Companion#capped(J)J", params := [{ name := "this", ty := (.cls "tricky.Counter$Companion"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .J }], body := [(.ite (.cmp "icmple" (.binop "lcmp" (.load (.local "x")) (.const .J "100")) (.const .I "0")) [(.assign "s0" (.load (.local "x")) false)] [(.assign "s0" (.const .J "100") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.Counter$Companion#getBASE()I", params := [{ name := "this", ty := (.cls "tricky.Counter$Companion"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "tricky.Counter#access$getBASE$cp()I" [] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.Counter$Companion#inc(I)I", params := [{ name := "this", ty := (.cls "tricky.Counter$Companion"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "x")) (.const .I "3"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.Counter$Companion#twice(I)I", params := [{ name := "this", ty := (.cls "tricky.Counter$Companion"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "x")) (.const .I "2"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtCompanionKt#viaCapped(J)J" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ltricky/Counter$Companion;") }])

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtCompanionKt#viaConst(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "x")) (.const .I "3"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtCompanionKt#viaField(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.load (.static "tricky.Counter" "SCALE" .I)) false), (.ret (some (.binop "imul" (.load (.local "x")) (.load (.local "t1")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtCompanionKt#viaFun(I)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ltricky/Counter$Companion;") }])

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtCompanionKt#viaLong(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ladd" (.load (.local "x")) (.const .J "100"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtCompanionKt#viaStatic(I)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ltricky/Counter$Companion;") }])

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtCompanionKt#viaVal()I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ltricky/Counter$Companion;") }])

def «#constantfd24ee76305d5b8a164a2d3fc9d72cbdf7cd8e9fc2c41fd04e05f262da03dcc3» : _root_.Sem.Ir.Constant :=
  (.scalar "tricky.Counter" "BASE" .I "10")

def «#constant8ea8dfee8f6e11a7148e4dfab223e6d3a5a40f30948422fd2a3e9f6737711da3» : _root_.Sem.Ir.Constant :=
  (.scalar "tricky.Counter" "SCALE" .I "4")

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12»]
  classes := [{ name := "tricky.Counter$Companion", kind := "final", super := "java.lang.Object", fields := [], «sealed» := none }]
  constants := [«#constantfd24ee76305d5b8a164a2d3fc9d72cbdf7cd8e9fc2c41fd04e05f262da03dcc3», «#constant8ea8dfee8f6e11a7148e4dfab223e6d3a5a40f30948422fd2a3e9f6737711da3»]
}

def sha256 : _root_.String := "37c2d326a695adefdf4513f77e46c52ff7ddddc6a4610ec2d36491ece7c30caf"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.Counter#access$getBASE$cp()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("tricky.Counter$Companion#capped(J)J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.Counter$Companion#getBASE()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("tricky.Counter$Companion#inc(I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.Counter$Companion#twice(I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtCompanionKt#viaConst(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtCompanionKt#viaField(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("tricky.KtCompanionKt#viaLong(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
