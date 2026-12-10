import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J", params := [{ name := "a", ty := (.cls "spec.Vec"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "spec.Vec"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.checkNonnull (.local "a")), (.assign "t1" (.call "spec.Vec#dot(Lspec/Vec;)J" [(.load (.local "a")), (.load (.local "b"))] (some "cha"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallLeafKt#scaleBy(Lspec/Vec;I)V", params := [{ name := "v", ty := (.cls "spec.Vec"), nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "v")), (.checkNonnull (.local "v")), (.call "spec.Vec#scale(I)V" [(.load (.local "v")), (.load (.local "k"))] (some "cha")), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallLeafKt#selfDot(Lspec/Vec;)J", params := [{ name := "a", ty := (.cls "spec.Vec"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.assign "t1" (.call "spec.Vec#dot(Lspec/Vec;)J" [(.load (.local "a")), (.load (.local "a"))] (some "cha"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Vec#<init>(II)V", params := [{ name := "this", ty := (.cls "spec.Vec"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Vec" "x") (.load (.local "x"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Vec" "y") (.load (.local "y"))), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Vec#dot(Lspec/Vec;)J", params := [{ name := "this", ty := (.cls "spec.Vec"), nullable := false, unsigned := false, kind := .ordinary }, { name := "o", ty := (.cls "spec.Vec"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }], body := [(.checkNonnull (.local "o")), (.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Vec" "x")) false), (.checkNonnull (.local "o")), (.assign "t2" (.load (.field (.local "o") "spec.Vec" "x")) false), (.checkNonnull (.local "this")), (.assign "t3" (.load (.field (.local "this") "spec.Vec" "y")) false), (.checkNonnull (.local "o")), (.assign "t4" (.load (.field (.local "o") "spec.Vec" "y")) false), (.ret (some (.binop "ladd" (.binop "lmul" (.conv "i2l" (.load (.local "t1"))) (.conv "i2l" (.load (.local "t2")))) (.binop "lmul" (.conv "i2l" (.load (.local "t3"))) (.conv "i2l" (.load (.local "t4")))))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Vec#scale(I)V", params := [{ name := "this", ty := (.cls "spec.Vec"), nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Vec" "x")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Vec" "x") (.binop "imul" (.load (.local "t1")) (.load (.local "k")))), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "spec.Vec" "y")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Vec" "y") (.binop "imul" (.load (.local "t2")) (.load (.local "k")))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := [{ name := "spec.Vec", kind := "class", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "y", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "6038ba7d3d7d6cf1589a70845354ac6d940f3bac74524cb8eb2f5eae215fa9cf"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.CallLeafKt#scaleBy(Lspec/Vec;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.CallLeafKt#selfDot(Lspec/Vec;)J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.Vec#<init>(II)V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.Vec#dot(Lspec/Vec;)J", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.Vec#scale(I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
