import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Gauge#<init>(I)V", params := [{ name := "this", ty := (.cls "ownership.Gauge"), nullable := false, unsigned := false, kind := .ordinary }, { name := "level", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Gauge" "level") (.load (.local "level"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Gauge#raise(I)V", params := [{ name := "this", ty := (.cls "ownership.Gauge"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.Gauge" "level")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Gauge" "level") (.binop "iadd" (.load (.local "t1")) (.load (.local "d")))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Gauge#read()I", params := [{ name := "this", ty := (.cls "ownership.Gauge"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.Gauge" "level")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I", params := [{ name := "g", ty := (.cls "ownership.Gauge"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "g")), (.checkNonnull (.local "g")), (.call "ownership.Gauge#raise(I)V" [(.load (.local "g")), (.load (.local "d"))] (some "exact")), (.checkNonnull (.local "g")), (.assign "t1" (.call "ownership.Gauge#read()I" [(.load (.local "g"))] (some "exact"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnDispatchFinalMethodKt#viaNew(I)I", params := [{ name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.Gauge") }, { name := "g", ty := (.cls "ownership.Gauge") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "ownership.Gauge") false), (.call "ownership.Gauge#<init>(I)V" [(.load (.local "t1")), (.load (.local "d"))] (some "exact")), (.assign "g" (.load (.local "t1")) false), (.checkNonnull (.local "g")), (.call "ownership.Gauge#raise(I)V" [(.load (.local "g")), (.const .I "1")] (some "exact")), (.checkNonnull (.local "g")), (.assign "t2" (.call "ownership.Gauge#read()I" [(.load (.local "g"))] (some "exact"))), (.ret (some (.load (.local "t2"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := [{ name := "ownership.Gauge", kind := "class", super := "java.lang.Object", fields := [{ name := "level", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "63f595eb5f57f2418f2b0b1ab12a22330a4c2609b26b4be98f1ba35b0979c23b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.Gauge#<init>(I)V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.Gauge#raise(I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.Gauge#read()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.OwnDispatchFinalMethodKt#viaNew(I)I", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
