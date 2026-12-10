import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Buf#<init>(I)V", params := [{ name := "this", ty := (.cls "ownership.Buf"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.cls "ownership.Buf") }, { name := "s1", ty := .I }, { name := "s2", ty := .I }], body := [(.assign "s0" (.load (.local "this")) false), (.assign "s1" (.load (.local "n")) false), (.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.assign "s2" (.const .I "0") false)] [(.assign "s2" (.const .I "1") false)]), (.call "ownership.Buf#<init>(IZ)V" [(.load (.local "s0")), (.load (.local "s1")), (.load (.local "s2"))] (some "exact")), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Buf#<init>(IZ)V", params := [{ name := "this", ty := (.cls "ownership.Buf"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "big", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "big_1", ty := .I }, { name := "t2", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }], body := [(.assign "big_1" (.conv "ofBool" (.load (.local "big"))) false), (.ite (.cmp "icmpeq" (.load (.local "big_1")) (.const .I "0")) [(.checkNewsize (.const .I "2")), (.assign "t2" (.newarray (.arr .I) (.const .I "2")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Buf" "w") (.load (.local "t2")))] [(.checkNewsize (.binop "iadd" (.binop "iand" (.load (.local "n")) (.const .I "7")) (.const .I "1"))), (.assign "t1" (.newarray (.arr .I) (.binop "iadd" (.binop "iand" (.load (.local "n")) (.const .I "7")) (.const .I "1"))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Buf" "w") (.load (.local "t1")))]), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Buf" "n") (.load (.local "n"))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Hold#<init>(II)V", params := [{ name := "this", ty := (.cls "ownership.Hold"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.cls "ownership.Pt") }], body := [(.checkNewsize (.binop "iadd" (.binop "iand" (.load (.local "a")) (.const .I "3")) (.const .I "1"))), (.assign "t1" (.newarray (.arr .I) (.binop "iadd" (.binop "iand" (.load (.local "a")) (.const .I "3")) (.const .I "1"))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Hold" "w") (.load (.local "t1"))), (.assign "t2" (.new "ownership.Pt") false), (.call "ownership.Pt#<init>(II)V" [(.load (.local "t2")), (.load (.local "a")), (.load (.local "b"))] (some "exact")), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Hold" "p") (.load (.local "t2"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Hold" "n") (.binop "iadd" (.load (.local "a")) (.load (.local "b")))), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "big", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "ownership.Buf"), nullable := false, unsigned := false }, locals := [{ name := "big_1", ty := .I }, { name := "t1", ty := (.cls "ownership.Buf") }], body := [(.assign "big_1" (.conv "ofBool" (.load (.local "big"))) false), (.assign "t1" (.new "ownership.Buf") false), (.call "ownership.Buf#<init>(IZ)V" [(.load (.local "t1")), (.load (.local "n")), (.load (.local "big_1"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I", params := [{ name := "h", ty := (.cls "ownership.Hold"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.cls "ownership.Pt") }, { name := "t3", ty := .I }, { name := "t4", ty := (.cls "ownership.Pt") }, { name := "t5", ty := .I }, { name := "t6", ty := .I }], body := [(.checkNonnull (.local "h")), (.checkNonnull (.local "h")), (.assign "t1" (.load (.field (.local "h") "ownership.Hold" "w")) false), (.checkNonnull (.local "t1")), (.checkNonnull (.local "h")), (.assign "t2" (.load (.field (.local "h") "ownership.Hold" "p")) false), (.checkNonnull (.local "t2")), (.assign "t3" (.load (.field (.local "t2") "ownership.Pt" "x")) false), (.checkNonnull (.local "h")), (.assign "t4" (.load (.field (.local "h") "ownership.Hold" "p")) false), (.checkNonnull (.local "t4")), (.assign "t5" (.load (.field (.local "t4") "ownership.Pt" "y")) false), (.checkNonnull (.local "h")), (.assign "t6" (.load (.field (.local "h") "ownership.Hold" "n")) false), (.ret (some (.binop "iadd" (.binop "iadd" (.binop "iadd" (.alen (.local "t1")) (.load (.local "t3"))) (.load (.local "t5"))) (.load (.local "t6")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Pt#<init>(II)V", params := [{ name := "this", ty := (.cls "ownership.Pt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Pt" "x") (.load (.local "x"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Pt" "y") (.load (.local "y"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := [{ name := "ownership.Buf", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := true, nullable := false, unsigned := false }, { name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "ownership.Hold", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := true, nullable := false, unsigned := false }, { name := "p", ty := (.cls "ownership.Pt"), isFinal := true, nullable := false, unsigned := false }, { name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "ownership.Pt", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "y", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "dc9918f46b7b00b158b4634a1c3c28a7a90cd588f99099b4b0428502501b3fb4"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.Buf#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.Buf#<init>(IZ)V", [], [(.inRange 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.Hold#<init>(II)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;", [], [(.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.Pt#<init>(II)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
