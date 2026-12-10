; Reviewer probe for M6-T1c, round 1 (docs/reviews/M6-T1c.md, "Round 1"): F1's repair read against L29 (docs/ir-spec.md) beyond
; probes/TwoArgNoText.asm. No fixture marker: run.sh assembles it with review/M6-T5's tools/Asm5.java and lifts every method with
; `achates extract --compiler assembler --closure` on the install's kotlin-stdlib (L29 recognizes Intrinsics by its class file's
; origin); tools/forms1c.py prints each method's outcome, pinned in expected/twoarg.txt. Every class verifies on the pinned JVM.
; L29: a call of the four signatures pops "the text entry first, when it has one"; a text entry is an `ldc` of a String whose next
; instruction in the same block is the call. A two-argument call whose message is anything else has no row: an ordinary call of a
; platform method, UNKNOWN_EXTERNAL at the call (7.1), never an end of the extraction (section 7).
; cnn2Local: the message is a local that holds only null (L22's null entry, not an ldc).
; exprNull: checkNotNullExpressionValue with aconst_null (the third two-argument signature).
; nullJoin: the message is null on both arms of a branch and crosses the join as a stack variable (L15); the call is a block leader.
; ldcJoin: one arm's message is an ldc that falls into the call at a leader: the ldc is refused (step 1); no other reason is added.
; cnn2NullObj: a null first argument with a text entry (a temporary, then check.nonnull: lifted).
; cnn2Dup, paramText, cnn1: the controls (lifted). callsBad: a caller of the refused ones, with --closure.
.class review/TwoArgForms 52
.method public static cnn2Local ([I)V
  aconst_null
  astore 1
  aload 0
  aload 1
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNull (Ljava/lang/Object;Ljava/lang/String;)V
  return
.end
.method public static exprNull ([I)V
  aload 0
  aconst_null
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNullExpressionValue (Ljava/lang/Object;Ljava/lang/String;)V
  return
.end
.method public static nullJoin ([IZ)V
  aload 0
  iload 1
  ifeq A
  aconst_null
  goto B
A:
  aconst_null
B:
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNull (Ljava/lang/Object;Ljava/lang/String;)V
  return
.end
.method public static ldcJoin ([IZ)V
  aload 0
  iload 1
  ifeq A
  aconst_null
  goto B
A:
  ldc "m"
B:
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNull (Ljava/lang/Object;Ljava/lang/String;)V
  return
.end
.method public static cnn2NullObj ()V
  aconst_null
  ldc "m"
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNull (Ljava/lang/Object;Ljava/lang/String;)V
  return
.end
.method public static cnn2Dup ([I)I
  aload 0
  dup
  ldc "m"
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNull (Ljava/lang/Object;Ljava/lang/String;)V
  arraylength
  ireturn
.end
.method public static paramText ([I)V
  aload 0
  ldc "a"
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNullParameter (Ljava/lang/Object;Ljava/lang/String;)V
  return
.end
.method public static cnn1 ([I)V
  aload 0
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNull (Ljava/lang/Object;)V
  return
.end
.method public static callsBad ([IZ)I
  aload 0
  invokestatic review/TwoArgForms cnn2Local ([I)V
  aload 0
  invokestatic review/TwoArgForms exprNull ([I)V
  aload 0
  iload 1
  invokestatic review/TwoArgForms nullJoin ([IZ)V
  aload 0
  arraylength
  ireturn
.end
