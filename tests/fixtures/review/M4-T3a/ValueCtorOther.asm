// achates-fixture
// source: promoted:review-M4-T3a
// feature: ValueCtorOther
// compilers: assembler
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: shared(Lreview/Wrap;Lreview/Pt;)I
// method: g(Lreview/Wrap;Lreview/Pt;)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:review.Pt#<init>(Lreview/Pt;)V
// evidence: none
// method: h(Lreview/Wrap;)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:review.Pt#<init>(Lreview/Wrap;)V
// evidence: none
// method: Pt#<init>(Lreview/Pt;)V
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none
// method: Pt#<init>(Lreview/Wrap;)V
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none

; Reviewer fixture (M4-T3a, round 1): the two shapes of the finding that no compiler writes (docs/ownership.md section 3,
; "a value class is built by its constructor and never written afterwards: its fields are final, and a putfield of a
; final field is linked only in a constructor of its class (L32)"). L32 and JVMS 6.5 `putfield` constrain the *method*
; (an instance initialization method of the field's class), not the receiver: the pinned HotSpot links and runs both
; (tools/Fact.java assembles the same two constructors with ASM and runs them; run.sh checks its output).
;   Pt.<init>(Lreview/Pt;)V   o.x = 7; this.x = 0       a final field of another instance, written in a constructor of its class
;   Pt.<init>(Lreview/Wrap;)V this.x = 1; w.pt = this; this.x = 2   a final field written twice, around a leak of the receiver
; The text accepts both (`writes: [o]`, `writes: [w]`), the first through section 5's scalar store and section 5.1's rule 3,
; which leaves a value-class argument out of the independence check. `g` puts the value `p` into `w.pt` (the copy) and then
; builds a `Pt` from `p`: the JVM returns 7 and the model `p.x`; `h` returns 2 on the JVM and 1 in the model. The pins give
 ; the reviewer's reading: both constructors are `NULLABLE_FIELD` as in ValueCtorLeak.java (a field of a value-class object
; written while another name may hold the object: a parameter's, or a copy taken before), and their callers are
; `UNKNOWN_EXTERNAL`. The first could as well be closed in the lifter (L32 linking a final field's `putfield` only through
; `this`, `UNSUPPORTED_INSN:putfield`); the code is the builders' choice, and the pin follows the checker's reading.
; `shared` only reads the one object through two names: ACCEPT.
.class final review/ValueCtorOther 61
.method public static g (Lreview/Wrap;Lreview/Pt;)I
  aload 0
  aload 1
  putfield review/Wrap pt Lreview/Pt;
  new review/Pt
  dup
  aload 1
  invokespecial review/Pt <init> (Lreview/Pt;)V
  pop
  aload 0
  getfield review/Wrap pt Lreview/Pt;
  getfield review/Pt x I
  ireturn
.end
.method public static h (Lreview/Wrap;)I
  new review/Pt
  dup
  aload 0
  invokespecial review/Pt <init> (Lreview/Wrap;)V
  pop
  aload 0
  getfield review/Wrap pt Lreview/Pt;
  getfield review/Pt x I
  ireturn
.end
.method public static shared (Lreview/Wrap;Lreview/Pt;)I
  aload 0
  getfield review/Wrap pt Lreview/Pt;
  getfield review/Pt x I
  aload 1
  getfield review/Pt x I
  iadd
  ireturn
.end
.class final review/Pt 61
.field final x I
.method public <init> (I)V
  aload 0
  invokespecial java/lang/Object <init> ()V
  aload 0
  iload 1
  putfield review/Pt x I
  return
.end
.method public <init> (Lreview/Pt;)V
  aload 0
  invokespecial java/lang/Object <init> ()V
  aload 1
  bipush 7
  putfield review/Pt x I
  aload 0
  iconst_0
  putfield review/Pt x I
  return
.end
.method public <init> (Lreview/Wrap;)V
  aload 0
  invokespecial java/lang/Object <init> ()V
  aload 0
  iconst_1
  putfield review/Pt x I
  aload 1
  aload 0
  putfield review/Wrap pt Lreview/Pt;
  aload 0
  iconst_2
  putfield review/Pt x I
  return
.end
.method public static gen (I)Lreview/Pt;
  new review/Pt
  dup
  iload 0
  invokespecial review/Pt <init> (I)V
  areturn
.end
.class final review/Wrap 61
.field pt Lreview/Pt;
.field n I
.method public <init> ()V
  aload 0
  invokespecial java/lang/Object <init> ()V
  return
.end
