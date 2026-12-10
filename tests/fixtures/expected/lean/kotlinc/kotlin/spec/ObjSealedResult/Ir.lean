import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Circle#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.Circle"), nullable := false, unsigned := false, kind := .ordinary }, { name := "r", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Circle" "r") (.load (.local "r"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Counter#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Counter" "n") (.load (.local "n"))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Shape"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Circle") }], body := [(.assign "t1" (.new "spec.Circle") false), (.call "spec.Circle#<init>(I)V" [(.load (.local "t1")), (.load (.local "n"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Item"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Counter") }], body := [(.assign "t1" (.new "spec.Counter") false), (.call "spec.Counter#<init>(I)V" [(.load (.local "t1")), (.load (.local "n"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Shape"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Circle") }, { name := "s", ty := (.cls "spec.Circle") }], body := [(.assign "t1" (.new "spec.Circle") false), (.call "spec.Circle#<init>(I)V" [(.load (.local "t1")), (.load (.local "n"))] (some "exact")), (.assign "s" (.load (.local "t1")) false), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;", params := [{ name := "w", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "h", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Shape"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Rect") }], body := [(.assign "t1" (.new "spec.Rect") false), (.call "spec.Rect#<init>(II)V" [(.load (.local "t1")), (.load (.local "w")), (.load (.local "h"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjSealedResultKt#makeTwo(IZ)Lspec/Shape;", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "f", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Shape"), nullable := false, unsigned := false }, locals := [{ name := "f_1", ty := .I }, { name := "t2", ty := (.cls "spec.Rect") }, { name := "s0", ty := (.cls "spec.Shape") }, { name := "t1", ty := (.cls "spec.Circle") }], body := [(.assign "f_1" (.conv "ofBool" (.load (.local "f"))) false), (.ite (.cmp "icmpeq" (.load (.local "f_1")) (.const .I "0")) [(.assign "t2" (.new "spec.Rect") false), (.call "spec.Rect#<init>(II)V" [(.load (.local "t2")), (.load (.local "n")), (.load (.local "n"))] (some "exact")), (.assign "s0" (.load (.local "t2")) false)] [(.assign "t1" (.new "spec.Circle") false), (.call "spec.Circle#<init>(I)V" [(.load (.local "t1")), (.load (.local "n"))] (some "exact")), (.assign "s0" (.load (.local "t1")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjSealedResultKt#pick(Lspec/Shape;Lspec/Shape;Z)Lspec/Shape;", params := [{ name := "a", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }, { name := "f", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Shape"), nullable := false, unsigned := false }, locals := [{ name := "f_1", ty := .I }, { name := "s0", ty := (.cls "spec.Shape") }], body := [(.assign "f_1" (.conv "ofBool" (.load (.local "f"))) false), (.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.ite (.cmp "icmpeq" (.load (.local "f_1")) (.const .I "0")) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.load (.local "a")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;", params := [{ name := "a", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Shape"), nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjSealedResultKt#sameItem(Lspec/Item;)Lspec/Item;", params := [{ name := "i", ty := (.cls "spec.Item"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Item"), nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "i")), (.ret (some (.load (.local "i"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjSealedResultKt#useResult(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Shape") }, { name := "s", ty := (.cls "spec.Shape") }, { name := "t2", ty := (.cls "spec.Circle") }, { name := "t3", ty := .I }], body := [(.assign "t1" (.call "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;" [(.load (.local "n"))] none)), (.assign "s" (.load (.local "t1")) false), (.ite (.cmp "icmpeq" (.test "spec.Circle" (.load (.local "s"))) (.const .I "0")) [(.ret (some (.const .I "-1")))] []), (.assign "t2" (.load (.local "s")) true), (.checkNonnull (.local "t2")), (.assign "t3" (.load (.field (.local "t2") "spec.Circle" "r")) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Shape"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Shape") }], body := [(.assign "t1" (.call "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;" [(.binop "iadd" (.load (.local "n")) (.const .I "1"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Rect#<init>(II)V", params := [{ name := "this", ty := (.cls "spec.Rect"), nullable := false, unsigned := false, kind := .ordinary }, { name := "w", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "h", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Rect" "w") (.load (.local "w"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Rect" "h") (.load (.local "h"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12»]
  classes := [{ name := "spec.Circle", kind := "final", super := "spec.Shape", fields := [{ name := "r", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Counter", kind := "final", super := "spec.Item", fields := [{ name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Flag", kind := "final", super := "spec.Item", fields := [{ name := "on", ty := .Z, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Item", kind := "abstract", super := "java.lang.Object", fields := [], «sealed» := (some ["spec.Counter", "spec.Flag"]) }, { name := "spec.Rect", kind := "final", super := "spec.Shape", fields := [{ name := "w", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "h", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Shape", kind := "abstract", super := "java.lang.Object", fields := [], «sealed» := (some ["spec.Circle", "spec.Rect"]) }]
  constants := []
}

def sha256 : _root_.String := "9d6634e204e1b560642728ab42aaddeb2749093eae80bce74ffabe2f746fa367"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.Circle#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Counter#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjSealedResultKt#useResult(I)I", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.Rect#<init>(II)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
