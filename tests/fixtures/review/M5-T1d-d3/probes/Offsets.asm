// review probe of tests/fixtures/review/M5-T1d-d3: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M5-T1d-d3
// feature: Offsets
// compilers: assembler
// milestone: M5
// verdict: REJECT
// reason: MUTABLE_STATIC
// evidence: static-read
// method: t0()I
// method: t1()I
// method: t2()I
// method: t3()I
// method: l0()I
// method: l1()I
// method: l2()I
// method: l3()I
// method: wides()I
// method: skip()I
// method: bFirst()I
// method: aFirst()I
// method: kOnly()I
// method: ov()I
// method: ov(I)I
// method: OffsetsI#iread()I

; Step 2 probe of M5-T1d-d3 (the built check): the detail's byte offset and the read it names. The product takes offsets from ASM's
; readBytecodeInstructionOffset; the form (tools/ReadForm.java) walks the code bytes itself. tN and lN put N nops before a
; tableswitch or a lookupswitch, so the padding takes each of its four sizes; wides() reads after a wide istore, iinc and iload.
; skip() reads three fields SR1 does not take first (a platform field, a final field written only in <clinit>, and a field that
; the named class does not declare) and the one it takes last: the detail must name the last. bFirst() and aFirst() read a
; field that (b) takes and one that (a) takes, in both orders: the detail names the first. kOnly() fails SR1. ov()I and ov(I)I are
; overloads: one reads, the other also writes. OffsetsI#iread() is a static method of an interface.
.class review/Offsets 52
.field static n I
.field static final k I
.field static final w I
.method static <clinit> ()V
  iconst_1
  putstatic review/Offsets k I
  iconst_1
  putstatic review/Offsets w I
  return
.end
.method public static setW ()V
  iconst_2
  putstatic review/Offsets w I
  return
.end
.method public static t0 ()I
  iconst_0
  tableswitch 0: A default: A
A:
  getstatic review/Offsets n I
  ireturn
.end
.method public static t1 ()I
  nop
  iconst_0
  tableswitch 0: A default: A
A:
  getstatic review/Offsets n I
  ireturn
.end
.method public static t2 ()I
  nop
  nop
  iconst_0
  tableswitch 0: A default: A
A:
  getstatic review/Offsets n I
  ireturn
.end
.method public static t3 ()I
  nop
  nop
  nop
  iconst_0
  tableswitch 0: A default: A
A:
  getstatic review/Offsets n I
  ireturn
.end
.method public static l0 ()I
  iconst_0
  lookupswitch 1:A 7:A default:A
A:
  getstatic review/Offsets n I
  ireturn
.end
.method public static l1 ()I
  nop
  iconst_0
  lookupswitch 1:A 7:A default:A
A:
  getstatic review/Offsets n I
  ireturn
.end
.method public static l2 ()I
  nop
  nop
  iconst_0
  lookupswitch 1:A 7:A default:A
A:
  getstatic review/Offsets n I
  ireturn
.end
.method public static l3 ()I
  nop
  nop
  nop
  iconst_0
  lookupswitch 1:A 7:A default:A
A:
  getstatic review/Offsets n I
  ireturn
.end
.method public static wides ()I
  iconst_0
  istore 300
  iinc 300 1
  iload 300
  pop
  getstatic review/Offsets n I
  ireturn
.end
.method public static skip ()I
  getstatic java/lang/System out Ljava/io/PrintStream;
  pop
  getstatic review/Offsets k I
  pop
  getstatic review/OffsetsSub n I
  pop
  getstatic review/Offsets n I
  ireturn
.end
.method public static bFirst ()I
  getstatic review/Offsets w I
  getstatic review/Offsets n I
  iadd
  ireturn
.end
.method public static aFirst ()I
  getstatic review/Offsets n I
  getstatic review/Offsets w I
  iadd
  ireturn
.end
.method public static kOnly ()I
  getstatic review/Offsets k I
  ireturn
.end
.method public static ov ()I
  getstatic review/Offsets n I
  ireturn
.end
.method public static ov (I)I
  iload_0
  putstatic review/Offsets n I
  getstatic review/Offsets n I
  ireturn
.end
.class review/OffsetsSub 52
.super review/Offsets
.class interface review/OffsetsI 52
.method public static iread ()I
  getstatic review/Offsets n I
  ireturn
.end
