import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullIf#bothGoOn([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.ite (.nullcmp "notnull" (.load (.local "a"))) [(.checkNonnull (.local "a")), (.assign "r" (.alen (.local "a")) false)] [(.assign "r" (.load (.local "n")) false)]), (.ret (some (.binop "iadd" (.load (.local "r")) (.const .I "1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullIf#bothReturn([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.nullcmp "isnull" (.load (.local "a"))) [(.ret (some (.load (.local "n"))))] []), (.checkNonnull (.local "a")), (.ret (some (.binop "iadd" (.alen (.local "a")) (.load (.local "n")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullIf#emptyFall([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.nullcmp "isnull" (.load (.local "a"))) [(.ret (some (.const .I "-1")))] []), (.checkNonnull (.local "a")), (.ret (some (.alen (.local "a"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullIf#emptyTaken([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.nullcmp "notnull" (.load (.local "a"))) [(.ret (some (.const .I "1")))] []), (.ret (some (.const .I "0")))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullIf#fallReturns([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.load (.local "n")) false), (.ite (.nullcmp "isnull" (.load (.local "a"))) [(.ret (some (.const .I "-2")))] []), (.checkNonnull (.local "a")), (.assign "r" (.binop "iadd" (.load (.local "r")) (.alen (.local "a"))) false), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullIf#guardChain([I[I[I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.nullcmp "isnull" (.load (.local "a"))) [(.ret (some (.const .I "1")))] []), (.ite (.nullcmp "isnull" (.load (.local "b"))) [(.ret (some (.const .I "2")))] []), (.ite (.nullcmp "isnull" (.load (.local "c"))) [(.ret (some (.const .I "3")))] []), (.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.checkNonnull (.local "c")), (.ret (some (.binop "iadd" (.binop "iadd" (.alen (.local "a")) (.alen (.local "b"))) (.alen (.local "c")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullIf#loopExitNull([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "k", ty := .I }, { name := "s0", ty := (.arr .I) }], body := [(.assign "k" (.const .I "0") false), (.loop 0 [(.ite (.nullcmp "isnull" (.load (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.assign "k" (.binop "iadd" (.load (.local "k")) (.alen (.local "a"))) false), (.ite (.cmp "icmple" (.load (.local "k")) (.const .I "3")) [(.assign "s0" (.load (.local "a")) false)] [(.assign "s0" (.const (.arr .I) "null") false)]), (.assign "a" (.load (.local "s0")) false)]), (.ret (some (.load (.local "k"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullIf#nestedNull([[II)I", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.ite (.nullcmp "isnull" (.load (.local "m"))) [(.ret (some (.unop "ineg" (.load (.local "n")))))] []), (.checkNonnull (.local "m")), (.ite (.cmp "icmpgt" (.alen (.local "m")) (.const .I "0")) [(.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.assign "t1" (.load (.elem (.local "m") (.const .I "0"))) false), (.ite (.nullcmp "notnull" (.load (.local "t1"))) [(.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.assign "t2" (.load (.elem (.local "m") (.const .I "0"))) false), (.checkNonnull (.local "t2")), (.ret (some (.alen (.local "t2"))))] [])] []), (.ret (some (.load (.local "n"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullIf#nullOrEmpty([I)Z", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.block 0 [(.ite (.nullcmp "notnull" (.load (.local "a"))) [(.checkNonnull (.local "a")), (.ite (.cmp "icmpne" (.alen (.local "a")) (.const .I "0")) [(.assign "s0" (.const .I "0") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullIf#takenReturns([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.load (.local "n")) false), (.ite (.nullcmp "isnull" (.load (.local "a"))) [(.ret (some (.const .I "-1")))] []), (.checkNonnull (.local "a")), (.assign "r" (.binop "iadd" (.load (.local "r")) (.alen (.local "a"))) false), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullIf#voidBothArms([IZ)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "s0", ty := (.arr .I) }, { name := "s1", ty := .I }, { name := "s2", ty := .I }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.ite (.nullcmp "isnull" (.load (.local "a"))) [(.ret none)] []), (.assign "s0" (.load (.local "a")) false), (.assign "s1" (.const .I "0") false), (.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [(.assign "s2" (.const .I "2") false)] [(.assign "s2" (.const .I "1") false)]), (.checkNonnull (.local "s0")), (.checkIndex (.local "s0") (.load (.local "s1"))), (.store (.elem (.local "s0") (.load (.local "s1"))) (.load (.local "s2"))), (.ret none)], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullIf#voidEarlyReturn([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ite (.nullcmp "isnull" (.load (.local "a"))) [(.ret none)] []), (.checkNonnull (.local "a")), (.ite (.cmp "icmpgt" (.alen (.local "a")) (.const .I "0")) [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.load (.local "n")))] []), (.ret none)], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullIf#voidLoop([I)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.nullcmp "isnull" (.load (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.load (.local "i"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret none)], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullIf#whileNotNull([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "k", ty := .I }], body := [(.assign "k" (.const .I "0") false), (.loop 0 [(.ite (.nullcmp "isnull" (.load (.local "a"))) [(.brk 0)] []), (.ite (.cmp "icmpge" (.load (.local "k")) (.load (.local "n"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.assign "k" (.binop "iadd" (.load (.local "k")) (.alen (.local "a"))) false), (.ite (.cmp "icmpgt" (.load (.local "k")) (.const .I "5")) [(.assign "a" (.const (.arr .I) "null") false)] [])]), (.ret (some (.load (.local "k"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "c743bc808d8f4d940d9a7a92df04e28d009b3cad1938d196dee00deb83a4bd88"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.NullIf#bothGoOn([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullIf#bothReturn([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullIf#emptyFall([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullIf#emptyTaken([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullIf#fallReturns([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullIf#guardChain([I[I[I)I", [], [(.nonnull 0), (.nonnull 1), (.nonnull 2), (.unshared 0), (.unshared 1), (.unshared 2), (.disjoint 0 1), (.disjoint 0 2), (.disjoint 1 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullIf#loopExitNull([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullIf#nestedNull([[II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullIf#nullOrEmpty([I)Z", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullIf#takenReturns([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullIf#voidBothArms([IZ)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullIf#voidEarlyReturn([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullIf#voidLoop([I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullIf#whileNotNull([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
