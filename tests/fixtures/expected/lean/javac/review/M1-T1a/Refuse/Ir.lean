import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Refuse#arrays([I[I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "0")))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refuse#fl(I)I" [{ code := "FLOAT", detail := (some "i2f") }, { code := "FLOAT", detail := (some "fstore") }, { code := "FLOAT", detail := (some "fload") }, { code := "FLOAT", detail := (some "f2i") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refuse#floats(FF)I" [{ code := "FLOAT", detail := (some "F") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Refuse#inst(Lreview/Refuse;)I", params := [{ name := "this", ty := (.cls "review.Refuse"), nullable := false, unsigned := false, kind := .ordinary }, { name := "other", ty := (.cls "review.Refuse"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "0")))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refuse#mixedRefuse([I)D" [{ code := "FLOAT", detail := (some "D") }, { code := "FLOAT", detail := (some "dconst_0") }, { code := "FLOAT", detail := (some "dreturn") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Refuse#nb(Z)I", params := [{ name := "p", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "p_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "p_1" (.conv "ofBool" (.load (.local "p"))) false), (.ite (.cmp "icmpne" (.load (.local "p_1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refuse#str(I)Ljava/lang/String;" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/String;") }, { code := "INVOKEDYNAMIC", detail := none }])

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refuse#sync(II)I" [{ code := "MONITOR", detail := none }])

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refuse#tryDiv(II)I" [{ code := "EXCEPTION_HANDLER", detail := none }])

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Refuse#v()V", params := [], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9»]
  classes := [{ name := "review.Refuse", kind := "class", super := "java.lang.Object", fields := [], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "8a38fb069c87deafef98a1c5be338527cc888058e58a7860d88495cf40c48bd1"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Refuse#arrays([I[I)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Refuse#inst(Lreview/Refuse;)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.Refuse#nb(Z)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Refuse#v()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
