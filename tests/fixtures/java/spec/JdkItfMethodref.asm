// achates-fixture
// source: jvm-spec
// feature: JdkItfMethodref
// compilers: assembler
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// method: absRef
// method: maxRef
// method: bitCountRef
// method: absItf
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.Math#abs(I)I
// evidence: none
// method: maxItf
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.Math#max(II)I
// evidence: none
// method: bitCountItf
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.Integer#bitCount(I)I
// evidence: none
// method: copyItf
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
// evidence: none

; The reference kind of a linked JDK call (docs/ir-spec.md 7.2 E2 item 2: "the reference is a `CONSTANT_Methodref`, not an
; `InterfaceMethodref`"; L19 (a): the instruction is an `InterfaceMethodref` exactly when the owner is an interface).
; Each listed row appears twice, once the way a compiler writes it (a `Methodref`: `absRef`, `maxRef`, `bitCountRef`, ACCEPT) and once
; with `itf`, which makes the constant a `CONSTANT_InterfaceMethodref` (JVMS 4.4.2; allowed on `invokestatic` from major version 52,
; JVMS 4.9.1) although `java/lang/Math`, `java/lang/Integer` and `java/lang/System` are classes (`absItf`, `maxItf`, `bitCountItf`,
; `copyItf`). Resolution of an interface method on a class fails (JVMS 5.4.3.4, `IncompatibleClassChangeError`), so L19 (a) does not
; hold, the call is not linked, and the method is refused with `UNKNOWN_EXTERNAL` and the row's id. javac, ECJ and kotlinc never write
; a class method through an `InterfaceMethodref`, so only an assembler file holds the case. The rejects need no run (`evidence: none`).
.class spec/JdkItfMethodref 52
.method public static absRef (I)I
  iload_0
  invokestatic java/lang/Math abs (I)I
  ireturn
.end
.method public static maxRef (II)I
  iload_0
  iload_1
  invokestatic java/lang/Math max (II)I
  ireturn
.end
.method public static bitCountRef (I)I
  iload_0
  invokestatic java/lang/Integer bitCount (I)I
  ireturn
.end
.method public static absItf (I)I
  iload_0
  invokestatic java/lang/Math abs (I)I itf
  ireturn
.end
.method public static maxItf (II)I
  iload_0
  iload_1
  invokestatic java/lang/Math max (II)I itf
  ireturn
.end
.method public static bitCountItf (I)I
  iload_0
  invokestatic java/lang/Integer bitCount (I)I itf
  ireturn
.end
.method public static copyItf ([I[II)V
  aload_0
  iconst_0
  aload_1
  iconst_0
  iload_2
  invokestatic java/lang/System arraycopy (Ljava/lang/Object;ILjava/lang/Object;II)V itf
  return
.end
