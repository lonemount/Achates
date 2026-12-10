import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.Copied#<init>([I)V", params := [{ name := "this", ty := (.cls "pitfall.Copied"), nullable := false, unsigned := false, kind := .ordinary }, { name := "src", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "c", ty := (.arr .I) }, { name := "i", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "src")), (.checkNonnull (.local "src")), (.checkNewsize (.alen (.local "src"))), (.assign "t1" (.newarray (.arr .I) (.alen (.local "src"))) false), (.assign "c" (.load (.local "t1")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "src")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "src"))) [(.brk 0)] []), (.checkNonnull (.local "src")), (.checkIndex (.local "src") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "src") (.load (.local "i")))) false), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.load (.local "i"))), (.store (.elem (.local "c") (.load (.local "i"))) (.load (.local "t2"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.checkNonnull (.local "this")), (.store (.field (.local "this") "pitfall.Copied" "w") (.load (.local "c"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.Copied#snapshot()[I", params := [{ name := "this", ty := (.cls "pitfall.Copied"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "c", ty := (.arr .I) }, { name := "i", ty := .I }, { name := "t3", ty := (.arr .I) }, { name := "t4", ty := (.arr .I) }, { name := "t5", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "pitfall.Copied" "w")) false), (.checkNonnull (.local "t1")), (.checkNewsize (.alen (.local "t1"))), (.assign "t2" (.newarray (.arr .I) (.alen (.local "t1"))) false), (.assign "c" (.load (.local "t2")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "this")), (.assign "t3" (.load (.field (.local "this") "pitfall.Copied" "w")) false), (.checkNonnull (.local "t3")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "t3"))) [(.brk 0)] []), (.checkNonnull (.local "this")), (.assign "t4" (.load (.field (.local "this") "pitfall.Copied" "w")) false), (.checkNonnull (.local "t4")), (.checkIndex (.local "t4") (.load (.local "i"))), (.assign "t5" (.load (.elem (.local "t4") (.load (.local "i")))) false), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.load (.local "i"))), (.store (.elem (.local "c") (.load (.local "i"))) (.load (.local "t5"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.Kept#<init>([I)V", params := [{ name := "this", ty := (.cls "pitfall.Kept"), nullable := false, unsigned := false, kind := .ordinary }, { name := "src", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "src")), (.checkNonnull (.local "this")), (.store (.field (.local "this") "pitfall.Kept" "w") (.load (.local "src"))), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.Kept#expose()[I", params := [{ name := "this", ty := (.cls "pitfall.Kept"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "pitfall.Kept" "w")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitObjDefensiveCopyKt#make([I)Lpitfall/Copied;", params := [{ name := "src", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "pitfall.Copied"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "pitfall.Copied") }], body := [(.checkNonnull (.local "src")), (.assign "t1" (.new "pitfall.Copied") false), (.call "pitfall.Copied#<init>([I)V" [(.load (.local "t1")), (.load (.local "src"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := [{ name := "pitfall.Copied", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "pitfall.Kept", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "e2490c3a8781422be02fa3536c609e2b686abe4b194ec00b519a8ed7e1a3d666"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.Copied#<init>([I)V", [], [(.nonnull 1), (.unshared 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.Copied#snapshot()[I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitObjDefensiveCopyKt#make([I)Lpitfall/Copied;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
