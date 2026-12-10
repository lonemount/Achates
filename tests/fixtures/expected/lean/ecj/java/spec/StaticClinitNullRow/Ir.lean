import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticClinitFwd#firstOfT()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticClinitFwd" "T" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticClinitFwd#sumT()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }, { name := "t3", ty := (.arr .I) }, { name := "t4", ty := .I }, { name := "t5", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticClinitFwd" "T" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.assign "t3" (.load (.static "spec.StaticClinitFwd" "T" (.arr .I))) false), (.checkNonnull (.local "t3")), (.checkIndex (.local "t3") (.const .I "1")), (.assign "t4" (.load (.elem (.local "t3") (.const .I "1"))) false), (.assign "t5" (.load (.static "spec.StaticClinitFwd" "U" .I)) false), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "t2")) (.load (.local "t4"))) (.load (.local "t5")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticClinitFwd#u()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticClinitFwd" "U" .I)) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticClinitNullRow#goodAt(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticClinitNullRow" "GOOD" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.StaticClinitNullRow#rowLength(I)I" [{ code := "NULL_ELEMENTS", detail := none }])

def «#constanta4364489a7c8655f5484ba805a56e1a3ab547467c7dd7dd922f092cf6950ad2bnode0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "0"), (.scalar "1")] }

def «#constanta4364489a7c8655f5484ba805a56e1a3ab547467c7dd7dd922f092cf6950ad2b» : _root_.Sem.Ir.Constant :=
  (.array "spec.StaticClinitFwd" "T" (.arr .I) 0 [«#constanta4364489a7c8655f5484ba805a56e1a3ab547467c7dd7dd922f092cf6950ad2bnode0»])

def «#constantf032130df0515b2e6d3d0c253512aad67472a97e7a989fcffd906b67e69c4d55» : _root_.Sem.Ir.Constant :=
  (.scalar "spec.StaticClinitFwd" "U" .I "5")

def «#constantfe2194f5a062e17d79d906ccf3eb6d2590c86e06a6c300e9fa18d74a39678b3fnode0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "5"), (.scalar "6"), (.scalar "7")] }

def «#constantfe2194f5a062e17d79d906ccf3eb6d2590c86e06a6c300e9fa18d74a39678b3f» : _root_.Sem.Ir.Constant :=
  (.array "spec.StaticClinitNullRow" "GOOD" (.arr .I) 0 [«#constantfe2194f5a062e17d79d906ccf3eb6d2590c86e06a6c300e9fa18d74a39678b3fnode0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := [«#constanta4364489a7c8655f5484ba805a56e1a3ab547467c7dd7dd922f092cf6950ad2b», «#constantf032130df0515b2e6d3d0c253512aad67472a97e7a989fcffd906b67e69c4d55», «#constantfe2194f5a062e17d79d906ccf3eb6d2590c86e06a6c300e9fa18d74a39678b3f»]
}

def sha256 : _root_.String := "1716910c5b6d325ce203b7ed8194df7439987b0aa638c6bb296549bdf08329fe"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StaticClinitFwd#firstOfT()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticClinitFwd#sumT()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticClinitFwd#u()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticClinitNullRow#goodAt(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
