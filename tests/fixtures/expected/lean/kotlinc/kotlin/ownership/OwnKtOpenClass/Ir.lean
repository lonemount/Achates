import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Dial#<init>()V", params := [{ name := "this", ty := (.cls "ownership.Dial"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Dial" "step") (.const .I "1")), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Dial#getLevel()I", params := [{ name := "this", ty := (.cls "ownership.Dial"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.Dial" "level")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Dial#getStep()I", params := [{ name := "this", ty := (.cls "ownership.Dial"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.Dial" "step")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Dial#setLevel(I)V", params := [{ name := "this", ty := (.cls "ownership.Dial"), nullable := false, unsigned := false, kind := .ordinary }, { name := "_set___", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Dial" "level") (.load (.local "_set___"))), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtOpenClassKt#bump(Lownership/Dial;I)V", params := [{ name := "d", ty := (.cls "ownership.Dial"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "d")), (.checkNonnull (.local "d")), (.assign "t1" (.call "ownership.Dial#getLevel()I" [(.load (.local "d"))] (some "exact"))), (.checkNonnull (.local "d")), (.call "ownership.Dial#setLevel(I)V" [(.load (.local "d")), (.binop "iadd" (.load (.local "t1")) (.load (.local "n")))] (some "exact")), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtOpenClassKt#peek(Lownership/Dial;)I", params := [{ name := "d", ty := (.cls "ownership.Dial"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "d")), (.checkNonnull (.local "d")), (.assign "t1" (.call "ownership.Dial#getLevel()I" [(.load (.local "d"))] (some "exact"))), (.checkNonnull (.local "d")), (.assign "t2" (.call "ownership.Dial#getStep()I" [(.load (.local "d"))] (some "cha"))), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := [{ name := "ownership.Dial", kind := "class", super := "java.lang.Object", fields := [{ name := "level", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "step", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "cf1c25d824113ca55dc770e27fca434b926e874e4ba6e1c47af976299508a269"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.Dial#<init>()V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.Dial#getLevel()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.Dial#getStep()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.Dial#setLevel(I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.OwnKtOpenClassKt#bump(Lownership/Dial;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.OwnKtOpenClassKt#peek(Lownership/Dial;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
