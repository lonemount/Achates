import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.AllStaticNew#make(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.AllStaticNewT") }, { name := "l1", ty := (.cls "spec.AllStaticNewT") }], body := [(.assign "t1" (.new "spec.AllStaticNewT") false), (.call "spec.AllStaticNewT#<init>(I)V" [(.load (.local "t1")), (.load (.local "p0"))] (some "exact")), (.assign "l1" (.load (.local "t1")) false), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.AllStaticNewT#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.AllStaticNewT"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.AllStaticNewT" "v") (.load (.local "p0"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := [{ name := "spec.AllStaticNewT", kind := "class", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "db481067a37e00bfc614f4dd1fb60f62598cfa73e297da229a0511e4e9a1cc20"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.AllStaticNew#make(I)I", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.AllStaticNewT#<init>(I)V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
