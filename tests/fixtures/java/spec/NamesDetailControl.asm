// achates-fixture
// source: jvm-spec
// feature: NamesDetailControl
// compilers: assembler
// milestone: M5
// verdict: REJECT
// evidence: none
// method: callNel()I
// reason: UNKNOWN_EXTERNAL:spec.Gone#m�()I
// method: callNelInClass()I
// reason: UNKNOWN_EXTERNAL:spec.Go�ne#m()I
// method: callTwoControls()I
// reason: UNKNOWN_EXTERNAL:spec.Gone#m�()I
// method: callLetter()I
// reason: UNKNOWN_EXTERNAL:spec.Gone#mé()I

; The detail of a reason is the callee's id (docs/ir-spec.md 7, `UNKNOWN_EXTERNAL:<callee id>`). A name may hold U+0080 to U+009F: 2.2
; forbids U+0000 to U+0020 and U+007F and allows these, and JVMS 4.2.2 allows them too. But 7 says a `detail` is a string without
; control characters, where a control character is one of U+0000 to U+001F and U+007F to U+009F: a control character in a string that
; the lifter copies into a `detail` is replaced by U+FFFD, and two details that differ only in the characters replaced are one detail.
; So a callee whose name holds U+0085 (NEXT LINE, a control character that some readers take as a line break) is
; reported as the id with U+FFFD in its place, and the method is refused all the same, since a callee that is in no analysed class has no model.
; `callNel` calls `spec/Gone.m<U+0085>()I`, `callNelInClass` calls `spec/Go<U+0085>ne.m()I` (the class part), `callTwoControls` calls
; `m<U+0085>` and `m<U+0086>`: two instructions, one detail. `callLetter` is the near-miss: U+00E9 is no control character, so the
; detail keeps it. No class `Gone` exists, and none is needed: the verifier does not resolve a call.
; The listing holds the characters themselves, not an escape: the assembler's escapes are for strings only.
.class spec/NamesDetailControl 52
.method public static callNel ()I
  invokestatic spec/Gone m ()I
  ireturn
.end
.method public static callNelInClass ()I
  invokestatic spec/Gone m ()I
  ireturn
.end
.method public static callTwoControls ()I
  invokestatic spec/Gone m ()I
  invokestatic spec/Gone m ()I
  iadd
  ireturn
.end
.method public static callLetter ()I
  invokestatic spec/Gone mé ()I
  ireturn
.end
