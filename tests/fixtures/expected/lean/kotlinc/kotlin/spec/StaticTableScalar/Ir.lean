import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableScalarKt#b()B", params := [], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticTableScalarKt" "B" .B)) false), (.ret (some (.conv "toByte" (.load (.local "t1")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableScalarKt#c()C", params := [], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticTableScalarKt" "C" .C)) false), (.ret (some (.conv "toChar" (.load (.local "t1")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableScalarKt#i()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticTableScalarKt" "I" .I)) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableScalarKt#j()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.load (.static "spec.StaticTableScalarKt" "J" .J)) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableScalarKt#mixed()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }, { name := "t5", ty := .J }, { name := "t6", ty := .I }, { name := "s0", ty := .J }, { name := "s1", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticTableScalarKt" "B" .B)) false), (.assign "t2" (.load (.static "spec.StaticTableScalarKt" "S" .S)) false), (.assign "t3" (.load (.static "spec.StaticTableScalarKt" "C" .C)) false), (.assign "t4" (.load (.static "spec.StaticTableScalarKt" "I" .I)) false), (.assign "t5" (.load (.static "spec.StaticTableScalarKt" "J" .J)) false), (.assign "t6" (.load (.static "spec.StaticTableScalarKt" "Z" .Z)) false), (.assign "s0" (.binop "ladd" (.conv "i2l" (.binop "iadd" (.binop "iadd" (.binop "iadd" (.load (.local "t1")) (.load (.local "t2"))) (.load (.local "t3"))) (.load (.local "t4")))) (.load (.local "t5"))) false), (.ite (.cmp "icmpeq" (.load (.local "t6")) (.const .I "0")) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "1") false)]), (.ret (some (.binop "ladd" (.load (.local "s0")) (.conv "i2l" (.load (.local "s1"))))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableScalarKt#s()S", params := [], ret := { ty := .S, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticTableScalarKt" "S" .S)) false), (.ret (some (.conv "toShort" (.load (.local "t1")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableScalarKt#widened()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticTableScalarKt" "B" .B)) false), (.assign "t2" (.load (.static "spec.StaticTableScalarKt" "S" .S)) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "t1")) (.const .I "1000")) (.load (.local "t2")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableScalarKt#z()Z", params := [], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticTableScalarKt" "Z" .Z)) false), (.ret (some (.conv "toBool" (.load (.local "t1")))))], outlines := [] })

def «#constant670d4fce4b63129ccd91dccfc265137a811734604f75dce29e120488a29f5c87» : _root_.Sem.Ir.Constant :=
  (.scalar "spec.StaticTableScalarKt" "B" .B "-100")

def «#constant0cb5a315dc97a7391bd976260c76ee2f5cf9d23f17924196ec3abbfa2406e64e» : _root_.Sem.Ir.Constant :=
  (.scalar "spec.StaticTableScalarKt" "C" .C "65000")

def «#constant8692133bfd58477aa21e22d39671ece5cff05f980f29b23fcbe1bba675e9e4ce» : _root_.Sem.Ir.Constant :=
  (.scalar "spec.StaticTableScalarKt" "I" .I "123456789")

def «#constantd42f4e8e90ee34d6527018d690c6225f87a195ad7c0610d8312821ce8d0e925d» : _root_.Sem.Ir.Constant :=
  (.scalar "spec.StaticTableScalarKt" "J" .J "-1099511627779")

def «#constantefea406b3e1ed11675211e7a9b1ad22661f23bdb7be2cbd91a498f7a5ec916b2» : _root_.Sem.Ir.Constant :=
  (.scalar "spec.StaticTableScalarKt" "S" .S "-30000")

def «#constant9fbcf9fd404411209f1eb58f4e2702c9f194ab82b7f434ac75097972daf7f28b» : _root_.Sem.Ir.Constant :=
  (.scalar "spec.StaticTableScalarKt" "Z" .Z "1")

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := [«#constant670d4fce4b63129ccd91dccfc265137a811734604f75dce29e120488a29f5c87», «#constant0cb5a315dc97a7391bd976260c76ee2f5cf9d23f17924196ec3abbfa2406e64e», «#constant8692133bfd58477aa21e22d39671ece5cff05f980f29b23fcbe1bba675e9e4ce», «#constantd42f4e8e90ee34d6527018d690c6225f87a195ad7c0610d8312821ce8d0e925d», «#constantefea406b3e1ed11675211e7a9b1ad22661f23bdb7be2cbd91a498f7a5ec916b2», «#constant9fbcf9fd404411209f1eb58f4e2702c9f194ab82b7f434ac75097972daf7f28b»]
}

def sha256 : _root_.String := "a46c43b72d0ca29e9f0c4baabefc20deb8a1e112dcf34108d3525590a9e16e44"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StaticTableScalarKt#b()B", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTableScalarKt#c()C", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTableScalarKt#i()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTableScalarKt#j()J", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTableScalarKt#mixed()J", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTableScalarKt#s()S", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTableScalarKt#widened()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTableScalarKt#z()Z", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
