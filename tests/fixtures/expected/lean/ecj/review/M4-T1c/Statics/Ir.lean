import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Cell#<init>()V", params := [{ name := "this", ty := (.cls "review.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Statics#notDerived(Lreview/Cell;)V" [{ code := "MUTABLE_STATIC", detail := none }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Statics#viaCast(Z)V" [{ code := "MUTABLE_STATIC", detail := none }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Statics#writes(ZLreview/Cell;)V" [{ code := "MUTABLE_STATIC", detail := none }, { code := "MUTABLE_STATIC", detail := none }, { code := "MUTABLE_STATIC", detail := none }, { code := "MUTABLE_STATIC", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := [{ name := "review.Cell", kind := "class", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "next", ty := (.cls "review.Cell"), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "00c1425cbe73fbc1efc9746d70430208fc8f7e2bab6435939f9016de9c865e0e"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
