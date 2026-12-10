import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticNestmateRead#own(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticNestmateRead" "SECRET" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticNestmateRead$Open#read(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticNestmateRead" "SHARED" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.StaticNestmateRead$Peer#read(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "getstatic") }])

def «#constant3433c7e58e40b687e8532c82e57cd6d37600c09a4f4f017ff8b2c6d687fd3642node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "2"), (.scalar "4"), (.scalar "6")] }

def «#constant3433c7e58e40b687e8532c82e57cd6d37600c09a4f4f017ff8b2c6d687fd3642» : _root_.Sem.Ir.Constant :=
  (.array "spec.StaticNestmateRead" "SECRET" (.arr .I) 0 [«#constant3433c7e58e40b687e8532c82e57cd6d37600c09a4f4f017ff8b2c6d687fd3642node0»])

def «#constant81814cb1f3213464cf0774b3df5875dcf3d73d8beecaad38d30140324c2093ddnode0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "1"), (.scalar "3"), (.scalar "5")] }

def «#constant81814cb1f3213464cf0774b3df5875dcf3d73d8beecaad38d30140324c2093dd» : _root_.Sem.Ir.Constant :=
  (.array "spec.StaticNestmateRead" "SHARED" (.arr .I) 0 [«#constant81814cb1f3213464cf0774b3df5875dcf3d73d8beecaad38d30140324c2093ddnode0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := [«#constant3433c7e58e40b687e8532c82e57cd6d37600c09a4f4f017ff8b2c6d687fd3642», «#constant81814cb1f3213464cf0774b3df5875dcf3d73d8beecaad38d30140324c2093dd»]
}

def sha256 : _root_.String := "23e5d7d1d798b418d994cac063054fff29bccc7b83ffd4c797b97bd45f0aeb3d"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StaticNestmateRead#own(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticNestmateRead$Open#read(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
