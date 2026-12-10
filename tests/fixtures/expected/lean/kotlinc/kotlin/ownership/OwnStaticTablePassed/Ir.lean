import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTablePassedKt#fill([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "l3", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.checkNonnull (.local "a")), (.assign "l3" (.alen (.local "a")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "l3"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.load (.local "v"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTablePassedKt#passRead()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.OwnStaticTablePassedKt" "T" (.arr .I))) false), (.assign "t2" (.call "ownership.OwnStaticTablePassedKt#sumOf([I)I" [(.load (.local "t1"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTablePassedKt#passRow(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.OwnStaticTablePassedKt" "M" (.arr (.arr .I)))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.assign "t3" (.call "ownership.OwnStaticTablePassedKt#sumOf([I)I" [(.load (.local "t2"))] none)), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTablePassedKt#passRowWrite(I)V", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.OwnStaticTablePassedKt" "M" (.arr (.arr .I)))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.call "ownership.OwnStaticTablePassedKt#fill([II)V" [(.load (.local "t2")), (.const .I "9")] none), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTablePassedKt#passScaled()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.OwnStaticTablePassedKt" "T" (.arr .I))) false), (.assign "t2" (.call "ownership.OwnStaticTablePassedKt#scaled([I)I" [(.load (.local "t1"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTablePassedKt#passWrite()V", params := [], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.OwnStaticTablePassedKt" "T" (.arr .I))) false), (.call "ownership.OwnStaticTablePassedKt#fill([II)V" [(.load (.local "t1")), (.const .I "9")] none), (.ret none)], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTablePassedKt#scaled([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "ownership.OwnStaticTablePassedKt#sumOf([I)I" [(.load (.local "a"))] none)), (.assign "t2" (.load (.static "ownership.OwnStaticTablePassedKt" "K" .I)) false), (.ret (some (.binop "imul" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTablePassedKt#sumOf([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "l3", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.checkNonnull (.local "a")), (.assign "l3" (.alen (.local "a")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "l3"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t1"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#constant0578b696da4a5ca149a39c4f8e693a39e5e80a58889bdd9b384b5bdc50a883d1» : _root_.Sem.Ir.Constant :=
  (.scalar "ownership.OwnStaticTablePassedKt" "K" .I "3")

def «#constant439afb14499cbe6ab38d0fdf804ecce4389ce20a69fe910e50242a5082b35e72node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "1"), (.scalar "2")] }

def «#constant439afb14499cbe6ab38d0fdf804ecce4389ce20a69fe910e50242a5082b35e72node1» : _root_.Sem.Ir.ConstantArray :=
  { id := 1, ty := (.arr .I), elements := [(.scalar "3"), (.scalar "4")] }

def «#constant439afb14499cbe6ab38d0fdf804ecce4389ce20a69fe910e50242a5082b35e72node2» : _root_.Sem.Ir.ConstantArray :=
  { id := 2, ty := (.arr (.arr .I)), elements := [(.ref 0), (.ref 1)] }

def «#constant439afb14499cbe6ab38d0fdf804ecce4389ce20a69fe910e50242a5082b35e72» : _root_.Sem.Ir.Constant :=
  (.array "ownership.OwnStaticTablePassedKt" "M" (.arr (.arr .I)) 2 [«#constant439afb14499cbe6ab38d0fdf804ecce4389ce20a69fe910e50242a5082b35e72node0», «#constant439afb14499cbe6ab38d0fdf804ecce4389ce20a69fe910e50242a5082b35e72node1», «#constant439afb14499cbe6ab38d0fdf804ecce4389ce20a69fe910e50242a5082b35e72node2»])

def «#constant04cc46dd2fb77c840170a5b697c16c4c0449e8fd22966e7b376e786b3c139b74node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "2"), (.scalar "3"), (.scalar "5"), (.scalar "7")] }

def «#constant04cc46dd2fb77c840170a5b697c16c4c0449e8fd22966e7b376e786b3c139b74» : _root_.Sem.Ir.Constant :=
  (.array "ownership.OwnStaticTablePassedKt" "T" (.arr .I) 0 [«#constant04cc46dd2fb77c840170a5b697c16c4c0449e8fd22966e7b376e786b3c139b74node0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := [«#constant0578b696da4a5ca149a39c4f8e693a39e5e80a58889bdd9b384b5bdc50a883d1», «#constant439afb14499cbe6ab38d0fdf804ecce4389ce20a69fe910e50242a5082b35e72», «#constant04cc46dd2fb77c840170a5b697c16c4c0449e8fd22966e7b376e786b3c139b74»]
}

def sha256 : _root_.String := "b8a4a4f373c088cc87f742406d496d84c8033b31ed0092ba039898bbddf9782e"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnStaticTablePassedKt#fill([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnStaticTablePassedKt#passRead()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnStaticTablePassedKt#passRow(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnStaticTablePassedKt#passScaled()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnStaticTablePassedKt#scaled([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnStaticTablePassedKt#sumOf([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
