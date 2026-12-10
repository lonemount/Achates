import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.VerifierChoiceConstant#at49(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.VcTab49" "T" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "p0"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "p0")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.VerifierChoiceConstant#at50(I)I" [{ code := "VERIFIER_CHOICE", detail := none }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.VerifierChoiceConstant#at51(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.VcTab51" "T" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "p0"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "p0")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.VerifierChoiceConstant#scalar49()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.load (.static "spec.VcScalar49" "K" .I)) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.VerifierChoiceConstant#scalar50()I" [{ code := "VERIFIER_CHOICE", detail := none }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.VerifierChoiceConstant#scalar51()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.load (.static "spec.VcScalar51" "K" .I)) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.VerifierChoiceConstant#size50()I" [{ code := "VERIFIER_CHOICE", detail := none }])

def «#constantca0acd2fed869b81c0b05e9199d50e81bac1236258c13940f1ec0f86bf340601» : _root_.Sem.Ir.Constant :=
  (.scalar "spec.VcScalar49" "K" .I "42")

def «#constantad0f040ec76b221d13077a29e758716c82acdcdccb8286ac44c5b744950eba3f» : _root_.Sem.Ir.Constant :=
  (.scalar "spec.VcScalar51" "K" .I "42")

def «#constant1e1cd9c145bed3b7a2fdbd0291a9ddf9803c128bf7c0cbd50d75bb83e6d44d19node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "3"), (.scalar "1"), (.scalar "4"), (.scalar "1")] }

def «#constant1e1cd9c145bed3b7a2fdbd0291a9ddf9803c128bf7c0cbd50d75bb83e6d44d19» : _root_.Sem.Ir.Constant :=
  (.array "spec.VcTab49" "T" (.arr .I) 0 [«#constant1e1cd9c145bed3b7a2fdbd0291a9ddf9803c128bf7c0cbd50d75bb83e6d44d19node0»])

def «#constant074111b955f6b6483525f1e1170ee236dfb3b7e106dc7cbe35438c6d6a2f94fdnode0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "3"), (.scalar "1"), (.scalar "4"), (.scalar "1")] }

def «#constant074111b955f6b6483525f1e1170ee236dfb3b7e106dc7cbe35438c6d6a2f94fd» : _root_.Sem.Ir.Constant :=
  (.array "spec.VcTab51" "T" (.arr .I) 0 [«#constant074111b955f6b6483525f1e1170ee236dfb3b7e106dc7cbe35438c6d6a2f94fdnode0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := [«#constantca0acd2fed869b81c0b05e9199d50e81bac1236258c13940f1ec0f86bf340601», «#constantad0f040ec76b221d13077a29e758716c82acdcdccb8286ac44c5b744950eba3f», «#constant1e1cd9c145bed3b7a2fdbd0291a9ddf9803c128bf7c0cbd50d75bb83e6d44d19», «#constant074111b955f6b6483525f1e1170ee236dfb3b7e106dc7cbe35438c6d6a2f94fd»]
}

def sha256 : _root_.String := "02c7bf86c43edb0dba86c446e148b64dfcaf836cdebbdcfca25936fb6d02ce25"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.VerifierChoiceConstant#at49(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.VerifierChoiceConstant#at51(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.VerifierChoiceConstant#scalar49()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.VerifierChoiceConstant#scalar51()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
