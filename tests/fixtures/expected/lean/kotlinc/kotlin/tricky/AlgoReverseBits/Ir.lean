import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoReverseBitsKt#palindrome(I)Z", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t1" (.call "tricky.AlgoReverseBitsKt#reverseLoop(I)I" [(.load (.local "x"))] none)), (.ite (.cmp "icmpne" (.load (.local "t1")) (.load (.local "x"))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoReverseBitsKt#reverseLong(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "y", ty := .J }, { name := "r", ty := .J }, { name := "i", ty := .I }], body := [(.assign "y" (.load (.local "x")) false), (.assign "r" (.const .J "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "64")) [(.brk 0)] []), (.assign "r" (.binop "lor" (.binop "lshl" (.load (.local "r")) (.const .I "1")) (.binop "land" (.load (.local "y")) (.const .J "1"))) false), (.assign "y" (.binop "lushr" (.load (.local "y")) (.const .I "1")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoReverseBitsKt#reverseLoop(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "y", ty := .I }, { name := "r", ty := .I }, { name := "i", ty := .I }], body := [(.assign "y" (.load (.local "x")) false), (.assign "r" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "32")) [(.brk 0)] []), (.assign "r" (.binop "ior" (.binop "ishl" (.load (.local "r")) (.const .I "1")) (.binop "iand" (.load (.local "y")) (.const .I "1"))) false), (.assign "y" (.binop "iushr" (.load (.local "y")) (.const .I "1")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoReverseBitsKt#reverseMasks(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "y", ty := .I }], body := [(.assign "y" (.load (.local "x")) false), (.assign "y" (.binop "ior" (.binop "iand" (.binop "iushr" (.load (.local "y")) (.const .I "1")) (.const .I "1431655765")) (.binop "ishl" (.binop "iand" (.load (.local "y")) (.const .I "1431655765")) (.const .I "1"))) false), (.assign "y" (.binop "ior" (.binop "iand" (.binop "iushr" (.load (.local "y")) (.const .I "2")) (.const .I "858993459")) (.binop "ishl" (.binop "iand" (.load (.local "y")) (.const .I "858993459")) (.const .I "2"))) false), (.assign "y" (.binop "ior" (.binop "iand" (.binop "iushr" (.load (.local "y")) (.const .I "4")) (.const .I "252645135")) (.binop "ishl" (.binop "iand" (.load (.local "y")) (.const .I "252645135")) (.const .I "4"))) false), (.assign "y" (.binop "ior" (.binop "iand" (.binop "iushr" (.load (.local "y")) (.const .I "8")) (.const .I "16711935")) (.binop "ishl" (.binop "iand" (.load (.local "y")) (.const .I "16711935")) (.const .I "8"))) false), (.ret (some (.binop "ior" (.binop "iushr" (.load (.local "y")) (.const .I "16")) (.binop "ishl" (.load (.local "y")) (.const .I "16")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "526bdf20d31d8dc329a378024dc414bccc6a72040bab6226c8b330d4b9122222"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.AlgoReverseBitsKt#palindrome(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoReverseBitsKt#reverseLong(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoReverseBitsKt#reverseLoop(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoReverseBitsKt#reverseMasks(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
