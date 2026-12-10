import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnSummarySelfRecursion#fillThis(I)V", params := [{ name := "this", ty := (.cls "ownership.OwnSummarySelfRecursion"), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.OwnSummarySelfRecursion" "w")) false), (.checkNonnull (.local "t1")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "t1"))) [(.ret none)] []), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "ownership.OwnSummarySelfRecursion" "w")) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "i"))), (.store (.elem (.local "t2") (.load (.local "i"))) (.load (.local "i"))), (.checkNonnull (.local "this")), (.call "ownership.OwnSummarySelfRecursion#fillThis(I)V" [(.load (.local "this")), (.binop "iadd" (.load (.local "i")) (.const .I "1"))] (some "exact")), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnSummarySelfRecursionKt#fillRec([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.ret none)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.load (.local "i"))), (.call "ownership.OwnSummarySelfRecursionKt#fillRec([II)V" [(.load (.local "a")), (.binop "iadd" (.load (.local "i")) (.const .I "1"))] none), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := [{ name := "ownership.OwnSummarySelfRecursion", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "ec2179dda8484a1b94e1171ade916a602d06a1bc01c2dca8fa556d40f10c9605"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnSummarySelfRecursion#fillThis(I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnSummarySelfRecursionKt#fillRec([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
