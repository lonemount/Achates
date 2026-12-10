import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Hazards#chars([C[S)I", params := [{ name := "cs", ty := (.arr .C), nullable := false, unsigned := false, kind := .ordinary }, { name := "ss", ty := (.arr .S), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "cs")), (.checkIndex (.local "cs") (.const .I "0")), (.store (.elem (.local "cs") (.const .I "0")) (.const .I "120")), (.checkNonnull (.local "ss")), (.checkIndex (.local "ss") (.const .I "0")), (.assign "t1" (.load (.elem (.local "ss") (.const .I "0"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Hazards#div(JI)J", params := [{ name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .J "7")), (.checkDivisor (.const .I "2")), (.ret (some (.binop "ladd" (.binop "lrem" (.load (.local "l")) (.const .J "7")) (.conv "i2l" (.binop "idiv" (.load (.local "k")) (.const .I "2"))))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Hazards#hazards(ZBSC[BJ[I)I", params := [{ name := "z", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }, { name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }, { name := "bs", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "z_1", ty := .I }, { name := "b_1", ty := .I }, { name := "s_1", ty := .I }, { name := "c_1", ty := .I }, { name := "t1", ty := .I }, { name := "s0", ty := .I }, { name := "s1", ty := .I }, { name := "v", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "z_1" (.conv "ofBool" (.load (.local "z"))) false), (.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.checkNonnull (.local "bs")), (.checkIndex (.local "bs") (.const .I "1")), (.assign "t1" (.load (.elem (.local "bs") (.const .I "1"))) false), (.checkNonnull (.local "bs")), (.checkIndex (.local "bs") (.const .I "0")), (.store (.elem (.local "bs") (.const .I "0")) (.conv "i2b" (.binop "ishr" (.load (.local "t1")) (.const .I "2")))), (.checkDivisor (.const .J "3")), (.assign "s0" (.conv "l2i" (.binop "ldiv" (.load (.local "l")) (.const .J "3"))) false), (.ite (.cmp "icmpeq" (.load (.local "z_1")) (.const .I "0")) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "1") false)]), (.assign "v" (.binop "iadd" (.binop "iadd" (.binop "iadd" (.binop "iadd" (.load (.local "s0")) (.load (.local "s1"))) (.load (.local "b_1"))) (.load (.local "s_1"))) (.load (.local "c_1"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t2" (.load (.elem (.local "a") (.const .I "0"))) false), (.ret (some (.binop "iadd" (.load (.local "v")) (.load (.local "t2")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Hazards#rows([[BI)V", params := [{ name := "bm", ty := (.arr (.arr .B)), nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .B) }, { name := "r", ty := (.arr .B) }], body := [(.checkNonnull (.local "bm")), (.checkIndex (.local "bm") (.const .I "0")), (.assign "t1" (.load (.elem (.local "bm") (.const .I "0"))) false), (.assign "r" (.load (.local "t1")) false), (.checkNonnull (.local "r")), (.checkIndex (.local "r") (.const .I "0")), (.store (.elem (.local "r") (.const .I "0")) (.conv "i2b" (.load (.local "k")))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "5d597ba5831eeb8b4c9531bebcb068d37b93000d174899beefa7bce6173c3a93"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Hazards#chars([C[S)I", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Hazards#div(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Hazards#hazards(ZBSC[BJ[I)I", [4], [(.nonnull 4), (.nonnull 6), (.unshared 4), (.unshared 6), (.disjoint 4 6), (.inRange 0), (.inRange 1), (.inRange 2), (.inRange 3), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Hazards#rows([[BI)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
