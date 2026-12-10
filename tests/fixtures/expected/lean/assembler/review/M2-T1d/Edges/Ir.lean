import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Edges#deepEntry(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "s1", ty := .I }], body := [(.assign "s0" (.load (.local "p0")) false), (.block 0 [(.loop 1 [(.assign "t1" (.load (.local "s0")) false), (.assign "t2" (.load (.local "s0")) false), (.assign "s0" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.load (.local "s0"))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))) false), (.assign "s1" (.load (.local "t1")) false), (.ite (.cmp "icmpeq" (.load (.local "t2")) (.load (.local "p0"))) [(.brk 0)] []), (.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false), (.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.brk 1)] [])]), (.assign "s1" (.load (.local "p0")) false)]), (.ret (some (.load (.local "s1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Edges#deepOperand(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "t1", ty := .I }, { name := "s1", ty := .I }], body := [(.assign "s0" (.load (.local "p0")) false), (.block 0 [(.loop 1 [(.assign "t1" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.load (.local "s0"))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))) false), (.assign "s1" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.load (.local "s0"))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))) false), (.ite (.cmp "icmpeq" (.load (.local "t1")) (.const .I "0")) [(.brk 0)] []), (.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false), (.assign "s0" (.load (.local "s1")) false), (.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.brk 1)] [])]), (.assign "s1" (.load (.local "p0")) false)]), (.ret (some (.load (.local "s1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Edges#selfBranch(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.assign "s0" (.load (.local "p0")) false), (.loop 0 [(.ite (.cmp "icmpne" (.load (.local "s0")) (.const .I "0")) [(.brk 0)] [])]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "8c6104a4db417333616092848260014842a997703f4384365f83b104b9b4103e"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Edges#deepEntry(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Edges#deepOperand(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Edges#selfBranch(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
