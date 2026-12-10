import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "p.Shared#local(Z)Z", params := [{ name := "p", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "p_1", ty := .I }, { name := "b", ty := .I }], body := [(.assign "p_1" (.conv "ofBool" (.load (.local "p"))) false), (.assign "b" (.load (.local "p_1")) false), (.ret (some (.conv "toBool" (.load (.local "b")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "p.Shared#names(IJ)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "a", ty := .I }, { name := "b", ty := .I }, { name := "a_1", ty := .J }], body := [(.assign "a" (.load (.local "x")) false), (.assign "b" (.load (.local "a")) false), (.assign "x" (.load (.local "b")) false), (.assign "a_1" (.load (.local "y")) false), (.assign "y" (.load (.local "a_1")) false), (.ret (some (.binop "ladd" (.load (.local "y")) (.conv "i2l" (.load (.local "x"))))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "p.Shared#twice(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a", ty := .I }], body := [(.assign "a" (.load (.local "x")) false), (.assign "x" (.load (.local "a")) false), (.assign "a" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "x" (.load (.local "a")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "4d6cd067b8e32991291ca65d87bc3ec65b9248ca0b2dbdf69671309ff6347c31"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("p.Shared#local(Z)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("p.Shared#names(IJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("p.Shared#twice(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
