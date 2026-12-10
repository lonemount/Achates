import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.RefJoin#joinJdk(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.String#valueOf(I)Ljava/lang/String;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "review.RefJoin#use(Ljava/lang/Object;)V") }, { code := "UNSUPPORTED_INSN", detail := (some "invokestatic") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.RefJoin#joinJdkOnly(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#valueOf(I)Ljava/lang/Integer;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.String#valueOf(I)Ljava/lang/String;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "review.RefJoin#use(Ljava/lang/Object;)V") }, { code := "UNSUPPORTED_INSN", detail := (some "invokestatic") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.RefJoin#joinSame(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t2", ty := (.cls "review.RefJoin$Thing") }, { name := "s0", ty := (.cls "review.RefJoin$Thing") }, { name := "t1", ty := (.cls "review.RefJoin$Thing") }], body := [(.ite (.cmp "icmple" (.load (.local "x")) (.const .I "0")) [(.assign "t2" (.call "review.RefJoin#make(I)Lreview/RefJoin$Thing;" [(.unop "ineg" (.load (.local "x")))] none)), (.assign "s0" (.load (.local "t2")) false)] [(.assign "t1" (.call "review.RefJoin#make(I)Lreview/RefJoin$Thing;" [(.load (.local "x"))] none)), (.assign "s0" (.load (.local "t1")) false)]), (.call "review.RefJoin#useThing(Lreview/RefJoin$Thing;)V" [(.load (.local "s0"))] none), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.RefJoin#joinTwo(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "review.RefJoin#use(Ljava/lang/Object;)V") }, { code := "UNSUPPORTED_INSN", detail := (some "invokestatic") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.RefJoin#make(I)Lreview/RefJoin$Thing;", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "review.RefJoin$Thing"), nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const (.cls "review.RefJoin$Thing") "null")))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.RefJoin#makeOther(I)Lreview/RefJoin$Other;", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "review.RefJoin$Other"), nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const (.cls "review.RefJoin$Other") "null")))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.RefJoin#plain(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "x")) (.const .I "1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.RefJoin#use(Ljava/lang/Object;)V" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/Object;") }])

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.RefJoin#useThing(Lreview/RefJoin$Thing;)V", params := [{ name := "t", ty := (.cls "review.RefJoin$Thing"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := [{ name := "review.RefJoin$Other", kind := "class", super := "java.lang.Object", fields := [], «sealed» := none }, { name := "review.RefJoin$Thing", kind := "class", super := "java.lang.Object", fields := [], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "a80272fcd970198f455f1f4095b4c4892617691c7a81821faaffd90be185d1ff"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.RefJoin#plain(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.RefJoin#useThing(Lreview/RefJoin$Thing;)V", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
