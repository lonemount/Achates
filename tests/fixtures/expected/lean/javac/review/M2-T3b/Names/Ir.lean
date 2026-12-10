import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Names#f(IIIIIIIII)I", params := [{ name := "jp1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "tag1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "ret1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "sel1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "fuel", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "q1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "r1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "jp2", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.block 0 [(.loop 1 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "jp1"))) [(.brk 1)] []), (.checkDivisor (.const .I "3")), (.switch (.binop "irem" (.binop "iadd" (.load (.local "i")) (.load (.local "tag1"))) (.const .I "3")) [(["0"], [(.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "ret1"))) false)]), (["1"], [(.checkDivisor (.binop "iadd" (.load (.local "r1")) (.const .I "1"))), (.assign "s" (.binop "iadd" (.load (.local "s")) (.binop "idiv" (.load (.local "q1")) (.binop "iadd" (.load (.local "r1")) (.const .I "1")))) false)])] [(.assign "t1" (.call "rv.Names#f(IIIIIIIII)I" [(.binop "isub" (.load (.local "i")) (.const .I "1")), (.const .I "0"), (.const .I "0"), (.const .I "0"), (.const .I "0"), (.const .I "1"), (.const .I "1"), (.const .I "0"), (.const .I "0")] none)), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t1"))) false)]), (.ite (.cmp "icmple" (.load (.local "s")) (.load (.local "sel1"))) [(.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "b1"))) false)] [(.assign "s" (.binop "isub" (.load (.local "s")) (.load (.local "fuel"))) false)]), (.ite (.cmp "icmpgt" (.load (.local "s")) (.const .I "100")) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))]), (.ret (some (.binop "iadd" (.load (.local "s")) (.load (.local "jp2")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Names#g(I)Z", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "x")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Names#h(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b1", ty := .I }, { name := "fuel", ty := .I }, { name := "tag1", ty := .I }, { name := "t1", ty := .I }, { name := "t1_1", ty := .I }], body := [(.assign "b1" (.const .I "0") false), (.assign "fuel" (.load (.local "n")) false), (.assign "tag1" (.const .I "0") false), (.assign "t1" (.const .I "2") false), (.loop 0 [(.ite (.cmp "icmple" (.load (.local "fuel")) (.const .I "0")) [(.brk 0)] []), (.assign "t1_1" (.call "rv.Names#g(I)Z" [(.load (.local "fuel"))] none)), (.ite (.cmp "icmpne" (.load (.local "t1_1")) (.const .I "0")) [(.assign "b1" (.binop "iadd" (.load (.local "b1")) (.const .I "1")) false)] []), (.assign "fuel" (.binop "iadd" (.load (.local "fuel")) (.const .I "-1")) false), (.assign "tag1" (.binop "iadd" (.load (.local "tag1")) (.binop "imul" (.load (.local "b1")) (.load (.local "t1")))) false)]), (.ret (some (.load (.local "tag1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Names#join1(III)I", params := [{ name := "loop0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "outline0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "join2", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "jp1", ty := .I }, { name := "sel1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "jp1" (.load (.local "loop0")) false), (.assign "sel1" (.const .I "0") false), (.block 0 [(.loop 1 [(.ite (.cmp "icmpge" (.load (.local "sel1")) (.load (.local "outline0"))) [(.brk 1)] []), (.checkDivisor (.const .I "2")), (.ite (.cmp "icmpne" (.binop "irem" (.load (.local "sel1")) (.const .I "2")) (.const .I "0")) [(.assign "jp1" (.binop "iadd" (.load (.local "jp1")) (.const .I "-1")) false)] [(.assign "jp1" (.binop "iadd" (.load (.local "jp1")) (.load (.local "join2"))) false)]), (.block 2 [(.checkDivisor (.const .I "4")), (.switch (.binop "irem" (.load (.local "jp1")) (.const .I "4")) [(["0"], [(.assign "jp1" (.binop "iadd" (.load (.local "jp1")) (.const .I "3")) false)]), (["1"], [(.brk 2)])] [(.assign "jp1" (.binop "imul" (.load (.local "jp1")) (.const .I "2")) false)]), (.ite (.cmp "icmpgt" (.load (.local "jp1")) (.const .I "60")) [(.brk 0)] [])]), (.assign "sel1" (.binop "iadd" (.load (.local "sel1")) (.const .I "1")) false)]), (.ret (some (.load (.local "jp1"))))]), (.assign "t1" (.call "rv.Names#join1(III)I" [(.binop "isub" (.load (.local "loop0")) (.const .I "1")), (.binop "isub" (.load (.local "outline0")) (.const .I "1")), (.load (.local "join2"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Names#ret1(II)I", params := [{ name := "ret1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "ret2", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "q1", ty := .I }, { name := "r2", ty := .I }], body := [(.ite (.cmp "icmpne" (.load (.local "ret2")) (.const .I "0")) [(.assign "s0" (.load (.local "ret2")) false)] [(.assign "s0" (.const .I "1") false)]), (.assign "q1" (.load (.local "s0")) false), (.checkDivisor (.load (.local "q1"))), (.assign "r2" (.binop "idiv" (.load (.local "ret1")) (.load (.local "q1"))) false), (.checkDivisor (.load (.local "q1"))), (.ret (some (.binop "iadd" (.load (.local "r2")) (.binop "irem" (.load (.local "ret1")) (.load (.local "q1"))))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "592062456da1d1e079cec8524f2befbcd2c27efbac3f3835725f33261cb1d01f"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("rv.Names#f(IIIIIIIII)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Names#g(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Names#h(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Names#join1(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Names#ret1(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
