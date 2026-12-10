; The M5-F3b review's assembler probes (a helper listing, not a fixture: no marker, no header). tools/Plant6.java assembles it with
; the product's test assembler (achates.fixture.Assembler, docs/fixture-format.md section 7) into the class directory of the Java
; probes, and lifts its readers by group (tools/runs.txt). Each class is a shape no javac class has.
;   BTwoT      two static fields T, [I and [J (d1-descriptor-ignored: the [J read looked up as the [I field).
;   BWr        a method of D writes T through `putstatic review/BWrSub T` (d2-writer-scan-named-owner-only: no writer).
;   BWr2       reset() writes T and no entry reaches it (d2-writer-scan-reachable-only: no writer); BWr3: the entry calls reset().
;   BHandler   a <clinit> with an exception handler (d3-handler-allowed).
;   BTwoClinit version 49: <clinit>()V in the form and a <clinit>(I)V that reads another class's field (d3-second-clinit-unchecked).
;   BV50       version 50 (d4-version50-allowed). Since M5-T1-f1 its own reader at() is refused by step 1's class row too (L12: V(BV50)
;              holds BV50 at 50), so the mutant drops only D4's reason there; BV50R, a reader at 65, reads BV50.T with no class row
;              (L38.4's version refusal alone: the mutant extracts it).
;   BRa, BRb, BRz  BRz at version 49 merges a BRa and a BRb (the old verifier loads both): D alone does not link; it does when the
;              loader holds the classes D of earlier reads (d4-loader-reused) or the class path (d4-loader-defines-classpath).
;   BNullTop   N is never assigned: null after initialization (null-value-unchecked: an empty constant); K beside it.
;   BRawNarrow an int passed to fill([BB)V with no proof of range (lift-jdk-narrow-arg-range-unchecked).
.class review/BTwoT 65
.field static final T [I
.field static final T [J
.method static <clinit> ()V
  iconst_1
  newarray int
  dup
  iconst_0
  iconst_5
  iastore
  putstatic review/BTwoT T [I
  iconst_1
  newarray long
  dup
  iconst_0
  ldc 9L
  lastore
  putstatic review/BTwoT T [J
  return
.end
.method static readInts ()I
  getstatic review/BTwoT T [I
  iconst_0
  iaload
  ireturn
.end
.method static readLongs ()J
  getstatic review/BTwoT T [J
  iconst_0
  laload
  lreturn
.end

.class review/BWr 65
.field static final T [I
.method static <clinit> ()V
  iconst_1
  newarray int
  putstatic review/BWr T [I
  return
.end
.method static reset ()V
  iconst_2
  newarray int
  putstatic review/BWrSub T [I
  return
.end
.method static at ()I
  getstatic review/BWr T [I
  arraylength
  ireturn
.end

.class review/BWrSub 65
.super review/BWr

.class review/BWr2 65
.field static final T [I
.method static <clinit> ()V
  iconst_1
  newarray int
  putstatic review/BWr2 T [I
  return
.end
.method static reset ()V
  iconst_2
  newarray int
  putstatic review/BWr2 T [I
  return
.end
.method static at ()I
  getstatic review/BWr2 T [I
  arraylength
  ireturn
.end

.class review/BWr3 65
.field static final T [I
.method static <clinit> ()V
  iconst_1
  newarray int
  putstatic review/BWr3 T [I
  return
.end
.method static reset ()V
  iconst_2
  newarray int
  putstatic review/BWr3 T [I
  return
.end
.method static at ()I
  invokestatic review/BWr3 reset ()V
  getstatic review/BWr3 T [I
  arraylength
  ireturn
.end

.class review/BHandler 65
.field static final T [I
.method static <clinit> ()V
.catch any L0 L1 H
L0:
  iconst_1
  newarray int
  putstatic review/BHandler T [I
L1:
  return
H:
  pop
  return
.end
.method static at ()I
  getstatic review/BHandler T [I
  arraylength
  ireturn
.end

.class review/BTwoClinit 49
.field static final T [I
.method static <clinit> ()V
  iconst_1
  newarray int
  putstatic review/BTwoClinit T [I
  return
.end
.method static <clinit> (I)V
  getstatic java/lang/System out Ljava/io/PrintStream;
  pop
  return
.end
.method static at ()I
  getstatic review/BTwoClinit T [I
  arraylength
  ireturn
.end

.class review/BV50 50
.field static final T [I
.method static <clinit> ()V
  iconst_3
  newarray int
  putstatic review/BV50 T [I
  return
.end
.method static at ()I
  getstatic review/BV50 T [I
  arraylength
  ireturn
.end

.class review/BV50R 65
.method static at ()I
  getstatic review/BV50 T [I
  arraylength
  ireturn
.end

.class review/BRa 65
.field static final T [I
.method static <clinit> ()V
  iconst_1
  newarray int
  putstatic review/BRa T [I
  return
.end
.method static at ()I
  getstatic review/BRa T [I
  arraylength
  ireturn
.end

.class review/BRb 65
.field static final T [I
.method static <clinit> ()V
  iconst_2
  newarray int
  putstatic review/BRb T [I
  return
.end
.method static at ()I
  getstatic review/BRb T [I
  arraylength
  ireturn
.end

.class review/BRz 49
.field static final T [I
.method static <clinit> ()V
  iconst_4
  newarray int
  putstatic review/BRz T [I
  return
.end
.method static h (ZLreview/BRa;Lreview/BRb;)Ljava/lang/Object;
  iload_0
  ifeq L
  aload_1
  goto E
L:
  aload_2
E:
  areturn
.end
.method static at ()I
  getstatic review/BRz T [I
  arraylength
  ireturn
.end

.class review/BNullTop 65
.field static final N [I
.field static final K [I
.method static <clinit> ()V
  iconst_1
  newarray int
  putstatic review/BNullTop K [I
  return
.end
.method static readN ()I
  getstatic review/BNullTop N [I
  arraylength
  ireturn
.end
.method static readK ()I
  getstatic review/BNullTop K [I
  arraylength
  ireturn
.end

.class review/BRawNarrow 65
.method static fillRaw ([BI)V
  aload_0
  iload_1
  invokestatic java/util/Arrays fill ([BB)V
  return
.end
.method static fillCast ([BI)V
  aload_0
  iload_1
  i2b
  invokestatic java/util/Arrays fill ([BB)V
  return
.end
