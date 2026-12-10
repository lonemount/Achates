import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitUshrNegativeKt#lshr(JI)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshr" (.load (.local "x")) (.load (.local "n")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitUshrNegativeKt#lshr63(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshr" (.load (.local "x")) (.const .I "63"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitUshrNegativeKt#lshrMinusOneBy(I)J", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshr" (.const .J "-1") (.load (.local "n")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitUshrNegativeKt#lshrOne(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshr" (.load (.local "x")) (.const .I "1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitUshrNegativeKt#lushr(JI)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lushr" (.load (.local "x")) (.load (.local "n")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitUshrNegativeKt#lushr63(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lushr" (.load (.local "x")) (.const .I "63"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitUshrNegativeKt#lushrMinusOneBy(I)J", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lushr" (.const .J "-1") (.load (.local "n")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitUshrNegativeKt#lushrOne(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lushr" (.load (.local "x")) (.const .I "1"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitUshrNegativeKt#lushrZero(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lushr" (.load (.local "x")) (.const .I "0"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitUshrNegativeKt#shr(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishr" (.load (.local "x")) (.load (.local "n")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitUshrNegativeKt#shr31(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishr" (.load (.local "x")) (.const .I "31"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitUshrNegativeKt#shrMinusOneBy(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishr" (.const .I "-1") (.load (.local "n")))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitUshrNegativeKt#shrOne(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishr" (.load (.local "x")) (.const .I "1"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitUshrNegativeKt#ushr(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iushr" (.load (.local "x")) (.load (.local "n")))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitUshrNegativeKt#ushr31(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iushr" (.load (.local "x")) (.const .I "31"))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitUshrNegativeKt#ushrMinusOneBy(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iushr" (.const .I "-1") (.load (.local "n")))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitUshrNegativeKt#ushrOne(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iushr" (.load (.local "x")) (.const .I "1"))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitUshrNegativeKt#ushrZero(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iushr" (.load (.local "x")) (.const .I "0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "5d77378ad0e3f39114b3b2b8cbec216f29f86dba9a6cc1988c0899267f385340"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitUshrNegativeKt#lshr(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitUshrNegativeKt#lshr63(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitUshrNegativeKt#lshrMinusOneBy(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitUshrNegativeKt#lshrOne(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitUshrNegativeKt#lushr(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitUshrNegativeKt#lushr63(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitUshrNegativeKt#lushrMinusOneBy(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitUshrNegativeKt#lushrOne(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitUshrNegativeKt#lushrZero(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitUshrNegativeKt#shr(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitUshrNegativeKt#shr31(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitUshrNegativeKt#shrMinusOneBy(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitUshrNegativeKt#shrOne(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitUshrNegativeKt#ushr(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitUshrNegativeKt#ushr31(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitUshrNegativeKt#ushrMinusOneBy(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitUshrNegativeKt#ushrOne(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitUshrNegativeKt#ushrZero(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
