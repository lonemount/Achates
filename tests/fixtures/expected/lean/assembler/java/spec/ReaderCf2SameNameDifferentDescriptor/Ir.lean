import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ReaderCf2SameNameDifferentDescriptor#f(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "p0")) (.const .I "1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ReaderCf2SameNameDifferentDescriptor#f(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "p0")) (.load (.local "p1")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ReaderCf2SameNameDifferentDescriptor#f(J)J", params := [{ name := "p0", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "p0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "82a8d3cefdf4ada266f5930c2d5c5e631cdce174e07124debbc93458cc182ff8"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ReaderCf2SameNameDifferentDescriptor#f(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ReaderCf2SameNameDifferentDescriptor#f(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ReaderCf2SameNameDifferentDescriptor#f(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
