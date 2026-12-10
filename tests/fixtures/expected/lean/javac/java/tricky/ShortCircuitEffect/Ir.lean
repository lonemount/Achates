import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ShortCircuitEffect#andWrite([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "r", ty := .I }], body := [(.block 0 [(.ite (.cmp "icmpgt" (.load (.local "x")) (.const .I "0")) [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.load (.local "x"))), (.ite (.cmp "icmpgt" (.load (.local "x")) (.const .I "5")) [(.assign "s0" (.const .I "1") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "0") false)]), (.assign "r" (.load (.local "s0")) false), (.ite (.cmp "icmpeq" (.load (.local "r")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ShortCircuitEffect#branchOnWrite([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmpne" (.load (.local "x")) (.const .I "0")) [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.binop "iadd" (.load (.local "t1")) (.load (.local "x")))), (.ite (.cmp "icmpgt" (.binop "iadd" (.load (.local "t1")) (.load (.local "x"))) (.const .I "10")) [(.ret (some (.const .I "1")))] [])] []), (.ret (some (.const .I "0")))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ShortCircuitEffect#countWhile([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.ite (.cmp "icmpeq" (.load (.local "t1")) (.const .I "0")) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "i"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ShortCircuitEffect#guardedDivide(II)Z", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.block 0 [(.ite (.cmp "icmpne" (.load (.local "d")) (.const .I "0")) [(.checkDivisor (.load (.local "d"))), (.ite (.cmp "icmpgt" (.binop "idiv" (.load (.local "x")) (.load (.local "d"))) (.const .I "2")) [(.assign "s0" (.const .I "1") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "0") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ShortCircuitEffect#guardedRem(II)Z", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.block 0 [(.ite (.cmp "icmpne" (.load (.local "d")) (.const .I "0")) [(.checkDivisor (.load (.local "d"))), (.ite (.cmp "icmpne" (.binop "irem" (.load (.local "x")) (.load (.local "d"))) (.const .I "0")) [(.assign "s0" (.const .I "0") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ShortCircuitEffect#inRangePositive([II)Z", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.block 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "0")) [(.checkNonnull (.local "a")), (.ite (.cmp "icmplt" (.load (.local "i")) (.alen (.local "a"))) [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.ite (.cmp "icmpgt" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.const .I "1") false), (.brk 0)] [])] [])] []), (.assign "s0" (.const .I "0") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ShortCircuitEffect#nested([III)Z", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.block 0 [(.block 1 [(.ite (.cmp "icmpgt" (.load (.local "x")) (.const .I "0")) [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.const .I "1")), (.ite (.cmp "icmpgt" (.const .I "1") (.const .I "0")) [(.brk 1)] [])] []), (.ite (.cmp "icmpgt" (.load (.local "y")) (.const .I "0")) [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "1")), (.store (.elem (.local "a") (.const .I "1")) (.const .I "2")), (.ite (.cmp "icmpgt" (.const .I "2") (.const .I "0")) [(.brk 1)] [])] []), (.assign "s0" (.const .I "0") false), (.brk 0)]), (.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ShortCircuitEffect#notAnd([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.block 0 [(.ite (.cmp "icmpgt" (.load (.local "x")) (.const .I "0")) [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.load (.local "x"))), (.ite (.cmp "icmpgt" (.load (.local "x")) (.const .I "0")) [(.assign "s0" (.const .I "0") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ShortCircuitEffect#orWrite([II)Z", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.block 0 [(.ite (.cmp "icmple" (.load (.local "x")) (.const .I "0")) [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.unop "ineg" (.load (.local "x")))), (.ite (.cmp "icmpge" (.unop "ineg" (.load (.local "x"))) (.const .I "0")) [(.assign "s0" (.const .I "0") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.block 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "0")) [(.checkNonnull (.local "a")), (.ite (.cmp "icmplt" (.load (.local "i")) (.alen (.local "a"))) [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.ite (.cmp "icmpne" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false), (.brk 0)] [])] [])] []), (.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ShortCircuitEffect#ternaryWrite([IZ)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "1")), (.store (.elem (.local "a") (.const .I "1")) (.const .I "2")), (.assign "s0" (.const .I "2") false)] [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.const .I "1")), (.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ShortCircuitEffect#unguarded(II)Z", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.block 0 [(.ite (.cmp "icmpgt" (.load (.local "x")) (.const .I "0")) [(.checkDivisor (.load (.local "d"))), (.ite (.cmp "icmpgt" (.binop "idiv" (.load (.local "x")) (.load (.local "d"))) (.const .I "2")) [(.assign "s0" (.const .I "1") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "0") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ShortCircuitEffect#writeBool([ZII)Z", params := [{ name := "b", ty := (.arr .Z), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.arr .Z) }, { name := "s1", ty := .I }, { name := "s2", ty := .I }, { name := "t1", ty := .I }], body := [(.block 0 [(.assign "s0" (.load (.local "b")) false), (.assign "s1" (.load (.local "i")) false), (.ite (.cmp "icmpgt" (.load (.local "x")) (.const .I "0")) [(.ite (.cmp "icmplt" (.load (.local "x")) (.const .I "10")) [(.assign "s2" (.const .I "1") false), (.brk 0)] [])] []), (.assign "s2" (.const .I "0") false)]), (.checkNonnull (.local "s0")), (.checkIndex (.local "s0") (.load (.local "s1"))), (.store (.elem (.local "s0") (.load (.local "s1"))) (.load (.local "s2"))), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "b") (.load (.local "i")))) false), (.ret (some (.conv "toBool" (.load (.local "t1")))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ShortCircuitEffect#wrongOrder([II)Z", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.block 0 [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.ite (.cmp "icmpgt" (.load (.local "t1")) (.const .I "0")) [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "0")) [(.assign "s0" (.const .I "1") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "0") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "b0450fbdc3d0b9995cb577c7949e78e34d89dbfe09c2b3a1d12e72413358e32f"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.ShortCircuitEffect#andWrite([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ShortCircuitEffect#branchOnWrite([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ShortCircuitEffect#countWhile([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ShortCircuitEffect#guardedDivide(II)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ShortCircuitEffect#guardedRem(II)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ShortCircuitEffect#inRangePositive([II)Z", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ShortCircuitEffect#nested([III)Z", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ShortCircuitEffect#notAnd([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ShortCircuitEffect#orWrite([II)Z", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ShortCircuitEffect#ternaryWrite([IZ)I", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ShortCircuitEffect#unguarded(II)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ShortCircuitEffect#writeBool([ZII)Z", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ShortCircuitEffect#wrongOrder([II)Z", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
