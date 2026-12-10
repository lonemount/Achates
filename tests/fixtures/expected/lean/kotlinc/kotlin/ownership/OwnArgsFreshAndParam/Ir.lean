import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Box#<init>()V", params := [{ name := "this", ty := (.cls "ownership.Box"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "4")), (.assign "t1" (.newarray (.arr .I) (.const .I "4")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Box" "w") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnArgsFreshAndParamKt#copy([I[I)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.const .I "0")), (.assign "t1" (.load (.elem (.local "b") (.const .I "0"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V", params := [{ name := "a", ty := (.cls "ownership.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "ownership.Box"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "ownership.Box" "x")) false), (.checkNonnull (.local "a")), (.store (.field (.local "a") "ownership.Box" "x") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "a")), (.checkNewsize (.const .I "3")), (.assign "t1" (.newarray (.arr .I) (.const .I "3")) false), (.call "ownership.OwnArgsFreshAndParamKt#copy([I[I)V" [(.load (.local "t1")), (.load (.local "a"))] none), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I", params := [{ name := "b", ty := (.cls "ownership.Box"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.Box") }, { name := "t", ty := (.cls "ownership.Box") }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.new "ownership.Box") false), (.call "ownership.Box#<init>()V" [(.load (.local "t1"))] (some "exact")), (.assign "t" (.load (.local "t1")) false), (.call "ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V" [(.load (.local "t")), (.load (.local "b"))] none), (.checkNonnull (.local "t")), (.assign "t2" (.load (.field (.local "t") "ownership.Box" "x")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnArgsFreshAndParamKt#useFresh([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNewsize (.const .I "3")), (.assign "t1" (.newarray (.arr .I) (.const .I "3")) false), (.assign "t" (.load (.local "t1")) false), (.call "ownership.OwnArgsFreshAndParamKt#copy([I[I)V" [(.load (.local "t")), (.load (.local "a"))] none), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := [{ name := "ownership.Box", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "58a3d1827f555019f74030cef1a39ef5dda3969105d5e032ecde4972112cc847"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.Box#<init>()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnArgsFreshAndParamKt#copy([I[I)V", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnArgsFreshAndParamKt#useFresh([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
