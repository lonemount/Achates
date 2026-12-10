import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvDivTwice#constant(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .I "2")), (.checkDivisor (.const .I "3")), (.ret (some (.binop "iadd" (.binop "idiv" (.load (.local "a")) (.const .I "2")) (.binop "irem" (.load (.local "a")) (.const .I "3")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvDivTwice#dropped(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "unused", ty := .I }], body := [(.checkDivisor (.load (.local "b"))), (.assign "unused" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) false), (.ret (some (.const .I "7")))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvDivTwice#guarded(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.block 0 [(.ite (.cmp "icmpne" (.load (.local "b")) (.const .I "0")) [(.checkDivisor (.load (.local "b"))), (.ite (.cmp "icmpgt" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) (.const .I "1")) [(.assign "s0" (.const .I "1") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvDivTwice#mixed(IJI)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "c"))), (.checkDivisor (.conv "i2l" (.load (.local "c")))), (.ret (some (.conv "l2i" (.binop "ladd" (.conv "i2l" (.binop "idiv" (.load (.local "a")) (.load (.local "c")))) (.binop "ldiv" (.load (.local "b")) (.conv "i2l" (.load (.local "c"))))))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvDivTwice#thrice(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.checkDivisor (.load (.local "b"))), (.ret (some (.binop "idiv" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) (.load (.local "b")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvDivTwice#twice(III)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.checkDivisor (.load (.local "b"))), (.ret (some (.binop "iadd" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) (.binop "irem" (.load (.local "c")) (.load (.local "b"))))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvDivTwice#two(IIII)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.checkDivisor (.load (.local "d"))), (.ret (some (.binop "iadd" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) (.binop "idiv" (.load (.local "c")) (.load (.local "d"))))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvDivTwice#twoLong(JJJJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.checkDivisor (.load (.local "d"))), (.ret (some (.binop "lsub" (.binop "ldiv" (.load (.local "a")) (.load (.local "b"))) (.binop "lrem" (.load (.local "c")) (.load (.local "d"))))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvDivTwice#viaCond(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.checkDivisor (.load (.local "b"))), (.ite (.cmp "icmple" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.checkDivisor (.load (.local "b"))), (.assign "s0" (.binop "irem" (.load (.local "a")) (.load (.local "b"))) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "f8631367d9874ac4d355de4c30211305d3ee454fbb56379b029dc739942d8638"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.TvDivTwice#constant(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvDivTwice#dropped(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvDivTwice#guarded(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvDivTwice#mixed(IJI)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvDivTwice#thrice(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvDivTwice#twice(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvDivTwice#two(IIII)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvDivTwice#twoLong(JJJJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvDivTwice#viaCond(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
