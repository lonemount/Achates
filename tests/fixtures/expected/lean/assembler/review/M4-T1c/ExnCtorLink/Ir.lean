import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.ExnCtorLink#noCtor()V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "review.NoStr#<init>(Ljava/lang/String;)V") }, { code := "UNSUPPORTED_INSN", detail := (some "athrow") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.ExnCtorLink#privCtor()V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "review.PrivCtor#<init>()V") }, { code := "UNSUPPORTED_INSN", detail := (some "athrow") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "1e6127d6ffb10a465e92c2b96e2b0bba5dd2d7a34eb8bc0ee0769341b3127bd0"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
