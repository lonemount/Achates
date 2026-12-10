import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtSafeCallFieldKt#lenField(Lownership/Holder;)I", params := [{ name := "h", ty := (.cls "ownership.Holder"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "s0", ty := (.arr .I) }, { name := "s0_1", ty := .I }], body := [(.checkNonnull (.local "h")), (.checkNonnull (.local "h")), (.assign "t1" (.load (.field (.local "h") "ownership.Holder" "w")) false), (.assign "s0" (.load (.local "t1")) false), (.ite (.nullcmp "isnull" (.load (.local "t1"))) [(.assign "s0_1" (.const .I "0") false)] [(.checkNonnull (.local "s0")), (.assign "s0_1" (.alen (.local "s0")) false)]), (.ret (some (.load (.local "s0_1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtSafeCallFieldKt#lenParam([I)I", params := [{ name := "a", ty := (.arr .I), nullable := true, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.arr .I) }, { name := "s0_1", ty := .I }], body := [(.assign "s0" (.load (.local "a")) false), (.ite (.nullcmp "isnull" (.load (.local "a"))) [(.assign "s0_1" (.const .I "0") false)] [(.checkNonnull (.local "s0")), (.assign "s0_1" (.alen (.local "s0")) false)]), (.ret (some (.load (.local "s0_1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := [{ name := "ownership.Holder", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := false, nullable := true, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "5a53a7851b6a38b635fe094827069d5b46b5f4d0e1a4073adaaae5b8a07b7793"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnKtSafeCallFieldKt#lenField(Lownership/Holder;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnKtSafeCallFieldKt#lenParam([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
