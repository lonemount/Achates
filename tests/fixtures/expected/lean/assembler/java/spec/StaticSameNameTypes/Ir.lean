import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticSameNameTypes#lengths()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .J) }], body := [(.assign "t1" (.load (.static "spec.SnPair" "T" (.arr .I))) false), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.static "spec.SnPair" "T" (.arr .J))) false), (.checkNonnull (.local "t2")), (.ret (some (.binop "iadd" (.alen (.local "t1")) (.binop "imul" (.alen (.local "t2")) (.const .I "10")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticSameNameTypes#readInts(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.SnPair" "T" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "p0"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "p0")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticSameNameTypes#readLongs(I)J", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .J) }, { name := "t2", ty := .J }], body := [(.assign "t1" (.load (.static "spec.SnPair" "T" (.arr .J))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "p0"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "p0")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#constantb1a9c54c9af70750eb26fc3f04bc9bd6d4f73a6b11cf5c3de4549a06a8c96d97node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "10"), (.scalar "20")] }

def «#constantb1a9c54c9af70750eb26fc3f04bc9bd6d4f73a6b11cf5c3de4549a06a8c96d97» : _root_.Sem.Ir.Constant :=
  (.array "spec.SnPair" "T" (.arr .I) 0 [«#constantb1a9c54c9af70750eb26fc3f04bc9bd6d4f73a6b11cf5c3de4549a06a8c96d97node0»])

def «#constant5324cba012d080c4520b962121f8b87638b6bfb7d9d52b91349da0051be8c3f1node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .J), elements := [(.scalar "1000"), (.scalar "2000"), (.scalar "3000")] }

def «#constant5324cba012d080c4520b962121f8b87638b6bfb7d9d52b91349da0051be8c3f1» : _root_.Sem.Ir.Constant :=
  (.array "spec.SnPair" "T" (.arr .J) 0 [«#constant5324cba012d080c4520b962121f8b87638b6bfb7d9d52b91349da0051be8c3f1node0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := [«#constantb1a9c54c9af70750eb26fc3f04bc9bd6d4f73a6b11cf5c3de4549a06a8c96d97», «#constant5324cba012d080c4520b962121f8b87638b6bfb7d9d52b91349da0051be8c3f1»]
}

def sha256 : _root_.String := "b0ae9ff8332785da23209151f76b53b863dde79b35a80856f0367dc2bdd8b9bf"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StaticSameNameTypes#lengths()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticSameNameTypes#readInts(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticSameNameTypes#readLongs(I)J", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
