import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ArrIndexIncrementKt#chainStore([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "j", ty := .I }, { name := "l3", ty := .I }, { name := "l6", ty := .I }, { name := "l5", ty := (.arr .I) }, { name := "l4", ty := .I }, { name := "l7", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "j" (.const .I "0") false), (.assign "j" (.load (.local "i")) false), (.assign "l3" (.load (.local "j")) false), (.assign "j" (.binop "iadd" (.load (.local "l3")) (.const .I "1")) false), (.assign "l6" (.load (.local "l3")) false), (.assign "l5" (.load (.local "a")) false), (.assign "l3" (.const .I "0") false), (.assign "l4" (.load (.local "j")) false), (.assign "j" (.binop "iadd" (.load (.local "l4")) (.const .I "1")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "l4"))), (.store (.elem (.local "a") (.load (.local "l4"))) (.const .I "7")), (.assign "l7" (.const .I "7") false), (.checkNonnull (.local "l5")), (.checkIndex (.local "l5") (.load (.local "l6"))), (.store (.elem (.local "l5") (.load (.local "l6"))) (.load (.local "l7"))), (.ret (some (.load (.local "j"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ArrIndexIncrementKt#compoundPost([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "j", ty := .I }, { name := "t1", ty := .I }, { name := "l3", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "j" (.load (.local "i")) false), (.assign "t1" (.load (.local "j")) false), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false), (.assign "l3" (.load (.local "t1")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "l3"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "l3")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "j"))), (.assign "t3" (.load (.elem (.local "a") (.load (.local "j")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "l3"))), (.store (.elem (.local "a") (.load (.local "l3"))) (.binop "iadd" (.load (.local "t2")) (.load (.local "t3")))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ArrIndexIncrementKt#fillDecreasing([I)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.assign "i" (.alen (.local "a")) false), (.loop 0 [(.ite (.cmp "icmple" (.load (.local "i")) (.const .I "0")) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "-1")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.load (.local "i")))]), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ArrIndexIncrementKt#fillIncreasing([I)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.assign "t1" (.load (.local "i")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "t1"))), (.store (.elem (.local "a") (.load (.local "t1"))) (.load (.local "i")))]), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ArrIndexIncrementKt#pairProduct([BI)I", params := [{ name := "a", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "j", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "j" (.load (.local "i")) false), (.assign "t1" (.load (.local "j")) false), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "t1"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "t1")))) false), (.assign "t3" (.load (.local "j")) false), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "t3"))), (.assign "t4" (.load (.elem (.local "a") (.load (.local "t3")))) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "t2")) (.load (.local "t4"))) (.load (.local "j")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ArrIndexIncrementKt#pop([II)I", params := [{ name := "st", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "sp", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "p", ty := .I }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "st")), (.assign "p" (.load (.local "sp")) false), (.assign "p" (.binop "iadd" (.load (.local "p")) (.const .I "-1")) false), (.checkNonnull (.local "st")), (.checkIndex (.local "st") (.load (.local "p"))), (.assign "t1" (.load (.elem (.local "st") (.load (.local "p")))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ArrIndexIncrementKt#preSelf([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "j", ty := .I }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "j" (.load (.local "i")) false), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "-1")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "j"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "j")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "j"))), (.store (.elem (.local "a") (.load (.local "j"))) (.load (.local "t1"))), (.ret (some (.load (.local "j"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ArrIndexIncrementKt#push([III)I", params := [{ name := "st", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "sp", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "p", ty := .I }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "st")), (.assign "p" (.load (.local "sp")) false), (.assign "t1" (.load (.local "p")) false), (.assign "p" (.binop "iadd" (.load (.local "p")) (.const .I "1")) false), (.checkNonnull (.local "st")), (.checkIndex (.local "st") (.load (.local "t1"))), (.store (.elem (.local "st") (.load (.local "t1"))) (.load (.local "v"))), (.ret (some (.load (.local "p"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ArrIndexIncrementKt#shiftAll([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.binop "iadd" (.load (.local "i")) (.const .I "1")) (.alen (.local "a"))) [(.brk 0)] []), (.assign "t1" (.load (.local "i")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "t1"))), (.store (.elem (.local "a") (.load (.local "t1"))) (.load (.local "t2")))]), (.ret (some (.load (.local "i"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ArrIndexIncrementKt#shiftOnce([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "j", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "j" (.load (.local "i")) false), (.assign "t1" (.load (.local "j")) false), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "j"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "j")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "t1"))), (.store (.elem (.local "a") (.load (.local "t1"))) (.load (.local "t2"))), (.ret (some (.load (.local "j"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ArrIndexIncrementKt#sumEveryOther([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.assign "t1" (.load (.local "i")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "t1"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "t1")))) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t2"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ArrIndexIncrementKt#widenInc([JI)J", params := [{ name := "a", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "j", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .J }, { name := "t3", ty := .J }], body := [(.checkNonnull (.local "a")), (.assign "j" (.load (.local "i")) false), (.assign "t1" (.load (.local "j")) false), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "t1"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "t1")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "j"))), (.assign "t3" (.load (.elem (.local "a") (.load (.local "j")))) false), (.ret (some (.binop "ladd" (.load (.local "t2")) (.load (.local "t3")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "d49edce91a893262db09b2eb1c66912197a018fff485ed7309372f76ba5153d1"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.ArrIndexIncrementKt#chainStore([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ArrIndexIncrementKt#compoundPost([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ArrIndexIncrementKt#fillDecreasing([I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ArrIndexIncrementKt#fillIncreasing([I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ArrIndexIncrementKt#pairProduct([BI)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ArrIndexIncrementKt#pop([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ArrIndexIncrementKt#preSelf([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ArrIndexIncrementKt#push([III)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ArrIndexIncrementKt#shiftAll([I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ArrIndexIncrementKt#shiftOnce([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ArrIndexIncrementKt#sumEveryOther([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ArrIndexIncrementKt#widenInc([JI)J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
