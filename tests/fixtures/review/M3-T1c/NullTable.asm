// achates-fixture
// source: promoted:review-M3-T1c
// feature: NullTable
// compilers: assembler
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: ialoadNull(I)I
// method: laloadNull(I)J
// method: baloadNull(I)I
// method: caloadNull(I)I
// method: saloadNull(I)I
// method: iastoreNull(II)V
// method: lastoreNull(IJ)V
// method: bastoreNull(II)V
// method: castoreNull(II)V
// method: sastoreNull(II)V
// method: lenNull()I
// method: dupNullTwice(I)I
// method: swapNullUnder([II)I
// method: storeNullOneType(I)[J
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// method: storeNullNoType(I)I
// method: storeNullThenLoadNull(I)[B
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// method: returnNull()[[S
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// method: aastoreNull([[JI)V
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// method: ifnullNull()I
// method: ifnonnullNull()I
// method: nullUnderDupX2([[II)[I
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// method: flushNullNoVar(ZI)I
// method: flushNullVar(Z[C)I
// verdict: ACCEPT
// evidence: diff+monitor
//
// method: nullArgDeep(I)I
// method: aaloadNull(I)I
// verdict: REJECT
// reason: UNSUPPORTED_INSN:aaload
// evidence: none
// method: aastoreNullArray(I[I)V
// verdict: REJECT
// reason: UNSUPPORTED_INSN:aastore
// evidence: none
// method: storeNullTwoTypes(Z)I
// verdict: REJECT
// reason: UNSUPPORTED_INSN:astore
// evidence: none
// method: flushNullTwoTypes(I)I
// verdict: REJECT
// reason: UNSUPPORTED_INSN:ifeq
// evidence: none

; Reviewer fixture (M3-T1c, item 1 of the request: L22's table, a null in every position). A null entry as the array of each of the
; ten typed loads and stores and of arraylength (the constant gets the mnemonic's type and a fresh temporary before the checks);
; one aconst_null copied by dup and consumed twice, by iaload then by laload (two temporaries, two types); a null swapped under an
; array; astore of a null into a slot with one array type ([J, read later), with none (no statement, no local), and into a slot
; read at the type null (no local either); areturn of a null (the return type [[S); aastore of a null row (the element type);
; ifnull and ifnonnull of a null entry ([I, no check); a null copied under an array and an index by dup_x2 and then returned;
; a null flushed at a branch to a successor that gives its position no array type (nothing written) and to one that gives [C;
; a null argument whose other operand is 64 deep (the temporary of the null comes after the store of L13). Refused: aaload and
; aastore on a null array (the element type is not known), a null stored into a slot that holds [I and [J elsewhere, and a null
; that ends a block (at its ifeq) whose two successors hold a [I and a [J at that position. Of the lifted methods the checker rejects five
; (docs/ownership.md `null-elements`, M6-T1a's text): a `null` returned (returnNull, storeNullThenLoadNull: `return load a1` with `a1`
; bound to `Null`; storeNullOneType: `Null ⊔ Ref((A(s)))` at the return), a `null` stored into a row (aastoreNull, and nullUnderDupX2,
; which returns it too); the maybe-null stack variable of flushNullVar (`M((P(1)))`) is refined by its `check.nonnull`: accepted (section 4).
.class review/NullTable 52
.method public static ialoadNull (I)I
  aconst_null
  iload 0
  iaload
  ireturn
.end
.method public static laloadNull (I)J
  aconst_null
  iload 0
  laload
  lreturn
.end
.method public static baloadNull (I)I
  aconst_null
  iload 0
  baload
  ireturn
.end
.method public static caloadNull (I)I
  aconst_null
  iload 0
  caload
  ireturn
.end
.method public static saloadNull (I)I
  aconst_null
  iload 0
  saload
  ireturn
.end
.method public static iastoreNull (II)V
  aconst_null
  iload 0
  iload 1
  iastore
  return
.end
.method public static lastoreNull (IJ)V
  aconst_null
  iload 0
  lload 1
  lastore
  return
.end
.method public static bastoreNull (II)V
  aconst_null
  iload 0
  iload 1
  bastore
  return
.end
.method public static castoreNull (II)V
  aconst_null
  iload 0
  iload 1
  castore
  return
.end
.method public static sastoreNull (II)V
  aconst_null
  iload 0
  iload 1
  sastore
  return
.end
.method public static lenNull ()I
  aconst_null
  arraylength
  ireturn
.end
.method public static dupNullTwice (I)I
  aconst_null
  dup
  iload 0
  iaload
  istore 1
  iload 0
  laload
  l2i
  iload 1
  iadd
  ireturn
.end
.method public static swapNullUnder ([II)I
  aload 0
  aconst_null
  swap
  iload 1
  iaload
  swap
  pop
  ireturn
.end
.method public static storeNullOneType (I)[J
  aconst_null
  astore 1
  iload 0
  ifeq L
  iload 0
  newarray long
  astore 1
L:
  aload 1
  areturn
.end
.method public static storeNullNoType (I)I
  aconst_null
  astore 1
  iload 0
  ireturn
.end
.method public static storeNullThenLoadNull (I)[B
  aconst_null
  astore 1
  aload 1
  areturn
.end
.method public static returnNull ()[[S
  aconst_null
  areturn
.end
.method public static aastoreNull ([[JI)V
  aload 0
  iload 1
  aconst_null
  aastore
  return
.end
.method public static ifnullNull ()I
  aconst_null
  ifnull L
  iconst_0
  ireturn
L:
  iconst_1
  ireturn
.end
.method public static ifnonnullNull ()I
  aconst_null
  ifnonnull L
  iconst_0
  ireturn
L:
  iconst_1
  ireturn
.end
.method public static nullUnderDupX2 ([[II)[I
  aload 0
  iload 1
  aconst_null
  dup_x2
  aastore
  areturn
.end
.method public static flushNullNoVar (ZI)I
  aconst_null
  iload 0
  ifeq L
  pop
  iload 1
  ireturn
L:
  pop
  iload 1
  ineg
  ireturn
.end
.method public static flushNullVar (Z[C)I
  iload 0
  ifeq L
  aconst_null
  goto M
L:
  aload 1
M:
  iconst_0
  caload
  ireturn
.end
.method public static nullArgDeep (I)I
  aconst_null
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
  iaload
  ireturn
.end
.method public static aaloadNull (I)I
  aconst_null
  iload 0
  aaload
  arraylength
  ireturn
.end
.method public static aastoreNullArray (I[I)V
  aconst_null
  iload 0
  aload 1
  aastore
  return
.end
.method public static storeNullTwoTypes (Z)I
  iconst_1
  newarray int
  astore 1
  aload 1
  arraylength
  istore 2
  iconst_1
  newarray long
  astore 1
  aload 1
  arraylength
  istore 2
  aconst_null
  astore 1
  iload 2
  ireturn
.end
.method public static flushNullTwoTypes (I)I
  iload 0
  ifne X
  aconst_null
  iload 0
  ifeq A
F:
  goto B
X:
  iconst_1
  newarray int
  iload 0
  iconst_2
  if_icmpeq Y
  goto A
Y:
  pop
  iconst_1
  newarray long
  goto F
A:
  arraylength
  ireturn
B:
  arraylength
  ireturn
.end
