import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallChaKt#areaNew(I)I", params := [{ name := "s", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Sq") }, { name := "q", ty := (.cls "spec.Sq") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "spec.Sq") false), (.call "spec.Sq#<init>(I)V" [(.load (.local "t1")), (.load (.local "s"))] (some "exact")), (.assign "q" (.load (.local "t1")) false), (.checkNonnull (.local "q")), (.assign "t2" (.call "spec.Sq#area()I" [(.load (.local "q"))] (some "cha"))), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallChaKt#areaOf(Lspec/Sq;)I", params := [{ name := "q", ty := (.cls "spec.Sq"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "q")), (.checkNonnull (.local "q")), (.assign "t1" (.call "spec.Sq#area()I" [(.load (.local "q"))] (some "cha"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallChaKt#callsInside(I)I", params := [{ name := "s", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.CallChaKt#areaNew(I)I" [(.load (.local "s"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallChaKt#cellsOf(Lspec/Sq;)[I", params := [{ name := "q", ty := (.cls "spec.Sq"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "q")), (.checkNonnull (.local "q")), (.assign "t1" (.call "spec.Sq#cells()[I" [(.load (.local "q"))] (some "cha"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallChaKt#grow(Lspec/Sq;I)I", params := [{ name := "q", ty := (.cls "spec.Sq"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "q")), (.checkNonnull (.local "q")), (.call "spec.Sq#grow(I)V" [(.load (.local "q")), (.load (.local "d"))] (some "cha")), (.checkNonnull (.local "q")), (.assign "t1" (.call "spec.Sq#area()I" [(.load (.local "q"))] (some "cha"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Sq#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.Sq"), nullable := false, unsigned := false, kind := .ordinary }, { name := "s", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Sq" "s") (.load (.local "s"))), (.ret none)], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Sq#area()I", params := [{ name := "this", ty := (.cls "spec.Sq"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Sq" "s")) false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "spec.Sq" "s")) false), (.ret (some (.binop "imul" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Sq#cells()[I", params := [{ name := "this", ty := (.cls "spec.Sq"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := (.arr .I) }, { name := "r", ty := (.arr .I) }, { name := "i", ty := .I }, { name := "t3", ty := .I }, { name := "l3", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Sq" "s")) false), (.checkNewsize (.load (.local "t1"))), (.assign "t2" (.newarray (.arr .I) (.load (.local "t1"))) false), (.assign "r" (.load (.local "t2")) false), (.assign "i" (.const .I "0") false), (.checkNonnull (.local "this")), (.assign "t3" (.load (.field (.local "this") "spec.Sq" "s")) false), (.assign "l3" (.load (.local "t3")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "l3"))) [(.brk 0)] []), (.checkNonnull (.local "r")), (.checkIndex (.local "r") (.load (.local "i"))), (.store (.elem (.local "r") (.load (.local "i"))) (.load (.local "i"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Sq#grow(I)V", params := [{ name := "this", ty := (.cls "spec.Sq"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Sq" "s")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Sq" "s") (.binop "iadd" (.load (.local "t1")) (.load (.local "d")))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := [{ name := "spec.Sq", kind := "class", super := "java.lang.Object", fields := [{ name := "s", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "0e32c80845aef2138911f598fdc4ce24093740efc016196fc15de46113a26bf6"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.CallChaKt#areaNew(I)I", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.CallChaKt#areaOf(Lspec/Sq;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.CallChaKt#callsInside(I)I", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.CallChaKt#cellsOf(Lspec/Sq;)[I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.CallChaKt#grow(Lspec/Sq;I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.Sq#<init>(I)V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.Sq#area()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.Sq#cells()[I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.Sq#grow(I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
