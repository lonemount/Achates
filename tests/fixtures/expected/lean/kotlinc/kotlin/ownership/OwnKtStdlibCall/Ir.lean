import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnKtStdlibCallKt#biggest([I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.collections.ArraysKt#maxOrThrow([I)I") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnKtStdlibCallKt#clear([I)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.collections.ArraysKt#fill$default([IIIIILjava/lang/Object;)V") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnKtStdlibCallKt#sameContent([I[I)Z" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.util.Arrays#equals([I[I)Z") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnKtStdlibCallKt#slice([I)[I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.collections.ArraysKt#copyOfRange([III)[I") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtStdlibCallKt#sumLoop([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "l2", ty := .I }, { name := "l3", ty := .I }, { name := "t1", ty := .I }, { name := "v", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "s" (.const .I "0") false), (.assign "l2" (.const .I "0") false), (.checkNonnull (.local "a")), (.assign "l3" (.alen (.local "a")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "l2")) (.load (.local "l3"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "l2"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "l2")))) false), (.assign "v" (.load (.local "t1")) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "v"))) false), (.assign "l2" (.binop "iadd" (.load (.local "l2")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnKtStdlibCallKt#total([I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.collections.ArraysKt#sum([I)I") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "2c9ca5fe07495797db3d79d3b771a0ec48ae88380a1ae3173f8238c5c1360810"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnKtStdlibCallKt#sumLoop([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
