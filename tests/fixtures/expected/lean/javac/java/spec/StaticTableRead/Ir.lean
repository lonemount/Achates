import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableRead#at(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticTableRead" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableRead#last()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticTableRead" "TABLE" (.arr .I))) false), (.assign "t2" (.load (.static "spec.StaticTableRead" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t2")), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.binop "isub" (.alen (.local "t2")) (.const .I "1"))), (.assign "t3" (.load (.elem (.local "t1") (.binop "isub" (.alen (.local "t2")) (.const .I "1")))) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableRead#size()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "spec.StaticTableRead" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableRead#sum(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "t1" (.load (.static "spec.StaticTableRead" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t2"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#constantd56d1eab24a124db9d1ec6ca228a4484d5edb6bec96cde813f45755b7cd65637node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "3"), (.scalar "1"), (.scalar "4"), (.scalar "1")] }

def «#constantd56d1eab24a124db9d1ec6ca228a4484d5edb6bec96cde813f45755b7cd65637» : _root_.Sem.Ir.Constant :=
  (.array "spec.StaticTableRead" "TABLE" (.arr .I) 0 [«#constantd56d1eab24a124db9d1ec6ca228a4484d5edb6bec96cde813f45755b7cd65637node0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := [«#constantd56d1eab24a124db9d1ec6ca228a4484d5edb6bec96cde813f45755b7cd65637»]
}

def sha256 : _root_.String := "ee6bec7f566e339cf1c2d310ab3bf4c27c2a5260afde6cc6eb8a6b203a188020"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StaticTableRead#at(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTableRead#last()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTableRead#size()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTableRead#sum(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
