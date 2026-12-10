import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.StaticTableSharedRow#aAt(I)I" [{ code := "CLINIT_SIDE_EFFECT", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.StaticTableSharedRow#bAt(I)I" [{ code := "CLINIT_SIDE_EFFECT", detail := none }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableSharedRow#distinctAt(II)I", params := [{ name := "r", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticTableSharedRow" "DISTINCT" (.arr (.arr .I)))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "r"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "r")))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "c"))), (.assign "t3" (.load (.elem (.local "t2") (.load (.local "c")))) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.StaticTableSharedRow#gridAt(II)I" [{ code := "CLINIT_SIDE_EFFECT", detail := none }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableSharedRow#soloAt(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticTableSharedRow" "SOLO" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#constant9757a4ceaf94963f879c514c09c71802e1c8f3c8045338f6cdec7c228253dde7node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "1"), (.scalar "2")] }

def «#constant9757a4ceaf94963f879c514c09c71802e1c8f3c8045338f6cdec7c228253dde7node1» : _root_.Sem.Ir.ConstantArray :=
  { id := 1, ty := (.arr .I), elements := [(.scalar "1"), (.scalar "2")] }

def «#constant9757a4ceaf94963f879c514c09c71802e1c8f3c8045338f6cdec7c228253dde7node2» : _root_.Sem.Ir.ConstantArray :=
  { id := 2, ty := (.arr (.arr .I)), elements := [(.ref 0), (.ref 1)] }

def «#constant9757a4ceaf94963f879c514c09c71802e1c8f3c8045338f6cdec7c228253dde7» : _root_.Sem.Ir.Constant :=
  (.array "spec.StaticTableSharedRow" "DISTINCT" (.arr (.arr .I)) 2 [«#constant9757a4ceaf94963f879c514c09c71802e1c8f3c8045338f6cdec7c228253dde7node0», «#constant9757a4ceaf94963f879c514c09c71802e1c8f3c8045338f6cdec7c228253dde7node1», «#constant9757a4ceaf94963f879c514c09c71802e1c8f3c8045338f6cdec7c228253dde7node2»])

def «#constant4fe0808c69bc162b13cdcced65b51b86fe6a16e3a754da43842c4b48fe1d1434node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "9"), (.scalar "9"), (.scalar "9")] }

def «#constant4fe0808c69bc162b13cdcced65b51b86fe6a16e3a754da43842c4b48fe1d1434» : _root_.Sem.Ir.Constant :=
  (.array "spec.StaticTableSharedRow" "SOLO" (.arr .I) 0 [«#constant4fe0808c69bc162b13cdcced65b51b86fe6a16e3a754da43842c4b48fe1d1434node0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := [«#constant9757a4ceaf94963f879c514c09c71802e1c8f3c8045338f6cdec7c228253dde7», «#constant4fe0808c69bc162b13cdcced65b51b86fe6a16e3a754da43842c4b48fe1d1434»]
}

def sha256 : _root_.String := "988a03fbcd08f2f2f51181998b19ecb5756fdf6b871b02fd85073a9a64595c06"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StaticTableSharedRow#distinctAt(II)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTableSharedRow#soloAt(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
