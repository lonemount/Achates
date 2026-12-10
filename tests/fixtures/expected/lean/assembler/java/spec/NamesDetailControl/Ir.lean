import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.NamesDetailControl#callLetter()I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.Gone#mé()I") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.NamesDetailControl#callNel()I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.Gone#m�()I") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.NamesDetailControl#callNelInClass()I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.Go�ne#m()I") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.NamesDetailControl#callTwoControls()I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.Gone#m�()I") }, { code := "UNKNOWN_EXTERNAL", detail := (some "spec.Gone#m�()I") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "7972068f243e46f832cdefa9ff49def5228848d2634f2df8084371b0d560c1e5"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
