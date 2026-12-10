// achates-fixture
// source: promoted:review-M3-T1a
// feature: Stores
// compilers: assembler
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: boolStore(I)I
// method: byteStore(I)I
// method: charStore(I)I
// method: shortStore(I)I
// method: boolParam([ZII)I
// method: byteRet(I)B
// method: shortRet(I)S
// method: charRet(I)C
// method: boolRet(I)Z
// method: narrowIstore(B)I
// method: narrowIinc(B)I
// method: narrowSlotReuse(BI)I
// method: alenAssign([I[I)I
// method: alenPop([I)I
// method: readPop([II)I
// method: newPop(I)I
// bound: #0 in -3..40
// method: multiOne(I)[I
// bound: #0 in -3..40
// method: multiThree(III)[[[J
// bound: #0 in -2..4, #1 in -2..4, #2 in -2..4
// method: multiFewer(I)[[I
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// method: multiFloat(I)I
// verdict: REJECT
// reason: FLOAT:multianewarray, NULL_ELEMENTS
// evidence: none
// method: multiClass(II)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:[[Ljava/lang/String;
// evidence: none
// method: multiClassFewer(I)I
// verdict: REJECT
// reason: NULL_ELEMENTS, UNSUPPORTED_TYPE:[[Ljava/lang/String;
// evidence: none
// method: newFloat(I)I
// verdict: REJECT
// reason: FLOAT:newarray
// evidence: none

; Reviewer fixture (M3-T1a, section 1, L7, L25, L26, section 7). Stores of an unnarrowed int into a `boolean[]` (the low
; bit), a `byte[]`, a `char[]` and a `short[]`, read back; `ireturn` of an unnarrowed int in a method of type B, S, C, Z
; (the narrowing is the method's: `toByte` over a bare load); an `istore` and an `iinc` into the slot of a narrow
; parameter (the copy is assigned, the parameter never); a narrow parameter whose slot is reused for an array; `alen` kept
; fresh across an assignment of its local; a dropped length, a dropped element read (its checks and its read stay), a
; dropped allocation (kept); `multianewarray` with one count (lifted as `newarray`) and with three; and the refusals of a
; `multianewarray` with fewer counts than dimensions, of float and of class leaves, with their spelling and their `at`.
.class review/Stores 52
.method public static boolStore (I)I
  iconst_1
  newarray boolean
  dup
  iconst_0
  iload 0
  bastore
  iconst_0
  baload
  ireturn
.end
.method public static byteStore (I)I
  iconst_1
  newarray byte
  dup
  iconst_0
  iload 0
  bastore
  iconst_0
  baload
  ireturn
.end
.method public static charStore (I)I
  iconst_1
  newarray char
  dup
  iconst_0
  iload 0
  castore
  iconst_0
  caload
  ireturn
.end
.method public static shortStore (I)I
  iconst_1
  newarray short
  dup
  iconst_0
  iload 0
  sastore
  iconst_0
  saload
  ireturn
.end
.method public static boolParam ([ZII)I
  aload 0
  iload 1
  iload 2
  bastore
  aload 0
  iload 1
  baload
  ireturn
.end
.method public static byteRet (I)B
  iload 0
  ireturn
.end
.method public static shortRet (I)S
  iload 0
  ireturn
.end
.method public static charRet (I)C
  iload 0
  ireturn
.end
.method public static boolRet (I)Z
  iload 0
  ireturn
.end
.method public static narrowIstore (B)I
  iload 0
  iconst_1
  iadd
  istore 0
  iload 0
  ireturn
.end
.method public static narrowIinc (B)I
  iinc 0 1
  iload 0
  ireturn
.end
.method public static narrowSlotReuse (BI)I
  iload 0
  istore 2
  iconst_2
  newarray int
  astore 0
  aload 0
  iconst_0
  iload 2
  iastore
  aload 0
  iconst_0
  iaload
  iload 1
  iadd
  ireturn
.end
.method public static alenAssign ([I[I)I
  aload 0
  arraylength
  aload 1
  astore 0
  aload 0
  arraylength
  iadd
  ireturn
.end
.method public static alenPop ([I)I
  aload 0
  arraylength
  pop
  iconst_1
  ireturn
.end
.method public static readPop ([II)I
  aload 0
  iload 1
  iaload
  pop
  iconst_1
  ireturn
.end
.method public static newPop (I)I
  iload 0
  newarray int
  pop
  iconst_1
  ireturn
.end
.method public static multiOne (I)[I
  iload 0
  multianewarray [I 1
  areturn
.end
.method public static multiThree (III)[[[J
  iload 0
  iload 1
  iload 2
  multianewarray [[[J 3
  areturn
.end
.method public static multiFewer (I)[[I
  iload 0
  multianewarray [[I 1
  areturn
.end
.method public static multiFloat (I)I
  iload 0
  multianewarray [[F 1
  arraylength
  ireturn
.end
.method public static multiClass (II)I
  iload 0
  iload 1
  multianewarray [[Ljava/lang/String; 2
  arraylength
  ireturn
.end
.method public static multiClassFewer (I)I
  iload 0
  multianewarray [[Ljava/lang/String; 1
  arraylength
  ireturn
.end
.method public static newFloat (I)I
  iload 0
  newarray float
  arraylength
  ireturn
.end
