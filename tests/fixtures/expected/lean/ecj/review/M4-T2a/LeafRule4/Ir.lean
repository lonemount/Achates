import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafRule4#readAnon(Lreview/LeafRule4$AnonBase;)I", params := [{ name := "a", ty := (.cls "review.LeafRule4$AnonBase"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "t1" (.load (.field (.local "a") "review.LeafRule4$AnonBase" "x")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafRule4#readLeaf(Lreview/LeafRule4$Leaf;)I", params := [{ name := "l", ty := (.cls "review.LeafRule4$Leaf"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "l")), (.assign "t1" (.load (.field (.local "l") "review.LeafRule4$Leaf" "x")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafRule4#readOpen(Lreview/LeafRule4$Open;)I", params := [{ name := "o", ty := (.cls "review.LeafRule4$Open"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "o")), (.assign "t1" (.load (.field (.local "o") "review.LeafRule4$Open" "x")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := [{ name := "review.LeafRule4$1", kind := "class", super := "review.LeafRule4$AnonBase", fields := [], «sealed» := none }, { name := "review.LeafRule4$AnonBase", kind := "class", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.LeafRule4$Leaf", kind := "class", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.LeafRule4$Open", kind := "class", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.LeafRule4$Sub", kind := "class", super := "review.LeafRule4$Open", fields := [], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "1dbdb1c549f8de40cc18667c9a257359d6803b2f7184ea032ac1ee0588241ecb"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.LeafRule4#readLeaf(Lreview/LeafRule4$Leaf;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
