import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsLong#chain(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .J }, { name := "d", ty := .J }, { name := "e", ty := .J }], body := [(.assign "c" (.binop "ladd" (.load (.local "a")) (.load (.local "b"))) false), (.assign "d" (.binop "lmul" (.load (.local "c")) (.load (.local "a"))) false), (.assign "e" (.binop "lsub" (.load (.local "d")) (.load (.local "b"))) false), (.ret (some (.binop "lxor" (.load (.local "e")) (.load (.local "c")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsLong#five(JJJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "d", ty := .J }, { name := "e", ty := .J }, { name := "f", ty := .J }, { name := "g", ty := .J }, { name := "h", ty := .J }], body := [(.assign "d" (.binop "ladd" (.load (.local "a")) (.load (.local "b"))) false), (.assign "e" (.binop "ladd" (.load (.local "b")) (.load (.local "c"))) false), (.assign "f" (.binop "lmul" (.load (.local "d")) (.load (.local "e"))) false), (.assign "g" (.binop "lsub" (.load (.local "f")) (.load (.local "a"))) false), (.assign "h" (.binop "lxor" (.load (.local "g")) (.load (.local "c"))) false), (.ret (some (.binop "ladd" (.binop "ladd" (.binop "ladd" (.binop "ladd" (.load (.local "h")) (.load (.local "d"))) (.load (.local "e"))) (.load (.local "f"))) (.load (.local "g")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsLong#overwrite(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t", ty := .J }], body := [(.assign "t" (.load (.local "a")) false), (.assign "t" (.binop "ladd" (.load (.local "t")) (.load (.local "b"))) false), (.assign "a" (.binop "lmul" (.load (.local "t")) (.const .J "2")) false), (.assign "t" (.binop "lsub" (.load (.local "a")) (.load (.local "b"))) false), (.assign "b" (.binop "lxor" (.load (.local "t")) (.load (.local "a"))) false), (.ret (some (.binop "ladd" (.binop "ladd" (.load (.local "a")) (.load (.local "b"))) (.load (.local "t")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "a3cb3d1e4c7944836ad9741a1ecd742335a826656aa6c2dc44ab2bd81e77402d"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.LocalsLong#chain(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsLong#five(JJJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsLong#overwrite(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
