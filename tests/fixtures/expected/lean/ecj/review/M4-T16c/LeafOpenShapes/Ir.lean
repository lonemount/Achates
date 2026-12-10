import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Anon#<init>()V", params := [{ name := "this", ty := (.cls "review.Anon"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Ext#<init>()V", params := [{ name := "this", ty := (.cls "review.Ext"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Ext#get()I", params := [{ name := "this", ty := (.cls "review.Ext"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review.Ext" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafOpenShapes#mkAnon()V", params := [], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.LeafOpenShapes$1") }], body := [(.assign "t1" (.new "review.LeafOpenShapes$1") false), (.call "review.LeafOpenShapes$1#<init>()V" [(.load (.local "t1"))] (some "exact")), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafOpenShapes#mkLoc()V", params := [], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.LeafOpenShapes$1L2") }], body := [(.assign "t1" (.new "review.LeafOpenShapes$1L2") false), (.call "review.LeafOpenShapes$1L2#<init>()V" [(.load (.local "t1"))] (some "exact")), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafOpenShapes#tickExt(Lreview/Ext;)I", params := [{ name := "e", ty := (.cls "review.Ext"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "e")), (.assign "t1" (.call "review.Ext#get()I" [(.load (.local "e"))] (some "cha"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafOpenShapes#useAbs(Lreview/Abs;)I", params := [{ name := "a", ty := (.cls "review.Abs"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "t1" (.load (.field (.local "a") "review.Abs" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafOpenShapes#useAnon(Lreview/Anon;)I", params := [{ name := "a", ty := (.cls "review.Anon"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "t1" (.load (.field (.local "a") "review.Anon" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafOpenShapes#useBase2(Lreview/Base2;)I", params := [{ name := "b", ty := (.cls "review.Base2"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "review.Base2" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafOpenShapes#useExt(Lreview/Ext;)I", params := [{ name := "e", ty := (.cls "review.Ext"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "e")), (.assign "t1" (.load (.field (.local "e") "review.Ext" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafOpenShapes#useExtSub(Lreview/ExtSub;)I", params := [{ name := "e", ty := (.cls "review.ExtSub"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "e")), (.assign "t1" (.load (.field (.local "e") "review.ExtSub" "d")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafOpenShapes#useLoc(Lreview/Loc;)I", params := [{ name := "l", ty := (.cls "review.Loc"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "l")), (.assign "t1" (.load (.field (.local "l") "review.Loc" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafOpenShapes#useMid(Lreview/Mid;)I", params := [{ name := "m", ty := (.cls "review.Mid"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "m")), (.assign "t1" (.load (.field (.local "m") "review.Mid" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafOpenShapes#useShape(Lreview/Shape;)I", params := [{ name := "s", ty := (.cls "review.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "0")))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafOpenShapes#useTail(Lreview/Tail;)I", params := [{ name := "t", ty := (.cls "review.Tail"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "t")), (.assign "t1" (.load (.field (.local "t") "review.Tail" "t")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafOpenShapes$1#<init>()V", params := [{ name := "this", ty := (.cls "review.LeafOpenShapes$1"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.call "review.Anon#<init>()V" [(.load (.local "this"))] (some "exact")), (.ret none)], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafOpenShapes$1L2#<init>()V", params := [{ name := "this", ty := (.cls "review.LeafOpenShapes$1L2"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.call "review.Loc#<init>()V" [(.load (.local "this"))] (some "exact")), (.ret none)], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Loc#<init>()V", params := [{ name := "this", ty := (.cls "review.Loc"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17»]
  classes := [{ name := "review.Abs", kind := "abstract", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.AbsSub", kind := "abstract", super := "review.Base2", fields := [], «sealed» := none }, { name := "review.Anon", kind := "class", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.Base2", kind := "class", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.Ext", kind := "class", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.ExtSub", kind := "final", super := "review.Ext", fields := [{ name := "d", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.LeafOpenShapes$1", kind := "class", super := "review.Anon", fields := [], «sealed» := none }, { name := "review.LeafOpenShapes$1L2", kind := "class", super := "review.Loc", fields := [], «sealed» := none }, { name := "review.Loc", kind := "class", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.Mid", kind := "class", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.Shape", kind := "interface", super := "java.lang.Object", fields := [], «sealed» := none }, { name := "review.Tail", kind := "class", super := "review.Mid", fields := [{ name := "t", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "63f3f92ef511d58dd2f4568b80888cd35fa3954a266741d2cd80c669bc539916"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
