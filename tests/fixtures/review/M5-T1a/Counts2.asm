; Probes of review M5-T1a step 0, round 2 (docs/reviews/M5-T1a.md, "Step 0, round 2"): D3's exact element count, as redesigned
; ("an allocation with counts c1 ... ck creates c1 + c1*c2 + ... + c1*...*ck elements ... computed exactly (never in fixed-width
; arithmetic), is at most N"; "No count is negative"). Not a judged fixture (no marker): the reason codes are M5-T1a's text's.
;
; Each class has the shape of D1 to D3 but for the count: superclass java/lang/Object, a <clinit> of constant pushes, one or more
; allocations whose counts are the pushes just before them, putstatic of its own static final field, return. f() is the read a
; lifted method makes. What tools/Probe5.java reads (exactly, with BigInteger), and what the pinned JVM does (run.sh):
;   Wrap64       [[[I  counts 239075442, 110376, 699052    elements 2^64 + 2 exactly. A sum in 64-bit arithmetic wraps to 2,
;                                                          so a lifter that counts in long admits it for any N >= 2. Outside
;                                                          by the text for every N below 2^64 + 2. JVM: OutOfMemoryError.
;   Wrap32       [[I   counts 65536, 65536                 elements 4,295,032,832. In 32-bit arithmetic: 65,536. Outside by the
;                                                          text for every N below its count. JVM: OutOfMemoryError.
;   LdcMax       [I    count 2147483647 (ldc)              elements 2^31 - 1: outside for N below that. JVM: OutOfMemoryError.
;   ZeroFirst    [[I   counts 0, 2147483647                elements 0 (no later dimension is created, JVMS 6.5): in the form for
;                                                          every N. JVM: T is an empty [[I.
;   ZeroMid      [[[I  counts 3, 0, 2147483647             elements 3 + 0 + 0 = 3: in. JVM: three empty [[I rows.
;   NegAfterZero [[I   counts 0, -1                        a negative count: outside. JVM: NegativeArraySizeException (the JVM
;                                                          checks every count, even after a zero).
;   FewerDims    [[[I  multianewarray with 2 of 3 dims     elements 2 + 6 = 8, and the six [I elements are null: D5 refuses
;                      (counts 2, 3)                       the value. JVM: f() throws NullPointerException.
;   FewerFilled  [[I   multianewarray with 1 of 2 dims     elements 2 + 1 + 1 = 4 (each newarray counts): in. JVM: T = {{0},{0}}.
;                      (count 2), rows by newarray 1
; None of these is a finding: the redesigned text counts each of them as the JVM allocates. They pin the count for M5-T1d's
; module tests and for M5-F3b's mutant "the product counted as a sum" and a count in fixed-width arithmetic.
.class review/Wrap64 52
.field public static final T [[[I
.method static <clinit> ()V
  ldc 239075442
  ldc 110376
  ldc 699052
  multianewarray [[[I 3
  putstatic review/Wrap64 T [[[I
  return
.end
.method public static f ()I
  getstatic review/Wrap64 T [[[I
  arraylength
  ireturn
.end

.class review/Wrap32 52
.field public static final T [[I
.method static <clinit> ()V
  ldc 65536
  ldc 65536
  multianewarray [[I 2
  putstatic review/Wrap32 T [[I
  return
.end
.method public static f ()I
  getstatic review/Wrap32 T [[I
  arraylength
  ireturn
.end

.class review/LdcMax 52
.field public static final T [I
.method static <clinit> ()V
  ldc 2147483647
  newarray int
  putstatic review/LdcMax T [I
  return
.end
.method public static f ()I
  getstatic review/LdcMax T [I
  arraylength
  ireturn
.end

.class review/ZeroFirst 52
.field public static final T [[I
.method static <clinit> ()V
  iconst_0
  ldc 2147483647
  multianewarray [[I 2
  putstatic review/ZeroFirst T [[I
  return
.end
.method public static f ()I
  getstatic review/ZeroFirst T [[I
  arraylength
  ireturn
.end

.class review/ZeroMid 52
.field public static final T [[[I
.method static <clinit> ()V
  iconst_3
  iconst_0
  ldc 2147483647
  multianewarray [[[I 3
  putstatic review/ZeroMid T [[[I
  return
.end
.method public static f ()I
  getstatic review/ZeroMid T [[[I
  arraylength
  ireturn
.end

.class review/NegAfterZero 52
.field public static final T [[I
.method static <clinit> ()V
  iconst_0
  iconst_m1
  multianewarray [[I 2
  putstatic review/NegAfterZero T [[I
  return
.end
.method public static f ()I
  getstatic review/NegAfterZero T [[I
  arraylength
  ireturn
.end

.class review/FewerDims 52
.field public static final T [[[I
.method static <clinit> ()V
  iconst_2
  iconst_3
  multianewarray [[[I 2
  putstatic review/FewerDims T [[[I
  return
.end
.method public static f ()I
  getstatic review/FewerDims T [[[I
  iconst_0
  aaload
  iconst_0
  aaload
  arraylength
  ireturn
.end

.class review/FewerFilled 52
.field public static final T [[I
.method static <clinit> ()V
  iconst_2
  multianewarray [[I 1
  dup
  iconst_0
  iconst_1
  newarray int
  aastore
  dup
  iconst_1
  iconst_1
  newarray int
  aastore
  putstatic review/FewerFilled T [[I
  return
.end
.method public static f ()I
  getstatic review/FewerFilled T [[I
  iconst_1
  aaload
  arraylength
  ireturn
.end
