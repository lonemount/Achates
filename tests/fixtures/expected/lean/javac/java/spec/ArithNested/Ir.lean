import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArithNested#deep(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.binop "isub" (.binop "imul" (.binop "iadd" (.binop "imul" (.binop "isub" (.binop "imul" (.binop "iadd" (.load (.local "a")) (.const .I "1")) (.const .I "2")) (.load (.local "b"))) (.const .I "3")) (.load (.local "a"))) (.const .I "4")) (.binop "imul" (.binop "isub" (.load (.local "b")) (.const .I "5")) (.binop "iadd" (.load (.local "a")) (.const .I "6")))) (.binop "iadd" (.binop "isub" (.binop "ixor" (.load (.local "a")) (.load (.local "b"))) (.binop "iand" (.load (.local "a")) (.load (.local "b")))) (.binop "imul" (.binop "ior" (.load (.local "a")) (.load (.local "b"))) (.const .I "2"))))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArithNested#mixedWidth(IJI)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lsub" (.binop "ladd" (.binop "lmul" (.conv "i2l" (.load (.local "a"))) (.conv "i2l" (.load (.local "c")))) (.binop "lmul" (.load (.local "b")) (.conv "i2l" (.load (.local "a"))))) (.binop "lmul" (.binop "ladd" (.load (.local "b")) (.conv "i2l" (.load (.local "c")))) (.conv "i2l" (.binop "isub" (.load (.local "a")) (.load (.local "c"))))))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArithNested#orderAssign(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "t1")) (.const .I "2")) (.load (.local "x")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArithNested#orderAssignL(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.binop "lmul" (.load (.local "x")) (.const .J "3")) false), (.assign "x" (.binop "lmul" (.load (.local "x")) (.const .J "3")) false), (.ret (some (.binop "lsub" (.load (.local "t1")) (.load (.local "x")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArithNested#orderMixed(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.local "x")) false), (.assign "t2" (.load (.local "x")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "t1")) (.load (.local "t2"))) (.load (.local "x")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArithNested#orderPost(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.local "x")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "t2" (.load (.local "x")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "t1")) (.const .I "10")) (.load (.local "t2")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArithNested#orderPre(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "t1" (.binop "imul" (.load (.local "x")) (.const .I "10")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "x")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArithNested#tree(IIII)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.binop "isub" (.binop "imul" (.binop "iadd" (.load (.local "a")) (.load (.local "b"))) (.binop "isub" (.load (.local "c")) (.load (.local "d")))) (.binop "imul" (.load (.local "a")) (.load (.local "c")))) (.binop "imul" (.unop "ineg" (.binop "isub" (.load (.local "b")) (.load (.local "d")))) (.binop "iadd" (.load (.local "a")) (.binop "imul" (.load (.local "c")) (.load (.local "d"))))))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArithNested#treeDiv(IIII)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.binop "isub" (.load (.local "c")) (.load (.local "d")))), (.checkDivisor (.binop "ior" (.binop "iadd" (.load (.local "c")) (.load (.local "d"))) (.const .I "1"))), (.checkDivisor (.binop "ior" (.load (.local "b")) (.const .I "1"))), (.ret (some (.binop "isub" (.binop "iadd" (.binop "idiv" (.binop "iadd" (.load (.local "a")) (.load (.local "b"))) (.binop "isub" (.load (.local "c")) (.load (.local "d")))) (.binop "irem" (.binop "imul" (.load (.local "a")) (.load (.local "b"))) (.binop "ior" (.binop "iadd" (.load (.local "c")) (.load (.local "d"))) (.const .I "1")))) (.binop "idiv" (.load (.local "a")) (.binop "ior" (.load (.local "b")) (.const .I "1"))))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArithNested#treeDivL(JJJJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.binop "lsub" (.load (.local "c")) (.load (.local "d")))), (.checkDivisor (.binop "lor" (.binop "ladd" (.load (.local "c")) (.load (.local "d"))) (.const .J "1"))), (.checkDivisor (.binop "lor" (.load (.local "b")) (.const .J "1"))), (.ret (some (.binop "lsub" (.binop "ladd" (.binop "ldiv" (.binop "ladd" (.load (.local "a")) (.load (.local "b"))) (.binop "lsub" (.load (.local "c")) (.load (.local "d")))) (.binop "lrem" (.binop "lmul" (.load (.local "a")) (.load (.local "b"))) (.binop "lor" (.binop "ladd" (.load (.local "c")) (.load (.local "d"))) (.const .J "1")))) (.binop "ldiv" (.load (.local "a")) (.binop "lor" (.load (.local "b")) (.const .J "1"))))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArithNested#treeL(JJJJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ladd" (.binop "lsub" (.binop "lmul" (.binop "ladd" (.load (.local "a")) (.load (.local "b"))) (.binop "lsub" (.load (.local "c")) (.load (.local "d")))) (.binop "lmul" (.load (.local "a")) (.load (.local "c")))) (.binop "lmul" (.unop "lneg" (.binop "lsub" (.load (.local "b")) (.load (.local "d")))) (.binop "ladd" (.load (.local "a")) (.binop "lmul" (.load (.local "c")) (.load (.local "d"))))))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "6f4777b3e0522cc2c6b87fdcdc76c1ce5b593ff37700893ec94bd00ec20d383a"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ArithNested#deep(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArithNested#mixedWidth(IJI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArithNested#orderAssign(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArithNested#orderAssignL(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArithNested#orderMixed(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArithNested#orderPost(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArithNested#orderPre(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArithNested#tree(IIII)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArithNested#treeDiv(IIII)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArithNested#treeDivL(JJJJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArithNested#treeL(JJJJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
