import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "fuel.FuelPkg#f(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.assign "t1" (.call "fuel.FuelPkg#f(I)I" [(.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "fuel.FuelPkg#loopy(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkDivisor (.const .I "2")), (.ite (.cmp "icmpne" (.binop "irem" (.load (.local "i")) (.const .I "2")) (.const .I "0")) [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "-1")) false)] [(.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "i"))) false)]), (.assign "t1" (.call "fuel.FuelPkg#f(I)I" [(.load (.local "i"))] none)), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t1"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "9e3ad37ecb974c3af89a7bbff5e749f3bce0da000dd46de5852ece3f25eff1e1"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("fuel.FuelPkg#f(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("fuel.FuelPkg#loopy(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
