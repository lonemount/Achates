import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "jp1.Jp1Pkg#f(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.ite (.cmp "icmple" (.load (.local "x")) (.const .I "2")) [(.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "3")) false)] [(.assign "x" (.binop "isub" (.load (.local "x")) (.const .I "1")) false)]), (.checkDivisor (.const .I "5")), (.ite (.cmp "icmpeq" (.binop "irem" (.load (.local "x")) (.const .I "5")) (.const .I "0")) [(.assign "t1" (.call "jp1.Jp1Pkg#g(I)I" [(.load (.local "x"))] none)), (.assign "x" (.load (.local "t1")) false)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "jp1.Jp1Pkg#g(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "x")) (.const .I "20")) [(.ret (some (.binop "iadd" (.load (.local "x")) (.const .I "1"))))] []), (.assign "t1" (.call "jp1.Jp1Pkg#f(II)I" [(.const .I "1"), (.binop "isub" (.load (.local "x")) (.const .I "7"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "76ce0c91ab563c3b9d7db850c43d161c6f1ccd18782c5607a18aff3a3a5b8258"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("jp1.Jp1Pkg#f(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("jp1.Jp1Pkg#g(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
