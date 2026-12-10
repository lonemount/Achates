import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallMutualRecursionKt#both(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "spec.CallMutualRecursionKt#ping(I)I" [(.load (.local "n"))] none)), (.assign "t2" (.call "spec.CallMutualRecursionKt#pong(I)I" [(.load (.local "n"))] none)), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "t1")) (.const .I "1000")) (.load (.local "t2")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallMutualRecursionKt#ping(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.assign "t1" (.call "spec.CallMutualRecursionKt#pong(I)I" [(.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.ret (some (.binop "iadd" (.const .I "1") (.load (.local "t1")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallMutualRecursionKt#pingLong(J)J", params := [{ name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.ite (.cmp "icmple" (.binop "lcmp" (.load (.local "n")) (.const .J "0")) (.const .I "0")) [(.ret (some (.const .J "0")))] []), (.assign "t1" (.call "spec.CallMutualRecursionKt#pongLong(J)J" [(.binop "lsub" (.load (.local "n")) (.const .J "1"))] none)), (.ret (some (.binop "ladd" (.load (.local "n")) (.load (.local "t1")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallMutualRecursionKt#pong(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.assign "t1" (.call "spec.CallMutualRecursionKt#ping(I)I" [(.binop "isub" (.load (.local "n")) (.const .I "2"))] none)), (.ret (some (.binop "iadd" (.const .I "2") (.load (.local "t1")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallMutualRecursionKt#pongLong(J)J", params := [{ name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.ite (.cmp "icmple" (.binop "lcmp" (.load (.local "n")) (.const .J "0")) (.const .I "0")) [(.ret (some (.const .J "1")))] []), (.assign "t1" (.call "spec.CallMutualRecursionKt#pingLong(J)J" [(.binop "lsub" (.load (.local "n")) (.const .J "2"))] none)), (.ret (some (.binop "ladd" (.binop "lmul" (.load (.local "n")) (.const .J "3")) (.load (.local "t1")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "f856e8458f57ab1c7cc3c5e2126a6a7968fc3d199ebf88afa61832c33097c546"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.CallMutualRecursionKt#both(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallMutualRecursionKt#ping(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallMutualRecursionKt#pingLong(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallMutualRecursionKt#pong(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallMutualRecursionKt#pongLong(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
