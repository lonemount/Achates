import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsNegSizeKt#fill(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "a", ty := (.arr .I) }, { name := "i", ty := .I }], body := [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.assign "a" (.load (.local "t1")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.load (.local "i"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.checkNonnull (.local "a")), (.ret (some (.alen (.local "a"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsNegSizeKt#minusOneConst()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "a", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "-1")), (.assign "t1" (.newarray (.arr .I) (.const .I "-1")) false), (.assign "a" (.load (.local "t1")) false), (.checkNonnull (.local "a")), (.ret (some (.alen (.local "a"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "a", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.assign "a" (.load (.local "t1")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.const .I "1")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t2" (.load (.elem (.local "a") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsNegSizeKt#shrink([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "b", ty := (.arr .I) }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkNewsize (.binop "isub" (.alen (.local "a")) (.const .I "1"))), (.assign "t1" (.newarray (.arr .I) (.binop "isub" (.alen (.local "a")) (.const .I "1"))) false), (.assign "b" (.load (.local "t1")) false), (.checkNonnull (.local "b")), (.ret (some (.alen (.local "b"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }, { name := "t1", ty := (.arr .I) }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.checkNewsize (.load (.local "b_1"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "b_1"))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "t1", ty := (.arr .I) }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.checkNewsize (.load (.local "c_1"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "c_1"))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.binop "isub" (.load (.local "a")) (.load (.local "b")))), (.assign "t1" (.newarray (.arr .I) (.binop "isub" (.load (.local "a")) (.load (.local "b")))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I", params := [{ name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.conv "l2i" (.load (.local "n")))), (.assign "t1" (.newarray (.arr .I) (.conv "l2i" (.load (.local "n")))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I", params := [{ name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s_1", ty := .I }, { name := "t1", ty := (.arr .J) }], body := [(.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.checkNewsize (.load (.local "s_1"))), (.assign "t1" (.newarray (.arr .J) (.load (.local "s_1"))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.binop "imul" (.load (.local "n")) (.const .I "1073741824"))), (.assign "t1" (.newarray (.arr .I) (.binop "imul" (.load (.local "n")) (.const .I "1073741824"))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .B) }], body := [(.checkNewsize (.binop "imul" (.load (.local "n")) (.const .I "1073741824"))), (.assign "t1" (.newarray (.arr .B) (.binop "imul" (.load (.local "n")) (.const .I "1073741824"))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "842cc963e8861992137ec4344db94a3ad056bc9b289a502eb5f8294b43a59825"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitBoundsNegSizeKt#fill(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsNegSizeKt#minusOneConst()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsNegSizeKt#shrink([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
