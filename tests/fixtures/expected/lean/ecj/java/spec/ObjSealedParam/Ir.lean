import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Circle#area()I", params := [{ name := "this", ty := (.cls "spec.Circle"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Circle" "r")) false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "spec.Circle" "r")) false), (.ret (some (.binop "imul" (.binop "imul" (.load (.local "t1")) (.load (.local "t2"))) (.const .I "3"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.ObjSealedParam#areaOf(Lspec/Shape;)I" [{ code := "UNRESOLVED_DISPATCH", detail := none }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjSealedParam#bump(Lspec/Item;)V", params := [{ name := "i", ty := (.cls "spec.Item"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t3", ty := (.cls "spec.Flag") }, { name := "f", ty := (.cls "spec.Flag") }, { name := "t4", ty := .I }, { name := "s0", ty := (.cls "spec.Flag") }, { name := "s1", ty := .I }, { name := "t1", ty := (.cls "spec.Counter") }, { name := "c", ty := (.cls "spec.Counter") }, { name := "t2", ty := .I }], body := [(.ite (.cmp "icmpeq" (.test "spec.Counter" (.load (.local "i"))) (.const .I "0")) [(.ite (.cmp "icmpne" (.test "spec.Flag" (.load (.local "i"))) (.const .I "0")) [(.assign "t3" (.load (.local "i")) true), (.assign "f" (.load (.local "t3")) false), (.checkNonnull (.local "f")), (.assign "t4" (.load (.field (.local "f") "spec.Flag" "on")) false), (.assign "s0" (.load (.local "f")) false), (.ite (.cmp "icmpeq" (.load (.local "t4")) (.const .I "0")) [(.assign "s1" (.const .I "1") false)] [(.assign "s1" (.const .I "0") false)]), (.checkNonnull (.local "s0")), (.store (.field (.local "s0") "spec.Flag" "on") (.load (.local "s1")))] [])] [(.assign "t1" (.load (.local "i")) true), (.assign "c" (.load (.local "t1")) false), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "spec.Counter" "n")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Counter" "n") (.binop "iadd" (.load (.local "t2")) (.const .I "1")))]), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjSealedParam#bumpAndRead(Lspec/Item;)I", params := [{ name := "i", ty := (.cls "spec.Item"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Counter") }, { name := "c", ty := (.cls "spec.Counter") }, { name := "t2", ty := .I }], body := [(.call "spec.ObjSealedParam#bump(Lspec/Item;)V" [(.load (.local "i"))] none), (.ite (.cmp "icmpeq" (.test "spec.Counter" (.load (.local "i"))) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.assign "t1" (.load (.local "i")) true), (.assign "c" (.load (.local "t1")) false), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "spec.Counter" "n")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjSealedParam#bumpBoth(Lspec/Item;Lspec/Item;)V", params := [{ name := "a", ty := (.cls "spec.Item"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "spec.Item"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.call "spec.ObjSealedParam#bump(Lspec/Item;)V" [(.load (.local "a"))] none), (.call "spec.ObjSealedParam#bump(Lspec/Item;)V" [(.load (.local "b"))] none), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjSealedParam#bumpTwice(Lspec/Item;)V", params := [{ name := "i", ty := (.cls "spec.Item"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.call "spec.ObjSealedParam#bump(Lspec/Item;)V" [(.load (.local "i"))] none), (.call "spec.ObjSealedParam#bump(Lspec/Item;)V" [(.load (.local "i"))] none), (.ret none)], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjSealedParam#radius(Lspec/Shape;)I", params := [{ name := "s", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Circle") }, { name := "c", ty := (.cls "spec.Circle") }, { name := "t2", ty := .I }], body := [(.ite (.cmp "icmpeq" (.test "spec.Circle" (.load (.local "s"))) (.const .I "0")) [(.ret (some (.const .I "-1")))] []), (.assign "t1" (.load (.local "s")) true), (.assign "c" (.load (.local "t1")) false), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "spec.Circle" "r")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjSealedParam#readBoth(Lspec/Shape;Lspec/Shape;)I", params := [{ name := "a", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "spec.ObjSealedParam#radius(Lspec/Shape;)I" [(.load (.local "a"))] none)), (.assign "t2" (.call "spec.ObjSealedParam#radius(Lspec/Shape;)I" [(.load (.local "b"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjSealedParam#tagOf(Lspec/Shape;)I", params := [{ name := "s", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "s")), (.assign "t1" (.call "spec.Shape#tag()I" [(.load (.local "s"))] (some "exact"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjSealedParam#viaCallee(Lspec/Shape;)I", params := [{ name := "s", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.ObjSealedParam#radius(Lspec/Shape;)I" [(.load (.local "s"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "1"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Rect#area()I", params := [{ name := "this", ty := (.cls "spec.Rect"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Rect" "w")) false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "spec.Rect" "h")) false), (.ret (some (.binop "imul" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Shape#tag()I", params := [{ name := "this", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "7")))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11»]
  classes := [{ name := "spec.Circle", kind := "final", super := "spec.Shape", fields := [{ name := "r", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Counter", kind := "final", super := "spec.Item", fields := [{ name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Flag", kind := "final", super := "spec.Item", fields := [{ name := "on", ty := .Z, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Item", kind := "abstract", super := "java.lang.Object", fields := [], «sealed» := (some ["spec.Counter", "spec.Flag"]) }, { name := "spec.Rect", kind := "final", super := "spec.Shape", fields := [{ name := "w", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "h", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Shape", kind := "abstract", super := "java.lang.Object", fields := [], «sealed» := (some ["spec.Circle", "spec.Rect"]) }]
  constants := []
}

def sha256 : _root_.String := "55ac352694c071e551e4154478b049239ccec62087a95fb90bcca0d994ce3acb"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.Circle#area()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ObjSealedParam#bump(Lspec/Item;)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjSealedParam#bumpAndRead(Lspec/Item;)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjSealedParam#bumpBoth(Lspec/Item;Lspec/Item;)V", [0, 1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjSealedParam#bumpTwice(Lspec/Item;)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjSealedParam#radius(Lspec/Shape;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjSealedParam#readBoth(Lspec/Shape;Lspec/Shape;)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjSealedParam#tagOf(Lspec/Shape;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjSealedParam#viaCallee(Lspec/Shape;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.Rect#area()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Shape#tag()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
