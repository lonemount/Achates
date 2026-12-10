// achates-fixture
// source: promoted:review-M3-T1c
// feature: Refusals
// compilers: assembler
// milestone: M3
// verdict: REJECT
// evidence: none
// method: newFloat(I)I
// reason: FLOAT:newarray
// method: newDouble(I)I
// reason: FLOAT:newarray
// method: anew(I)I
// reason: NULL_ELEMENTS
// method: multiFewer(I)I
// reason: NULL_ELEMENTS
// method: multiFloatOne(I)I
// reason: FLOAT:multianewarray, NULL_ELEMENTS
// method: multiClass(I)I
// reason: UNSUPPORTED_TYPE:[[Ljava/lang/String;
// method: multiClassFewer(I)I
// reason: UNSUPPORTED_TYPE:[[Ljava/lang/String;, NULL_ELEMENTS
// method: ldcAlone(I)I
// reason: UNSUPPORTED_INSN:ldc
// method: ldcBeforeCheckNotNull([I)I
// milestone: M4
// reason: UNSUPPORTED_INSN:ldc, UNKNOWN_EXTERNAL
// method: ldcBeforeNop([I)I
// milestone: M4
// reason: UNSUPPORTED_INSN:ldc, UNKNOWN_EXTERNAL
// method: ldcAtTarget([II)I
// milestone: M4
// reason: UNSUPPORTED_INSN:ldc, UNKNOWN_EXTERNAL
// method: ldcOtherDescriptor([I)I
// reason: UNSUPPORTED_INSN:ldc, UNKNOWN_EXTERNAL
// method: ldcOtherOwner([I)I
// reason: UNSUPPORTED_INSN:ldc, UNKNOWN_EXTERNAL
// method: checkNotNullTwoArgs([I)I
// reason: UNSUPPORTED_INSN:ldc, UNKNOWN_EXTERNAL
// method: floatParam(F)I
// reason: FLOAT:F
// method: floatArrayParam([[F)I
// reason: FLOAT:[[F
// method: classArrayReturn(I)[Ljava/lang/Object;
// reason: UNSUPPORTED_TYPE:[Ljava/lang/Object;
// method: acmp([I[I)I
// milestone: M4
// reason: IDENTITY
// evidence: shared-vs-copied
// witness: RefusalsDriver#identity
// method: deadAfterReturn([I)I
// milestone: M4
// reason: UNSUPPORTED_INSN:nop
// method: aastoreMismatch([[J[I)V
// reason: UNSUPPORTED_INSN:aastore
// method: aastoreDepth([[[I[I)V
// reason: UNSUPPORTED_INSN:aastore
// method: aastoreRow([[I[I)V
// reason: ALIAS_STORE
// evidence: monitor
// witness: RefusalsDriver#run
// method: aastoreCube([[[J[[J)V
// reason: ALIAS_STORE
// evidence: monitor
// witness: RefusalsDriver#run
// method: multiOne(I)[I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: #0 in -2..5
// method: multiThree(III)[[[J
// verdict: ACCEPT
// evidence: diff+monitor
// bound: #0 in -2..3, #1 in -2..3, #2 in -2..3
// method: paramNarrow(BSC)I
// verdict: ACCEPT
// evidence: diff+monitor
// method: textEntry([I)I
// milestone: M4
// reason: UNSUPPORTED_INSN:ldc, UNKNOWN_EXTERNAL
// method: checkNotNullBare([I)I
// milestone: M4
// reason: UNKNOWN_EXTERNAL
// method: expressionValue([I)I
// milestone: M4
// reason: UNSUPPORTED_INSN:ldc, UNKNOWN_EXTERNAL

; Reviewer fixture (M3-T1c, item 1 of the request: the rows of step 1 for the allocations and the text entry of L29, as Refusal
; writes them). newarray of float and double (FLOAT:newarray); anewarray (NULL_ELEMENTS); multianewarray with fewer counts than
; dimensions (NULL_ELEMENTS); `multianewarray [[F 1` (two reasons, FLOAT:multianewarray and NULL_ELEMENTS); a leaf that is a class
; (UNSUPPORTED_TYPE with the descriptor, at the instruction) with all counts and with fewer; an ldc of a String that no intrinsic
; follows, one before checkNotNull (one argument: no text), one before a nop, one whose intrinsic is a jump target (another block),
; one before an Intrinsics function of another descriptor or of another owner (an ordinary call: UNKNOWN_EXTERNAL beside the ldc),
; checkNotNull with two arguments (no such descriptor: an ordinary call); FLOAT:F and FLOAT:[[F for parameters; a class array
; return; if_acmpeq; dead code after an ireturn (the assembler's frame computation, ASM's, rewrites unreachable code as nops and an
; athrow, so until M4 step 1 found the athrow and step 2 was not asked; from M4 the athrow is a type row of step 3 (L35), so step 2
; reports the first nop at 3: the same as M2-T1a's deadNotReported; and acmp is IDENTITY from M4, L37, whose evidence is
; RefusalsDriver#identity: one array passed twice, or a second array of the same contents); an aastore of a [I into a [[J
; and of a [I into a [[[I (the type row of L24: the JVM would throw ArrayStoreException; a [I into a [[I and a [[J into a [[[J are
; lifted). Lifted: `multianewarray [I 1`
; (newarray's spelling), three counts of a [[[J, narrow parameters B, S, C. Verdicts of M3-T4b's review, from the text: aastoreRow and
; aastoreCube store a parameter's array into a row of another parameter, which the lifter lifts (the type row of L24 holds) and the
; checker rejects, ALIAS_STORE (docs/ownership.md `params-borrowed`, the text's own `storeParam`): RefusalsDriver#run is the
; witness, two slots of one tree after each call. The kotlin/jvm/internal/Intrinsics at the end is this listing's own class, with
; the three functions of L29, each throwing NullPointerException on a null first argument (M3-T4b wrote it: kotlin-stdlib is on the
; class path of a kotlinc fixture only, fixture-format section 3, "The pinned library"). Until M4, L29 read owner, name and
; descriptor and never the class, so ldcBeforeCheckNotNull was the ldc alone and the three Kotlin tests on an int[] (textEntry,
; checkNotNullBare, expressionValue) were lifted. From M4 (finding F7 of docs/reviews/M4-T2a.md: docs/ir-spec.md 2.6, L29 "The
; library", 7.1 "The platform") where a class was read from decides it, never its name: this class is an analysed class and not
; the pinned library, so each call of it is an ordinary call (L19) whose callee, with an Object parameter, has no model
; (UNKNOWN_EXTERNAL, 7.1), and no String before it is a text entry (UNSUPPORTED_INSN:ldc). So ldcBeforeCheckNotNull, ldcBeforeNop,
; ldcAtTarget, textEntry and expressionValue have the ldc and the call, checkNotNullBare the call alone; ldcOtherDescriptor,
; ldcOtherOwner and checkNotNullTwoArgs keep their reasons.
.class review/Refusals 52
.method public static newFloat (I)I
  iload 0
  newarray float
  arraylength
  ireturn
.end
.method public static newDouble (I)I
  iload 0
  newarray double
  arraylength
  ireturn
.end
.method public static anew (I)I
  iload 0
  anewarray java/lang/Object
  arraylength
  ireturn
.end
.method public static multiFewer (I)I
  iload 0
  multianewarray [[I 1
  arraylength
  ireturn
.end
.method public static multiFloatOne (I)I
  iload 0
  multianewarray [[F 1
  arraylength
  ireturn
.end
.method public static multiClass (I)I
  iload 0
  iload 0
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
.method public static ldcAlone (I)I
  ldc "s"
  pop
  iload 0
  ireturn
.end
.method public static ldcBeforeCheckNotNull ([I)I
  ldc "s"
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNull (Ljava/lang/Object;)V
  aload 0
  arraylength
  ireturn
.end
.method public static ldcBeforeNop ([I)I
  aload 0
  ldc "a"
  nop
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNullParameter (Ljava/lang/Object;Ljava/lang/String;)V
  aload 0
  arraylength
  ireturn
.end
.method public static ldcAtTarget ([II)I
  aload 0
  ldc "a"
  iload 1
  ifeq L
  pop
  ldc "b"
L:
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNullParameter (Ljava/lang/Object;Ljava/lang/String;)V
  aload 0
  arraylength
  ireturn
.end
.method public static ldcOtherDescriptor ([I)I
  aload 0
  ldc "a"
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNullParameter (Ljava/lang/Object;Ljava/lang/String;)Z
  pop
  aload 0
  arraylength
  ireturn
.end
.method public static ldcOtherOwner ([I)I
  aload 0
  ldc "a"
  invokestatic review/Intrinsics checkNotNullParameter (Ljava/lang/Object;Ljava/lang/String;)V
  aload 0
  arraylength
  ireturn
.end
.method public static checkNotNullTwoArgs ([I)I
  aload 0
  ldc "a"
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNull (Ljava/lang/Object;Ljava/lang/String;)V
  aload 0
  arraylength
  ireturn
.end
.method public static floatParam (F)I
  iconst_0
  ireturn
.end
.method public static floatArrayParam ([[F)I
  iconst_0
  ireturn
.end
.method public static classArrayReturn (I)[Ljava/lang/Object;
  aconst_null
  areturn
.end
.method public static acmp ([I[I)I
  aload 0
  aload 1
  if_acmpeq L
  iconst_0
  ireturn
L:
  iconst_1
  ireturn
.end
.method public static deadAfterReturn ([I)I
  aload 0
  arraylength
  ireturn
  aload 0
  arraylength
  ireturn
.end
.method public static aastoreMismatch ([[J[I)V
  aload 0
  iconst_0
  aload 1
  aastore
  return
.end
.method public static aastoreDepth ([[[I[I)V
  aload 0
  iconst_0
  aload 1
  aastore
  return
.end
.method public static aastoreRow ([[I[I)V
  aload 0
  iconst_0
  aload 1
  aastore
  return
.end
.method public static aastoreCube ([[[J[[J)V
  aload 0
  iconst_0
  aload 1
  aastore
  return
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
.method public static paramNarrow (BSC)I
  iload 0
  iload 1
  iadd
  iload 2
  iadd
  ireturn
.end
.method public static textEntry ([I)I
  aload 0
  ldc "a"
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNullParameter (Ljava/lang/Object;Ljava/lang/String;)V
  aload 0
  arraylength
  ireturn
.end
.method public static checkNotNullBare ([I)I
  aload 0
  dup
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNull (Ljava/lang/Object;)V
  arraylength
  ireturn
.end
.method public static expressionValue ([I)I
  aload 0
  dup
  ldc "f()"
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNullExpressionValue (Ljava/lang/Object;Ljava/lang/String;)V
  arraylength
  ireturn
.end
.class review/RefusalsDriver 52
.method public static identity (Z)I
  iconst_2
  newarray int
  astore 1
  iload 0
  ifeq C
  aload 1
  goto J
C:
  iconst_2
  newarray int
J:
  astore 2
  aload 1
  aload 2
  invokestatic review/Refusals acmp ([I[I)I
  ireturn
.end
.method public static run ()V
  iconst_1
  iconst_1
  multianewarray [[I 2
  astore 0
  iconst_2
  newarray int
  astore 1
  aload 0
  aload 1
  invokestatic review/Refusals aastoreRow ([[I[I)V
  aload 1
  iconst_0
  bipush 7
  iastore
  iconst_1
  iconst_1
  iconst_1
  multianewarray [[[J 3
  astore 2
  iconst_1
  iconst_1
  multianewarray [[J 2
  astore 3
  aload 2
  aload 3
  invokestatic review/Refusals aastoreCube ([[[J[[J)V
  return
.end
.class kotlin/jvm/internal/Intrinsics 52
.method public static checkNotNullParameter (Ljava/lang/Object;Ljava/lang/String;)V
  aload 0
  ifnonnull L
  new java/lang/NullPointerException
  dup
  invokespecial java/lang/NullPointerException <init> ()V
  athrow
L:
  return
.end
.method public static checkNotNull (Ljava/lang/Object;)V
  aload 0
  ifnonnull L
  new java/lang/NullPointerException
  dup
  invokespecial java/lang/NullPointerException <init> ()V
  athrow
L:
  return
.end
.method public static checkNotNullExpressionValue (Ljava/lang/Object;Ljava/lang/String;)V
  aload 0
  ifnonnull L
  new java/lang/NullPointerException
  dup
  invokespecial java/lang/NullPointerException <init> ()V
  athrow
L:
  return
.end
