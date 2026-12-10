import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.ObjInstanceofSealed#afterJoin(Lspec/Shape;Z)I" [{ code := "UNSUPPORTED_INSN", detail := (some "checkcast") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjInstanceofSealed#area(Lspec/Shape;)I", params := [{ name := "s", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Circle") }, { name := "c", ty := (.cls "spec.Circle") }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := (.cls "spec.Rect") }, { name := "r", ty := (.cls "spec.Rect") }, { name := "t5", ty := .I }, { name := "t6", ty := .I }], body := [(.ite (.cmp "icmpne" (.test "spec.Circle" (.load (.local "s"))) (.const .I "0")) [(.assign "t1" (.load (.local "s")) true), (.assign "c" (.load (.local "t1")) false), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "spec.Circle" "r")) false), (.checkNonnull (.local "c")), (.assign "t3" (.load (.field (.local "c") "spec.Circle" "r")) false), (.ret (some (.binop "imul" (.binop "imul" (.load (.local "t2")) (.load (.local "t3"))) (.const .I "3"))))] []), (.ite (.cmp "icmpeq" (.test "spec.Rect" (.load (.local "s"))) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.assign "t4" (.load (.local "s")) true), (.assign "r" (.load (.local "t4")) false), (.checkNonnull (.local "r")), (.assign "t5" (.load (.field (.local "r") "spec.Rect" "w")) false), (.checkNonnull (.local "r")), (.assign "t6" (.load (.field (.local "r") "spec.Rect" "h")) false), (.ret (some (.binop "imul" (.load (.local "t5")) (.load (.local "t6")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I", params := [{ name := "s", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }, { name := "t", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "n", ty := .I }], body := [(.assign "n" (.const .I "0") false), (.ite (.cmp "icmpne" (.test "spec.Circle" (.load (.local "s"))) (.const .I "0")) [(.assign "n" (.binop "iadd" (.load (.local "n")) (.const .I "1")) false)] []), (.ite (.cmp "icmpne" (.test "spec.Circle" (.load (.local "t"))) (.const .I "0")) [(.assign "n" (.binop "iadd" (.load (.local "n")) (.const .I "2")) false)] []), (.ret (some (.load (.local "n"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.ObjInstanceofSealed#forced(Lspec/Shape;)I" [{ code := "UNSUPPORTED_INSN", detail := (some "checkcast") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z", params := [{ name := "s", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "toBool" (.test "spec.Blank" (.load (.local "s"))))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z", params := [{ name := "s", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "toBool" (.test "spec.Circle" (.load (.local "s"))))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.ObjInstanceofSealed#isDog(Lspec/Animal;)Z" [{ code := "UNSUPPORTED_INSN", detail := (some "instanceof") }])

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.ObjInstanceofSealed#isLeaf1(Lspec/Base;)Z" [{ code := "UNSUPPORTED_INSN", detail := (some "instanceof") }])

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z", params := [{ name := "s", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "toBool" (.test "spec.Shape" (.load (.local "s"))))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjInstanceofSealed#kind(Lspec/Shape;)I", params := [{ name := "s", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpne" (.test "spec.Circle" (.load (.local "s"))) (.const .I "0")) [(.ret (some (.const .I "1")))] []), (.ite (.cmp "icmpne" (.test "spec.Rect" (.load (.local "s"))) (.const .I "0")) [(.ret (some (.const .I "2")))] []), (.ite (.cmp "icmpeq" (.test "spec.Blank" (.load (.local "s"))) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.ret (some (.const .I "3")))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjInstanceofSealed#negated(Lspec/Shape;)I", params := [{ name := "s", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Rect") }, { name := "l1", ty := (.cls "spec.Rect") }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.ite (.cmp "icmpeq" (.test "spec.Rect" (.load (.local "s"))) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.assign "t1" (.load (.local "s")) true), (.assign "l1" (.load (.local "t1")) false), (.checkNonnull (.local "l1")), (.assign "t2" (.load (.field (.local "l1") "spec.Rect" "w")) false), (.checkNonnull (.local "l1")), (.assign "t3" (.load (.field (.local "l1") "spec.Rect" "h")) false), (.ret (some (.binop "iadd" (.load (.local "t2")) (.load (.local "t3")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjInstanceofSealed#radius(Lspec/Shape;)I", params := [{ name := "s", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Circle") }, { name := "c", ty := (.cls "spec.Circle") }, { name := "t2", ty := .I }], body := [(.ite (.cmp "icmpeq" (.test "spec.Circle" (.load (.local "s"))) (.const .I "0")) [(.ret (some (.const .I "-1")))] []), (.assign "t1" (.load (.local "s")) true), (.assign "c" (.load (.local "t1")) false), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "spec.Circle" "r")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I", params := [{ name := "s", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Circle") }, { name := "t2", ty := .I }], body := [(.ite (.cmp "icmpeq" (.test "spec.Circle" (.load (.local "s"))) (.const .I "0")) [(.ret (some (.const .I "-2")))] []), (.assign "t1" (.load (.local "s")) true), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "spec.Circle" "r")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.ObjInstanceofSealed#wrongArm(Lspec/Shape;)I" [{ code := "UNSUPPORTED_INSN", detail := (some "checkcast") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13»]
  classes := [{ name := "spec.Blank", kind := "final", super := "spec.Shape", fields := [], «sealed» := none }, { name := "spec.Circle", kind := "final", super := "spec.Shape", fields := [{ name := "r", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Rect", kind := "final", super := "spec.Shape", fields := [{ name := "w", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "h", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Shape", kind := "abstract", super := "java.lang.Object", fields := [], «sealed» := (some ["spec.Circle", "spec.Rect", "spec.Blank"]) }]
  constants := []
}

def sha256 : _root_.String := "0c69cd30ce12502b3855cf3465d478a4bea0c8bb07d292c938069be3161f4b4b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ObjInstanceofSealed#area(Lspec/Shape;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjInstanceofSealed#kind(Lspec/Shape;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjInstanceofSealed#negated(Lspec/Shape;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjInstanceofSealed#radius(Lspec/Shape;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
