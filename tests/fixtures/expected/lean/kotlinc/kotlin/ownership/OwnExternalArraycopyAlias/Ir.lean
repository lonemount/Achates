import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnExternalArraycopyAliasKt#callDisjoint([I[II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.call "ownership.OwnExternalArraycopyAliasKt#move([I[II)V" [(.load (.local "a")), (.load (.local "b")), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnExternalArraycopyAliasKt#callRows([[IIII)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "j", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.checkNonnull (.local "m")), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "m") (.load (.local "i")))) false), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.load (.local "j"))), (.assign "t2" (.load (.elem (.local "m") (.load (.local "j")))) false), (.call "ownership.OwnExternalArraycopyAliasKt#move([I[II)V" [(.load (.local "t1")), (.load (.local "t2")), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnExternalArraycopyAliasKt#callSame([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.call "ownership.OwnExternalArraycopyAliasKt#move([I[II)V" [(.load (.local "a")), (.load (.local "a")), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnExternalArraycopyAliasKt#callTwoRows([[II)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.checkNonnull (.local "m")), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.assign "t1" (.load (.elem (.local "m") (.const .I "0"))) false), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "1")), (.assign "t2" (.load (.elem (.local "m") (.const .I "1"))) false), (.call "ownership.OwnExternalArraycopyAliasKt#move([I[II)V" [(.load (.local "t1")), (.load (.local "t2")), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnExternalArraycopyAliasKt#freshRead(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNewsize (.const .I "4")), (.assign "t1" (.newarray (.arr .I) (.const .I "4")) false), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.store (.elem (.local "t") (.const .I "0")) (.load (.local "a"))), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "1")), (.store (.elem (.local "t") (.const .I "1")) (.load (.local "b"))), (.checkNonnull (.local "t")), (.checkNonnull (.local "t")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "t")), (.const .I "0"), (.load (.local "t")), (.const .I "1"), (.const .I "3")] none), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "1")), (.assign "t2" (.load (.elem (.local "t") (.const .I "1"))) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "2")), (.assign "t3" (.load (.elem (.local "t") (.const .I "2"))) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "t2")) (.const .I "3")) (.load (.local "t3")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnExternalArraycopyAliasKt#freshShift(II)[I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "4")), (.assign "t1" (.newarray (.arr .I) (.const .I "4")) false), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.store (.elem (.local "t") (.const .I "0")) (.load (.local "a"))), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "1")), (.store (.elem (.local "t") (.const .I "1")) (.load (.local "b"))), (.checkNonnull (.local "t")), (.checkNonnull (.local "t")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "t")), (.const .I "0"), (.load (.local "t")), (.const .I "1"), (.const .I "3")] none), (.ret (some (.load (.local "t"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnExternalArraycopyAliasKt#move([I[II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "a")), (.const .I "0"), (.load (.local "b")), (.const .I "1"), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnExternalArraycopyAliasKt#rowLocal([[II)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "r", ty := (.arr .I) }], body := [(.checkNonnull (.local "m")), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "1")), (.assign "t1" (.load (.elem (.local "m") (.const .I "1"))) false), (.assign "r" (.load (.local "t1")) false), (.checkNonnull (.local "r")), (.checkNonnull (.local "r")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "r")), (.const .I "0"), (.load (.local "r")), (.const .I "2"), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnExternalArraycopyAliasKt#rowShift([[II)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.checkNonnull (.local "m")), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.assign "t1" (.load (.elem (.local "m") (.const .I "0"))) false), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.assign "t2" (.load (.elem (.local "m") (.const .I "0"))) false), (.checkNonnull (.local "t1")), (.checkNonnull (.local "t2")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "t1")), (.const .I "0"), (.load (.local "t2")), (.const .I "1"), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnExternalArraycopyAliasKt#rowVar([[III)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.checkNonnull (.local "m")), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "m") (.load (.local "i")))) false), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "m") (.load (.local "i")))) false), (.checkNonnull (.local "t1")), (.checkNonnull (.local "t2")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "t1")), (.const .I "1"), (.load (.local "t2")), (.const .I "0"), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnExternalArraycopyAliasKt#samePos([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "a")), (.const .I "2"), (.load (.local "a")), (.const .I "2"), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnExternalArraycopyAliasKt#shiftDown([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "a")), (.const .I "1"), (.load (.local "a")), (.const .I "0"), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnExternalArraycopyAliasKt#shiftUp([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "a")), (.const .I "0"), (.load (.local "a")), (.const .I "1"), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "0f04d7e1b94d546f1f4e59f191a5ae43cbea397a282a43f098355707c6618ead"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnExternalArraycopyAliasKt#callDisjoint([I[II)V", [1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnExternalArraycopyAliasKt#callTwoRows([[II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnExternalArraycopyAliasKt#freshRead(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnExternalArraycopyAliasKt#freshShift(II)[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnExternalArraycopyAliasKt#move([I[II)V", [1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnExternalArraycopyAliasKt#rowLocal([[II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnExternalArraycopyAliasKt#rowShift([[II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnExternalArraycopyAliasKt#rowVar([[III)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnExternalArraycopyAliasKt#samePos([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnExternalArraycopyAliasKt#shiftDown([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnExternalArraycopyAliasKt#shiftUp([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
