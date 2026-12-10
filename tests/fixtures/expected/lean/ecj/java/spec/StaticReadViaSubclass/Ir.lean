import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.StaticReadViaSubclass#lengthViaSubclass()I" [{ code := "UNSUPPORTED_INSN", detail := (some "getstatic") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticReadViaSubclass#viaDeclaring(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticViaBase" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.StaticReadViaSubclass#viaSubclass(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "getstatic") }])

def «#constantac799138bb23d479076bd010d602d2c0f09ca1bf2d4712bc88e2d248b7c1e9d7node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "5"), (.scalar "6"), (.scalar "7")] }

def «#constantac799138bb23d479076bd010d602d2c0f09ca1bf2d4712bc88e2d248b7c1e9d7» : _root_.Sem.Ir.Constant :=
  (.array "spec.StaticViaBase" "TABLE" (.arr .I) 0 [«#constantac799138bb23d479076bd010d602d2c0f09ca1bf2d4712bc88e2d248b7c1e9d7node0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := [«#constantac799138bb23d479076bd010d602d2c0f09ca1bf2d4712bc88e2d248b7c1e9d7»]
}

def sha256 : _root_.String := "64de7fb4f961ca6cf48406909576578e8353e58149171600a8b7ba4d394df689"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StaticReadViaSubclass#viaDeclaring(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
