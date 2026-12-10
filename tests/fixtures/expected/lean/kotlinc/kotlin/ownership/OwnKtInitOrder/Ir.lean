import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Early#<init>()V", params := [{ name := "this", ty := (.cls "ownership.Early"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.call "ownership.Early#size()I" [(.load (.local "this"))] (some "exact"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Early" "n") (.load (.local "t1"))), (.checkNewsize (.const .I "4")), (.assign "t2" (.newarray (.arr .I) (.const .I "4")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Early" "w") (.load (.local "t2"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Early#size()I", params := [{ name := "this", ty := (.cls "ownership.Early"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "4")))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Late#<init>()V", params := [{ name := "this", ty := (.cls "ownership.Late"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.checkNewsize (.const .I "4")), (.assign "t1" (.newarray (.arr .I) (.const .I "4")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Late" "w") (.load (.local "t1"))), (.checkNonnull (.local "this")), (.assign "t2" (.call "ownership.Late#size()I" [(.load (.local "this"))] (some "exact"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Late" "n") (.load (.local "t2"))), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Late#size()I", params := [{ name := "this", ty := (.cls "ownership.Late"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "4")))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Left#<init>()V", params := [{ name := "this", ty := (.cls "ownership.Left"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Left" "x") (.const .I "1")), (.assign "t1" (.call "ownership.OwnKtInitOrderKt#tag(Lownership/Left;)I" [(.load (.local "this"))] none)), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Left" "y") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.LeftOk#<init>()V", params := [{ name := "this", ty := (.cls "ownership.LeftOk"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.LeftOk" "x") (.const .I "1")), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.LeftOk" "y") (.const .I "2")), (.call "ownership.OwnKtInitOrderKt#tag2(Lownership/LeftOk;)I" [(.load (.local "this"))] none), (.ret none)], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtInitOrderKt#tag(Lownership/Left;)I", params := [{ name := "p", ty := (.cls "ownership.Left"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "p")), (.checkNonnull (.local "p")), (.assign "t1" (.load (.field (.local "p") "ownership.Left" "x")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtInitOrderKt#tag2(Lownership/LeftOk;)I", params := [{ name := "p", ty := (.cls "ownership.LeftOk"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "p")), (.checkNonnull (.local "p")), (.assign "t1" (.load (.field (.local "p") "ownership.LeftOk" "x")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := [{ name := "ownership.Early", kind := "final", super := "java.lang.Object", fields := [{ name := "n", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "w", ty := (.arr .I), isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "ownership.Late", kind := "final", super := "java.lang.Object", fields := [{ name := "n", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "w", ty := (.arr .I), isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "ownership.Left", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "y", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "ownership.LeftOk", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "y", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "6c4a0dad1f7eaa7ea5e1b3d01d25ed5f6ff49f2d84d0c79bc45c67287142c98c"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.Early#size()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.Late#<init>()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.Late#size()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.LeftOk#<init>()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnKtInitOrderKt#tag(Lownership/Left;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnKtInitOrderKt#tag2(Lownership/LeftOk;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
