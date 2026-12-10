import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.AbsentRef#absentBoth(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "nowhere.Gone#make(I)Lnowhere/Thing;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "nowhere.Gone#use(Ljava/lang/Object;)V") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.AbsentRef#absentInCycle(I)I" [{ code := "IRREDUCIBLE_CFG", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "nowhere.Gone#make(I)Lnowhere/Thing;") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.AbsentRef#absentJoin(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "nowhere.Gone#make(I)Lnowhere/Thing;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "nowhere.Gone#make(I)Lnowhere/Thing;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "review.Helper#use(Ljava/lang/Object;)V") }, { code := "UNSUPPORTED_INSN", detail := (some "invokestatic") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.AbsentRef#absentThrough(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "nowhere.Gone#make(I)Lnowhere/Thing;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "review.Helper#use(Ljava/lang/Object;)V") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.AbsentRef#absentToInterface(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "nowhere.Gone#make(I)Lnowhere/Thing;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "review.Helper#run(Ljava/lang/Runnable;)V") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.AbsentRef#absentUnderBranch(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "nowhere.Gone#a()Lnowhere/A;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "nowhere.Gone#useA(Lnowhere/A;)V") }, { code := "UNSUPPORTED_INSN", detail := (some "invokestatic") }, { code := "UNKNOWN_EXTERNAL", detail := (some "nowhere.Gone#useA(Lnowhere/A;)V") }, { code := "UNSUPPORTED_INSN", detail := (some "invokestatic") }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.AbsentRef#arrayJoin(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "review.Helper#use(Ljava/lang/Object;)V") }, { code := "UNSUPPORTED_INSN", detail := (some "invokestatic") }])

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.AbsentRef#arrayOfArrays(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "review.Helper#rows([Ljava/lang/Object;)V") }])

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.AbsentRef#arrayThrough(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "review.Helper#use(Ljava/lang/Object;)V") }])

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.AbsentRef#arrayToCloneable(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "review.Helper#clone(Ljava/lang/Cloneable;)V") }])

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.AbsentRef#dupX1Absent(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "nowhere.Gone#a()Lnowhere/A;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "nowhere.Gone#b()Lnowhere/B;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "nowhere.Gone#take3(Lnowhere/B;Lnowhere/A;Lnowhere/B;)V") }])

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.AbsentRef#dupX2Absent(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "nowhere.Gone#a()Lnowhere/A;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "nowhere.Gone#b()Lnowhere/B;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "nowhere.Gone#take4(Lnowhere/B;Lnowhere/A;ILnowhere/B;)V") }])

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.AbsentRef#plain(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.Helper#inc(I)I" [(.load (.local "p0"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.AbsentRef#swapAbsent(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "nowhere.Gone#a()Lnowhere/A;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "nowhere.Gone#b()Lnowhere/B;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "nowhere.Gone#take(Lnowhere/B;Lnowhere/A;)V") }])

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Helper#clone(Ljava/lang/Cloneable;)V" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/Cloneable;") }])

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Helper#grid(I)[[I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr (.arr .I)), nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const (.arr (.arr .I)) "null")))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Helper#inc(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "p0")) (.const .I "1"))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Helper#ints(I)[I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const (.arr .I) "null")))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Helper#longs(I)[J", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .J), nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const (.arr .J) "null")))], outlines := [] })

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Helper#rows([Ljava/lang/Object;)V" [{ code := "UNSUPPORTED_TYPE", detail := (some "[Ljava/lang/Object;") }])

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Helper#run(Ljava/lang/Runnable;)V" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/Runnable;") }])

def «#method21» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Helper#use(Ljava/lang/Object;)V" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/Object;") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20», «#method21»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "7da339f62de83f9f680df750c07ddeb9a8a246a19fbce03de3e3ddbde9aa28c8"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.AbsentRef#plain(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Helper#inc(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
