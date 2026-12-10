import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Fin#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.Fin"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Fin" "v") (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Fin#add(I)I", params := [{ name := "this", ty := (.cls "spec.Fin"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Fin" "v")) false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "d")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Fin#set(I)V", params := [{ name := "this", ty := (.cls "spec.Fin"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Fin" "v") (.load (.local "d"))), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Leaf#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.Leaf"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Leaf" "v") (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Leaf#add(I)I", params := [{ name := "this", ty := (.cls "spec.Leaf"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Leaf" "v")) false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "d")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Sq#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.Sq"), nullable := false, unsigned := false, kind := .ordinary }, { name := "s", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Sq" "s") (.load (.local "s"))), (.ret none)], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Sq#area()I", params := [{ name := "this", ty := (.cls "spec.Sq"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Sq" "s")) false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "spec.Sq" "s")) false), (.ret (some (.binop "imul" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvCalls#argsInOrder(Lspec/Fin;I)I", params := [{ name := "f", ty := (.cls "spec.Fin"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "f")), (.assign "t1" (.call "spec.Fin#add(I)I" [(.load (.local "f")), (.load (.local "x"))] (some "exact"))), (.checkNonnull (.local "f")), (.assign "t2" (.call "spec.Fin#add(I)I" [(.load (.local "f")), (.binop "iadd" (.load (.local "x")) (.const .I "1"))] (some "exact"))), (.assign "t3" (.call "spec.TvCalls#pair(II)I" [(.load (.local "t1")), (.load (.local "t2"))] none)), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvCalls#callThrows(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.TvCalls#thrower(I)I" [(.load (.local "x"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvCalls#callWide(I)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }], body := [(.assign "t1" (.call "spec.TvCalls#wide(JI)J" [(.conv "i2l" (.load (.local "x"))), (.load (.local "x"))] none)), (.assign "t2" (.call "spec.TvCalls#wide(JI)J" [(.const .J "1099511627776"), (.load (.local "x"))] none)), (.ret (some (.binop "ladd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvCalls#dropped(I)V", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.call "spec.TvCalls#thrower(I)I" [(.load (.local "x"))] none), (.ret none)], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvCalls#narrowArgs(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "s0", ty := .I }, { name := "s1", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t1" (.call "spec.TvCalls#takesChar(C)I" [(.conv "i2c" (.load (.local "x")))] none)), (.assign "t2" (.call "spec.TvCalls#takesByte(B)I" [(.conv "i2b" (.load (.local "x")))] none)), (.assign "s0" (.binop "iadd" (.load (.local "t1")) (.load (.local "t2"))) false), (.ite (.cmp "icmple" (.load (.local "x")) (.const .I "0")) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "1") false)]), (.assign "t3" (.call "spec.TvCalls#takesBool(Z)I" [(.load (.local "s1"))] none)), (.ret (some (.binop "iadd" (.load (.local "s0")) (.load (.local "t3")))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvCalls#nested(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t1" (.call "spec.TvCalls#twice(I)I" [(.load (.local "x"))] none)), (.assign "t2" (.call "spec.TvCalls#twice(I)I" [(.load (.local "t1"))] none)), (.assign "t3" (.call "spec.TvCalls#twice(I)I" [(.load (.local "t2"))] none)), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvCalls#newFinal(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Fin") }, { name := "f", ty := (.cls "spec.Fin") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "spec.Fin") false), (.call "spec.Fin#<init>(I)V" [(.load (.local "t1")), (.load (.local "x"))] (some "exact")), (.assign "f" (.load (.local "t1")) false), (.checkNonnull (.local "f")), (.assign "t2" (.call "spec.Fin#add(I)I" [(.load (.local "f")), (.const .I "1")] (some "exact"))), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvCalls#newLeaf(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Leaf") }, { name := "l", ty := (.cls "spec.Leaf") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "spec.Leaf") false), (.call "spec.Leaf#<init>(I)V" [(.load (.local "t1")), (.load (.local "x"))] (some "exact")), (.assign "l" (.load (.local "t1")) false), (.checkNonnull (.local "l")), (.assign "t2" (.call "spec.Leaf#add(I)I" [(.load (.local "l")), (.const .I "1")] (some "cha"))), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvCalls#pair(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.binop "imul" (.load (.local "a")) (.const .I "7")) (.load (.local "b")))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvCalls#takesBool(Z)I", params := [{ name := "z", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "z_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "z_1" (.conv "ofBool" (.load (.local "z"))) false), (.ite (.cmp "icmpeq" (.load (.local "z_1")) (.const .I "0")) [(.assign "s0" (.const .I "6") false)] [(.assign "s0" (.const .I "5") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvCalls#takesByte(B)I", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ret (some (.binop "isub" (.load (.local "b_1")) (.const .I "1"))))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvCalls#takesChar(C)I", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.ret (some (.binop "iadd" (.load (.local "c_1")) (.const .I "1"))))], outlines := [] })

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvCalls#thrower(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "0")) [(.ret (some (.load (.local "x"))))] []), (.throw "java.lang.IllegalArgumentException")], outlines := [] })

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvCalls#twice(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.const .I "2") (.load (.local "x")))))], outlines := [] })

def «#method21» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvCalls#viaFinal(Lspec/Fin;I)I", params := [{ name := "f", ty := (.cls "spec.Fin"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "f")), (.assign "t1" (.call "spec.Fin#add(I)I" [(.load (.local "f")), (.load (.local "x"))] (some "exact"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method22» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvCalls#viaIfaceLocal(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Sq") }, { name := "s", ty := (.cls "spec.Sq") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "spec.Sq") false), (.call "spec.Sq#<init>(I)V" [(.load (.local "t1")), (.load (.local "x"))] (some "exact")), (.assign "s" (.load (.local "t1")) false), (.checkNonnull (.local "s")), (.assign "t2" (.call "spec.Sq#area()I" [(.load (.local "s"))] (some "cha"))), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method23» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvCalls#viaLeaf(Lspec/Leaf;I)I", params := [{ name := "l", ty := (.cls "spec.Leaf"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "l")), (.assign "t1" (.call "spec.Leaf#add(I)I" [(.load (.local "l")), (.load (.local "x"))] (some "cha"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method24» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvCalls#viaStatic(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "spec.TvCalls#twice(I)I" [(.load (.local "x"))] none)), (.assign "t2" (.call "spec.TvCalls#twice(I)I" [(.binop "iadd" (.load (.local "x")) (.const .I "1"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method25» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvCalls#voidCall(Lspec/Fin;I)I", params := [{ name := "f", ty := (.cls "spec.Fin"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "f")), (.call "spec.Fin#set(I)V" [(.load (.local "f")), (.load (.local "x"))] (some "exact")), (.checkNonnull (.local "f")), (.assign "t1" (.load (.field (.local "f") "spec.Fin" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method26» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvCalls#wide(JI)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ladd" (.load (.local "a")) (.conv "i2l" (.load (.local "b"))))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20», «#method21», «#method22», «#method23», «#method24», «#method25», «#method26»]
  classes := [{ name := "spec.Fin", kind := "final", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Leaf", kind := "class", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Sq", kind := "final", super := "java.lang.Object", fields := [{ name := "s", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "8dd4370bf1e7dc7acf52af7f6f2ba080fea6b2712ca716d2b15a8300594a831b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.Fin#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Fin#add(I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Fin#set(I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Leaf#<init>(I)V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.Leaf#add(I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.Sq#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Sq#area()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvCalls#argsInOrder(Lspec/Fin;I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvCalls#callThrows(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvCalls#callWide(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvCalls#dropped(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvCalls#narrowArgs(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvCalls#nested(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvCalls#newFinal(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvCalls#newLeaf(I)I", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.TvCalls#pair(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvCalls#takesBool(Z)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvCalls#takesByte(B)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvCalls#takesChar(C)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvCalls#thrower(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvCalls#twice(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvCalls#viaFinal(Lspec/Fin;I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvCalls#viaIfaceLocal(I)I", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.TvCalls#viaLeaf(Lspec/Leaf;I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.TvCalls#viaStatic(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvCalls#voidCall(Lspec/Fin;I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvCalls#wide(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
