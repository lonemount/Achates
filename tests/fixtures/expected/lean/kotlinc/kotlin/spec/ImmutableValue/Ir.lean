import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ImmutableValueKt#add(Lspec/Point;Lspec/Point;)Lspec/Point;", params := [{ name := "a", ty := (.cls "spec.Point"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "spec.Point"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Point"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Point") }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }, { name := "t5", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.assign "t1" (.new "spec.Point") false), (.checkNonnull (.local "a")), (.assign "t2" (.load (.field (.local "a") "spec.Point" "x")) false), (.checkNonnull (.local "b")), (.assign "t3" (.load (.field (.local "b") "spec.Point" "x")) false), (.checkNonnull (.local "a")), (.assign "t4" (.load (.field (.local "a") "spec.Point" "y")) false), (.checkNonnull (.local "b")), (.assign "t5" (.load (.field (.local "b") "spec.Point" "y")) false), (.call "spec.Point#<init>(II)V" [(.load (.local "t1")), (.binop "iadd" (.load (.local "t2")) (.load (.local "t3"))), (.binop "iadd" (.load (.local "t4")) (.load (.local "t5")))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ImmutableValueKt#flip(Lspec/Seg;)Lspec/Seg;", params := [{ name := "s", ty := (.cls "spec.Seg"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Seg"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Seg") }, { name := "t2", ty := (.cls "spec.Point") }, { name := "t3", ty := (.cls "spec.Point") }], body := [(.checkNonnull (.local "s")), (.assign "t1" (.new "spec.Seg") false), (.checkNonnull (.local "s")), (.assign "t2" (.load (.field (.local "s") "spec.Seg" "b")) false), (.checkNonnull (.local "s")), (.assign "t3" (.load (.field (.local "s") "spec.Seg" "a")) false), (.call "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V" [(.load (.local "t1")), (.load (.local "t2")), (.load (.local "t3"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ImmutableValueKt#identity(Lspec/Point;)Lspec/Point;", params := [{ name := "p", ty := (.cls "spec.Point"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Point"), nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "p")), (.ret (some (.load (.local "p"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ImmutableValueKt#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;", params := [{ name := "p", ty := (.cls "spec.Point"), nullable := false, unsigned := false, kind := .ordinary }, { name := "q", ty := (.cls "spec.Point"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Seg"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Seg") }], body := [(.checkNonnull (.local "p")), (.checkNonnull (.local "q")), (.assign "t1" (.new "spec.Seg") false), (.call "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V" [(.load (.local "t1")), (.load (.local "p")), (.load (.local "q"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ImmutableValueKt#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;", params := [{ name := "a", ty := (.cls "spec.Point"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "spec.Point"), nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Point"), nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.ite (.cmp "icmple" (.load (.local "c")) (.const .I "0")) [(.ret (some (.load (.local "b"))))] []), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ImmutableValueKt#retag(Lspec/Tag;J)Lspec/Tag;", params := [{ name := "t", ty := (.cls "spec.Tag"), nullable := false, unsigned := false, kind := .ordinary }, { name := "id", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Tag"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Tag") }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }, { name := "t5", ty := .I }], body := [(.checkNonnull (.local "t")), (.assign "t1" (.new "spec.Tag") false), (.checkNonnull (.local "t")), (.assign "t2" (.load (.field (.local "t") "spec.Tag" "on")) false), (.checkNonnull (.local "t")), (.assign "t3" (.load (.field (.local "t") "spec.Tag" "kind")) false), (.checkNonnull (.local "t")), (.assign "t4" (.load (.field (.local "t") "spec.Tag" "c")) false), (.checkNonnull (.local "t")), (.assign "t5" (.load (.field (.local "t") "spec.Tag" "s")) false), (.call "spec.Tag#<init>(JZBCS)V" [(.load (.local "t1")), (.load (.local "id")), (.load (.local "t2")), (.load (.local "t3")), (.load (.local "t4")), (.load (.local "t5"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ImmutableValueKt#span(Lspec/Seg;)I", params := [{ name := "s", ty := (.cls "spec.Seg"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Point") }, { name := "t2", ty := .I }, { name := "t3", ty := (.cls "spec.Point") }, { name := "t4", ty := .I }, { name := "t5", ty := (.cls "spec.Point") }, { name := "t6", ty := .I }, { name := "t7", ty := (.cls "spec.Point") }, { name := "t8", ty := .I }], body := [(.checkNonnull (.local "s")), (.checkNonnull (.local "s")), (.assign "t1" (.load (.field (.local "s") "spec.Seg" "b")) false), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "spec.Point" "x")) false), (.checkNonnull (.local "s")), (.assign "t3" (.load (.field (.local "s") "spec.Seg" "a")) false), (.checkNonnull (.local "t3")), (.assign "t4" (.load (.field (.local "t3") "spec.Point" "x")) false), (.checkNonnull (.local "s")), (.assign "t5" (.load (.field (.local "s") "spec.Seg" "b")) false), (.checkNonnull (.local "t5")), (.assign "t6" (.load (.field (.local "t5") "spec.Point" "y")) false), (.checkNonnull (.local "s")), (.assign "t7" (.load (.field (.local "s") "spec.Seg" "a")) false), (.checkNonnull (.local "t7")), (.assign "t8" (.load (.field (.local "t7") "spec.Point" "y")) false), (.ret (some (.binop "isub" (.binop "iadd" (.binop "isub" (.load (.local "t2")) (.load (.local "t4"))) (.load (.local "t6"))) (.load (.local "t8")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ImmutableValueKt#sum(Lspec/Point;)I", params := [{ name := "p", ty := (.cls "spec.Point"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "p")), (.checkNonnull (.local "p")), (.assign "t1" (.load (.field (.local "p") "spec.Point" "x")) false), (.checkNonnull (.local "p")), (.assign "t2" (.load (.field (.local "p") "spec.Point" "y")) false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ImmutableValueKt#swapXY(Lspec/Point;)Lspec/Point;", params := [{ name := "p", ty := (.cls "spec.Point"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Point"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Point") }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "p")), (.assign "t1" (.new "spec.Point") false), (.checkNonnull (.local "p")), (.assign "t2" (.load (.field (.local "p") "spec.Point" "y")) false), (.checkNonnull (.local "p")), (.assign "t3" (.load (.field (.local "p") "spec.Point" "x")) false), (.call "spec.Point#<init>(II)V" [(.load (.local "t1")), (.load (.local "t2")), (.load (.local "t3"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Point#<init>(II)V", params := [{ name := "this", ty := (.cls "spec.Point"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Point" "x") (.load (.local "x"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Point" "y") (.load (.local "y"))), (.ret none)], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Point#plus(Lspec/Point;)Lspec/Point;", params := [{ name := "this", ty := (.cls "spec.Point"), nullable := false, unsigned := false, kind := .ordinary }, { name := "o", ty := (.cls "spec.Point"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Point"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Point") }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }, { name := "t5", ty := .I }], body := [(.checkNonnull (.local "o")), (.assign "t1" (.new "spec.Point") false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "spec.Point" "x")) false), (.checkNonnull (.local "o")), (.assign "t3" (.load (.field (.local "o") "spec.Point" "x")) false), (.checkNonnull (.local "this")), (.assign "t4" (.load (.field (.local "this") "spec.Point" "y")) false), (.checkNonnull (.local "o")), (.assign "t5" (.load (.field (.local "o") "spec.Point" "y")) false), (.call "spec.Point#<init>(II)V" [(.load (.local "t1")), (.binop "iadd" (.load (.local "t2")) (.load (.local "t3"))), (.binop "iadd" (.load (.local "t4")) (.load (.local "t5")))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Point#withX(I)Lspec/Point;", params := [{ name := "this", ty := (.cls "spec.Point"), nullable := false, unsigned := false, kind := .ordinary }, { name := "nx", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Point"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Point") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "spec.Point") false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "spec.Point" "y")) false), (.call "spec.Point#<init>(II)V" [(.load (.local "t1")), (.load (.local "nx")), (.load (.local "t2"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V", params := [{ name := "this", ty := (.cls "spec.Seg"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.cls "spec.Point"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "spec.Point"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Seg" "a") (.load (.local "a"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Seg" "b") (.load (.local "b"))), (.ret none)], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Tag#<init>(JZBCS)V", params := [{ name := "this", ty := (.cls "spec.Tag"), nullable := false, unsigned := false, kind := .ordinary }, { name := "id", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "on", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "kind", ty := .B, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }, { name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "on_1", ty := .I }, { name := "kind_1", ty := .I }, { name := "c_1", ty := .I }, { name := "s_1", ty := .I }], body := [(.assign "on_1" (.conv "ofBool" (.load (.local "on"))) false), (.assign "kind_1" (.conv "ofByte" (.load (.local "kind"))) false), (.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Tag" "id") (.load (.local "id"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Tag" "on") (.load (.local "on_1"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Tag" "kind") (.load (.local "kind_1"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Tag" "c") (.load (.local "c_1"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Tag" "s") (.load (.local "s_1"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13»]
  classes := [{ name := "spec.Point", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "y", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Seg", kind := "final", super := "java.lang.Object", fields := [{ name := "a", ty := (.cls "spec.Point"), isFinal := true, nullable := false, unsigned := false }, { name := "b", ty := (.cls "spec.Point"), isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Tag", kind := "final", super := "java.lang.Object", fields := [{ name := "id", ty := .J, isFinal := true, nullable := false, unsigned := false }, { name := "on", ty := .Z, isFinal := true, nullable := false, unsigned := false }, { name := "kind", ty := .B, isFinal := true, nullable := false, unsigned := false }, { name := "c", ty := .C, isFinal := true, nullable := false, unsigned := false }, { name := "s", ty := .S, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "c2817d6a10a4b20e03255fd03119f35b7b73eaae1291e242aaf625665bd77f82"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ImmutableValueKt#add(Lspec/Point;Lspec/Point;)Lspec/Point;", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ImmutableValueKt#flip(Lspec/Seg;)Lspec/Seg;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ImmutableValueKt#identity(Lspec/Point;)Lspec/Point;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ImmutableValueKt#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ImmutableValueKt#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ImmutableValueKt#retag(Lspec/Tag;J)Lspec/Tag;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ImmutableValueKt#span(Lspec/Seg;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ImmutableValueKt#sum(Lspec/Point;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ImmutableValueKt#swapXY(Lspec/Point;)Lspec/Point;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Point#<init>(II)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Point#plus(Lspec/Point;)Lspec/Point;", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Point#withX(I)Lspec/Point;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Seg#<init>(Lspec/Point;Lspec/Point;)V", [], [(.nonnull 1), (.nonnull 2), (.unshared 1), (.unshared 2), (.disjoint 1 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Tag#<init>(JZBCS)V", [], [(.inRange 2), (.inRange 3), (.inRange 4), (.inRange 5), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
