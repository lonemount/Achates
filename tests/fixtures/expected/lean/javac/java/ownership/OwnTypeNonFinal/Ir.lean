import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Meter#<init>(I)V", params := [{ name := "this", ty := (.cls "ownership.Meter"), nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Meter" "count") (.load (.local "c"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Meter" "total") (.binop "lmul" (.const .J "2") (.conv "i2l" (.load (.local "c"))))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Meter#add(I)V", params := [{ name := "this", ty := (.cls "ownership.Meter"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .J }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.Meter" "count")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Meter" "count") (.binop "iadd" (.load (.local "t1")) (.load (.local "d")))), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "ownership.Meter" "total")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Meter" "total") (.binop "ladd" (.load (.local "t2")) (.conv "i2l" (.load (.local "d"))))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnTypeNonFinal#bump(Lownership/Meter;I)V", params := [{ name := "m", ty := (.cls "ownership.Meter"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .J }], body := [(.checkNonnull (.local "m")), (.assign "t1" (.load (.field (.local "m") "ownership.Meter" "count")) false), (.checkNonnull (.local "m")), (.store (.field (.local "m") "ownership.Meter" "count") (.binop "iadd" (.load (.local "t1")) (.load (.local "d")))), (.checkNonnull (.local "m")), (.assign "t2" (.load (.field (.local "m") "ownership.Meter" "total")) false), (.checkNonnull (.local "m")), (.store (.field (.local "m") "ownership.Meter" "total") (.binop "ladd" (.load (.local "t2")) (.conv "i2l" (.load (.local "d"))))), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnTypeNonFinal#peek(Lownership/Meter;)J", params := [{ name := "m", ty := (.cls "ownership.Meter"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .J }], body := [(.checkNonnull (.local "m")), (.assign "t1" (.load (.field (.local "m") "ownership.Meter" "count")) false), (.checkNonnull (.local "m")), (.assign "t2" (.load (.field (.local "m") "ownership.Meter" "total")) false), (.ret (some (.binop "ladd" (.conv "i2l" (.load (.local "t1"))) (.load (.local "t2")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := [{ name := "ownership.Meter", kind := "class", super := "java.lang.Object", fields := [{ name := "count", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "total", ty := .J, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "a7db7b4ec6436595acf245a2c758604042813d4401ad7b3c4a4eb7a8439d1f5d"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.Meter#<init>(I)V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.Meter#add(I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.OwnTypeNonFinal#bump(Lownership/Meter;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.OwnTypeNonFinal#peek(Lownership/Meter;)J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
