import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "t" (.const .I "0") false), (.switch (.binop "iand" (.load (.local "i")) (.const .I "3")) [(["0"], [(.assign "t" (.const .I "5") false)]), (["1"], [(.assign "t" (.const .I "7") false)]), (["2"], [(.assign "t" (.const .I "11") false)])] [(.assign "t" (.const .I "1") false)]), (.assign "s" (.binop "iadd" (.load (.local "s")) (.binop "imul" (.load (.local "t")) (.binop "iadd" (.load (.local "i")) (.const .I "1")))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "j", ty := .I }, { name := "k", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "j" (.const .I "0") false), (.loop 1 [(.ite (.cmp "icmpge" (.load (.local "j")) (.load (.local "m"))) [(.brk 1)] []), (.assign "k" (.const .I "0") false), (.loop 2 [(.ite (.cmp "icmpge" (.load (.local "k")) (.const .I "20")) [(.brk 2)] []), (.ite (.cmp "icmpeq" (.load (.local "k")) (.load (.local "i"))) [(.brk 2)] []), (.ite (.cmp "icmpeq" (.load (.local "k")) (.binop "iadd" (.load (.local "j")) (.const .I "3"))) [(.brk 2)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "1")) false), (.assign "k" (.binop "iadd" (.load (.local "k")) (.const .I "1")) false)]), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "10")) false), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)]), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "1000")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "j", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "j" (.const .I "0") false), (.loop 1 [(.ite (.cmp "icmpge" (.load (.local "j")) (.load (.local "m"))) [(.brk 1)] []), (.ite (.cmp "icmpeq" (.load (.local "j")) (.const .I "5")) [(.brk 1)] []), (.ite (.cmp "icmpeq" (.binop "iadd" (.load (.local "i")) (.load (.local "j"))) (.const .I "7")) [(.brk 1)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "1")) false), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)]), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "100")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "j", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "j" (.const .I "0") false), (.loop 1 [(.ite (.cmp "icmpge" (.load (.local "j")) (.load (.local "m"))) [(.brk 1)] []), (.ite (.cmp "icmpeq" (.binop "imul" (.load (.local "i")) (.load (.local "j"))) (.const .I "12")) [(.brk 1)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "j"))) false), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)]), (.assign "s" (.binop "iadd" (.binop "imul" (.load (.local "s")) (.const .I "2")) (.load (.local "j"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.NestedLoopsTwoBreaksKt#twoInts(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a", ty := .I }, { name := "b", ty := .I }, { name := "i", ty := .I }], body := [(.assign "a" (.const .I "1") false), (.assign "b" (.const .I "100") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "a" (.binop "iadd" (.load (.local "a")) (.load (.local "i"))) false), (.assign "b" (.binop "iadd" (.load (.local "b")) (.const .I "-2")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.binop "isub" (.binop "imul" (.load (.local "a")) (.const .I "3")) (.load (.local "b")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I", params := [{ name := "a0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a", ty := .I }, { name := "b", ty := .I }, { name := "i", ty := .I }], body := [(.assign "a" (.load (.local "a0")) false), (.assign "b" (.load (.local "b0")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "a" (.binop "iadd" (.binop "imul" (.load (.local "a")) (.const .I "3")) (.const .I "1")) false), (.assign "b" (.binop "isub" (.load (.local "b")) (.load (.local "a"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.binop "isub" (.binop "imul" (.load (.local "a")) (.const .I "5")) (.load (.local "b")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "a", ty := .J }, { name := "b", ty := .J }, { name := "i", ty := .I }], body := [(.assign "a" (.const .J "5") false), (.assign "b" (.const .J "1099511627776") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "a" (.binop "ladd" (.load (.local "a")) (.binop "lmul" (.conv "i2l" (.load (.local "i"))) (.conv "i2l" (.load (.local "i"))))) false), (.assign "b" (.binop "lxor" (.load (.local "b")) (.load (.local "a"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.binop "lsub" (.binop "lmul" (.load (.local "a")) (.const .J "3")) (.load (.local "b")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J", params := [{ name := "a0", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b0", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "a", ty := .J }, { name := "b", ty := .J }, { name := "i", ty := .I }], body := [(.assign "a" (.load (.local "a0")) false), (.assign "b" (.load (.local "b0")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "a" (.binop "ladd" (.binop "lmul" (.load (.local "a")) (.const .J "3")) (.const .J "1")) false), (.assign "b" (.binop "lsub" (.load (.local "b")) (.load (.local "a"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.binop "lsub" (.binop "lmul" (.load (.local "a")) (.const .J "5")) (.load (.local "b")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.assign "t" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkDivisor (.const .I "3")), (.switch (.binop "irem" (.load (.local "i")) (.const .I "3")) [(["0"], [(.assign "t" (.binop "iadd" (.load (.local "t")) (.const .I "2")) false)]), (["1"], [(.assign "t" (.binop "imul" (.load (.local "t")) (.const .I "3")) false)])] [(.assign "t" (.unop "ineg" (.load (.local "t"))) false)]), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "54c28727a4cf558276d7aa135cc71465f8ca66708070988104d187ec048bbd32"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.NestedLoopsTwoBreaksKt#twoInts(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
