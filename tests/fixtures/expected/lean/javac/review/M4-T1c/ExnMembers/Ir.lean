import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.ExnMembers#cov()V" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lreview/ExnMembers$Cov;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "review.ExnMembers$Cov#<init>()V") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.ExnMembers#def()V", params := [], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.throw "review.ExnMembers$Def")], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.ExnMembers#inner()V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "review.ExnMembers$Inner#<init>()V") }, { code := "UNSUPPORTED_INSN", detail := (some "athrow") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.ExnMembers#m()I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lreview/ExnMembers;") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.ExnMembers#make()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "1")))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.ExnMembers#thrown()V", params := [], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.throw "review.ExnMembers")], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := [{ name := "review.ExnMembers", kind := "class", super := "java.lang.RuntimeException", fields := [], «sealed» := none }, { name := "review.ExnMembers$Def", kind := "class", super := "java.lang.RuntimeException", fields := [], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "8499ec6a22ca9fdbc8657dbff28a0fb1cb839641f0771b4ee4e44465571eb2e0"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.ExnMembers#def()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.ExnMembers#make()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.ExnMembers#thrown()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
