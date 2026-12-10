import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesFourWordVars#camel(II)I", params := [{ name := "\x75nsafe\x53orry", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "get\x55nsafe", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "isub" (.binop "imul" (.load (.local "\x75nsafe\x53orry")) (.const .I "5")) (.load (.local "get\x55nsafe")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesFourWordVars#div\x53orry(II)I", params := [{ name := "\x73orry", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "\x75nsafe", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "\x75nsafe"))), (.ret (some (.binop "idiv" (.load (.local "\x73orry")) (.load (.local "\x75nsafe")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesFourWordVars#fourParams(IIII)I", params := [{ name := "\x73orry", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "\x75nsafe", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "\x61xiom", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "\x69mplemented_by", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "isub" (.binop "iadd" (.binop "isub" (.load (.local "\x73orry")) (.binop "imul" (.const .I "2") (.load (.local "\x75nsafe")))) (.binop "imul" (.const .I "3") (.load (.local "\x61xiom")))) (.binop "imul" (.const .I "4") (.load (.local "\x69mplemented_by"))))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesFourWordVars#locals(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "\x73orry", ty := .J }, { name := "\x75nsafe", ty := .J }, { name := "\x41xiom", ty := .J }], body := [(.assign "\x73orry" (.binop "lmul" (.load (.local "a")) (.const .J "3")) false), (.assign "\x75nsafe" (.binop "lsub" (.load (.local "b")) (.load (.local "\x73orry"))) false), (.assign "\x41xiom" (.binop "lxor" (.load (.local "\x73orry")) (.load (.local "\x75nsafe"))) false), (.ret (some (.binop "ladd" (.load (.local "\x41xiom")) (.load (.local "a")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesFourWordVars#rem\x41xiom(II)I", params := [{ name := "\x61xiom", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "\x69mplemented_by", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "\x69mplemented_by"))), (.ret (some (.binop "irem" (.load (.local "\x61xiom")) (.load (.local "\x69mplemented_by")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesFourWordVars#upper(II)I", params := [{ name := "\x53ORRY", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "\x55NSAFE", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "\x53ORRY")) (.binop "imul" (.load (.local "\x55NSAFE")) (.const .I "2")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "2e2b005f7e3d08f8280188d22f038461aba1c305e04aed2ee8e62dfe3a75f79e"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.NamesFourWordVars#camel(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesFourWordVars#div\x53orry(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesFourWordVars#fourParams(IIII)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesFourWordVars#locals(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesFourWordVars#rem\x41xiom(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesFourWordVars#upper(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
