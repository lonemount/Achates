import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeanNames#\x53orry(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "a")) (.const .I "2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeanNames#Type(JJ)J", params := [{ name := "Prop", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "Sort", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lxor" (.load (.local "Prop")) (.load (.local "Sort")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeanNames#at(II)I", params := [{ name := "by", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "in", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "isub" (.load (.local "by")) (.load (.local "in")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeanNames#\x61xiom(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.unop "lneg" (.load (.local "a")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeanNames#end(II)I", params := [{ name := "fun", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "def", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "fun")) (.load (.local "def")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeanNames#f(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "a"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeanNames#f(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ixor" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeanNames#f(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "a"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeanNames#f(Z)Z", params := [{ name := "a", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }], body := [(.assign "a_1" (.conv "ofBool" (.load (.local "a"))) false), (.ret (some (.conv "toBool" (.load (.local "a_1")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeanNames#globals(IIIII)I", params := [{ name := "Java", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "JInt", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "Bool", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "Unit", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "Bridge", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ixor" (.binop "isub" (.binop "iadd" (.load (.local "Java")) (.binop "imul" (.load (.local "JInt")) (.load (.local "Bool")))) (.load (.local "Unit"))) (.load (.local "Bridge")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeanNames#globalsBool(ZZ)Z", params := [{ name := "JBool", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "Bool", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "JBool_1", ty := .I }, { name := "Bool_1", ty := .I }], body := [(.assign "JBool_1" (.conv "ofBool" (.load (.local "JBool"))) false), (.assign "Bool_1" (.conv "ofBool" (.load (.local "Bool"))) false), (.ret (some (.conv "toBool" (.binop "ixor" (.load (.local "JBool_1")) (.load (.local "Bool_1"))))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeanNames#globalsLong(JJJ)J", params := [{ name := "JLong", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "JResult", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "JExn", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ladd" (.load (.local "JLong")) (.binop "lmul" (.load (.local "JResult")) (.load (.local "JExn"))))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeanNames#globalsTaken(II)I", params := [{ name := "Java", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "Java_", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "isub" (.load (.local "Java")) (.load (.local "Java_")))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeanNames#\x69mplemented_by(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "a")) (.const .I "2"))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeanNames#many(IJZIJZIJZIJZ)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "e", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "f", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "g", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "h", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "j", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "l", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "f_1", ty := .I }, { name := "i_1", ty := .I }, { name := "l_1", ty := .I }, { name := "s", ty := .J }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.assign "f_1" (.conv "ofBool" (.load (.local "f"))) false), (.assign "i_1" (.conv "ofBool" (.load (.local "i"))) false), (.assign "l_1" (.conv "ofBool" (.load (.local "l"))) false), (.assign "s" (.binop "ladd" (.conv "i2l" (.load (.local "a"))) (.load (.local "b"))) false), (.assign "s" (.binop "ladd" (.load (.local "s")) (.binop "ladd" (.conv "i2l" (.load (.local "d"))) (.load (.local "e")))) false), (.ret (some (.binop "ladd" (.binop "ladd" (.binop "ladd" (.binop "ladd" (.load (.local "s")) (.conv "i2l" (.load (.local "g")))) (.load (.local "h"))) (.conv "i2l" (.load (.local "j")))) (.load (.local "k")))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeanNames#quotientNames(III)I", params := [{ name := "q1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "r1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.checkDivisor (.load (.local "b"))), (.ret (some (.binop "iadd" (.binop "idiv" (.load (.local "q1")) (.load (.local "b"))) (.binop "irem" (.load (.local "r1")) (.load (.local "b"))))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeanNames#quotientTaken(II)I", params := [{ name := "q2", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.checkDivisor (.load (.local "b"))), (.checkDivisor (.binop "ior" (.binop "idiv" (.load (.local "q2")) (.load (.local "b"))) (.const .I "1"))), (.ret (some (.binop "idiv" (.binop "idiv" (.load (.local "q2")) (.load (.local "b"))) (.binop "ior" (.binop "idiv" (.load (.local "q2")) (.load (.local "b"))) (.const .I "1")))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeanNames#remainderTaken(III)I", params := [{ name := "r1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "r2", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.checkDivisor (.load (.local "b"))), (.checkDivisor (.binop "ior" (.binop "irem" (.load (.local "r2")) (.load (.local "b"))) (.const .I "1"))), (.ret (some (.binop "irem" (.binop "irem" (.load (.local "r1")) (.load (.local "b"))) (.binop "ior" (.binop "irem" (.load (.local "r2")) (.load (.local "b"))) (.const .I "1")))))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeanNames#\x73orry(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "a")) (.const .I "1"))))], outlines := [] })

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeanNames#tokens1(IIIII)I", params := [{ name := "let", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "theorem", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "have", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "show", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "from", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ixor" (.binop "isub" (.binop "iadd" (.load (.local "let")) (.binop "imul" (.load (.local "theorem")) (.load (.local "have")))) (.load (.local "show"))) (.load (.local "from")))))], outlines := [] })

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeanNames#tokens2(IIIII)I", params := [{ name := "with", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "where", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "match", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "open", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "calc", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ior" (.load (.local "with")) (.binop "ixor" (.binop "iand" (.load (.local "where")) (.load (.local "match"))) (.binop "isub" (.load (.local "open")) (.load (.local "calc")))))))], outlines := [] })

def «#method21» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeanNames#tokens3(JJJJ)J", params := [{ name := "example", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "structure", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "inductive", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "universe", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lsub" (.binop "ladd" (.binop "lmul" (.load (.local "example")) (.load (.local "structure"))) (.load (.local "inductive"))) (.load (.local "universe")))))], outlines := [] })

def «#method22» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeanNames#tokens4(IIIIIII)I", params := [{ name := "variable", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "namespace", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "mutual", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "partial", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "local", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "omit", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "then", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }], body := [(.assign "x" (.binop "iadd" (.load (.local "variable")) (.load (.local "namespace"))) false), (.assign "x" (.binop "ixor" (.load (.local "x")) (.binop "imul" (.load (.local "mutual")) (.load (.local "partial")))) false), (.assign "x" (.binop "isub" (.load (.local "x")) (.binop "ior" (.load (.local "local")) (.load (.local "omit")))) false), (.ret (some (.binop "iand" (.load (.local "x")) (.load (.local "then")))))], outlines := [] })

def «#method23» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeanNames#\x75nsafeAdd(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20», «#method21», «#method22», «#method23»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "34ee91dc108bac105f675c948faefe8dc2188c81646a80e6f2b57a3840f6d086"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.LeanNames#\x53orry(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.LeanNames#Type(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.LeanNames#at(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.LeanNames#\x61xiom(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.LeanNames#end(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.LeanNames#f(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.LeanNames#f(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.LeanNames#f(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.LeanNames#f(Z)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.LeanNames#globals(IIIII)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.LeanNames#globalsBool(ZZ)Z", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.LeanNames#globalsLong(JJJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.LeanNames#globalsTaken(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.LeanNames#\x69mplemented_by(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.LeanNames#many(IJZIJZIJZIJZ)J", [], [(.inRange 2), (.inRange 5), (.inRange 8), (.inRange 11), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.LeanNames#quotientNames(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.LeanNames#quotientTaken(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.LeanNames#remainderTaken(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.LeanNames#\x73orry(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.LeanNames#tokens1(IIIII)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.LeanNames#tokens2(IIIII)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.LeanNames#tokens3(JJJJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.LeanNames#tokens4(IIIIIII)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.LeanNames#\x75nsafeAdd(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
