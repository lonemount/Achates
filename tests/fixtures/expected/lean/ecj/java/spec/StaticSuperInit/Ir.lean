import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticSuperInit#baseAt(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticSuperInitBase" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticSuperInit#baseSize()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "spec.StaticSuperInitBase" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.StaticSuperInit#ownAt(I)I" [{ code := "CLINIT_SIDE_EFFECT", detail := none }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.StaticSuperInit#ownSize()I" [{ code := "CLINIT_SIDE_EFFECT", detail := none }])

def «#constantc4116894530d69d0713d2ff76eb7f16e202e60be36af614723feed2448ed06bfnode0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "1"), (.scalar "2"), (.scalar "3"), (.scalar "4")] }

def «#constantc4116894530d69d0713d2ff76eb7f16e202e60be36af614723feed2448ed06bf» : _root_.Sem.Ir.Constant :=
  (.array "spec.StaticSuperInitBase" "TABLE" (.arr .I) 0 [«#constantc4116894530d69d0713d2ff76eb7f16e202e60be36af614723feed2448ed06bfnode0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := [«#constantc4116894530d69d0713d2ff76eb7f16e202e60be36af614723feed2448ed06bf»]
}

def sha256 : _root_.String := "1a050b6ad4f9062162b89db823bdcd64b91da01147fd61e261fe802e97c37d70"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StaticSuperInit#baseAt(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticSuperInit#baseSize()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
