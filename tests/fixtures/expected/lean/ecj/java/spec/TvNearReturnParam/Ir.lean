import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Acc#add(I)Lspec/Acc;", params := [{ name := "this", ty := (.cls "spec.Acc"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Acc"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Acc" "n")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Acc" "n") (.binop "iadd" (.load (.local "t1")) (.load (.local "d")))), (.ret (some (.load (.local "this"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvNearReturnParam#same([I)[I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "a"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := [{ name := "spec.Acc", kind := "final", super := "java.lang.Object", fields := [{ name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "6225448481d0d8f8f2ca1b3729474aa2d7a1e3c7e0194b660472ca11e8bb76fc"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
