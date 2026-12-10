; Finding F1 of review M5-T2a, the text's round 1 (docs/reviews/M5-T2a.md, "The text, round 1"). Not a judged fixture (no marker).
;
; docs/ir-spec.md 7.2, "The external template": "The trusted emitter writes JdkExternal_Template.lean with an entry per distinct
; platform callee that has no model for a call"; docs/naming.md, "The external template (M5)": "Each distinct unknown platform callee
; has its exact JVM id/descriptor ...". 2.6: a platform class is a class of the JDK or one that the lifter read from the pinned Kotlin
; standard library, and "where a class was read from decides it, never its name". The emitter reads the IR document and the checker's
; answer for it (docs/naming.md, "What the emitter does not do"); `achates lean` gets the document and its manifest.
;
; review/UseKt.f(I)I calls kotlin.ranges.RangesKt___RangesKt.coerceAtLeast(II)I. run.sh extracts it (entry f, no --closure) on three
; class paths:
;   A: the caller and the pinned kotlin-stdlib jar (the tool's own): the callee is a platform callee, so the text asks for an entry;
;   B: the caller alone: the callee is in no class, no platform callee, no entry;
;   C: the caller and the class below, a user's class of that name: an analysed class (with --closure it is lifted), no entry.
; The three documents are byte for byte one document (so are their manifests: the manifest is a function of the document), so no
; emitter and no `achates lean` can write the template that the text asks for. PLAN section 7 has "UNKNOWN_EXTERNAL:<method> (also
; emits a template entry)", which the document does decide.
.class review/UseKt 52
.method public static f (I)I
  iload_0
  iconst_0
  invokestatic kotlin/ranges/RangesKt___RangesKt coerceAtLeast (II)I
  ireturn
.end

.class final kotlin/ranges/RangesKt___RangesKt 52
.method public static coerceAtLeast (II)I
  iload_0
  ireturn
.end
