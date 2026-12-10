import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtStaticCompanionKt#at(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.KtStaticCompanion" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtStaticCompanionKt#size()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "spec.KtStaticCompanion" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#constant38d6d26921457e9f4a7eb181edcc987377cc3b73d2aef4f01282b0516f6501a9node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "1"), (.scalar "2"), (.scalar "3"), (.scalar "4")] }

def «#constant38d6d26921457e9f4a7eb181edcc987377cc3b73d2aef4f01282b0516f6501a9» : _root_.Sem.Ir.Constant :=
  (.array "spec.KtStaticCompanion" "TABLE" (.arr .I) 0 [«#constant38d6d26921457e9f4a7eb181edcc987377cc3b73d2aef4f01282b0516f6501a9node0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := [«#constant38d6d26921457e9f4a7eb181edcc987377cc3b73d2aef4f01282b0516f6501a9»]
}

def sha256 : _root_.String := "d228430649969793ce8f8d40ae5c33e1fa41924f6ece98956b9fb94033e65ad8"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.KtStaticCompanionKt#at(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.KtStaticCompanionKt#size()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
