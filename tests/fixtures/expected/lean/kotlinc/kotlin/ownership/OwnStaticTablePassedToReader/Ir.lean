import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "w", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.checkNonnull (.local "w")), (.checkIndex (.local "w") (.const .I "0")), (.store (.elem (.local "w") (.const .I "0")) (.binop "iadd" (.load (.local "t1")) (.const .I "1"))), (.checkNonnull (.local "w")), (.checkIndex (.local "w") (.const .I "0")), (.assign "t2" (.load (.elem (.local "w") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "w", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := (.arr (.arr .I)) }, { name := "t3", ty := (.arr .I) }, { name := "t4", ty := .I }, { name := "t5", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.assign "t2" (.load (.static "ownership.OwnStaticTablePassedToReaderKt" "M" (.arr (.arr .I)))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "1")), (.assign "t3" (.load (.elem (.local "t2") (.const .I "1"))) false), (.checkNonnull (.local "t3")), (.checkIndex (.local "t3") (.const .I "0")), (.assign "t4" (.load (.elem (.local "t3") (.const .I "0"))) false), (.checkNonnull (.local "w")), (.checkIndex (.local "w") (.const .I "0")), (.store (.elem (.local "w") (.const .I "0")) (.binop "iadd" (.load (.local "t1")) (.load (.local "t4")))), (.checkNonnull (.local "w")), (.checkIndex (.local "w") (.const .I "0")), (.assign "t5" (.load (.elem (.local "w") (.const .I "0"))) false), (.ret (some (.load (.local "t5"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "w", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }, { name := "t4", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.assign "t2" (.load (.static "ownership.OwnStaticTablePassedToReaderKt" "T" (.arr .I))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "1")), (.assign "t3" (.load (.elem (.local "t2") (.const .I "1"))) false), (.checkNonnull (.local "w")), (.checkIndex (.local "w") (.const .I "0")), (.store (.elem (.local "w") (.const .I "0")) (.binop "iadd" (.load (.local "t1")) (.load (.local "t3")))), (.checkNonnull (.local "w")), (.checkIndex (.local "w") (.const .I "0")), (.assign "t4" (.load (.elem (.local "w") (.const .I "0"))) false), (.ret (some (.load (.local "t4"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTablePassedToReaderKt#passClean([I)I", params := [{ name := "w", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "w")), (.assign "t1" (.load (.static "ownership.OwnStaticTablePassedToReaderKt" "T" (.arr .I))) false), (.assign "t2" (.call "ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I" [(.load (.local "t1")), (.load (.local "w"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTablePassedToReaderKt#passOther([I)I", params := [{ name := "w", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "w")), (.assign "t1" (.load (.static "ownership.OwnStaticTablePassedToReaderKt" "T" (.arr .I))) false), (.assign "t2" (.call "ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I" [(.load (.local "t1")), (.load (.local "w"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTablePassedToReaderKt#passSame([I)I", params := [{ name := "w", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "w")), (.assign "t1" (.load (.static "ownership.OwnStaticTablePassedToReaderKt" "T" (.arr .I))) false), (.assign "t2" (.call "ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I" [(.load (.local "t1")), (.load (.local "w"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#constanta31c082dfe66a10a342456e5d639de807a83709cf830c0347529d5471dc811a5node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "1"), (.scalar "2")] }

def «#constanta31c082dfe66a10a342456e5d639de807a83709cf830c0347529d5471dc811a5node1» : _root_.Sem.Ir.ConstantArray :=
  { id := 1, ty := (.arr .I), elements := [(.scalar "3"), (.scalar "4")] }

def «#constanta31c082dfe66a10a342456e5d639de807a83709cf830c0347529d5471dc811a5node2» : _root_.Sem.Ir.ConstantArray :=
  { id := 2, ty := (.arr (.arr .I)), elements := [(.ref 0), (.ref 1)] }

def «#constanta31c082dfe66a10a342456e5d639de807a83709cf830c0347529d5471dc811a5» : _root_.Sem.Ir.Constant :=
  (.array "ownership.OwnStaticTablePassedToReaderKt" "M" (.arr (.arr .I)) 2 [«#constanta31c082dfe66a10a342456e5d639de807a83709cf830c0347529d5471dc811a5node0», «#constanta31c082dfe66a10a342456e5d639de807a83709cf830c0347529d5471dc811a5node1», «#constanta31c082dfe66a10a342456e5d639de807a83709cf830c0347529d5471dc811a5node2»])

def «#constantcfb7e73d39c537cb1f58cb751c84f2d41383d1d9fb79577f9a2b4bead020ae6fnode0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "2"), (.scalar "3"), (.scalar "5"), (.scalar "7")] }

def «#constantcfb7e73d39c537cb1f58cb751c84f2d41383d1d9fb79577f9a2b4bead020ae6f» : _root_.Sem.Ir.Constant :=
  (.array "ownership.OwnStaticTablePassedToReaderKt" "T" (.arr .I) 0 [«#constantcfb7e73d39c537cb1f58cb751c84f2d41383d1d9fb79577f9a2b4bead020ae6fnode0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := [«#constanta31c082dfe66a10a342456e5d639de807a83709cf830c0347529d5471dc811a5», «#constantcfb7e73d39c537cb1f58cb751c84f2d41383d1d9fb79577f9a2b4bead020ae6f»]
}

def sha256 : _root_.String := "23cc846e13da21b18d83c439a70672027078aff5ac024d027f60eba61590c286"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I", [1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I", [1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I", [1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnStaticTablePassedToReaderKt#passClean([I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
