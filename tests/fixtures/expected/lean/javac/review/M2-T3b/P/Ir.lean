import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "p.P#f(III)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "P", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "f", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "s" (.load (.local "f")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "p"))) [(.brk 0)] []), (.ite (.cmp "icmple" (.load (.local "i")) (.load (.local "P"))) [(.assign "s" (.binop "imul" (.load (.local "s")) (.const .I "2")) false)] [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "1")) false)]), (.ite (.cmp "icmpgt" (.load (.local "s")) (.const .I "40")) [(.assign "t1" (.call "p.P#f(III)I" [(.binop "isub" (.load (.local "p")) (.const .I "1")), (.load (.local "P")), (.binop "isub" (.load (.local "s")) (.const .I "40"))] none)), (.assign "s" (.load (.local "t1")) false)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "p.P#g(I)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "q", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "q" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "q")) (.load (.local "p"))) [(.brk 0)] []), (.assign "t1" (.call "p.P#loop0(I)I" [(.load (.local "q"))] none)), (.assign "q" (.binop "iadd" (.load (.local "q")) (.load (.local "t1"))) false)]), (.ret (some (.load (.local "q"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "p.P#loop0(I)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "p")) (.const .I "1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "ab437bfbd505bb79c6d70f661ad7f26457a964ff68c7177d45922af612506a67"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("p.P#f(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("p.P#g(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("p.P#loop0(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
