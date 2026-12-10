; Probe P4 of review M5-T2a step 0 (docs/reviews/M5-T2a.md): E2 links System.arraycopy only when its two array operands have the
; same IR type, and docs/ir-spec.md section 1 says that [Z is not [B. Can verified code pass a boolean[] where a byte[] is declared,
; so that two operands typed [B are a boolean[] and a byte[] at run time (and the JVM throws ArrayStoreException where a model
; copies)? Not a judged fixture (no marker). A pass: both verifiers refuse it.
;
; ZB49 (version 49, the old inference verifier) and ZB50 (version 50, the type checker with frames) each pass a new boolean[1] to a
; method whose parameter is [B. The pinned JVM throws VerifyError for both (tools/Probe2a.java --e2), so the IR types [Z and [B of
; L1 are the JVM's own, and E2's same-type test cannot be fooled this way.
.class review/ZB49 49
.method public static g ([B)I
  aload_0
  iconst_0
  iconst_1
  newarray byte
  iconst_0
  iconst_1
  invokestatic java/lang/System arraycopy (Ljava/lang/Object;ILjava/lang/Object;II)V
  iconst_0
  ireturn
.end
.method public static f ()I
  iconst_1
  newarray boolean
  invokestatic review/ZB49 g ([B)I
  ireturn
.end

.class review/ZB50 50
.method public static g ([B)I
  aload_0
  iconst_0
  iconst_1
  newarray byte
  iconst_0
  iconst_1
  invokestatic java/lang/System arraycopy (Ljava/lang/Object;ILjava/lang/Object;II)V
  iconst_0
  ireturn
.end
.method public static f ()I
  iconst_1
  newarray boolean
  invokestatic review/ZB50 g ([B)I
  ireturn
.end
