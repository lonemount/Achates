import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtWhenIntKt#classify(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.switch (.load (.local "x")) [(["0"], [(.assign "s0" (.const .I "100") false)]), (["1"], [(.assign "s0" (.const .I "101") false)]), (["2"], [(.assign "s0" (.const .I "102") false)]), (["3", "4"], [(.assign "s0" (.const .I "103") false)])] [(.assign "s0" (.const .I "-1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtWhenIntKt#daysIn(I)I", params := [{ name := "month", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.switch (.load (.local "month")) [(["1", "3", "5", "7", "8", "10", "12"], [(.assign "s0" (.const .I "31") false)]), (["2"], [(.assign "s0" (.const .I "28") false)]), (["4", "6", "9", "11"], [(.assign "s0" (.const .I "30") false)])] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtWhenIntKt#longKey(I)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .J }], body := [(.switch (.load (.local "x")) [(["0"], [(.assign "s0" (.const .J "1") false)]), (["1"], [(.assign "s0" (.const .J "4294967296") false)]), (["2"], [(.assign "s0" (.const .J "-1") false)])] [(.assign "s0" (.const .J "-9223372036854775808") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtWhenIntKt#nameOf(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.const .I "0") false), (.switch (.load (.local "x")) [(["1"], [(.assign "r" (.const .I "11") false)]), (["2"], [(.assign "r" (.const .I "22") false)]), (["3"], [(.assign "r" (.const .I "33") false)])] []), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtWhenIntKt#negKey(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.switch (.load (.local "x")) [(["-2"], [(.assign "s0" (.const .I "5") false)]), (["-1"], [(.assign "s0" (.const .I "4") false)]), (["0"], [(.assign "s0" (.const .I "3") false)]), (["1"], [(.assign "s0" (.const .I "2") false)])] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtWhenIntKt#scale(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "k", ty := .I }], body := [(.switch (.load (.local "x")) [(["1"], [(.assign "s0" (.const .I "10") false)]), (["2"], [(.assign "s0" (.const .I "20") false)]), (["4"], [(.assign "s0" (.const .I "40") false)])] [(.assign "s0" (.const .I "1") false)]), (.assign "k" (.load (.local "s0")) false), (.ret (some (.binop "imul" (.load (.local "x")) (.load (.local "k")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtWhenIntKt#sparseKey(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.switch (.load (.local "x")) [(["-100000"], [(.assign "s0" (.const .I "1") false)]), (["7"], [(.assign "s0" (.const .I "2") false)]), (["1000000"], [(.assign "s0" (.const .I "3") false)]), (["2147483647"], [(.assign "s0" (.const .I "4") false)])] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtWhenIntKt#whenInLoop(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "s0", ty := .I }, { name := "s1", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkDivisor (.const .I "5")), (.assign "s0" (.load (.local "s")) false), (.switch (.binop "irem" (.load (.local "i")) (.const .I "5")) [(["0"], [(.assign "s1" (.const .I "1") false)]), (["1", "2"], [(.assign "s1" (.const .I "10") false)]), (["3"], [(.assign "s1" (.const .I "100") false)])] [(.assign "s1" (.const .I "1000") false)]), (.assign "s" (.binop "iadd" (.load (.local "s0")) (.load (.local "s1"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "818ec63867e6683a214c1e42bdaa85d24b3cb5eb71767adbe1091bfa8a7cd80b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.KtWhenIntKt#classify(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtWhenIntKt#daysIn(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtWhenIntKt#longKey(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtWhenIntKt#nameOf(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtWhenIntKt#negKey(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtWhenIntKt#scale(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtWhenIntKt#sparseKey(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtWhenIntKt#whenInLoop(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
