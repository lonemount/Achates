// achates-fixture
// source: promoted:review-M3-T1a
// feature: Stacks
// compilers: assembler
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: dup2x1Ref(I[II)I
// method: dup2x2Form3(J[JI)J
// method: dup2x2Form4([JIJJ)J
// method: dupx1Ref([I[I)I
// method: swapRefs([I[I)I
// method: deepByte(I)B
// method: aastoreMismatch([[J[I)V
// verdict: REJECT
// reason: UNSUPPORTED_INSN:aastore
// evidence: none
// method: aaloadNull(I)I
// verdict: REJECT
// reason: UNSUPPORTED_INSN:aaload
// evidence: none

; Reviewer fixture (M3-T1a, L2, L13, L24, L22). The stack instructions in the forms javac does not write around arrays:
; `dup2_x1` over a reference and an index, `dup2_x2` in its forms 3 and 4 (a long under two words; two longs), `dup_x1` and
; `swap` on two references; a value 64 deep returned by a method of type B (L13 stores it before `toByte`, which the text's
; list for M3 does not name: the pin); an `aastore` of a `[I` into a `[[J` (the verifier allows it, the JVM would throw
; `ArrayStoreException`: refused), and an `aaload` of a null entry (no row type: refused).
.class review/Stacks 52
.method public static dup2x1Ref (I[II)I
  iload 0
  aload 1
  iload 2
  dup2_x1
  iconst_5
  iastore
  ireturn
.end
.method public static dup2x2Form3 (J[JI)J
  lload 0
  aload 2
  iload 3
  dup2_x2
  lload 0
  lastore
  lreturn
.end
.method public static dup2x2Form4 ([JIJJ)J
  lload 2
  lload 4
  dup2_x2
  pop2
  pop2
  lreturn
.end
.method public static dupx1Ref ([I[I)I
  aload 0
  aload 1
  dup_x1
  astore 0
  astore 1
  aload 0
  arraylength
  aload 1
  arraylength
  isub
  ireturn
.end
.method public static swapRefs ([I[I)I
  aload 0
  aload 1
  swap
  astore 1
  astore 0
  aload 1
  arraylength
  iconst_2
  imul
  aload 0
  arraylength
  isub
  ireturn
.end
.method public static deepByte (I)B
  iload 0
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ireturn
.end
.method public static aastoreMismatch ([[J[I)V
  aload 0
  iconst_0
  aload 1
  aastore
  return
.end
.method public static aaloadNull (I)I
  aconst_null
  iload 0
  aaload
  arraylength
  ireturn
.end
