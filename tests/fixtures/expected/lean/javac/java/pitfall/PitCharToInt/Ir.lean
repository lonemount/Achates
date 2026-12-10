import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharToInt#assignToInt(C)I", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "i", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.assign "i" (.load (.local "c_1")) false), (.ret (some (.load (.local "i"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharToInt#fillAndSum([CI)I", params := [{ name := "a", ty := (.arr .C), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "i_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.conv "i2c" (.binop "iadd" (.load (.local "v")) (.load (.local "i"))))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.assign "i" (.const .I "0") false), (.assign "i_1" (.const .I "0") false), (.loop 1 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i_1")) (.alen (.local "a"))) [(.brk 1)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i_1"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i_1")))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.load (.local "t1"))) false), (.assign "i_1" (.binop "iadd" (.load (.local "i_1")) (.const .I "1")) false)]), (.ret (some (.load (.local "i"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharToInt#highConst()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }], body := [(.assign "c" (.const .I "65535") false), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharToInt#lowConst()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }], body := [(.assign "c" (.const .I "0") false), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharToInt#maxOf(CC)I", params := [{ name := "a", ty := .C, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "a_1" (.conv "ofChar" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofChar" (.load (.local "b"))) false), (.ite (.cmp "icmple" (.load (.local "a_1")) (.load (.local "b_1"))) [(.assign "s0" (.load (.local "b_1")) false)] [(.assign "s0" (.load (.local "a_1")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharToInt#sumWidened([C)I", params := [{ name := "a", ty := (.arr .C), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t1"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharToInt#ternaryZero(IC)I", params := [{ name := "flag", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.ite (.cmp "icmpeq" (.load (.local "flag")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.load (.local "c_1")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharToInt#viaI2C(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }], body := [(.assign "c" (.conv "i2c" (.load (.local "x"))) false), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharToInt#widen(C)I", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.ret (some (.load (.local "c_1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharToInt#widenLong(C)J", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.ret (some (.conv "i2l" (.load (.local "c_1")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "07cd0ca0777033ad728ca9e6089c820aeced3b151adea234ad58b45d8d931d5e"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitCharToInt#assignToInt(C)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharToInt#fillAndSum([CI)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharToInt#highConst()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharToInt#lowConst()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharToInt#maxOf(CC)I", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharToInt#sumWidened([C)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharToInt#ternaryZero(IC)I", [], [(.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharToInt#viaI2C(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharToInt#widen(C)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharToInt#widenLong(C)J", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
