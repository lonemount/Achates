; Reviewer probe for M6-T2f, round 2 (docs/reviews/M6-T2f.md): F1's repair in its neighbourhood. No fixture marker: run.sh assembles it
; with the product's assembler (tools/Probe2f.java asm) and lifts it with `achates extract --compiler assembler --closure` beside the
; pinned jar; the verdicts pinned are the IR's (expected/hide2f.txt): the checker refuses these classes by its leaf rule (ownership 3).
; IR 3.1: a `field` place's `class` is the class that declares the field, found by JVMS 5.4.3.2 (name and descriptor: the class, its
; superinterfaces, then its superclass). 3.2.3 rule 7 reads the type of that class's instance field of the place's name: one only
; (V-CLS-1). So the rule must read the declaring class's field, not the one that the base's class declares under the same name.
;   up      Q (extends P) declares int b; P declares byte b. getfield Q.b:B resolves to P's byte b: the UByte row links.
;   down    getfield Q.b:I is Q's own int b: UNKNOWN_EXTERNAL:kotlin.UByte#constructor-impl(B)B (KU2).
;   up2     Q2 (extends P2) declares byte b; P2 int b. getfield Q2.b:I resolves to P2's int b: UNKNOWN_EXTERNAL at the row.
;   down2   getfield Q2.b:B is Q2's own byte b: links.
;   pUp     up's read as the program's idB(B)I argument: linked (L19 (d)).
;   pUp2    up2's read as idB's argument: UNKNOWN_EXTERNAL:review2f.U#idB(B)I.
;   iface   Q3 (extends P3, byte b) implements I3, whose static b is a byte: getfield Q3.b:B resolves to I3's static field (the
;           superinterfaces come before the superclass), so the JVM throws IncompatibleClassChangeError: UNSUPPORTED_INSN:getfield.
;   iface4  Q4 (extends P3) implements I4, whose static b is an int: getfield Q4.b:B resolves to P3's byte b: links.
;   dup     D declares int b and byte b, both instance fields: not an object class (V-CLS-1), the read refused.
;   dup2    D2 the same in the other order, read as the int: refused likewise (no first-match by name can prove it).
;   wit*    each builds its object and calls one of the above with the ints it is given (the IR's callees).
.class review2f/P 52
.field public b B
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class review2f/Q 52
.super review2f/P
.field public b I
.method public <init> ()V
  aload_0
  invokespecial review2f/P <init> ()V
  return
.end
.class review2f/P2 52
.field public b I
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class review2f/Q2 52
.super review2f/P2
.field public b B
.method public <init> ()V
  aload_0
  invokespecial review2f/P2 <init> ()V
  return
.end
.class interface review2f/I3 52
.field public static final b B
.class interface review2f/I4 52
.field public static final b I
.class review2f/P3 52
.field public b B
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class review2f/Q3 52
.super review2f/P3
.implements review2f/I3
.method public <init> ()V
  aload_0
  invokespecial review2f/P3 <init> ()V
  return
.end
.class review2f/Q4 52
.super review2f/P3
.implements review2f/I4
.method public <init> ()V
  aload_0
  invokespecial review2f/P3 <init> ()V
  return
.end
.class review2f/D 52
.field public b I
.field public b B
.class review2f/D2 52
.field public b B
.field public b I
.class review2f/U 52
.method public static up (Lreview2f/Q;)I
  aload_0
  getfield review2f/Q b B
  invokestatic kotlin/UByte constructor-impl (B)B
  ireturn
.end
.method public static down (Lreview2f/Q;)I
  aload_0
  getfield review2f/Q b I
  invokestatic kotlin/UByte constructor-impl (B)B
  ireturn
.end
.method public static up2 (Lreview2f/Q2;)I
  aload_0
  getfield review2f/Q2 b I
  invokestatic kotlin/UByte constructor-impl (B)B
  ireturn
.end
.method public static down2 (Lreview2f/Q2;)I
  aload_0
  getfield review2f/Q2 b B
  invokestatic kotlin/UByte constructor-impl (B)B
  ireturn
.end
.method public static pUp (Lreview2f/Q;)I
  aload_0
  getfield review2f/Q b B
  invokestatic review2f/U idB (B)I
  ireturn
.end
.method public static pUp2 (Lreview2f/Q2;)I
  aload_0
  getfield review2f/Q2 b I
  invokestatic review2f/U idB (B)I
  ireturn
.end
.method public static idB (B)I
  iload_0
  ireturn
.end
.method public static iface (Lreview2f/Q3;)I
  aload_0
  getfield review2f/Q3 b B
  invokestatic kotlin/UByte constructor-impl (B)B
  ireturn
.end
.method public static iface4 (Lreview2f/Q4;)I
  aload_0
  getfield review2f/Q4 b B
  invokestatic kotlin/UByte constructor-impl (B)B
  ireturn
.end
.method public static dup (Lreview2f/D;)I
  aload_0
  getfield review2f/D b B
  invokestatic kotlin/UByte constructor-impl (B)B
  ireturn
.end
.method public static dup2 (Lreview2f/D2;)I
  aload_0
  getfield review2f/D2 b I
  invokestatic kotlin/UByte constructor-impl (B)B
  ireturn
.end
.method public static witUp (II)I
  new review2f/Q
  dup
  invokespecial review2f/Q <init> ()V
  astore_2
  aload_2
  iload_0
  putfield review2f/Q b I
  aload_2
  iload_1
  i2b
  putfield review2f/Q b B
  aload_2
  invokestatic review2f/U up (Lreview2f/Q;)I
  ireturn
.end
.method public static witDown2 (II)I
  new review2f/Q2
  dup
  invokespecial review2f/Q2 <init> ()V
  astore_2
  aload_2
  iload_0
  putfield review2f/Q2 b I
  aload_2
  iload_1
  i2b
  putfield review2f/Q2 b B
  aload_2
  invokestatic review2f/U down2 (Lreview2f/Q2;)I
  ireturn
.end
.method public static witP (II)I
  new review2f/Q
  dup
  invokespecial review2f/Q <init> ()V
  astore_2
  aload_2
  iload_0
  putfield review2f/Q b I
  aload_2
  iload_1
  i2b
  putfield review2f/Q b B
  aload_2
  invokestatic review2f/U pUp (Lreview2f/Q;)I
  ireturn
.end
.method public static witIface4 (I)I
  new review2f/Q4
  dup
  invokespecial review2f/Q4 <init> ()V
  astore_1
  aload_1
  iload_0
  i2b
  putfield review2f/Q4 b B
  aload_1
  invokestatic review2f/U iface4 (Lreview2f/Q4;)I
  ireturn
.end
