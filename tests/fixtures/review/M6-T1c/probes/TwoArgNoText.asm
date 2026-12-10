; Reviewer probe for M6-T1c, finding F1 (docs/reviews/M6-T1c.md, "Step before round 1, the owner updates"); no fixture marker:
; round 1's run.sh judges it through `achates extract --compiler assembler`, one entry at a time, on the class path of the
; install's kotlin-stdlib (L29 recognizes Intrinsics by the origin of its class file). Each method verifies on the pinned JVM.
; cnn2Null: the adopted two-argument checkNotNull (L29's M6 row, N7) with a message that is not a text entry (aconst_null, a null
; entry of L22, not an ldc): the branch's lifter ends the whole extraction (exit 2, "the call needs the text entry of its message
; on the stack", Translator.intrinsic), where main refuses the method (UNKNOWN_EXTERNAL, an ordinary call) and review/M6-T5's
; calls5.tsv allows the lifted check.nonnull. paramNull: checkNotNullParameter with the same argument, the same stop since M3.
; cnn2Ldc and plain are the controls (lifted); callsCnn2Null is a caller (its callee is not followed without --closure).
.class review/TwoArgNoText 52
.method public static cnn2Null ([I)V
  aload 0
  aconst_null
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNull (Ljava/lang/Object;Ljava/lang/String;)V
  return
.end
.method public static paramNull ([I)V
  aload 0
  aconst_null
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNullParameter (Ljava/lang/Object;Ljava/lang/String;)V
  return
.end
.method public static cnn2Ldc ([I)V
  aload 0
  ldc "m"
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNull (Ljava/lang/Object;Ljava/lang/String;)V
  return
.end
.method public static plain ([I)I
  aload 0
  arraylength
  ireturn
.end
.method public static callsCnn2Null ([I)I
  aload 0
  invokestatic review/TwoArgNoText cnn2Null ([I)V
  aload 0
  arraylength
  ireturn
.end
