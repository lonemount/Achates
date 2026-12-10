import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "other.Open#pkg(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "p0")) (.const .I "13"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "other.Open#priv(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "p0")) (.const .I "19"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "other.Open#prot(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "p0")) (.const .I "17"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "other.Open#pub(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "p0")) (.const .I "23"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Link#absent(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "review.Nowhere#f(I)I") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Link#farPkg(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "other.Open#pkg(I)I") }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Link#farPriv(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "other.Open#priv(I)I") }])

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Link#farProt(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "other.Open#prot(I)I") }])

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Link#farPub(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "other.Open#pub(I)I" [(.load (.local "p0"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Link#inherited(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "review.Sub#base(I)I") }])

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Link#instanceAsStatic(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "review.Other#inst(I)I") }])

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Link#otherPkg(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.Other#pkg(I)I" [(.load (.local "p0"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Link#otherPriv(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "review.Other#priv(I)I") }])

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Link#otherProt(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.Other#prot(I)I" [(.load (.local "p0"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Link#otherPub(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.Other#pub(I)I" [(.load (.local "p0"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Link#ownPkg(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.Link#pkg(I)I" [(.load (.local "p0"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Link#ownPrivate(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.Link#secret(I)I" [(.load (.local "p0"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Link#pkg(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "p0")) (.const .I "11"))))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Link#secret(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "p0")) (.const .I "7"))))], outlines := [] })

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Other#pkg(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "p0")) (.const .I "3"))))], outlines := [] })

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Other#priv(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "p0")) (.const .I "1"))))], outlines := [] })

def «#method21» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Other#prot(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "p0")) (.const .I "2"))))], outlines := [] })

def «#method22» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Other#pub(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "p0")) (.const .I "4"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20», «#method21», «#method22»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "b10ae130a9d112a4a343b595c784f96ec06b8ba557043165aa19472612faa1cc"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("other.Open#pkg(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("other.Open#priv(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("other.Open#prot(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("other.Open#pub(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Link#farPub(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Link#otherPkg(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Link#otherProt(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Link#otherPub(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Link#ownPkg(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Link#ownPrivate(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Link#pkg(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Link#secret(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Other#pkg(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Other#priv(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Other#prot(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Other#pub(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
