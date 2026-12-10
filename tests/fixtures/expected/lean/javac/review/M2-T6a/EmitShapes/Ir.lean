import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EmitShapes#anyOdd(I)Z", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.block 0 [(.loop 1 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 1)] []), (.ite (.cmp "icmpeq" (.binop "iand" (.load (.local "i")) (.const .I "1")) (.const .I "1")) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.conv "toBool" (.const .I "0"))))]), (.ret (some (.conv "toBool" (.const .I "1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EmitShapes#bareRepeat(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.ite (.cmp "icmpne" (.binop "iand" (.load (.local "i")) (.const .I "1")) (.const .I "0")) [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "-1")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)] [(.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "i"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)])]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EmitShapes#divOrder(III)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "q", ty := .I }, { name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.checkDivisor (.load (.local "b"))), (.assign "q" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) false), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkDivisor (.binop "iadd" (.load (.local "b")) (.const .I "1"))), (.assign "s" (.binop "iadd" (.load (.local "s")) (.binop "idiv" (.load (.local "i")) (.binop "iadd" (.load (.local "b")) (.const .I "1")))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.binop "iadd" (.load (.local "s")) (.load (.local "q")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EmitShapes#dummyLong(I)J", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "acc", ty := .J }, { name := "i", ty := .I }], body := [(.assign "acc" (.const .J "1") false), (.assign "i" (.const .I "0") false), (.block 0 [(.loop 1 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 1)] []), (.ite (.cmp "icmpeq" (.load (.local "i")) (.const .I "7")) [(.brk 0)] []), (.assign "acc" (.binop "lmul" (.load (.local "acc")) (.const .J "3")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "acc"))))]), (.ret (some (.const .J "7")))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EmitShapes#nestedRet(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "j", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.block 0 [(.loop 1 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 1)] []), (.assign "j" (.const .I "0") false), (.loop 2 [(.ite (.cmp "icmpge" (.load (.local "j")) (.load (.local "m"))) [(.brk 2)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.binop "imul" (.load (.local "i")) (.load (.local "j")))) false), (.ite (.cmp "icmpgt" (.load (.local "s")) (.const .I "200")) [(.brk 0)] []), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)]), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "10")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))]), (.ret (some (.binop "iadd" (.load (.local "s")) (.const .I "1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EmitShapes#recUnit(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "t1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.ite (.cmp "icmple" (.load (.local "n")) (.const .I "5")) [(.assign "s" (.const .I "2") false)] [(.assign "s" (.const .I "1") false)]), (.assign "t1" (.call "review.EmitShapes#recUnit(I)I" [(.const .I "0")] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EmitShapes#review(II)I", params := [{ name := "review", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.ret (some (.load (.local "review"))))] []), (.assign "t1" (.call "review.EmitShapes#review(II)I" [(.binop "iadd" (.load (.local "review")) (.load (.local "n"))), (.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EmitShapes#seven()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "3")) [(.brk 0)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "2")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.binop "iadd" (.load (.local "s")) (.const .I "1"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EmitShapes#switchExits(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.block 0 [(.loop 1 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 1)] []), (.block 2 [(.checkDivisor (.const .I "4")), (.switch (.binop "irem" (.load (.local "i")) (.const .I "4")) [(["0"], [(.brk 2)]), (["1"], [(.ite (.cmp "icmpgt" (.load (.local "s")) (.const .I "50")) [(.brk 0)] [])]), (["2"], [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "2")) false)])] [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "1")) false)]), (.assign "s" (.binop "imul" (.load (.local "s")) (.const .I "3")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EmitShapes#useSeven(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.call "review.EmitShapes#seven()I" [] none), (.assign "t1" (.call "review.EmitShapes#seven()I" [] none)), (.assign "s" (.binop "iadd" (.load (.local "s")) (.binop "iadd" (.load (.local "t1")) (.load (.local "i")))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EmitShapes#zLoop(ZI)I", params := [{ name := "f", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "f_1", ty := .I }, { name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "f_1" (.conv "ofBool" (.load (.local "f"))) false), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.ite (.cmp "icmpeq" (.load (.local "f_1")) (.const .I "0")) [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "3")) false)] [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "2")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "8ba74ddc0071935158bf1fbc8a6377198be4ca0142c63b4869bb524f8200e3ee"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.EmitShapes#anyOdd(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EmitShapes#bareRepeat(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EmitShapes#divOrder(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EmitShapes#dummyLong(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EmitShapes#nestedRet(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EmitShapes#recUnit(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EmitShapes#review(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EmitShapes#seven()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EmitShapes#switchExits(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EmitShapes#useSeven(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EmitShapes#zLoop(ZI)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
