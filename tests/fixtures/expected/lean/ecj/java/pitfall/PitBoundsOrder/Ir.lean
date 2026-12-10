import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsOrder#compoundLoadFirst([III)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkDivisor (.load (.local "d"))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.binop "iadd" (.load (.local "t1")) (.binop "idiv" (.const .I "100") (.load (.local "d"))))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsOrder#indexBeforeValue([III)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkDivisor (.load (.local "d"))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.binop "idiv" (.load (.local "i")) (.load (.local "d")))), (.store (.elem (.local "a") (.binop "idiv" (.load (.local "i")) (.load (.local "d")))) (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "j", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.load (.local "j"))), (.assign "t2" (.load (.elem (.local "b") (.load (.local "j")))) false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsOrder#nullBeforeBounds(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsOrder#nullLength(I)I", params := [{ name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.ret (some (.binop "iadd" (.alen (.local "t1")) (.load (.local "d")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I", params := [{ name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.checkDivisor (.load (.local "d"))), (.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.binop "idiv" (.const .I "10") (.load (.local "d")))), (.assign "t2" (.load (.elem (.local "t1") (.binop "idiv" (.const .I "10") (.load (.local "d"))))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsOrder#nullStoreValueFirst(I)I", params := [{ name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkDivisor (.load (.local "d"))), (.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.store (.elem (.local "t1") (.const .I "0")) (.binop "idiv" (.const .I "100") (.load (.local "d")))), (.ret (some (.const .I "0")))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsOrder#sizeBeforeIndex([III)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "b", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.assign "b" (.load (.local "t1")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "b")), (.ret (some (.binop "iadd" (.load (.local "t2")) (.alen (.local "b")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "j", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "b")), (.checkIndex (.local "b") (.load (.local "j"))), (.assign "t1" (.load (.elem (.local "b") (.load (.local "j")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsOrder#valueBeforeCheck([III)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "d"))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.binop "idiv" (.const .I "100") (.load (.local "d")))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "e78b55d02712d408f7e901b06dd83fc42d37667105ffb6d29264ce2d3cfbd622"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitBoundsOrder#compoundLoadFirst([III)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsOrder#indexBeforeValue([III)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsOrder#nullBeforeBounds(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsOrder#nullLength(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsOrder#nullStoreValueFirst(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsOrder#sizeBeforeIndex([III)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsOrder#valueBeforeCheck([III)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
