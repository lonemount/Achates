import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.DeadArm#deadArmWrites([I[I)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ite (.nullcmp "isnull" (.load (.local "a"))) [(.checkNonnull (.local "b")), (.checkIndex (.local "b") (.const .I "0")), (.store (.elem (.local "b") (.const .I "0")) (.const .I "1"))] []), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.DeadArm#deadNullReturn([I)[I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.ite (.nullcmp "isnull" (.load (.local "a"))) [(.ret (some (.const (.arr .I) "null")))] []), (.checkNonnull (.local "a")), (.checkNewsize (.alen (.local "a"))), (.assign "t1" (.newarray (.arr .I) (.alen (.local "a"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.DeadArm#deadReturnArm([I[I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t2", ty := .I }, { name := "t1", ty := .I }], body := [(.ite (.nullcmp "isnull" (.load (.local "a"))) [(.checkNonnull (.local "b")), (.checkIndex (.local "b") (.const .I "0")), (.assign "t2" (.load (.elem (.local "b") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.DeadArm#defensive([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.ite (.nullcmp "isnull" (.load (.local "a"))) [(.checkNewsize (.const .I "1")), (.assign "t1" (.newarray (.arr .I) (.const .I "1")) false), (.assign "a" (.load (.local "t1")) false)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t2" (.load (.elem (.local "a") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.DeadArm#moveBothArms([[I[I)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "2")), (.assign "t1" (.newarray (.arr .I) (.const .I "2")) false), (.assign "t" (.load (.local "t1")) false), (.ite (.nullcmp "notnull" (.load (.local "a"))) [(.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.store (.elem (.local "m") (.const .I "0")) (.load (.local "t")))] [(.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.store (.elem (.local "m") (.const .I "0")) (.load (.local "t")))]), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.store (.elem (.local "t") (.const .I "0")) (.const .I "1")), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.DeadArm#moveInDeadArm([[I[I)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "2")), (.assign "t1" (.newarray (.arr .I) (.const .I "2")) false), (.assign "t" (.load (.local "t1")) false), (.ite (.nullcmp "isnull" (.load (.local "a"))) [(.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.store (.elem (.local "m") (.const .I "0")) (.load (.local "t")))] []), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.store (.elem (.local "t") (.const .I "0")) (.const .I "1")), (.ret none)], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.DeadArm#nullAfterAssign([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmpgt" (.load (.local "n")) (.const .I "0")) [(.assign "a" (.const (.arr .I) "null") false)] []), (.ite (.nullcmp "isnull" (.load (.local "a"))) [(.ret (some (.const .I "0")))] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.DeadArm#nullOfNull(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.ite (.nullcmp "isnull" (.const (.arr .I) "null")) [(.ret (some (.load (.local "n"))))] []), (.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.DeadArm#nullStoreDead([[I[I)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ite (.nullcmp "isnull" (.load (.local "a"))) [(.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.store (.elem (.local "m") (.const .I "0")) (.const (.arr .I) "null"))] []), (.ret none)], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.DeadArm#nullTest([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.nullcmp "isnull" (.load (.local "a"))) [(.ret (some (.const .I "-1")))] []), (.checkNonnull (.local "a")), (.ret (some (.alen (.local "a"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "1f3e3db4ab818108979069ba9f00f04fcb7331c030926fc7bbe3b96fccb959f4"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.DeadArm#deadArmWrites([I[I)V", [1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.DeadArm#deadReturnArm([I[I)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.DeadArm#moveBothArms([[I[I)V", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.DeadArm#nullAfterAssign([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.DeadArm#nullOfNull(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.DeadArm#nullTest([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
