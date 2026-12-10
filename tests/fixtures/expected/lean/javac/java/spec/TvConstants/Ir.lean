import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvConstants#big(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ladd" (.load (.local "x")) (.const .J "1099511627776"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvConstants#emptyAt(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.TvConstants" "EMPTY" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvConstants#emptyLen()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "spec.TvConstants" "EMPTY" (.arr .I))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvConstants#lookup(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "best", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }, { name := "t4", ty := (.arr .I) }, { name := "t5", ty := .I }, { name := "t6", ty := (.arr .I) }, { name := "t7", ty := .I }], body := [(.assign "best" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.assign "t1" (.load (.static "spec.TvConstants" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "t1"))) [(.brk 0)] []), (.assign "t2" (.load (.static "spec.TvConstants" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "i"))), (.assign "t3" (.load (.elem (.local "t2") (.load (.local "i")))) false), (.ite (.cmp "icmple" (.load (.local "t3")) (.load (.local "x"))) [(.assign "t4" (.load (.static "spec.TvConstants" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t4")), (.checkIndex (.local "t4") (.load (.local "i"))), (.assign "t5" (.load (.elem (.local "t4") (.load (.local "i")))) false), (.ite (.cmp "icmpgt" (.load (.local "t5")) (.load (.local "best"))) [(.assign "t6" (.load (.static "spec.TvConstants" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t6")), (.checkIndex (.local "t6") (.load (.local "i"))), (.assign "t7" (.load (.elem (.local "t6") (.load (.local "i")))) false), (.assign "best" (.load (.local "t7")) false)] [])] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "best"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvConstants#scale(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "x")) (.const .I "1000"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvConstants#tableAt(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.TvConstants" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvConstants#tableLen()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "spec.TvConstants" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvConstants#tableSum()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.assign "t1" (.load (.static "spec.TvConstants" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "t1"))) [(.brk 0)] []), (.assign "t2" (.load (.static "spec.TvConstants" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "i"))), (.assign "t3" (.load (.elem (.local "t2") (.load (.local "i")))) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t3"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvConstants#wideAt(I)J", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .J) }, { name := "t2", ty := .J }], body := [(.assign "t1" (.load (.static "spec.TvConstants" "WIDE" (.arr .J))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.binop "iand" (.load (.local "i")) (.const .I "3"))), (.assign "t2" (.load (.elem (.local "t1") (.binop "iand" (.load (.local "i")) (.const .I "3")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#constantf7c8f05a1df1c7a5032bcac788cabb4eb66dfdddb52d10f64a47946b186da9cdnode0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [] }

def «#constantf7c8f05a1df1c7a5032bcac788cabb4eb66dfdddb52d10f64a47946b186da9cd» : _root_.Sem.Ir.Constant :=
  (.array "spec.TvConstants" "EMPTY" (.arr .I) 0 [«#constantf7c8f05a1df1c7a5032bcac788cabb4eb66dfdddb52d10f64a47946b186da9cdnode0»])

def «#constanta01403645d70a269c23b89b159e2a7cb4caff14447f27b10647efee43bc5a5b6node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "3"), (.scalar "1"), (.scalar "4"), (.scalar "1"), (.scalar "5"), (.scalar "9"), (.scalar "2"), (.scalar "6")] }

def «#constanta01403645d70a269c23b89b159e2a7cb4caff14447f27b10647efee43bc5a5b6» : _root_.Sem.Ir.Constant :=
  (.array "spec.TvConstants" "TABLE" (.arr .I) 0 [«#constanta01403645d70a269c23b89b159e2a7cb4caff14447f27b10647efee43bc5a5b6node0»])

def «#constant1a07683d78930e1dc87f6a11404ad172988a5a16d1f6392f4e3e27944c595f6fnode0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .J), elements := [(.scalar "-9223372036854775808"), (.scalar "-1"), (.scalar "0"), (.scalar "9223372036854775807")] }

def «#constant1a07683d78930e1dc87f6a11404ad172988a5a16d1f6392f4e3e27944c595f6f» : _root_.Sem.Ir.Constant :=
  (.array "spec.TvConstants" "WIDE" (.arr .J) 0 [«#constant1a07683d78930e1dc87f6a11404ad172988a5a16d1f6392f4e3e27944c595f6fnode0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := [«#constantf7c8f05a1df1c7a5032bcac788cabb4eb66dfdddb52d10f64a47946b186da9cd», «#constanta01403645d70a269c23b89b159e2a7cb4caff14447f27b10647efee43bc5a5b6», «#constant1a07683d78930e1dc87f6a11404ad172988a5a16d1f6392f4e3e27944c595f6f»]
}

def sha256 : _root_.String := "2efec931eef3f1acf8efbe611485c66eeddff1867293cf523c7ca64064c676b9"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.TvConstants#big(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvConstants#emptyAt(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.TvConstants#emptyLen()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.TvConstants#lookup(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.TvConstants#scale(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvConstants#tableAt(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.TvConstants#tableLen()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.TvConstants#tableSum()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.TvConstants#wideAt(I)J", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
