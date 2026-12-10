// achates-fixture
// source: jvm-spec
// feature: UnsupArraycopyDead
// compilers: assembler
// milestone: M6
// covers: rule:callee-models
// method: deadCopy([I[I)V
// verdict: REJECT
// reason: UNSUPPORTED_INSN:aload, UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
// evidence: none
// method: deadMixed([I[J)V
// verdict: REJECT
// reason: UNSUPPORTED_INSN:aload, UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
// evidence: none
// method: deadNulls()V
// verdict: REJECT
// reason: UNSUPPORTED_INSN:aconst_null, UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
// evidence: none

; An `arraycopy` that no path reaches (docs/ir-spec.md section 7, step 2, and 7.2 E2 item 3). The instruction is found by the scan of
; step 1 "in every method of R, refused or not", so the call is a call of the method whether it can run or not (7.1; ownership.md
; section 5, "Callees"). Step 2 refuses the method for its unreachable code, with the mnemonic of the lowest-offset instruction that
; no path reaches (`aload` for `aload_0`, `aconst_null`), and a method that step 2 refuses is not given the analysis, so the call
; does not link whatever its operands: the operands of `deadCopy` are two `int[]` and would link in a live caller, and the method has
; `UNKNOWN_EXTERNAL` at the call all the same. `deadMixed` has an `int[]` and a `long[]`, `deadNulls` two `null`s.
; The class is version 49: a class of version 50 or later gets its dead code replaced by the assembler's frame computation (ASM
; COMPUTE_FRAMES), and a source compiler never writes code after a return. Version 49 has no frames, and the old verifier does not
; look at code that no path reaches.
.class spec/UnsupArraycopyDead 49
.method public static deadCopy ([I[I)V
  return
  aload_0
  iconst_0
  aload_1
  iconst_0
  iconst_1
  invokestatic java/lang/System arraycopy (Ljava/lang/Object;ILjava/lang/Object;II)V
  return
.end
.method public static deadMixed ([I[J)V
  return
  aload_0
  iconst_0
  aload_1
  iconst_0
  iconst_1
  invokestatic java/lang/System arraycopy (Ljava/lang/Object;ILjava/lang/Object;II)V
  return
.end
.method public static deadNulls ()V
  return
  aconst_null
  iconst_0
  aconst_null
  iconst_0
  iconst_0
  invokestatic java/lang/System arraycopy (Ljava/lang/Object;ILjava/lang/Object;II)V
  return
.end
