import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnReturnFieldOfParam#nestedW(Lownership/Cell;)[I", params := [{ name := "c", ty := (.cls "ownership.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.Box") }, { name := "t2", ty := (.arr .I) }], body := [(.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "ownership.Cell" "b")) false), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "ownership.Box" "w")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnReturnFieldOfParam#viaLocal(Lownership/Box;)[I", params := [{ name := "o", ty := (.cls "ownership.Box"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }], body := [(.checkNonnull (.local "o")), (.assign "t1" (.load (.field (.local "o") "ownership.Box" "w")) false), (.assign "t" (.load (.local "t1")) false), (.ret (some (.load (.local "t"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnReturnFieldOfParam#wOf(Lownership/Box;)[I", params := [{ name := "o", ty := (.cls "ownership.Box"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "o")), (.assign "t1" (.load (.field (.local "o") "ownership.Box" "w")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := [{ name := "ownership.Box", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "ownership.Cell", kind := "final", super := "java.lang.Object", fields := [{ name := "b", ty := (.cls "ownership.Box"), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "b142ea218f3393bae0594aeb2508c50aa111aaf5e082c5a910e9df04014a825d"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
