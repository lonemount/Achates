import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldArray#at(Lspec/Grid;I)I", params := [{ name := "g", ty := (.cls "spec.Grid"), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "g")), (.assign "t1" (.load (.field (.local "g") "spec.Grid" "w")) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldArray#cell(Lspec/Rows;II)I", params := [{ name := "r", ty := (.cls "spec.Rows"), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "j", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "r")), (.assign "t1" (.load (.field (.local "r") "spec.Rows" "m")) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "j"))), (.assign "t3" (.load (.elem (.local "t2") (.load (.local "j")))) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldArray#fillFresh(Lspec/Grid;I)V", params := [{ name := "g", ty := (.cls "spec.Grid"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "i", ty := .I }, { name := "t2", ty := (.arr .I) }], body := [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.checkNonnull (.local "g")), (.store (.field (.local "g") "spec.Grid" "w") (.load (.local "t1"))), (.checkNonnull (.local "g")), (.store (.field (.local "g") "spec.Grid" "n") (.load (.local "n"))), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkNonnull (.local "g")), (.assign "t2" (.load (.field (.local "g") "spec.Grid" "w")) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "i"))), (.store (.elem (.local "t2") (.load (.local "i"))) (.binop "imul" (.load (.local "i")) (.load (.local "i")))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldArray#first(Lspec/Grid;)I", params := [{ name := "g", ty := (.cls "spec.Grid"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "g")), (.assign "t1" (.load (.field (.local "g") "spec.Grid" "w")) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldArray#lane(Lspec/Lanes;I)J", params := [{ name := "l", ty := (.cls "spec.Lanes"), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .J) }, { name := "t2", ty := .J }, { name := "t3", ty := (.arr .B) }, { name := "t4", ty := .I }, { name := "t5", ty := (.arr .Z) }, { name := "t6", ty := .I }, { name := "s0", ty := .J }, { name := "s1", ty := .I }], body := [(.checkNonnull (.local "l")), (.assign "t1" (.load (.field (.local "l") "spec.Lanes" "big")) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.checkNonnull (.local "l")), (.assign "t3" (.load (.field (.local "l") "spec.Lanes" "small")) false), (.checkNonnull (.local "t3")), (.checkIndex (.local "t3") (.load (.local "i"))), (.assign "t4" (.load (.elem (.local "t3") (.load (.local "i")))) false), (.checkNonnull (.local "l")), (.assign "t5" (.load (.field (.local "l") "spec.Lanes" "on")) false), (.checkNonnull (.local "t5")), (.checkIndex (.local "t5") (.load (.local "i"))), (.assign "t6" (.load (.elem (.local "t5") (.load (.local "i")))) false), (.assign "s0" (.binop "ladd" (.load (.local "t2")) (.conv "i2l" (.load (.local "t4")))) false), (.ite (.cmp "icmpeq" (.load (.local "t6")) (.const .I "0")) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "1") false)]), (.ret (some (.binop "ladd" (.load (.local "s0")) (.conv "i2l" (.load (.local "s1"))))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldArray#length(Lspec/Grid;)I", params := [{ name := "g", ty := (.cls "spec.Grid"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "g")), (.assign "t1" (.load (.field (.local "g") "spec.Grid" "w")) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldArray#put(Lspec/Grid;II)V", params := [{ name := "g", ty := (.cls "spec.Grid"), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "g")), (.assign "t1" (.load (.field (.local "g") "spec.Grid" "w")) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.store (.elem (.local "t1") (.load (.local "i"))) (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldArray#replace(Lspec/Grid;I)V", params := [{ name := "g", ty := (.cls "spec.Grid"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.checkNonnull (.local "g")), (.store (.field (.local "g") "spec.Grid" "w") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldArray#resetRow(Lspec/Rows;II)V", params := [{ name := "r", ty := (.cls "spec.Rows"), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }], body := [(.checkNonnull (.local "r")), (.assign "t1" (.load (.field (.local "r") "spec.Rows" "m")) false), (.checkNewsize (.load (.local "n"))), (.assign "t2" (.newarray (.arr .I) (.load (.local "n"))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.store (.elem (.local "t1") (.load (.local "i"))) (.load (.local "t2"))), (.ret none)], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldArray#setCell(Lspec/Rows;III)V", params := [{ name := "r", ty := (.cls "spec.Rows"), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "j", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }], body := [(.checkNonnull (.local "r")), (.assign "t1" (.load (.field (.local "r") "spec.Rows" "m")) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "j"))), (.store (.elem (.local "t2") (.load (.local "j"))) (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldArray#sum(Lspec/Grid;)I", params := [{ name := "g", ty := (.cls "spec.Grid"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t3", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "g")), (.assign "t3" (.load (.field (.local "g") "spec.Grid" "w")) false), (.checkNonnull (.local "t3")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "t3"))) [(.brk 0)] []), (.checkNonnull (.local "g")), (.assign "t1" (.load (.field (.local "g") "spec.Grid" "w")) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t2"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Grid#<init>()V", params := [{ name := "this", ty := (.cls "spec.Grid"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.call "spec.Grid#<init>(I)V" [(.load (.local "this")), (.const .I "4")] (some "exact")), (.ret none)], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Grid#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.Grid"), nullable := false, unsigned := false, kind := .ordinary }, { name := "len", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.load (.local "len"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "len"))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Grid" "w") (.load (.local "t1"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Grid" "n") (.load (.local "len"))), (.ret none)], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Grid#total()I", params := [{ name := "this", ty := (.cls "spec.Grid"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Grid" "w")) false), (.checkNonnull (.local "t1")), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "spec.Grid" "n")) false), (.ret (some (.binop "iadd" (.alen (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Lanes#<init>()V", params := [{ name := "this", ty := (.cls "spec.Lanes"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.call "spec.Lanes#<init>(I)V" [(.load (.local "this")), (.const .I "2")] (some "exact")), (.ret none)], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Lanes#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.Lanes"), nullable := false, unsigned := false, kind := .ordinary }, { name := "len", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .J) }, { name := "t2", ty := (.arr .B) }, { name := "t3", ty := (.arr .Z) }], body := [(.checkNewsize (.load (.local "len"))), (.assign "t1" (.newarray (.arr .J) (.load (.local "len"))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Lanes" "big") (.load (.local "t1"))), (.checkNewsize (.load (.local "len"))), (.assign "t2" (.newarray (.arr .B) (.load (.local "len"))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Lanes" "small") (.load (.local "t2"))), (.checkNewsize (.load (.local "len"))), (.assign "t3" (.newarray (.arr .Z) (.load (.local "len"))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Lanes" "on") (.load (.local "t3"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15»]
  classes := [{ name := "spec.Grid", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }, { name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Lanes", kind := "final", super := "java.lang.Object", fields := [{ name := "big", ty := (.arr .J), isFinal := false, nullable := false, unsigned := false }, { name := "small", ty := (.arr .B), isFinal := false, nullable := false, unsigned := false }, { name := "on", ty := (.arr .Z), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Rows", kind := "final", super := "java.lang.Object", fields := [{ name := "m", ty := (.arr (.arr .I)), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "c500efe18bbba21b4b05e8f70bcff886f8daa5f042d97dc1e25bcd82b00b07a0"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.FieldArray#at(Lspec/Grid;I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldArray#cell(Lspec/Rows;II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldArray#fillFresh(Lspec/Grid;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldArray#first(Lspec/Grid;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldArray#lane(Lspec/Lanes;I)J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldArray#length(Lspec/Grid;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldArray#put(Lspec/Grid;II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldArray#replace(Lspec/Grid;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldArray#resetRow(Lspec/Rows;II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldArray#setCell(Lspec/Rows;III)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldArray#sum(Lspec/Grid;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Grid#<init>()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Grid#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Grid#total()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Lanes#<init>()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Lanes#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
