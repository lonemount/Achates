import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#cast(Ljava/lang/Object;)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/Object;") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#dblMulti(I)I" [{ code := "NULL_ELEMENTS", detail := none }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#fewer(II)I" [{ code := "NULL_ELEMENTS", detail := none }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#floats(I)[F" [{ code := "FLOAT", detail := (some "[F") }, { code := "FLOAT", detail := (some "newarray") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#ident([I[I)I" [{ code := "IDENTITY", detail := none }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Refusals#identNull([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.nullcmp "isnull" (.load (.local "a"))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#objArr(I)I" [{ code := "NULL_ELEMENTS", detail := none }])

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Refusals#objFromNull(Z[I)I", params := [{ name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "o", ty := (.arr .I) }, { name := "s0", ty := .I }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.assign "o" (.const (.arr .I) "null") false), (.ite (.cmp "icmpne" (.load (.local "c_1")) (.const .I "0")) [(.assign "o" (.load (.local "a")) false)] []), (.ite (.nullcmp "notnull" (.load (.local "o"))) [(.assign "s0" (.const .I "1") false)] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Refusals#objFromNullUnused(Z[I)I", params := [{ name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "o", ty := (.arr .I) }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.assign "o" (.const (.arr .I) "null") false), (.ite (.cmp "icmpne" (.load (.local "c_1")) (.const .I "0")) [(.assign "o" (.load (.local "a")) false)] []), (.ret (some (.const .I "1")))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Refusals#objLocal(Z[I)I", params := [{ name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "o", ty := (.arr .I) }, { name := "s0", ty := .I }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.assign "o" (.load (.local "a")) false), (.ite (.nullcmp "notnull" (.load (.local "o"))) [(.assign "s0" (.const .I "1") false)] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#strArr([Ljava/lang/String;)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "[Ljava/lang/String;") }])

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#strMulti(I)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "[[Ljava/lang/String;") }])

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#strRow([Ljava/lang/String;I)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "[Ljava/lang/String;") }])

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Refusals#upcastRow([[I)I", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "o", ty := (.arr (.arr .I)) }], body := [(.assign "o" (.load (.local "m")) false), (.checkNonnull (.local "o")), (.ret (some (.alen (.local "o"))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#upcastSelf([[I)V" [{ code := "UNSUPPORTED_INSN", detail := (some "aastore") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "ff4f00fc34f3502ac4eada4d09b7ab0bec65d88aa12472c7792979433c9c236b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Refusals#identNull([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Refusals#objFromNull(Z[I)I", [], [(.nonnull 1), (.unshared 1), (.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Refusals#objFromNullUnused(Z[I)I", [], [(.nonnull 1), (.unshared 1), (.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Refusals#objLocal(Z[I)I", [], [(.nonnull 1), (.unshared 1), (.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Refusals#upcastRow([[I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
