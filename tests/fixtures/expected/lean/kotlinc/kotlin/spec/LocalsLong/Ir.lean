import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsLongKt#chain(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .J }, { name := "d", ty := .J }, { name := "e", ty := .J }], body := [(.assign "c" (.binop "ladd" (.load (.local "a")) (.load (.local "b"))) false), (.assign "d" (.binop "lmul" (.load (.local "c")) (.load (.local "a"))) false), (.assign "e" (.binop "lsub" (.load (.local "d")) (.load (.local "b"))) false), (.ret (some (.binop "lxor" (.load (.local "e")) (.load (.local "c")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsLongKt#five(JJJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "d", ty := .J }, { name := "e", ty := .J }, { name := "f", ty := .J }, { name := "g", ty := .J }, { name := "h", ty := .J }], body := [(.assign "d" (.binop "ladd" (.load (.local "a")) (.load (.local "b"))) false), (.assign "e" (.binop "ladd" (.load (.local "b")) (.load (.local "c"))) false), (.assign "f" (.binop "lmul" (.load (.local "d")) (.load (.local "e"))) false), (.assign "g" (.binop "lsub" (.load (.local "f")) (.load (.local "a"))) false), (.assign "h" (.binop "lxor" (.load (.local "g")) (.load (.local "c"))) false), (.ret (some (.binop "ladd" (.binop "ladd" (.binop "ladd" (.binop "ladd" (.load (.local "h")) (.load (.local "d"))) (.load (.local "e"))) (.load (.local "f"))) (.load (.local "g")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsLongKt#overwrite(JJ)J", params := [{ name := "p", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "q", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "a", ty := .J }, { name := "b", ty := .J }, { name := "t", ty := .J }], body := [(.assign "a" (.load (.local "p")) false), (.assign "b" (.load (.local "q")) false), (.assign "t" (.load (.local "a")) false), (.assign "t" (.binop "ladd" (.load (.local "t")) (.load (.local "b"))) false), (.assign "a" (.binop "lmul" (.load (.local "t")) (.conv "i2l" (.const .I "2"))) false), (.assign "t" (.binop "lsub" (.load (.local "a")) (.load (.local "b"))) false), (.assign "b" (.binop "lxor" (.load (.local "t")) (.load (.local "a"))) false), (.ret (some (.binop "ladd" (.binop "ladd" (.load (.local "a")) (.load (.local "b"))) (.load (.local "t")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "117cb77fa162a1e1ac6e02d122da21afc35165e9304833297c2898baa2858570"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.LocalsLongKt#chain(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsLongKt#five(JJJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsLongKt#overwrite(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
