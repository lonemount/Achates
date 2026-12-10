; Finding F2 of review M5-T2a, the text's round 2 (docs/reviews/M5-T2a.md, "The text, round 2"). Not a judged fixture (no marker).
;
; docs/naming.md, "The external template (M5)", gives each entry a signature from the callee's descriptor: the example has
; "-- model signature: JInt -> JInt -> JResult JInt" for java.lang.Integer#sum(II)I, and "Where a refused descriptor has no model
; type, print its JVM descriptor and say that the signature needs a user representation; never invent a Lean type". IR 7.2: the rule
; "uses no class path"; the emitter reads the IR document and the checker's answer. An entry's callee has no record (that is the
; rule), and an UNKNOWN_EXTERNAL reason is a callee id (2.2: class, name, descriptor), which does not say whether the callee is static
; or has a receiver.
;
; Two worlds, one caller review/UseExt.f(Lreview/Ext;I)I, extracted with the entry f and no --closure (Words2a --write splits this
; listing at the ";; world" lines; the classes of each world go to their own directory):
;   static:   review.Ext#g(I)I is static; f passes its int (a nop keeps the call at offset 2);
;   instance: review.Ext#g(I)I is an instance method; f passes its Ext as the receiver.
; The two documents are one, byte for byte, and so are their manifests: f refused, UNKNOWN_EXTERNAL:review.Ext#g(I)I at 2, no other
; record and no classes. The rule gives both one entry for review.Ext#g(I)I. Its model signature is "JInt -> JResult JInt" in the
; first world; in the second the model of g needs the receiver (a review.Ext), which the descriptor (I)I does not show. On the JVM,
; f(null, 7) returns 7 in the first world and f(new Ext(), 7) returns 7 in the second (Words2a --kinds). The same holds for any
; instance call of a platform class (java.lang.String#length()I: the signature from "()I" alone is "JResult JInt").
;; world static
.class final review/Ext 52
.method public static g (I)I
  iload_0
  ireturn
.end

.class final review/UseExt 52
.method public static f (Lreview/Ext;I)I
  nop
  iload_1
  invokestatic review/Ext g (I)I
  ireturn
.end
;; world instance
.class final review/Ext 52
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.method public g (I)I
  iload_1
  ireturn
.end

.class final review/UseExt 52
.method public static f (Lreview/Ext;I)I
  aload_0
  iload_1
  invokevirtual review/Ext g (I)I
  ireturn
.end
