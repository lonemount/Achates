import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Switches2#emptyLookup(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "p0")) [] [(.ret (some (.const .I "7")))])], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Switches2#keyToDefault(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "p0")) [(["1", "3"], [(.ret (some (.const .I "1")))])] [(.ret (some (.const .I "0")))])], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Switches2#longUnder(JI)J", params := [{ name := "p0", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .J }], body := [(.assign "s0" (.load (.local "p0")) false), (.switch (.load (.local "p1")) [(["-2147483648"], [(.assign "s0" (.binop "ladd" (.load (.local "s0")) (.const .J "5")) false)]), (["-2147483647"], [(.assign "s0" (.unop "lneg" (.load (.local "s0"))) false)])] [(.assign "s0" (.binop "lmul" (.load (.local "s0")) (.load (.local "s0"))) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Switches2#maxHigh(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "p0")) [(["2147483646"], [(.ret (some (.const .I "1")))]), (["2147483647"], [(.ret (some (.const .I "2")))])] [(.ret (some (.const .I "0")))])], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Switches2#sameArms(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.assign "s0" (.load (.local "p0")) false), (.ite (.cmp "icmpeq" (.load (.local "p1")) (.const .I "0")) [] []), (.ret (some (.load (.local "s0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "0d9e3e8133d23ca09eac998852defe2546fd4cbe25a6be4cb23e6efd508bed20"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Switches2#emptyLookup(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Switches2#keyToDefault(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Switches2#longUnder(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Switches2#maxHigh(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Switches2#sameArms(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
