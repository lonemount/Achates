import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Circle#area()I", params := [{ name := "this", ty := (.cls "spec.Circle"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Circle" "r")) false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "spec.Circle" "r")) false), (.ret (some (.binop "imul" (.binop "imul" (.load (.local "t1")) (.load (.local "t2"))) (.const .I "3"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.ObjSealedParamKt#areaOf(Lspec/Shape;)I" [{ code := "UNRESOLVED_DISPATCH", detail := none }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjSealedParamKt#bump(Lspec/Item;)V", params := [{ name := "i", ty := (.cls "spec.Item"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Counter") }, { name := "l1", ty := (.cls "spec.Counter") }, { name := "t2", ty := .I }, { name := "t3", ty := (.cls "spec.Flag") }, { name := "t4", ty := (.cls "spec.Flag") }, { name := "t5", ty := .I }, { name := "s0", ty := (.cls "spec.Flag") }, { name := "s1", ty := .I }], body := [(.checkNonnull (.local "i")), (.ite (.cmp "icmpne" (.test "spec.Counter" (.load (.local "i"))) (.const .I "0")) [(.assign "t1" (.load (.local "i")) true), (.assign "l1" (.load (.local "t1")) false), (.checkNonnull (.local "l1")), (.assign "t2" (.load (.field (.local "l1") "spec.Counter" "n")) false), (.checkNonnull (.local "l1")), (.store (.field (.local "l1") "spec.Counter" "n") (.binop "iadd" (.load (.local "t2")) (.const .I "1")))] []), (.ite (.cmp "icmpne" (.test "spec.Flag" (.load (.local "i"))) (.const .I "0")) [(.assign "t3" (.load (.local "i")) true), (.assign "t4" (.load (.local "i")) true), (.checkNonnull (.local "t4")), (.assign "t5" (.load (.field (.local "t4") "spec.Flag" "on")) false), (.assign "s0" (.load (.local "t3")) false), (.ite (.cmp "icmpne" (.load (.local "t5")) (.const .I "0")) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "1") false)]), (.checkNonnull (.local "s0")), (.store (.field (.local "s0") "spec.Flag" "on") (.load (.local "s1")))] []), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I", params := [{ name := "i", ty := (.cls "spec.Item"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Counter") }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "i")), (.call "spec.ObjSealedParamKt#bump(Lspec/Item;)V" [(.load (.local "i"))] none), (.ite (.cmp "icmpeq" (.test "spec.Counter" (.load (.local "i"))) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.assign "t1" (.load (.local "i")) true), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "spec.Counter" "n")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V", params := [{ name := "a", ty := (.cls "spec.Item"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "spec.Item"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.call "spec.ObjSealedParamKt#bump(Lspec/Item;)V" [(.load (.local "a"))] none), (.call "spec.ObjSealedParamKt#bump(Lspec/Item;)V" [(.load (.local "b"))] none), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.ObjSealedParamKt#bumpChain(Lspec/Item;)V" [{ code := "INVOKEDYNAMIC", detail := none }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V", params := [{ name := "i", ty := (.cls "spec.Item"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "i")), (.call "spec.ObjSealedParamKt#bump(Lspec/Item;)V" [(.load (.local "i"))] none), (.call "spec.ObjSealedParamKt#bump(Lspec/Item;)V" [(.load (.local "i"))] none), (.ret none)], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.ObjSealedParamKt#callsChain(Lspec/Item;)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.ObjSealedParamKt#bumpChain(Lspec/Item;)V") }])

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjSealedParamKt#radius(Lspec/Shape;)I", params := [{ name := "s", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Circle") }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "s")), (.ite (.cmp "icmpeq" (.test "spec.Circle" (.load (.local "s"))) (.const .I "0")) [(.ret (some (.const .I "-1")))] []), (.assign "t1" (.load (.local "s")) true), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "spec.Circle" "r")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I", params := [{ name := "a", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.assign "t1" (.call "spec.ObjSealedParamKt#radius(Lspec/Shape;)I" [(.load (.local "a"))] none)), (.assign "t2" (.call "spec.ObjSealedParamKt#radius(Lspec/Shape;)I" [(.load (.local "b"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I", params := [{ name := "s", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "s")), (.checkNonnull (.local "s")), (.assign "t1" (.call "spec.Shape#tag()I" [(.load (.local "s"))] (some "exact"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I", params := [{ name := "s", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "s")), (.assign "t1" (.call "spec.ObjSealedParamKt#radius(Lspec/Shape;)I" [(.load (.local "s"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "1"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Rect#area()I", params := [{ name := "this", ty := (.cls "spec.Rect"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Rect" "w")) false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "spec.Rect" "h")) false), (.ret (some (.binop "imul" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Shape#tag()I", params := [{ name := "this", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "7")))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13»]
  classes := [{ name := "spec.Circle", kind := "final", super := "spec.Shape", fields := [{ name := "r", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Counter", kind := "final", super := "spec.Item", fields := [{ name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Flag", kind := "final", super := "spec.Item", fields := [{ name := "on", ty := .Z, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Item", kind := "abstract", super := "java.lang.Object", fields := [], «sealed» := (some ["spec.Counter", "spec.Flag"]) }, { name := "spec.Rect", kind := "final", super := "spec.Shape", fields := [{ name := "w", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "h", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Shape", kind := "abstract", super := "java.lang.Object", fields := [], «sealed» := (some ["spec.Circle", "spec.Rect"]) }]
  constants := []
}

def sha256 : _root_.String := "685cd62a1bbdc02145450e84c9b46f4e49393a5b8739d1ea9dec48503ef9f9a6"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.Circle#area()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ObjSealedParamKt#bump(Lspec/Item;)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V", [0, 1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjSealedParamKt#radius(Lspec/Shape;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.Rect#area()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Shape#tag()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
