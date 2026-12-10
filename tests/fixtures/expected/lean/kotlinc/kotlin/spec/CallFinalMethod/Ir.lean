import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Acct#<init>(J)V", params := [{ name := "this", ty := (.cls "spec.Acct"), nullable := false, unsigned := false, kind := .ordinary }, { name := "balance", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Acct" "balance") (.load (.local "balance"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Acct#deposit(J)V", params := [{ name := "this", ty := (.cls "spec.Acct"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Acct" "balance")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Acct" "balance") (.binop "ladd" (.load (.local "t1")) (.load (.local "d")))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Acct#sign()I", params := [{ name := "this", ty := (.cls "spec.Acct"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Acct" "balance")) false), (.ite (.cmp "icmpgt" (.binop "lcmp" (.load (.local "t1")) (.const .J "0")) (.const .I "0")) [(.ret (some (.const .I "1")))] []), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "spec.Acct" "balance")) false), (.ite (.cmp "icmpge" (.binop "lcmp" (.load (.local "t2")) (.const .J "0")) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.ret (some (.const .I "-1")))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallFinalMethodKt#run(Lspec/Acct;J)I", params := [{ name := "a", ty := (.cls "spec.Acct"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.call "spec.Acct#deposit(J)V" [(.load (.local "a")), (.load (.local "d"))] (some "exact")), (.checkNonnull (.local "a")), (.call "spec.Acct#deposit(J)V" [(.load (.local "a")), (.binop "ladd" (.load (.local "d")) (.const .J "1"))] (some "exact")), (.checkNonnull (.local "a")), (.assign "t1" (.call "spec.Acct#sign()I" [(.load (.local "a"))] (some "exact"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallFinalMethodKt#viaNew(J)I", params := [{ name := "d", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Acct") }, { name := "a", ty := (.cls "spec.Acct") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "spec.Acct") false), (.call "spec.Acct#<init>(J)V" [(.load (.local "t1")), (.load (.local "d"))] (some "exact")), (.assign "a" (.load (.local "t1")) false), (.checkNonnull (.local "a")), (.call "spec.Acct#deposit(J)V" [(.load (.local "a")), (.unop "lneg" (.load (.local "d")))] (some "exact")), (.checkNonnull (.local "a")), (.assign "t2" (.call "spec.Acct#sign()I" [(.load (.local "a"))] (some "exact"))), (.ret (some (.load (.local "t2"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := [{ name := "spec.Acct", kind := "class", super := "java.lang.Object", fields := [{ name := "balance", ty := .J, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "763c852201449d3c6b3ea5a9a5798a863875ca832e96b2ca21c6882c56a27d56"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.Acct#<init>(J)V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.Acct#deposit(J)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.Acct#sign()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.CallFinalMethodKt#run(Lspec/Acct;J)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.CallFinalMethodKt#viaNew(J)I", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
