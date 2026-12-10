import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.RefArgument#exactType(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.RefArgument$Thing") }], body := [(.assign "t1" (.call "review.RefArgument#make(I)Lreview/RefArgument$Thing;" [(.load (.local "x"))] none)), (.call "review.RefArgument#useThing(Lreview/RefArgument$Thing;)V" [(.load (.local "t1"))] none), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.RefArgument#jdkToObject(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#valueOf(I)Ljava/lang/Integer;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "review.RefArgument#use(Ljava/lang/Object;)V") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.RefArgument#make(I)Lreview/RefArgument$Thing;", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "review.RefArgument$Thing"), nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const (.cls "review.RefArgument$Thing") "null")))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.RefArgument#makeSub(I)Lreview/RefArgument$Sub;", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "review.RefArgument$Sub"), nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const (.cls "review.RefArgument$Sub") "null")))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.RefArgument#plain(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "x")) (.const .I "1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.RefArgument#subToBase(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.RefArgument$Sub") }], body := [(.assign "t1" (.call "review.RefArgument#makeSub(I)Lreview/RefArgument$Sub;" [(.load (.local "x"))] none)), (.call "review.RefArgument#useBase(Lreview/RefArgument$Base;)V" [(.load (.local "t1"))] none), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.RefArgument#toObject(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "review.RefArgument#use(Ljava/lang/Object;)V") }])

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.RefArgument#use(Ljava/lang/Object;)V" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/Object;") }])

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.RefArgument#useBase(Lreview/RefArgument$Base;)V", params := [{ name := "b", ty := (.cls "review.RefArgument$Base"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.RefArgument#useThing(Lreview/RefArgument$Thing;)V", params := [{ name := "t", ty := (.cls "review.RefArgument$Thing"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9»]
  classes := [{ name := "review.RefArgument$Base", kind := "class", super := "java.lang.Object", fields := [], «sealed» := none }, { name := "review.RefArgument$Sub", kind := "class", super := "review.RefArgument$Base", fields := [], «sealed» := none }, { name := "review.RefArgument$Thing", kind := "class", super := "java.lang.Object", fields := [], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "c910ecee13f0eb50afb45914b0d4eb6913ccb46f3d3cb1db25e52ccac5fa6413"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.RefArgument#plain(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.RefArgument#useThing(Lreview/RefArgument$Thing;)V", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
