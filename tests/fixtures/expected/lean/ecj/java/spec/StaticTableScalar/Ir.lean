import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableScalar#b()B", params := [], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticTableScalar" "B" .B)) false), (.ret (some (.conv "toByte" (.load (.local "t1")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableScalar#c()C", params := [], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticTableScalar" "C" .C)) false), (.ret (some (.conv "toChar" (.load (.local "t1")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableScalar#i()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticTableScalar" "I" .I)) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableScalar#j()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.load (.static "spec.StaticTableScalar" "J" .J)) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableScalar#mixed()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }, { name := "t5", ty := .J }, { name := "t6", ty := .I }, { name := "s0", ty := .J }, { name := "s1", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticTableScalar" "B" .B)) false), (.assign "t2" (.load (.static "spec.StaticTableScalar" "S" .S)) false), (.assign "t3" (.load (.static "spec.StaticTableScalar" "C" .C)) false), (.assign "t4" (.load (.static "spec.StaticTableScalar" "I" .I)) false), (.assign "t5" (.load (.static "spec.StaticTableScalar" "J" .J)) false), (.assign "t6" (.load (.static "spec.StaticTableScalar" "Z" .Z)) false), (.assign "s0" (.binop "ladd" (.conv "i2l" (.binop "iadd" (.binop "iadd" (.binop "iadd" (.load (.local "t1")) (.load (.local "t2"))) (.load (.local "t3"))) (.load (.local "t4")))) (.load (.local "t5"))) false), (.ite (.cmp "icmpeq" (.load (.local "t6")) (.const .I "0")) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "1") false)]), (.ret (some (.binop "ladd" (.load (.local "s0")) (.conv "i2l" (.load (.local "s1"))))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableScalar#s()S", params := [], ret := { ty := .S, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticTableScalar" "S" .S)) false), (.ret (some (.conv "toShort" (.load (.local "t1")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableScalar#widened()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticTableScalar" "B" .B)) false), (.assign "t2" (.load (.static "spec.StaticTableScalar" "S" .S)) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "t1")) (.const .I "1000")) (.load (.local "t2")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableScalar#z()Z", params := [], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticTableScalar" "Z" .Z)) false), (.ret (some (.conv "toBool" (.load (.local "t1")))))], outlines := [] })

def «#constant2e8019eb0a1970a58e63ec78058613be438e9e801d3a4f0036eba2d0c3c4aedd» : _root_.Sem.Ir.Constant :=
  (.scalar "spec.StaticTableScalar" "B" .B "-100")

def «#constant9de558065c57793a8e7adaf214d431852d9e94729c2ad853e04d0f1491de0141» : _root_.Sem.Ir.Constant :=
  (.scalar "spec.StaticTableScalar" "C" .C "65000")

def «#constantdc407503dafabf15a3c7bab5a6c54ef95fd41c58cab598c34644398ba4c4695c» : _root_.Sem.Ir.Constant :=
  (.scalar "spec.StaticTableScalar" "I" .I "123456789")

def «#constant57831f897d117f4cc558a481352feeb9082633a9192c1a1afa392538a9d0fa64» : _root_.Sem.Ir.Constant :=
  (.scalar "spec.StaticTableScalar" "J" .J "-1099511627779")

def «#constant24e7e6acc7bad9da561ee6da35393c90e912b20fbd82d4fe8bb3f806e885a03f» : _root_.Sem.Ir.Constant :=
  (.scalar "spec.StaticTableScalar" "S" .S "-30000")

def «#constant0c6d5f4fe2f1ac777d4c147cab99ba259296788e1d1a62ba57182d016adf68bd» : _root_.Sem.Ir.Constant :=
  (.scalar "spec.StaticTableScalar" "Z" .Z "1")

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := [«#constant2e8019eb0a1970a58e63ec78058613be438e9e801d3a4f0036eba2d0c3c4aedd», «#constant9de558065c57793a8e7adaf214d431852d9e94729c2ad853e04d0f1491de0141», «#constantdc407503dafabf15a3c7bab5a6c54ef95fd41c58cab598c34644398ba4c4695c», «#constant57831f897d117f4cc558a481352feeb9082633a9192c1a1afa392538a9d0fa64», «#constant24e7e6acc7bad9da561ee6da35393c90e912b20fbd82d4fe8bb3f806e885a03f», «#constant0c6d5f4fe2f1ac777d4c147cab99ba259296788e1d1a62ba57182d016adf68bd»]
}

def sha256 : _root_.String := "6ef39398912d2db90d8fe0424653d645c8c9f2ba0bf54aed6e6e37e8e9d90216"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StaticTableScalar#b()B", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTableScalar#c()C", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTableScalar#i()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTableScalar#j()J", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTableScalar#mixed()J", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTableScalar#s()S", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTableScalar#widened()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTableScalar#z()Z", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
