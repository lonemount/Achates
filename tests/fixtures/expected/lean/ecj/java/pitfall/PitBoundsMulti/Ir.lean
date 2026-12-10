import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsMulti#bytes3(III)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr (.arr .B))) }, { name := "g", ty := (.arr (.arr (.arr .B))) }, { name := "t2", ty := (.arr (.arr .B)) }, { name := "t3", ty := (.arr .B) }, { name := "s0", ty := .I }], body := [(.block 0 [(.checkNewsize (.load (.local "a"))), (.checkNewsize (.load (.local "b"))), (.checkNewsize (.load (.local "c"))), (.assign "t1" (.multianewarray (.arr (.arr (.arr .B))) [(.load (.local "a")), (.load (.local "b")), (.load (.local "c"))]) false), (.assign "g" (.load (.local "t1")) false), (.ite (.cmp "icmpne" (.load (.local "a")) (.const .I "0")) [(.ite (.cmp "icmpne" (.load (.local "b")) (.const .I "0")) [(.checkNonnull (.local "g")), (.checkIndex (.local "g") (.const .I "0")), (.assign "t2" (.load (.elem (.local "g") (.const .I "0"))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "0")), (.assign "t3" (.load (.elem (.local "t2") (.const .I "0"))) false), (.checkNonnull (.local "t3")), (.assign "s0" (.alen (.local "t3")) false), (.brk 0)] [])] []), (.assign "s0" (.const .I "-7") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsMulti#dims2(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }], body := [(.checkNewsize (.load (.local "n"))), (.checkNewsize (.load (.local "m"))), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.load (.local "n")), (.load (.local "m"))]) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsMulti#dims3(III)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr (.arr .J))) }], body := [(.checkNewsize (.load (.local "a"))), (.checkNewsize (.load (.local "b"))), (.checkNewsize (.load (.local "c"))), (.assign "t1" (.multianewarray (.arr (.arr (.arr .J))) [(.load (.local "a")), (.load (.local "b")), (.load (.local "c"))]) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsMulti#fillSum(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "g", ty := (.arr (.arr .I)) }, { name := "s", ty := .I }, { name := "i", ty := .I }, { name := "j", ty := .I }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := (.arr .I) }, { name := "t4", ty := .I }], body := [(.checkNewsize (.load (.local "n"))), (.checkNewsize (.load (.local "m"))), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.load (.local "n")), (.load (.local "m"))]) false), (.assign "g" (.load (.local "t1")) false), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "j" (.const .I "0") false), (.loop 1 [(.ite (.cmp "icmpge" (.load (.local "j")) (.load (.local "m"))) [(.brk 1)] []), (.checkNonnull (.local "g")), (.checkIndex (.local "g") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "g") (.load (.local "i")))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "j"))), (.store (.elem (.local "t2") (.load (.local "j"))) (.binop "iadd" (.binop "imul" (.load (.local "i")) (.const .I "10")) (.load (.local "j")))), (.checkNonnull (.local "g")), (.checkIndex (.local "g") (.load (.local "i"))), (.assign "t3" (.load (.elem (.local "g") (.load (.local "i")))) false), (.checkNonnull (.local "t3")), (.checkIndex (.local "t3") (.load (.local "j"))), (.assign "t4" (.load (.elem (.local "t3") (.load (.local "j")))) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t4"))) false), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsMulti#inner(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "g", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "s0", ty := .I }], body := [(.checkNewsize (.load (.local "n"))), (.checkNewsize (.load (.local "m"))), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.load (.local "n")), (.load (.local "m"))]) false), (.assign "g" (.load (.local "t1")) false), (.ite (.cmp "icmpne" (.load (.local "n")) (.const .I "0")) [(.checkNonnull (.local "g")), (.checkIndex (.local "g") (.const .I "0")), (.assign "t2" (.load (.elem (.local "g") (.const .I "0"))) false), (.checkNonnull (.local "t2")), (.assign "s0" (.alen (.local "t2")) false)] [(.assign "s0" (.const .I "-7") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsMulti#negInnerZeroOuter(I)I", params := [{ name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }], body := [(.checkNewsize (.const .I "0")), (.checkNewsize (.load (.local "m"))), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.const .I "0"), (.load (.local "m"))]) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsMulti#negMiddle(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr (.arr .I))) }], body := [(.checkNewsize (.load (.local "a"))), (.checkNewsize (.const .I "-1")), (.checkNewsize (.load (.local "c"))), (.assign "t1" (.multianewarray (.arr (.arr (.arr .I))) [(.load (.local "a")), (.const .I "-1"), (.load (.local "c"))]) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsMulti#read(IIII)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "j", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "g", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.checkNewsize (.load (.local "n"))), (.checkNewsize (.load (.local "m"))), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.load (.local "n")), (.load (.local "m"))]) false), (.assign "g" (.load (.local "t1")) false), (.checkNonnull (.local "g")), (.checkIndex (.local "g") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "g") (.load (.local "i")))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "j"))), (.assign "t3" (.load (.elem (.local "t2") (.load (.local "j")))) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "8795153fd2ae5f815157c65c7491631518c0050662a27d0e4b8fd5d08318df5d"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitBoundsMulti#bytes3(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsMulti#dims2(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsMulti#dims3(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsMulti#fillSum(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsMulti#inner(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsMulti#negInnerZeroOuter(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsMulti#negMiddle(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsMulti#read(IIII)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
