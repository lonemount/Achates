import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Base#<init>()V", params := [{ name := "this", ty := (.cls "review.Base"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Casts#arr(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "checkcast") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Casts#down(Lreview/Base;)I" [{ code := "UNSUPPORTED_INSN", detail := (some "checkcast") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Casts#iface(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.Sub") }, { name := "o", ty := (.cls "review.Sub") }, { name := "m", ty := (.cls "review.Sub") }], body := [(.assign "t1" (.new "review.Sub") false), (.call "review.Sub#<init>()V" [(.load (.local "t1"))] (some "exact")), (.assign "o" (.load (.local "t1")) false), (.assign "m" (.load (.local "o")) false), (.ret (some (.load (.local "n"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Casts#nul()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "0")))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Casts#other(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "checkcast") }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Casts#rows([[I)I", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "o", ty := (.arr (.arr .I)) }], body := [(.assign "o" (.load (.local "m")) false), (.checkNonnull (.local "m")), (.ret (some (.alen (.local "m"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Casts#up(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.Sub") }, { name := "o", ty := (.cls "review.Sub") }, { name := "b", ty := (.cls "review.Sub") }], body := [(.assign "t1" (.new "review.Sub") false), (.call "review.Sub#<init>()V" [(.load (.local "t1"))] (some "exact")), (.assign "o" (.load (.local "t1")) false), (.assign "b" (.load (.local "o")) false), (.ret (some (.load (.local "n"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Sub#<init>()V", params := [{ name := "this", ty := (.cls "review.Sub"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.call "review.Base#<init>()V" [(.load (.local "this"))] (some "exact")), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := [{ name := "review.Base", kind := "class", super := "java.lang.Object", fields := [], «sealed» := none }, { name := "review.Sub", kind := "class", super := "review.Base", fields := [], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "8692502c5a0acb9ca388b11320f1246a04346ce6a9192886f242b9e4894df57c"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Casts#nul()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Casts#rows([[I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
