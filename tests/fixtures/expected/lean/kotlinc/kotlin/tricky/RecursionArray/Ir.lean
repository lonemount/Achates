import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionArrayKt#copyRec([I[II)V", params := [{ name := "dst", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "src", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "dst")), (.checkNonnull (.local "src")), (.checkNonnull (.local "dst")), (.ite (.cmp "icmplt" (.load (.local "i")) (.alen (.local "dst"))) [(.checkNonnull (.local "src")), (.ite (.cmp "icmplt" (.load (.local "i")) (.alen (.local "src"))) [(.checkNonnull (.local "src")), (.checkIndex (.local "src") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "src") (.load (.local "i")))) false), (.checkNonnull (.local "dst")), (.checkIndex (.local "dst") (.load (.local "i"))), (.store (.elem (.local "dst") (.load (.local "i"))) (.binop "iadd" (.load (.local "t1")) (.const .I "1"))), (.call "tricky.RecursionArrayKt#copyRec([I[II)V" [(.load (.local "dst")), (.load (.local "src")), (.binop "iadd" (.load (.local "i")) (.const .I "1"))] none), (.ret none)] [])] []), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionArrayKt#fill([III)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.ret none)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.binop "iadd" (.load (.local "v")) (.load (.local "i")))), (.call "tricky.RecursionArrayKt#fill([III)V" [(.load (.local "a")), (.binop "iadd" (.load (.local "i")) (.const .I "1")), (.load (.local "v"))] none), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionArrayKt#ping([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.ret none)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.binop "iadd" (.load (.local "t1")) (.const .I "1"))), (.call "tricky.RecursionArrayKt#pong([II)V" [(.load (.local "a")), (.binop "iadd" (.load (.local "i")) (.const .I "1"))] none), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionArrayKt#pong([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.ret none)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.binop "imul" (.load (.local "t1")) (.const .I "2"))), (.call "tricky.RecursionArrayKt#ping([II)V" [(.load (.local "a")), (.binop "iadd" (.load (.local "i")) (.const .I "1"))] none), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionArrayKt#reverse([III)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "lo", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "hi", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "lo")) (.load (.local "hi"))) [(.ret none)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "lo"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "lo")))) false), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "hi"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "hi")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "lo"))), (.store (.elem (.local "a") (.load (.local "lo"))) (.load (.local "t2"))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "hi"))), (.store (.elem (.local "a") (.load (.local "hi"))) (.load (.local "t"))), (.call "tricky.RecursionArrayKt#reverse([III)V" [(.load (.local "a")), (.binop "iadd" (.load (.local "lo")) (.const .I "1")), (.binop "isub" (.load (.local "hi")) (.const .I "1"))] none), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionArrayKt#selfCopyRec([I)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.call "tricky.RecursionArrayKt#copyRec([I[II)V" [(.load (.local "a")), (.load (.local "a")), (.const .I "0")] none), (.ret none)], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionArrayKt#spreadRec([[II)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "m")), (.checkNonnull (.local "m")), (.ite (.cmp "icmpge" (.load (.local "i")) (.binop "isub" (.alen (.local "m")) (.const .I "1"))) [(.ret none)] []), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "m") (.load (.local "i")))) false), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.binop "iadd" (.load (.local "i")) (.const .I "1"))), (.store (.elem (.local "m") (.binop "iadd" (.load (.local "i")) (.const .I "1"))) (.load (.local "t1"))), (.call "tricky.RecursionArrayKt#spreadRec([[II)V" [(.load (.local "m")), (.binop "iadd" (.load (.local "i")) (.const .I "1"))] none), (.ret none)], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionArrayKt#sumFrom([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.ret (some (.const .I "0")))] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "t2" (.call "tricky.RecursionArrayKt#sumFrom([II)I" [(.load (.local "a")), (.binop "iadd" (.load (.local "i")) (.const .I "1"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionArrayKt#sumRange([III)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "lo", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "hi", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "mid", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "lo")) (.load (.local "hi"))) [(.ret (some (.const .I "0")))] []), (.ite (.cmp "icmpeq" (.binop "isub" (.load (.local "hi")) (.load (.local "lo"))) (.const .I "1")) [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "lo"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "lo")))) false), (.ret (some (.load (.local "t1"))))] []), (.checkDivisor (.const .I "2")), (.assign "mid" (.binop "iadd" (.load (.local "lo")) (.binop "idiv" (.binop "isub" (.load (.local "hi")) (.load (.local "lo"))) (.const .I "2"))) false), (.assign "t2" (.call "tricky.RecursionArrayKt#sumRange([III)I" [(.load (.local "a")), (.load (.local "lo")), (.load (.local "mid"))] none)), (.assign "t3" (.call "tricky.RecursionArrayKt#sumRange([III)I" [(.load (.local "a")), (.load (.local "mid")), (.load (.local "hi"))] none)), (.ret (some (.binop "iadd" (.load (.local "t2")) (.load (.local "t3")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "d19b964f98f7b3e10a63f02bf1bf016e399ee8ae4872fa340e1be1ed9122c06e"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.RecursionArrayKt#copyRec([I[II)V", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.RecursionArrayKt#fill([III)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.RecursionArrayKt#ping([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.RecursionArrayKt#pong([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.RecursionArrayKt#reverse([III)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.RecursionArrayKt#sumFrom([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.RecursionArrayKt#sumRange([III)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
