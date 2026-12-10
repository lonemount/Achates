import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Iinc#imm(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "127")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "128")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "-128")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "-129")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "32767")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "-32768")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "32768")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "-1")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "0")) false), (.ret (some (.load (.local "i"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "789f704688467df358cab8890180fb292fd0ae84f442b138555b2be96d95b811"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Iinc#imm(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
