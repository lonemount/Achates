import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.BoolStore#boolTwo([ZI)I", params := [{ name := "p0", ty := (.arr .Z), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "p0")), (.checkIndex (.local "p0") (.const .I "0")), (.store (.elem (.local "p0") (.const .I "0")) (.load (.local "p1"))), (.checkNonnull (.local "p0")), (.checkIndex (.local "p0") (.const .I "0")), (.assign "t1" (.load (.elem (.local "p0") (.const .I "0"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.BoolStore#byteWide([BI)I", params := [{ name := "p0", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "p0")), (.checkIndex (.local "p0") (.const .I "0")), (.store (.elem (.local "p0") (.const .I "0")) (.load (.local "p1"))), (.checkNonnull (.local "p0")), (.checkIndex (.local "p0") (.const .I "0")), (.assign "t1" (.load (.elem (.local "p0") (.const .I "0"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.BoolStore#charNeg([CI)I", params := [{ name := "p0", ty := (.arr .C), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "p0")), (.checkIndex (.local "p0") (.const .I "0")), (.store (.elem (.local "p0") (.const .I "0")) (.load (.local "p1"))), (.checkNonnull (.local "p0")), (.checkIndex (.local "p0") (.const .I "0")), (.assign "t1" (.load (.elem (.local "p0") (.const .I "0"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.BoolStore#dupStore([II)I", params := [{ name := "p0", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "p0")), (.checkIndex (.local "p0") (.const .I "0")), (.assign "t1" (.load (.elem (.local "p0") (.const .I "0"))) false), (.checkNonnull (.local "p0")), (.checkIndex (.local "p0") (.const .I "0")), (.store (.elem (.local "p0") (.const .I "0")) (.binop "iadd" (.load (.local "t1")) (.load (.local "p1")))), (.checkNonnull (.local "p0")), (.checkIndex (.local "p0") (.const .I "0")), (.assign "t2" (.load (.elem (.local "p0") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.BoolStore#paramAssign([I[I)I", params := [{ name := "p0", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "p0" (.load (.local "p1")) false), (.checkNonnull (.local "p0")), (.checkIndex (.local "p0") (.const .I "0")), (.store (.elem (.local "p0") (.const .I "0")) (.const .I "1")), (.checkNonnull (.local "p1")), (.checkIndex (.local "p1") (.const .I "0")), (.assign "t1" (.load (.elem (.local "p1") (.const .I "0"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.BoolStore#shortWide([SI)I", params := [{ name := "p0", ty := (.arr .S), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "p0")), (.checkIndex (.local "p0") (.const .I "0")), (.store (.elem (.local "p0") (.const .I "0")) (.load (.local "p1"))), (.checkNonnull (.local "p0")), (.checkIndex (.local "p0") (.const .I "0")), (.assign "t1" (.load (.elem (.local "p0") (.const .I "0"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.BoolStore#voidWrite([II)V", params := [{ name := "p0", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "p0")), (.checkIndex (.local "p0") (.const .I "0")), (.store (.elem (.local "p0") (.const .I "0")) (.load (.local "p1"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "b17ccda2839cb73f32210f641c398a815aa411ddfd51d22315db201d4898fbf1"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.BoolStore#boolTwo([ZI)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.BoolStore#byteWide([BI)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.BoolStore#charNeg([CI)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.BoolStore#dupStore([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.BoolStore#paramAssign([I[I)I", [1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.BoolStore#shortWide([SI)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.BoolStore#voidWrite([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
