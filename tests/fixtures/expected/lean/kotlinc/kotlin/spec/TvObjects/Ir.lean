import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Line#<init>(IIII)V", params := [{ name := "this", ty := (.cls "spec.Line"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "x2", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y2", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Point") }, { name := "t2", ty := (.cls "spec.Point") }], body := [(.assign "t1" (.new "spec.Point") false), (.call "spec.Point#<init>(II)V" [(.load (.local "t1")), (.load (.local "x1")), (.load (.local "y1"))] (some "exact")), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Line" "a") (.load (.local "t1"))), (.assign "t2" (.new "spec.Point") false), (.call "spec.Point#<init>(II)V" [(.load (.local "t2")), (.load (.local "x2")), (.load (.local "y2"))] (some "exact")), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Line" "b") (.load (.local "t2"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Line#dx()I", params := [{ name := "this", ty := (.cls "spec.Line"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Point") }, { name := "t2", ty := .I }, { name := "t3", ty := (.cls "spec.Point") }, { name := "t4", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Line" "b")) false), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "spec.Point" "x")) false), (.checkNonnull (.local "this")), (.assign "t3" (.load (.field (.local "this") "spec.Line" "a")) false), (.checkNonnull (.local "t3")), (.assign "t4" (.load (.field (.local "t3") "spec.Point" "x")) false), (.ret (some (.binop "isub" (.load (.local "t2")) (.load (.local "t4")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Line#grow(I)V", params := [{ name := "this", ty := (.cls "spec.Line"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Point") }, { name := "l2", ty := (.cls "spec.Point") }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Line" "b")) false), (.assign "l2" (.load (.local "t1")) false), (.checkNonnull (.local "l2")), (.assign "t2" (.load (.field (.local "l2") "spec.Point" "x")) false), (.checkNonnull (.local "l2")), (.store (.field (.local "l2") "spec.Point" "x") (.binop "iadd" (.load (.local "t2")) (.load (.local "d")))), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Point#<init>()V", params := [{ name := "this", ty := (.cls "spec.Point"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.call "spec.Point#<init>(I)V" [(.load (.local "this")), (.const .I "0")] (some "exact")), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Point#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.Point"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.call "spec.Point#<init>(II)V" [(.load (.local "this")), (.load (.local "x")), (.binop "iadd" (.load (.local "x")) (.const .I "1"))] (some "exact")), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Point#<init>(II)V", params := [{ name := "this", ty := (.cls "spec.Point"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Point" "x") (.load (.local "x"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Point" "y") (.load (.local "y"))), (.ret none)], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Point#scale(I)V", params := [{ name := "this", ty := (.cls "spec.Point"), nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Point" "x")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Point" "x") (.binop "imul" (.load (.local "t1")) (.load (.local "k")))), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "spec.Point" "y")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Point" "y") (.binop "imul" (.load (.local "t2")) (.load (.local "k")))), (.ret none)], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Point#sum()I", params := [{ name := "this", ty := (.cls "spec.Point"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Point" "x")) false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "spec.Point" "y")) false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Point#swap()V", params := [{ name := "this", ty := (.cls "spec.Point"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Point" "x")) false), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "spec.Point" "y")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Point" "x") (.load (.local "t2"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Point" "y") (.load (.local "t"))), (.ret none)], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvObjectsKt#chain(Lspec/Line;)I", params := [{ name := "l", ty := (.cls "spec.Line"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Point") }, { name := "q", ty := (.cls "spec.Point") }, { name := "t2", ty := .I }, { name := "t3", ty := (.cls "spec.Point") }, { name := "t4", ty := .I }], body := [(.checkNonnull (.local "l")), (.checkNonnull (.local "l")), (.assign "t1" (.load (.field (.local "l") "spec.Line" "a")) false), (.assign "q" (.load (.local "t1")) false), (.checkNonnull (.local "q")), (.call "spec.Point#scale(I)V" [(.load (.local "q")), (.const .I "2")] (some "exact")), (.checkNonnull (.local "q")), (.assign "t2" (.call "spec.Point#sum()I" [(.load (.local "q"))] (some "exact"))), (.checkNonnull (.local "l")), (.assign "t3" (.load (.field (.local "l") "spec.Line" "b")) false), (.checkNonnull (.local "t3")), (.assign "t4" (.call "spec.Point#sum()I" [(.load (.local "t3"))] (some "exact"))), (.ret (some (.binop "iadd" (.load (.local "t2")) (.load (.local "t4")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvObjectsKt#lineDx(Lspec/Line;)I", params := [{ name := "l", ty := (.cls "spec.Line"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Point") }, { name := "t2", ty := .I }, { name := "t3", ty := (.cls "spec.Point") }, { name := "t4", ty := .I }], body := [(.checkNonnull (.local "l")), (.checkNonnull (.local "l")), (.assign "t1" (.load (.field (.local "l") "spec.Line" "b")) false), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "spec.Point" "x")) false), (.checkNonnull (.local "l")), (.assign "t3" (.load (.field (.local "l") "spec.Line" "a")) false), (.checkNonnull (.local "t3")), (.assign "t4" (.load (.field (.local "t3") "spec.Point" "x")) false), (.ret (some (.binop "isub" (.load (.local "t2")) (.load (.local "t4")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvObjectsKt#make(II)Lspec/Point;", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Point"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Point") }], body := [(.assign "t1" (.new "spec.Point") false), (.call "spec.Point#<init>(II)V" [(.load (.local "t1")), (.load (.local "x")), (.load (.local "y"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvObjectsKt#makeLine(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Line") }, { name := "l", ty := (.cls "spec.Line") }, { name := "t2", ty := .I }, { name := "t3", ty := (.cls "spec.Point") }, { name := "t4", ty := .I }], body := [(.assign "t1" (.new "spec.Line") false), (.call "spec.Line#<init>(IIII)V" [(.load (.local "t1")), (.load (.local "a")), (.load (.local "b")), (.load (.local "b")), (.load (.local "a"))] (some "exact")), (.assign "l" (.load (.local "t1")) false), (.checkNonnull (.local "l")), (.assign "t2" (.call "spec.Line#dx()I" [(.load (.local "l"))] (some "exact"))), (.checkNonnull (.local "l")), (.assign "t3" (.load (.field (.local "l") "spec.Line" "a")) false), (.checkNonnull (.local "t3")), (.assign "t4" (.load (.field (.local "t3") "spec.Point" "y")) false), (.ret (some (.binop "iadd" (.load (.local "t2")) (.load (.local "t4")))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvObjectsKt#makeSum(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Point") }, { name := "p", ty := (.cls "spec.Point") }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t1" (.new "spec.Point") false), (.call "spec.Point#<init>(I)V" [(.load (.local "t1")), (.load (.local "x"))] (some "exact")), (.assign "p" (.load (.local "t1")) false), (.checkNonnull (.local "p")), (.assign "t2" (.load (.field (.local "p") "spec.Point" "x")) false), (.checkNonnull (.local "p")), (.assign "t3" (.load (.field (.local "p") "spec.Point" "y")) false), (.ret (some (.binop "iadd" (.load (.local "t2")) (.load (.local "t3")))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvObjectsKt#setX(Lspec/Point;I)V", params := [{ name := "p", ty := (.cls "spec.Point"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "p")), (.checkNonnull (.local "p")), (.store (.field (.local "p") "spec.Point" "x") (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvObjectsKt#shift(Lspec/Line;I)V", params := [{ name := "l", ty := (.cls "spec.Line"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Point") }, { name := "l2", ty := (.cls "spec.Point") }, { name := "t2", ty := .I }, { name := "t3", ty := (.cls "spec.Point") }, { name := "t4", ty := .I }], body := [(.checkNonnull (.local "l")), (.checkNonnull (.local "l")), (.assign "t1" (.load (.field (.local "l") "spec.Line" "a")) false), (.assign "l2" (.load (.local "t1")) false), (.checkNonnull (.local "l2")), (.assign "t2" (.load (.field (.local "l2") "spec.Point" "x")) false), (.checkNonnull (.local "l2")), (.store (.field (.local "l2") "spec.Point" "x") (.binop "iadd" (.load (.local "t2")) (.load (.local "d")))), (.checkNonnull (.local "l")), (.assign "t3" (.load (.field (.local "l") "spec.Line" "b")) false), (.assign "l2" (.load (.local "t3")) false), (.checkNonnull (.local "l2")), (.assign "t4" (.load (.field (.local "l2") "spec.Point" "y")) false), (.checkNonnull (.local "l2")), (.store (.field (.local "l2") "spec.Point" "y") (.binop "isub" (.load (.local "t4")) (.load (.local "d")))), (.ret none)], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvObjectsKt#sumPoint(Lspec/Point;)I", params := [{ name := "p", ty := (.cls "spec.Point"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "p")), (.checkNonnull (.local "p")), (.assign "t1" (.load (.field (.local "p") "spec.Point" "x")) false), (.checkNonnull (.local "p")), (.assign "t2" (.load (.field (.local "p") "spec.Point" "y")) false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16»]
  classes := [{ name := "spec.Line", kind := "final", super := "java.lang.Object", fields := [{ name := "a", ty := (.cls "spec.Point"), isFinal := false, nullable := false, unsigned := false }, { name := "b", ty := (.cls "spec.Point"), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Point", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "y", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "a4dbd5f3cec66b516d3de18073420cfec0788abb00880651793d5e7bccb99caa"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.Line#<init>(IIII)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Line#dx()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Line#grow(I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Point#<init>()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Point#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Point#<init>(II)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Point#scale(I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Point#sum()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Point#swap()V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvObjectsKt#chain(Lspec/Line;)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvObjectsKt#lineDx(Lspec/Line;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvObjectsKt#make(II)Lspec/Point;", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvObjectsKt#makeLine(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvObjectsKt#makeSum(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvObjectsKt#setX(Lspec/Point;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvObjectsKt#shift(Lspec/Line;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvObjectsKt#sumPoint(Lspec/Point;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
