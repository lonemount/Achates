import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.WriteBackIndex#callKills([[I)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }], body := [(.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.assign "t1" (.load (.elem (.local "m") (.const .I "0"))) false), (.assign "t" (.load (.local "t1")) false), (.call "review.WriteBackIndex#resetRow([[I)V" [(.load (.local "m"))] none), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.store (.elem (.local "t") (.const .I "0")) (.const .I "1")), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.WriteBackIndex#fill9([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.const .I "9")), (.ret (some (.const .I "1")))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.WriteBackIndex#moveThenCall([[II)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.checkNewsize (.const .I "2")), (.assign "t1" (.newarray (.arr .I) (.const .I "2")) false), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.binop "iand" (.load (.local "x")) (.const .I "1"))), (.store (.elem (.local "m") (.binop "iand" (.load (.local "x")) (.const .I "1"))) (.load (.local "t"))), (.assign "t2" (.call "review.WriteBackIndex#fill9([I)I" [(.load (.local "t"))] none)), (.assign "x" (.load (.local "t2")) false), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.WriteBackIndex#resetRow([[I)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "2")), (.assign "t1" (.newarray (.arr .I) (.const .I "2")) false), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.store (.elem (.local "m") (.const .I "0")) (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.WriteBackIndex#twoLevels([[[III)V", params := [{ name := "z", ty := (.arr (.arr (.arr .I))), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "j", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "z")), (.checkIndex (.local "z") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "z") (.load (.local "i")))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "j"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "j")))) false), (.assign "t" (.load (.local "t2")) false), (.assign "t3" (.call "review.WriteBackIndex#fill9([I)I" [(.load (.local "t"))] none)), (.assign "i" (.load (.local "t3")) false), (.assign "j" (.load (.local "i")) false), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.WriteBackIndex#usedAfter([[II)I", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "m")), (.checkIndex (.local "m") (.binop "iand" (.load (.local "x")) (.const .I "1"))), (.assign "t1" (.load (.elem (.local "m") (.binop "iand" (.load (.local "x")) (.const .I "1")))) false), (.assign "t" (.load (.local "t1")) false), (.assign "t2" (.call "review.WriteBackIndex#fill9([I)I" [(.load (.local "t"))] none)), (.assign "x" (.load (.local "t2")) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "1")), (.store (.elem (.local "t") (.const .I "1")) (.const .I "2")), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.WriteBackIndex#viaIndexLocal([[II)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "m")), (.checkIndex (.local "m") (.binop "iand" (.load (.local "x")) (.const .I "1"))), (.assign "t1" (.load (.elem (.local "m") (.binop "iand" (.load (.local "x")) (.const .I "1")))) false), (.assign "t" (.load (.local "t1")) false), (.assign "t2" (.call "review.WriteBackIndex#fill9([I)I" [(.load (.local "t"))] none)), (.assign "x" (.load (.local "t2")) false), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "d2f062053b6329dbe3ada7ca516190a3acf8187869d06e9ec7c9af79be0a48c2"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.WriteBackIndex#fill9([I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.WriteBackIndex#moveThenCall([[II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.WriteBackIndex#resetRow([[I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.WriteBackIndex#twoLevels([[[III)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.WriteBackIndex#viaIndexLocal([[II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
