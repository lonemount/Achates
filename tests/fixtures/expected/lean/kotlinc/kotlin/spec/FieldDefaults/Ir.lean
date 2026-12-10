import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Defaults#<init>()V", params := [{ name := "this", ty := (.cls "spec.Defaults"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldDefaultsKt#afterWrite(I)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Defaults") }, { name := "d", ty := (.cls "spec.Defaults") }, { name := "t2", ty := .I }, { name := "t3", ty := .J }, { name := "t4", ty := .I }, { name := "t5", ty := .I }, { name := "t6", ty := .I }, { name := "t7", ty := .I }, { name := "s0", ty := .J }, { name := "s1", ty := .I }], body := [(.assign "t1" (.new "spec.Defaults") false), (.call "spec.Defaults#<init>()V" [(.load (.local "t1"))] (some "exact")), (.assign "d" (.load (.local "t1")) false), (.checkNonnull (.local "d")), (.store (.field (.local "d") "spec.Defaults" "s") (.conv "i2s" (.load (.local "x")))), (.checkNonnull (.local "d")), (.assign "t2" (.load (.field (.local "d") "spec.Defaults" "i")) false), (.checkNonnull (.local "d")), (.assign "t3" (.load (.field (.local "d") "spec.Defaults" "l")) false), (.checkNonnull (.local "d")), (.assign "t4" (.load (.field (.local "d") "spec.Defaults" "b")) false), (.checkNonnull (.local "d")), (.assign "t5" (.load (.field (.local "d") "spec.Defaults" "s")) false), (.checkNonnull (.local "d")), (.assign "t6" (.load (.field (.local "d") "spec.Defaults" "c")) false), (.checkNonnull (.local "d")), (.assign "t7" (.load (.field (.local "d") "spec.Defaults" "z")) false), (.assign "s0" (.binop "ladd" (.binop "ladd" (.binop "ladd" (.binop "ladd" (.conv "i2l" (.load (.local "t2"))) (.load (.local "t3"))) (.conv "i2l" (.load (.local "t4")))) (.conv "i2l" (.load (.local "t5")))) (.conv "i2l" (.load (.local "t6")))) false), (.ite (.cmp "icmpeq" (.load (.local "t7")) (.const .I "0")) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "1") false)]), (.ret (some (.binop "ladd" (.load (.local "s0")) (.conv "i2l" (.load (.local "s1"))))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldDefaultsKt#allZero()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Defaults") }, { name := "d", ty := (.cls "spec.Defaults") }, { name := "t2", ty := .I }, { name := "t3", ty := .J }, { name := "t4", ty := .I }, { name := "t5", ty := .I }, { name := "t6", ty := .I }, { name := "t7", ty := .I }, { name := "s0", ty := .J }, { name := "s1", ty := .I }], body := [(.assign "t1" (.new "spec.Defaults") false), (.call "spec.Defaults#<init>()V" [(.load (.local "t1"))] (some "exact")), (.assign "d" (.load (.local "t1")) false), (.checkNonnull (.local "d")), (.assign "t2" (.load (.field (.local "d") "spec.Defaults" "i")) false), (.checkNonnull (.local "d")), (.assign "t3" (.load (.field (.local "d") "spec.Defaults" "l")) false), (.checkNonnull (.local "d")), (.assign "t4" (.load (.field (.local "d") "spec.Defaults" "b")) false), (.checkNonnull (.local "d")), (.assign "t5" (.load (.field (.local "d") "spec.Defaults" "s")) false), (.checkNonnull (.local "d")), (.assign "t6" (.load (.field (.local "d") "spec.Defaults" "c")) false), (.checkNonnull (.local "d")), (.assign "t7" (.load (.field (.local "d") "spec.Defaults" "z")) false), (.assign "s0" (.binop "ladd" (.binop "ladd" (.binop "ladd" (.binop "ladd" (.conv "i2l" (.load (.local "t2"))) (.load (.local "t3"))) (.conv "i2l" (.load (.local "t4")))) (.conv "i2l" (.load (.local "t5")))) (.conv "i2l" (.load (.local "t6")))) false), (.ite (.cmp "icmpeq" (.load (.local "t7")) (.const .I "0")) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "1") false)]), (.ret (some (.binop "ladd" (.load (.local "s0")) (.conv "i2l" (.load (.local "s1"))))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldDefaultsKt#defBool()Z", params := [], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Defaults") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "spec.Defaults") false), (.call "spec.Defaults#<init>()V" [(.load (.local "t1"))] (some "exact")), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "spec.Defaults" "z")) false), (.ret (some (.conv "toBool" (.load (.local "t2")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldDefaultsKt#defByte()B", params := [], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Defaults") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "spec.Defaults") false), (.call "spec.Defaults#<init>()V" [(.load (.local "t1"))] (some "exact")), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "spec.Defaults" "b")) false), (.ret (some (.conv "toByte" (.load (.local "t2")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldDefaultsKt#defChar()C", params := [], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Defaults") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "spec.Defaults") false), (.call "spec.Defaults#<init>()V" [(.load (.local "t1"))] (some "exact")), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "spec.Defaults" "c")) false), (.ret (some (.conv "toChar" (.load (.local "t2")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldDefaultsKt#defInt()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Defaults") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "spec.Defaults") false), (.call "spec.Defaults#<init>()V" [(.load (.local "t1"))] (some "exact")), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "spec.Defaults" "i")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldDefaultsKt#defLong()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Defaults") }, { name := "t2", ty := .J }], body := [(.assign "t1" (.new "spec.Defaults") false), (.call "spec.Defaults#<init>()V" [(.load (.local "t1"))] (some "exact")), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "spec.Defaults" "l")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldDefaultsKt#defShort()S", params := [], ret := { ty := .S, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Defaults") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "spec.Defaults") false), (.call "spec.Defaults#<init>()V" [(.load (.local "t1"))] (some "exact")), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "spec.Defaults" "s")) false), (.ret (some (.conv "toShort" (.load (.local "t2")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldDefaultsKt#nullArrayRead()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.NullArray") }, { name := "a", ty := (.cls "spec.NullArray") }, { name := "t2", ty := (.arr .I) }, { name := "s0", ty := .I }], body := [(.assign "t1" (.new "spec.NullArray") false), (.call "spec.NullArray#<init>()V" [(.load (.local "t1"))] (some "exact")), (.assign "a" (.load (.local "t1")) false), (.checkNonnull (.local "a")), (.assign "t2" (.load (.field (.local "a") "spec.NullArray" "w")) false), (.ite (.nullcmp "notnull" (.load (.local "t2"))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldDefaultsKt#nullObjectRead()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.NullObject") }, { name := "o", ty := (.cls "spec.NullObject") }, { name := "t2", ty := (.cls "spec.Defaults") }, { name := "s0", ty := .I }], body := [(.assign "t1" (.new "spec.NullObject") false), (.call "spec.NullObject#<init>()V" [(.load (.local "t1"))] (some "exact")), (.assign "o" (.load (.local "t1")) false), (.checkNonnull (.local "o")), (.assign "t2" (.load (.field (.local "o") "spec.NullObject" "d")) false), (.ite (.nullcmp "notnull" (.load (.local "t2"))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NullArray#<init>()V", params := [{ name := "this", ty := (.cls "spec.NullArray"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NullObject#<init>()V", params := [{ name := "this", ty := (.cls "spec.NullObject"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12»]
  classes := [{ name := "spec.Defaults", kind := "final", super := "java.lang.Object", fields := [{ name := "i", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "l", ty := .J, isFinal := false, nullable := false, unsigned := false }, { name := "b", ty := .B, isFinal := false, nullable := false, unsigned := false }, { name := "s", ty := .S, isFinal := false, nullable := false, unsigned := false }, { name := "c", ty := .C, isFinal := false, nullable := false, unsigned := false }, { name := "z", ty := .Z, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.NullArray", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := false, nullable := true, unsigned := false }], «sealed» := none }, { name := "spec.NullObject", kind := "final", super := "java.lang.Object", fields := [{ name := "d", ty := (.cls "spec.Defaults"), isFinal := false, nullable := true, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "a1ae8d30d8c09b760aff65e3db666534aa0fd8621d534088454a0e81e0a93b27"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.Defaults#<init>()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldDefaultsKt#afterWrite(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldDefaultsKt#allZero()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldDefaultsKt#defBool()Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldDefaultsKt#defByte()B", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldDefaultsKt#defChar()C", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldDefaultsKt#defInt()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldDefaultsKt#defLong()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldDefaultsKt#defShort()S", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldDefaultsKt#nullArrayRead()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldDefaultsKt#nullObjectRead()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NullArray#<init>()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NullObject#<init>()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
