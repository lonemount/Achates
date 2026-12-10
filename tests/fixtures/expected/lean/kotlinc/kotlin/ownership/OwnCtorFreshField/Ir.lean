import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnCtorFreshField#<init>(I)V", params := [{ name := "this", ty := (.cls "ownership.OwnCtorFreshField"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.OwnCtorFreshField" "w") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnCtorFreshField#<init>(II)V", params := [{ name := "this", ty := (.cls "ownership.OwnCtorFreshField"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.OwnCtorFreshField" "x") (.load (.local "x"))), (.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.OwnCtorFreshField" "w") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnCtorFreshField#<init>(IZ)V", params := [{ name := "this", ty := (.cls "ownership.OwnCtorFreshField"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "f", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "f_1", ty := .I }], body := [(.assign "f_1" (.conv "ofBool" (.load (.local "f"))) false), (.call "ownership.OwnCtorFreshField#<init>(II)V" [(.load (.local "this")), (.load (.local "x")), (.const .I "1")] (some "exact")), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnCtorFreshField#<init>(Lownership/Box;)V", params := [{ name := "this", ty := (.cls "ownership.OwnCtorFreshField"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "ownership.Box"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := (.arr .I) }, { name := "i", ty := .I }, { name := "t4", ty := (.arr .I) }, { name := "t5", ty := (.arr .I) }, { name := "t6", ty := (.arr .I) }, { name := "t7", ty := .I }], body := [(.checkNonnull (.local "b")), (.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "ownership.Box" "x")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.OwnCtorFreshField" "x") (.load (.local "t1"))), (.checkNonnull (.local "b")), (.assign "t2" (.load (.field (.local "b") "ownership.Box" "w")) false), (.checkNonnull (.local "t2")), (.checkNewsize (.alen (.local "t2"))), (.assign "t3" (.newarray (.arr .I) (.alen (.local "t2"))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.OwnCtorFreshField" "w") (.load (.local "t3"))), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "b")), (.assign "t4" (.load (.field (.local "b") "ownership.Box" "w")) false), (.checkNonnull (.local "t4")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "t4"))) [(.brk 0)] []), (.checkNonnull (.local "this")), (.assign "t5" (.load (.field (.local "this") "ownership.OwnCtorFreshField" "w")) false), (.checkNonnull (.local "b")), (.assign "t6" (.load (.field (.local "b") "ownership.Box" "w")) false), (.checkNonnull (.local "t6")), (.checkIndex (.local "t6") (.load (.local "i"))), (.assign "t7" (.load (.elem (.local "t6") (.load (.local "i")))) false), (.checkNonnull (.local "t5")), (.checkIndex (.local "t5") (.load (.local "i"))), (.store (.elem (.local "t5") (.load (.local "i"))) (.load (.local "t7"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := [{ name := "ownership.Box", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "ownership.OwnCtorFreshField", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "9c4d8e721f61b418fe04c00a57a8be0f99026748e29ccbfb480f9cc7db21a4d4"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnCtorFreshField#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnCtorFreshField#<init>(II)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnCtorFreshField#<init>(IZ)V", [], [(.inRange 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnCtorFreshField#<init>(Lownership/Box;)V", [], [(.nonnull 1), (.unshared 1), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
