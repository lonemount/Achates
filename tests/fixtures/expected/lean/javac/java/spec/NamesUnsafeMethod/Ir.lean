import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Names\x55nsafeMethod#\x55NSAFE(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshl" (.load (.local "a")) (.const .I "3"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Names\x55nsafeMethod#\x55nsafe(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ixor" (.load (.local "a")) (.const .I "42"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Names\x55nsafeMethod#get\x55nsafe(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "isub" (.load (.local "a")) (.const .I "9"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Names\x55nsafeMethod#is\x55nsafe(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "idiv" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "irem" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Names\x55nsafeMethod#\x75nsafe(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "a")) (.const .I "3"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.unop "ineg" (.load (.local "a")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "5b262791d8fff3a80c8fb57380dbd10ba2b19cd5a00b09ca28dbc31b79a4b1d5"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.Names\x55nsafeMethod#\x55NSAFE(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Names\x55nsafeMethod#\x55nsafe(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Names\x55nsafeMethod#get\x55nsafe(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Names\x55nsafeMethod#is\x55nsafe(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Names\x55nsafeMethod#\x75nsafe(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
