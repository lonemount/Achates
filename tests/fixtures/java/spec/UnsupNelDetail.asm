// achates-fixture
// source: jvm-spec
// feature: UnsupNelDetail
// compilers: assembler
// milestone: M6
// covers: rule:callee-models
// method: viaRejected([I)[I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:spec.NelCallee#g�([I)[I
// evidence: none

; A control character in a callee's name, in a `detail` that the checker writes (docs/ir-spec.md section 7, V-RSN-1: a `detail` holds
; U+FFFD where the name has a control character, "each control character replaced by U+FFFD"; docs/ownership.md section 7 takes
; the lifter's spelling for the checker's `UNKNOWN_EXTERNAL`, "the callee's id (2.2)"). The name of a method may hold U+0080 to
; U+009F (2.2 forbids only U+0000 to U+0020 and U+007F). The callee `g<U+0085>` is lifted and its model is rejected by the checker
; (`ALIAS_RETURN`: it returns its parameter), so the caller's `UNKNOWN_EXTERNAL` is the checker's own reason, and its `detail` is the
; header's: U+FFFD, not a raw U+0085 (the M5-T2a review's N8; this is its fixture). Java source cannot write the name (javac and ECJ
; drop U+0085, an identifier-ignorable character, from an identifier), so this is a listing, with a Kotlin twin that uses backticks.
.class spec/UnsupNelDetail 52
.method public static viaRejected ([I)[I
  aload_0
  invokestatic spec/NelCallee g ([I)[I
  areturn
.end
.class spec/NelCallee 52
.method public static g ([I)[I
  aload_0
  areturn
.end
