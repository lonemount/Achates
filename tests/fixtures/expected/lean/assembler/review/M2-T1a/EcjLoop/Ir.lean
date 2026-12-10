import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjLoop#bottomTest(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "l1", ty := .I }], body := [(.assign "l1" (.const .I "0") false), (.loop 0 [(.assign "l1" (.binop "iadd" (.load (.local "l1")) (.const .I "1")) false), (.ite (.cmp "icmpeq" (.load (.local "l1")) (.const .I "7")) [(.brk 0)] []), (.ite (.cmp "icmpge" (.load (.local "l1")) (.load (.local "p0"))) [(.brk 0)] [])]), (.ret (some (.load (.local "l1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjLoop#ecjWhile(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "l1", ty := .I }, { name := "l2", ty := .I }], body := [(.assign "l1" (.const .I "0") false), (.assign "l2" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "l2")) (.load (.local "p0"))) [(.brk 0)] []), (.assign "l1" (.binop "iadd" (.load (.local "l1")) (.load (.local "l2"))) false), (.assign "l2" (.binop "iadd" (.load (.local "l2")) (.const .I "1")) false)]), (.ret (some (.load (.local "l1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjLoop#headerFirst(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.loop 0 [(.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false), (.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.brk 0)] [])]), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjLoop#twoBackEdges(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "l1", ty := .I }], body := [(.assign "l1" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.brk 0)] []), (.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false), (.checkDivisor (.const .I "2")), (.ite (.cmp "icmpeq" (.binop "irem" (.load (.local "p0")) (.const .I "2")) (.const .I "0")) [(.assign "l1" (.binop "iadd" (.load (.local "l1")) (.const .I "1")) false)] [])]), (.ret (some (.load (.local "l1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.EcjLoop#zHeader(ZI)Z", params := [{ name := "p0", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "p0_1", ty := .I }], body := [(.assign "p0_1" (.conv "ofBool" (.load (.local "p0"))) false), (.loop 0 [(.assign "p0_1" (.binop "ixor" (.load (.local "p0_1")) (.const .I "1")) false), (.assign "p1" (.binop "iadd" (.load (.local "p1")) (.const .I "-1")) false), (.ite (.cmp "icmple" (.load (.local "p1")) (.const .I "0")) [(.brk 0)] [])]), (.ret (some (.conv "toBool" (.load (.local "p0_1")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "5b1ce378aa89b32a8397031a704725a6de99990f6d5e3ff4c3bdca5fc37de595"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.EcjLoop#bottomTest(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjLoop#ecjWhile(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjLoop#headerFirst(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjLoop#twoBackEdges(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.EcjLoop#zHeader(ZI)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
