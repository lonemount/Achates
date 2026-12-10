// achates-fixture
// source: promoted:review-M5-T2c
// feature: JdkRefusedUnverified
// compilers: assembler
// milestone: M5
// verdict: REJECT
// evidence: none
// covers: rule:callee-models
// method: lenAfterCopy([I[I)V
// reason: MONITOR, UNKNOWN_EXTERNAL
// method: underflowAfterCopy([I[IF)V
// reason: FLOAT, UNKNOWN_EXTERNAL
// method: lenAfterAbs(I)I
// reason: MONITOR

; Reviewer fixture (M5-T2c, round 2, F4). A class that HotSpot's verifier rejects. Every method of it is refused at step 1 of
; docs/ir-spec.md section 7, so L12 says each is refused with its reasons "whether or not its class verifies, since a refusal is about
; what the method contains"; L12 makes a throwing analysis a failure of the tool only for a method that is translated (after the
; verifier) or asked the type rows of step 3 (only when steps 1 and 2 found nothing). 7.1 then adds UNKNOWN_EXTERNAL for each call that
; is not linked by E2. E2 3 links an arraycopy only when both operands have one analysis type ("if neither operand gives a unique one of
; these types, the call does not link"). Here the analysis has no result: ASM's Analyzer throws at the arraylength of an int
; (lenAfterCopy) and at the pop of an empty stack (underflowAfterCopy), after the call, so neither operand gives a type, the call does not
; link, and the record is the method's own reason and UNKNOWN_EXTERNAL. The branch at 41b956fb runs the analysis for E2 3 in these
; refused callers and stops the whole run ("the method does not verify"), so no document is written. lenAfterAbs is the control:
; Math.abs needs no analysis type, and it is MONITOR alone. Version 49, so that the body is written as it stands (docs/fixture-format.md
; section 7: "A listing that has no ACCEPT part need not verify").
.class review/JdkRefusedUnverified 49
.method public static synchronized lenAfterCopy ([I[I)V
  aload_0
  iconst_0
  aload_1
  iconst_0
  iconst_1
  invokestatic java/lang/System arraycopy (Ljava/lang/Object;ILjava/lang/Object;II)V
  iconst_0
  arraylength
  pop
  return
.end
.method public static underflowAfterCopy ([I[IF)V
  aload_0
  iconst_0
  aload_1
  iconst_0
  iconst_1
  invokestatic java/lang/System arraycopy (Ljava/lang/Object;ILjava/lang/Object;II)V
  pop
  return
.end
.method public static synchronized lenAfterAbs (I)I
  iload_0
  invokestatic java/lang/Math abs (I)I
  iconst_0
  arraylength
  pop
  ireturn
.end
