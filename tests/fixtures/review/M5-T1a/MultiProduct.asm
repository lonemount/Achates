; Probe F1 of review M5-T1a step 0 (docs/reviews/M5-T1a.md): D3's bound N is the sum of the counts, and `multianewarray`
; allocates their product. Not a judged fixture (no marker): the reason codes are M5-T1a's text's to name.
;
; Each class is in the form of "Task 1: the design" (plan/M5-tasks.md): its superclass is java/lang/Object; its <clinit> is
; constant pushes, one `multianewarray` of an int array type, `putstatic` of its own static final field and `return`, with no
; branch and no handler; the counts are the constant pushes just before the instruction, in its basic block. D3 sums them:
;   MultiWide:  [[I    counts 1000, 1000                      sum 2000   elements allocated 1000 + 1000*1000 = 1,001,000
;   MultiDeep:  [[[I   counts 2000, 2000, 2000                sum 6000   elements allocated 2000 + 2000^2 + 2000^3 > 8 * 10^9
;   MultiTall:  60-dimensional int array, 60 counts of 2      sum 120    elements allocated 2^61 - 2
; So for any N the form admits an initializer that allocates more than 2^(N/2) elements (MultiTall's shape with N/2 counts of 2;
; at most 255 dimensions). D3 says "N bounds the extraction's memory, so no initializer of the form can run out of memory,
; whatever the heap", and D5 records the value in the IR document and Consts.lean. On the pinned JVM (tools/Probe5.java, run.sh):
; MultiWide initializes, a constant of 1,001,000 elements from a sum of 2000; MultiDeep throws OutOfMemoryError at -Xmx128m
; (and at -Xmx8g, after 43 s, measured once in the step: a host with a larger heap extracts what a smaller one refuses); MultiTall
; throws OutOfMemoryError at any heap. So the extraction fails, takes minutes, or differs between hosts, and a value the bound
; was to keep small reaches the IR.
; What would hold it: count the elements that each allocation creates (for `multianewarray`, c1 + c1*c2 + ... + c1*...*ck,
; over the counts it is given), or refuse `multianewarray` (javac writes it for `new int[3][4]`, so counting keeps that).
; f() is the read that a lifted method makes: getstatic of the table, D1's F.
; Round 2 (the redesign): D3 counts the elements created, exactly: 1,001,000, 8,004,002,000 and 2^61 - 2, outside for every N below. F1 handled.
.class review/MultiWide 52
.field public static final T [[I
.method static <clinit> ()V
  sipush 1000
  sipush 1000
  multianewarray [[I 2
  putstatic review/MultiWide T [[I
  return
.end
.method public static f ()I
  getstatic review/MultiWide T [[I
  arraylength
  ireturn
.end

.class review/MultiDeep 52
.field public static final T [[[I
.method static <clinit> ()V
  sipush 2000
  sipush 2000
  sipush 2000
  multianewarray [[[I 3
  putstatic review/MultiDeep T [[[I
  return
.end
.method public static f ()I
  getstatic review/MultiDeep T [[[I
  arraylength
  ireturn
.end

.class review/MultiTall 52
.field public static final T [[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[I
.method static <clinit> ()V
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  iconst_2
  multianewarray [[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[I 60
  putstatic review/MultiTall T [[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[I
  return
.end
.method public static f ()I
  getstatic review/MultiTall T [[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[I
  arraylength
  ireturn
.end
