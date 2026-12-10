import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Mixer#mix(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }, { name := "t4", ty := .I }, { name := "t5", ty := .I }, { name := "t6", ty := (.arr .I) }, { name := "t7", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.Tables" "M" (.arr (.arr .I)))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.binop "iand" (.load (.local "x")) (.const .I "1"))), (.assign "t2" (.load (.elem (.local "t1") (.binop "iand" (.load (.local "x")) (.const .I "1")))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "1")), (.assign "t3" (.load (.elem (.local "t2") (.const .I "1"))) false), (.assign "t4" (.call "java.lang.Math#abs(I)I" [(.load (.local "x"))] none)), (.assign "t5" (.call "java.lang.Math#max(II)I" [(.load (.local "t3")), (.binop "ishr" (.load (.local "t4")) (.const .I "1"))] none)), (.assign "t6" (.load (.static "ownership.Tables" "W" (.arr .I))) false), (.checkNonnull (.local "t6")), (.checkIndex (.local "t6") (.binop "iand" (.binop "ishr" (.load (.local "x")) (.const .I "1")) (.const .I "3"))), (.assign "t7" (.load (.elem (.local "t6") (.binop "iand" (.binop "ishr" (.load (.local "x")) (.const .I "1")) (.const .I "3")))) false), (.ret (some (.binop "ixor" (.load (.local "t5")) (.load (.local "t7")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkConstPackage#load([I)V", params := [{ name := "dst", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.Tables" "W" (.arr .I))) false), (.assign "t2" (.load (.static "ownership.Tables" "W" (.arr .I))) false), (.checkNonnull (.local "t2")), (.checkNonnull (.local "t1")), (.checkNonnull (.local "dst")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "t1")), (.const .I "0"), (.load (.local "dst")), (.const .I "0"), (.alen (.local "t2"))] none), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkConstPackage#scaled(I)[I", params := [{ name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := (.arr .I) }, { name := "c", ty := (.arr .I) }, { name := "i", ty := .I }, { name := "t4", ty := .I }, { name := "t5", ty := .I }, { name := "t6", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.Tables" "W" (.arr .I))) false), (.assign "t2" (.load (.static "ownership.Tables" "W" (.arr .I))) false), (.checkNonnull (.local "t2")), (.checkNonnull (.local "t1")), (.assign "t3" (.call "java.util.Arrays#copyOf([II)[I" [(.load (.local "t1")), (.alen (.local "t2"))] none)), (.assign "c" (.load (.local "t3")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "c")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "c"))) [(.brk 0)] []), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.load (.local "i"))), (.assign "t4" (.load (.elem (.local "c") (.load (.local "i")))) false), (.assign "t5" (.call "java.lang.Math#min(II)I" [(.binop "imul" (.load (.local "t4")) (.load (.local "k"))), (.const .I "100")] none)), (.assign "t6" (.call "java.lang.Math#max(II)I" [(.const .I "-100"), (.load (.local "t5"))] none)), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.load (.local "i"))), (.store (.elem (.local "c") (.load (.local "i"))) (.load (.local "t6"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkConstPackage#score(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.Tables" "W" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.binop "iand" (.load (.local "x")) (.const .I "3"))), (.assign "t2" (.load (.elem (.local "t1") (.binop "iand" (.load (.local "x")) (.const .I "3")))) false), (.assign "t3" (.call "java.lang.Math#abs(I)I" [(.load (.local "t2"))] none)), (.assign "t4" (.call "java.lang.Integer#bitCount(I)I" [(.load (.local "x"))] none)), (.ret (some (.binop "iadd" (.load (.local "t3")) (.load (.local "t4")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkConstPackage#viaHelper(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "ownership.Mixer#mix(I)I" [(.load (.local "x"))] none)), (.assign "t2" (.call "java.lang.Integer#numberOfTrailingZeros(I)I" [(.load (.local "x"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkConstPackage#window([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := (.arr .I) }, { name := "t4", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "t2" (.call "java.lang.Math#min(II)I" [(.load (.local "t1")), (.load (.local "k"))] none)), (.assign "t3" (.load (.static "ownership.Tables" "W" (.arr .I))) false), (.checkNonnull (.local "t3")), (.checkIndex (.local "t3") (.binop "iand" (.load (.local "i")) (.const .I "3"))), (.assign "t4" (.load (.elem (.local "t3") (.binop "iand" (.load (.local "i")) (.const .I "3")))) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.binop "imul" (.load (.local "t2")) (.load (.local "t4")))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkConstPackage#wipe([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "java.lang.Math#abs(I)I" [(.load (.local "v"))] none)), (.assign "t2" (.call "java.lang.Math#min(II)I" [(.load (.local "t1")), (.const .I "50")] none)), (.checkNonnull (.local "a")), (.call "java.util.Arrays#fill([II)V" [(.load (.local "a")), (.load (.local "t2"))] none), (.ret none)], outlines := [] })

def «#constant9c6be032ece6c2661a8a2618d4f501f1e526c75b461061afa43666eed13237fcnode0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "1"), (.scalar "2")] }

def «#constant9c6be032ece6c2661a8a2618d4f501f1e526c75b461061afa43666eed13237fcnode1» : _root_.Sem.Ir.ConstantArray :=
  { id := 1, ty := (.arr .I), elements := [(.scalar "3"), (.scalar "4")] }

def «#constant9c6be032ece6c2661a8a2618d4f501f1e526c75b461061afa43666eed13237fcnode2» : _root_.Sem.Ir.ConstantArray :=
  { id := 2, ty := (.arr (.arr .I)), elements := [(.ref 0), (.ref 1)] }

def «#constant9c6be032ece6c2661a8a2618d4f501f1e526c75b461061afa43666eed13237fc» : _root_.Sem.Ir.Constant :=
  (.array "ownership.Tables" "M" (.arr (.arr .I)) 2 [«#constant9c6be032ece6c2661a8a2618d4f501f1e526c75b461061afa43666eed13237fcnode0», «#constant9c6be032ece6c2661a8a2618d4f501f1e526c75b461061afa43666eed13237fcnode1», «#constant9c6be032ece6c2661a8a2618d4f501f1e526c75b461061afa43666eed13237fcnode2»])

def «#constant985c1830d40ae5f387eac9d301746e730039aed24119b2ba7848d1e1e0cd8f09node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "-3"), (.scalar "8"), (.scalar "-13"), (.scalar "21")] }

def «#constant985c1830d40ae5f387eac9d301746e730039aed24119b2ba7848d1e1e0cd8f09» : _root_.Sem.Ir.Constant :=
  (.array "ownership.Tables" "W" (.arr .I) 0 [«#constant985c1830d40ae5f387eac9d301746e730039aed24119b2ba7848d1e1e0cd8f09node0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := [«#constant9c6be032ece6c2661a8a2618d4f501f1e526c75b461061afa43666eed13237fc», «#constant985c1830d40ae5f387eac9d301746e730039aed24119b2ba7848d1e1e0cd8f09»]
}

def sha256 : _root_.String := "cdaedb1eddf3b2979c8e0d6bfdf0adc730684334cbf84931e677a342b6e5e87c"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.Mixer#mix(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnJdkConstPackage#load([I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnJdkConstPackage#scaled(I)[I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnJdkConstPackage#score(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnJdkConstPackage#viaHelper(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnJdkConstPackage#window([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnJdkConstPackage#wipe([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
