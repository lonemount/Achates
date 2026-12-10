// achates-fixture
// source: jvm-spec
// feature: CallNarrowExnCtorRaw
// compilers: assembler
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: takeByte(B)I
// method: modeledDropThenInRange(I)I
// method: dropThenInRange(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.IllegalStateException#<init>(Ljava/lang/Throwable;)V
// evidence: none
// method: dropThenRaw(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.IllegalStateException#<init>(Ljava/lang/Throwable;)V, UNKNOWN_EXTERNAL:spec.CallNarrowExnCtorRaw#takeByte(B)I
// evidence: none
// method: modeledDropThenRaw(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:spec.CallNarrowExnCtorRaw#takeByte(B)I
// evidence: none
// method: rawThenDrop(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.IllegalStateException#<init>(Ljava/lang/Throwable;)V, UNKNOWN_EXTERNAL:spec.CallNarrowExnCtorRaw#takeByte(B)I
// evidence: none

; An exception made with a constructor that has no model and dropped, in front of or behind a call whose `byte` argument is a raw
; `int` (docs/ir-spec.md L35, L19 (d), 3.2.3). `IllegalStateException(Throwable)` is not `()V` or `(String)V`, so its call has no
; model (`UNKNOWN_EXTERNAL`, the callee's id) and the exception entry stays uninitialized until the `pop`. The narrow call is a
; separate question: (d) is decided on the block form with every call translated, for a caller that steps 1 to 3 of section 7 did not
; refuse, and a refused constructor is a step-4 reason. So the constant 300, outside a byte, still makes `takeByte` unlinked for this
; caller (`UNKNOWN_EXTERNAL:...takeByte(B)I`) and the constant 100 does not. Javac, ECJ and kotlinc never leave a raw constant in front of
; a `byte` parameter, so this is a listing.
; `dropThenInRange`: the constructor alone (the argument 100 is in range). `dropThenRaw`: both reasons. `modeledDropThenRaw`: the
; exception is made with `(String)V`, which has a model, so the only reason is the narrow call's. `rawThenDrop`: the order is the
; other way round, with the same two reasons. `modeledDropThenInRange`: nothing is refused.
.class spec/CallNarrowExnCtorRaw 52
.method public static takeByte (B)I
  iload_0
  ireturn
.end
.method public static dropThenInRange (I)I
  new java/lang/IllegalStateException
  dup
  aconst_null
  invokespecial java/lang/IllegalStateException <init> (Ljava/lang/Throwable;)V
  pop
  bipush 100
  invokestatic spec/CallNarrowExnCtorRaw takeByte (B)I
  ireturn
.end
.method public static dropThenRaw (I)I
  new java/lang/IllegalStateException
  dup
  aconst_null
  invokespecial java/lang/IllegalStateException <init> (Ljava/lang/Throwable;)V
  pop
  sipush 300
  invokestatic spec/CallNarrowExnCtorRaw takeByte (B)I
  ireturn
.end
.method public static modeledDropThenRaw (I)I
  new java/lang/IllegalStateException
  dup
  ldc "m"
  invokespecial java/lang/IllegalStateException <init> (Ljava/lang/String;)V
  pop
  sipush 300
  invokestatic spec/CallNarrowExnCtorRaw takeByte (B)I
  ireturn
.end
.method public static modeledDropThenInRange (I)I
  new java/lang/IllegalStateException
  dup
  ldc "m"
  invokespecial java/lang/IllegalStateException <init> (Ljava/lang/String;)V
  pop
  bipush 100
  invokestatic spec/CallNarrowExnCtorRaw takeByte (B)I
  ireturn
.end
.method public static rawThenDrop (I)I
  sipush 300
  invokestatic spec/CallNarrowExnCtorRaw takeByte (B)I
  new java/lang/IllegalStateException
  dup
  aconst_null
  invokespecial java/lang/IllegalStateException <init> (Ljava/lang/Throwable;)V
  pop
  ireturn
.end
