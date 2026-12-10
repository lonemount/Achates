import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.KtUnsignedTypesKt#arr-LpG4sQ0([II)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.UIntArray#get-pVg5ArA([II)I") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.KtUnsignedTypesKt#boxed-ExVfyTY(Lkotlin/UInt;)Lkotlin/UInt;" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lkotlin/UInt;") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtUnsignedTypesKt#bumpL(Lspec/UBox;)J", params := [{ name := "x", ty := (.cls "spec.UBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }, { name := "t3", ty := .J }], body := [(.checkNonnull (.local "x")), (.checkNonnull (.local "x")), (.assign "t1" (.call "spec.UBox#getL-s-VKNKU()J" [(.load (.local "x"))] (some "exact"))), (.assign "t2" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "ladd" (.load (.local "t1")) (.const .J "1"))] none)), (.checkNonnull (.local "x")), (.call "spec.UBox#setL-VKZWuLQ(J)V" [(.load (.local "x")), (.load (.local "t2"))] (some "exact")), (.checkNonnull (.local "x")), (.assign "t3" (.call "spec.UBox#getL-s-VKNKU()J" [(.load (.local "x"))] (some "exact"))), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtUnsignedTypesKt#idB-7apg3OU(B)B", params := [{ name := "a", ty := .B, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := true }, locals := [{ name := "a_1", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.ret (some (.conv "toByte" (.load (.local "a_1")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtUnsignedTypesKt#idL-VKZWuLQ(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [], body := [(.ret (some (.load (.local "a"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtUnsignedTypesKt#idS-xj2QHRw(S)S", params := [{ name := "a", ty := .S, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := true }, locals := [{ name := "a_1", ty := .I }], body := [(.assign "a_1" (.conv "ofShort" (.load (.local "a"))) false), (.ret (some (.conv "toShort" (.load (.local "a_1")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtUnsignedTypesKt#idU-WZ4Q5Ns(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [], body := [(.ret (some (.load (.local "a"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtUnsignedTypesKt#mixed-0ljlvdc(IIJB)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "l", ty := .J, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "b_1", ty := .I }, { name := "t1", ty := .J }, { name := "t2", ty := .J }, { name := "t3", ty := .J }, { name := "t4", ty := .J }, { name := "t5", ty := .J }, { name := "t6", ty := .J }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "t1" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "land" (.conv "i2l" (.load (.local "a"))) (.const .J "4294967295"))] none)), (.assign "t2" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "ladd" (.load (.local "l")) (.load (.local "t1")))] none)), (.assign "t3" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "land" (.conv "i2l" (.load (.local "b_1"))) (.const .J "255"))] none)), (.assign "t4" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "ladd" (.load (.local "t2")) (.load (.local "t3")))] none)), (.assign "t5" (.call "kotlin.ULong#constructor-impl(J)J" [(.conv "i2l" (.load (.local "n")))] none)), (.assign "t6" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "ladd" (.load (.local "t4")) (.load (.local "t5")))] none)), (.ret (some (.load (.local "t6"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtUnsignedTypesKt#narrowFields(Lspec/UBox;)I", params := [{ name := "x", ty := (.cls "spec.UBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }, { name := "t5", ty := .I }], body := [(.checkNonnull (.local "x")), (.checkNonnull (.local "x")), (.assign "t1" (.call "spec.UBox#getB-w2LRezQ()B" [(.load (.local "x"))] (some "exact"))), (.assign "t2" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "t1")) (.const .I "255"))] none)), (.checkNonnull (.local "x")), (.assign "t3" (.call "spec.UBox#getS-Mh2AYeg()S" [(.load (.local "x"))] (some "exact"))), (.assign "t4" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "t3")) (.const .I "65535"))] none)), (.assign "t5" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iadd" (.load (.local "t2")) (.load (.local "t4")))] none)), (.ret (some (.load (.local "t5"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtUnsignedTypesKt#readU(Lspec/UBox;)I", params := [{ name := "x", ty := (.cls "spec.UBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "x")), (.checkNonnull (.local "x")), (.assign "t1" (.call "spec.UBox#getU-pVg5ArA()I" [(.load (.local "x"))] (some "exact"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtUnsignedTypesKt#setNarrow-xWhDqfA(Lspec/UBox;BS)V", params := [{ name := "x", ty := (.cls "spec.UBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := true, kind := .ordinary }, { name := "s", ty := .S, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }, { name := "s_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.checkNonnull (.local "x")), (.checkNonnull (.local "x")), (.call "spec.UBox#setB-7apg3OU(B)V" [(.load (.local "x")), (.load (.local "b_1"))] (some "exact")), (.checkNonnull (.local "x")), (.call "spec.UBox#setS-xj2QHRw(S)V" [(.load (.local "x")), (.load (.local "s_1"))] (some "exact")), (.ret none)], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtUnsignedTypesKt#signed(IJ)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ladd" (.conv "i2l" (.load (.local "a"))) (.load (.local "l")))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtUnsignedTypesKt#swapFields(Lspec/UBox;)V", params := [{ name := "x", ty := (.cls "spec.UBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "x")), (.checkNonnull (.local "x")), (.assign "t1" (.call "spec.UBox#getU-pVg5ArA()I" [(.load (.local "x"))] (some "exact"))), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "x")), (.assign "t2" (.load (.field (.local "x") "spec.UBox" "n")) false), (.assign "t3" (.call "kotlin.UInt#constructor-impl(I)I" [(.load (.local "t2"))] none)), (.checkNonnull (.local "x")), (.call "spec.UBox#setU-WZ4Q5Ns(I)V" [(.load (.local "x")), (.load (.local "t3"))] (some "exact")), (.checkNonnull (.local "x")), (.store (.field (.local "x") "spec.UBox" "n") (.load (.local "t"))), (.ret none)], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtUnsignedTypesKt#writeU-Qn1smSk(Lspec/UBox;I)V", params := [{ name := "x", ty := (.cls "spec.UBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "x")), (.checkNonnull (.local "x")), (.call "spec.UBox#setU-WZ4Q5Ns(I)V" [(.load (.local "x")), (.load (.local "v"))] (some "exact")), (.ret none)], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.UBox#getB-w2LRezQ()B", params := [{ name := "this", ty := (.cls "spec.UBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.UBox" "b")) false), (.ret (some (.conv "toByte" (.load (.local "t1")))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.UBox#getL-s-VKNKU()J", params := [{ name := "this", ty := (.cls "spec.UBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.UBox" "l")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.UBox#getS-Mh2AYeg()S", params := [{ name := "this", ty := (.cls "spec.UBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.UBox" "s")) false), (.ret (some (.conv "toShort" (.load (.local "t1")))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.UBox#getU-pVg5ArA()I", params := [{ name := "this", ty := (.cls "spec.UBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.UBox" "u")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.UBox#setB-7apg3OU(B)V", params := [{ name := "this", ty := (.cls "spec.UBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "_set___", ty := .B, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "_set____1", ty := .I }], body := [(.assign "_set____1" (.conv "ofByte" (.load (.local "_set___"))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.UBox" "b") (.load (.local "_set____1"))), (.ret none)], outlines := [] })

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.UBox#setL-VKZWuLQ(J)V", params := [{ name := "this", ty := (.cls "spec.UBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "_set___", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.UBox" "l") (.load (.local "_set___"))), (.ret none)], outlines := [] })

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.UBox#setS-xj2QHRw(S)V", params := [{ name := "this", ty := (.cls "spec.UBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "_set___", ty := .S, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "_set____1", ty := .I }], body := [(.assign "_set____1" (.conv "ofShort" (.load (.local "_set___"))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.UBox" "s") (.load (.local "_set____1"))), (.ret none)], outlines := [] })

def «#method21» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.UBox#setU-WZ4Q5Ns(I)V", params := [{ name := "this", ty := (.cls "spec.UBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "_set___", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.UBox" "u") (.load (.local "_set___"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20», «#method21»]
  classes := [{ name := "spec.UBox", kind := "final", super := "java.lang.Object", fields := [{ name := "u", ty := .I, isFinal := false, nullable := false, unsigned := true }, { name := "l", ty := .J, isFinal := false, nullable := false, unsigned := true }, { name := "b", ty := .B, isFinal := false, nullable := false, unsigned := true }, { name := "s", ty := .S, isFinal := false, nullable := false, unsigned := true }, { name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "8f4c22564689356657fb241bd9d97e9e3895e252f9877c7b51772f6f8eb142c1"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.KtUnsignedTypesKt#bumpL(Lspec/UBox;)J", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtUnsignedTypesKt#idB-7apg3OU(B)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtUnsignedTypesKt#idL-VKZWuLQ(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtUnsignedTypesKt#idS-xj2QHRw(S)S", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtUnsignedTypesKt#idU-WZ4Q5Ns(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtUnsignedTypesKt#mixed-0ljlvdc(IIJB)J", [], [(.inRange 3), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtUnsignedTypesKt#narrowFields(Lspec/UBox;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtUnsignedTypesKt#readU(Lspec/UBox;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtUnsignedTypesKt#setNarrow-xWhDqfA(Lspec/UBox;BS)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtUnsignedTypesKt#signed(IJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtUnsignedTypesKt#swapFields(Lspec/UBox;)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtUnsignedTypesKt#writeU-Qn1smSk(Lspec/UBox;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.UBox#getB-w2LRezQ()B", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.UBox#getL-s-VKNKU()J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.UBox#getS-Mh2AYeg()S", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.UBox#getU-pVg5ArA()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.UBox#setB-7apg3OU(B)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.UBox#setL-VKZWuLQ(J)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.UBox#setS-xj2QHRw(S)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.UBox#setU-WZ4Q5Ns(I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
