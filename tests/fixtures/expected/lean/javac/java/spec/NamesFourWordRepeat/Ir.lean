import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ixor" (.load (.local "a")) (.const .I "6"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "a")) (.const .I "3"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lmul" (.load (.local "a")) (.const .J "3"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesFourWordRepeat#\x73orry\x73orry(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "a")) (.const .I "2"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "isub" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "a")) (.const .I "1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "5bba043dc259f01de8d1dd10920c26248c20c474fd5ed1b26718c99c916faaa4"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesFourWordRepeat#\x73orry\x73orry(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
