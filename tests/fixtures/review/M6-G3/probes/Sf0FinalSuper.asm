// source: jvm-spec
// feature: Sf0FinalSuper
// compilers: assembler
// milestone: M6
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none

; SF0 probe (docs/notes/m6-g3.md, SF0): an ordinary unit whose entry calls a class the JVM refuses to define (its superclass is
; final: VerifyError "Cannot inherit from final class", a LinkageError). The reader passes the bytes; L12's decided failure carries
; the JVM's answer. SF0 reads it as the lifter's answer: the unit is ir-extract-failed, and the command goes on with the other units.
.class spec/Sf0FinalSuper 52
.method public static f ()I
  invokestatic spec/Sf0Bad f ()I
  ireturn
.end

.class spec/Sf0Bad 52
.super java/lang/String
.method public static f ()I
  iconst_1
  ireturn
.end
