import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitLcmpValues#cmpSum(JJJ)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t1" (.call "pitfall.PitLcmpValues#sign3(JJ)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.assign "t2" (.call "pitfall.PitLcmpValues#sign3(JJ)I" [(.load (.local "b")), (.load (.local "c"))] none)), (.assign "t3" (.call "pitfall.PitLcmpValues#sign3(JJ)I" [(.load (.local "a")), (.load (.local "c"))] none)), (.ret (some (.binop "iadd" (.binop "iadd" (.binop "imul" (.load (.local "t1")) (.const .I "9")) (.binop "imul" (.load (.local "t2")) (.const .I "3"))) (.load (.local "t3")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitLcmpValues#direct(JJ)Z", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmple" (.binop "lcmp" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitLcmpValues#farApart(JJ)Z", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.block 0 [(.ite (.cmp "icmple" (.binop "lcmp" (.binop "lsub" (.load (.local "a")) (.load (.local "b"))) (.const .J "2147483647")) (.const .I "0")) [(.ite (.cmp "icmple" (.binop "lcmp" (.binop "lsub" (.load (.local "b")) (.load (.local "a"))) (.const .J "2147483647")) (.const .I "0")) [(.assign "s0" (.const .I "0") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitLcmpValues#sign3(JJ)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmplt" (.binop "lcmp" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.ret (some (.const .I "-1")))] []), (.ite (.cmp "icmpne" (.binop "lcmp" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.ret (some (.const .I "1")))] []), (.ret (some (.const .I "0")))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitLcmpValues#truncOnly(JJ)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmplt" (.conv "l2i" (.load (.local "a"))) (.conv "l2i" (.load (.local "b")))) [(.ret (some (.const .I "-1")))] []), (.ite (.cmp "icmpne" (.conv "l2i" (.load (.local "a"))) (.conv "l2i" (.load (.local "b")))) [(.ret (some (.const .I "1")))] []), (.ret (some (.const .I "0")))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitLcmpValues#twoWay(JJ)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "pitfall.PitLcmpValues#sign3(JJ)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.assign "t2" (.call "pitfall.PitLcmpValues#sign3(JJ)I" [(.load (.local "b")), (.load (.local "a"))] none)), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "t1")) (.const .I "10")) (.load (.local "t2")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitLcmpValues#viaDiff(JJ)Z", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmple" (.binop "lcmp" (.binop "lsub" (.load (.local "a")) (.load (.local "b"))) (.const .J "0")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitLcmpValues#viaTrunc(JJ)Z", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmple" (.conv "l2i" (.binop "lsub" (.load (.local "a")) (.load (.local "b")))) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "3560170f2a216853939fd3b5e502e114ed103cca28494715624a63f33eda0250"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitLcmpValues#cmpSum(JJJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitLcmpValues#direct(JJ)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitLcmpValues#farApart(JJ)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitLcmpValues#sign3(JJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitLcmpValues#truncOnly(JJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitLcmpValues#twoWay(JJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitLcmpValues#viaDiff(JJ)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitLcmpValues#viaTrunc(JJ)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
