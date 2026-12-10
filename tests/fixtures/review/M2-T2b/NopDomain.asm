// Reviewer fixture of review/M2-T2b, filed unmarked by the C1-S2-f4 reviewer step, round 5 (the set's own; no golden of the product)
// domain: outside
// claim: droppedFrameNamesClass(I)Ljava/lang/Object; outside

; L21's domain, round 5 (C1-S2-f4): one class that only the round-5 condition on the method's code leaves out of the domain. The
; pinned JVM loads and links it with its nop and without it, in L12's form and alone (L38.4's form), and each link defines the same
; classes both ways (none: the one check at the nop, java/lang/String against java/lang/Object, loads nothing). Round 4's domain
; read it inside; the condition reads it outside: the frame at N names a class (java/lang/String on the stack), and taking the nop
; out does not keep it (X, the next instruction that is not a nop, has a frame of its own, [Ljava/lang/Object;], so N's frame falls
; on X with it and the last is kept). `// domain: outside` is what the reviewer read from the text; tools/Klass.java must read the
; same from the class file with its nops (KLASS_PLANT=round4, which reads round 4's domain, must fail here: run.sh, section 6).
; The method is outside the class (i) to (iv) too ((iii): a String where a path reaches); no record is compared.
.class review/NopDomain 52

.method public static droppedFrameNamesClass (I)Ljava/lang/Object;
  iload_0
  ifeq A
  ldc "s"
  goto N
A:
  iload_0
  iconst_1
  if_icmpeq B
  aconst_null
  goto X
B:
  ldc "t"
N:
  nop
X:
  areturn
.end
