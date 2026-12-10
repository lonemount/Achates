import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnRecordValue#make(II)Lownership/Pair;", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "ownership.Pair"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.Pair") }], body := [(.assign "t1" (.new "ownership.Pair") false), (.call "ownership.Pair#<init>(II)V" [(.load (.local "t1")), (.load (.local "a")), (.load (.local "b"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;", params := [{ name := "p", ty := (.cls "ownership.Pair"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "ownership.Pair"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.Pair") }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t1" (.new "ownership.Pair") false), (.checkNonnull (.local "p")), (.assign "t2" (.call "ownership.Pair#x()I" [(.load (.local "p"))] (some "exact"))), (.checkNonnull (.local "p")), (.assign "t3" (.call "ownership.Pair#y()I" [(.load (.local "p"))] (some "exact"))), (.call "ownership.Pair#<init>(II)V" [(.load (.local "t1")), (.binop "iadd" (.load (.local "t2")) (.load (.local "d"))), (.load (.local "t3"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnRecordValue#sum(Lownership/Pair;)I", params := [{ name := "p", ty := (.cls "ownership.Pair"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "p")), (.assign "t1" (.call "ownership.Pair#x()I" [(.load (.local "p"))] (some "exact"))), (.checkNonnull (.local "p")), (.assign "t2" (.call "ownership.Pair#y()I" [(.load (.local "p"))] (some "exact"))), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Pair#<init>(II)V", params := [{ name := "this", ty := (.cls "ownership.Pair"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Pair" "x") (.load (.local "p0"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Pair" "y") (.load (.local "p1"))), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Pair#x()I", params := [{ name := "this", ty := (.cls "ownership.Pair"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.Pair" "x")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Pair#y()I", params := [{ name := "this", ty := (.cls "ownership.Pair"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.Pair" "y")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := [{ name := "ownership.Pair", kind := "final", super := "java.lang.Record", fields := [{ name := "x", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "y", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "c333a7902de7ada4882a4bcd0b146f256c152a5afdd512b06645533a5649a643"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnRecordValue#make(II)Lownership/Pair;", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnRecordValue#sum(Lownership/Pair;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.Pair#<init>(II)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.Pair#x()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.Pair#y()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
