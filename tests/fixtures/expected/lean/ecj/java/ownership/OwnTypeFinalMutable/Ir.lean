import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnTypeFinalMutable#add(Lownership/Acc;I)V", params := [{ name := "a", ty := (.cls "ownership.Acc"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .J }], body := [(.checkNonnull (.local "a")), (.assign "t1" (.load (.field (.local "a") "ownership.Acc" "total")) false), (.checkNonnull (.local "a")), (.store (.field (.local "a") "ownership.Acc" "total") (.binop "iadd" (.load (.local "t1")) (.load (.local "x")))), (.checkNonnull (.local "a")), (.assign "t2" (.load (.field (.local "a") "ownership.Acc" "count")) false), (.checkNonnull (.local "a")), (.store (.field (.local "a") "ownership.Acc" "count") (.binop "ladd" (.load (.local "t2")) (.const .J "1"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnTypeFinalMutable#peek(Lownership/Acc;)J", params := [{ name := "a", ty := (.cls "ownership.Acc"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .J }], body := [(.checkNonnull (.local "a")), (.assign "t1" (.load (.field (.local "a") "ownership.Acc" "total")) false), (.checkNonnull (.local "a")), (.assign "t2" (.load (.field (.local "a") "ownership.Acc" "count")) false), (.ret (some (.binop "ladd" (.conv "i2l" (.load (.local "t1"))) (.load (.local "t2")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := [{ name := "ownership.Acc", kind := "final", super := "java.lang.Object", fields := [{ name := "total", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "count", ty := .J, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "341c39ec4eebcdd69bcf4e57735c0483210bbb09ecef929ef2e694c39316448e"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnTypeFinalMutable#add(Lownership/Acc;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnTypeFinalMutable#peek(Lownership/Acc;)J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
