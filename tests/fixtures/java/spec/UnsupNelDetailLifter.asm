// achates-fixture
// source: jvm-spec
// feature: UnsupNelDetailLifter
// compilers: assembler
// milestone: M6
// covers: rule:callee-models
// method: viaFloat(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:spec.NelFloat#h�(I)I
// evidence: none

; A control character in a callee's name, in a `detail` that the lifter writes (docs/ir-spec.md section 7, V-RSN-1: "each control
; character replaced by U+FFFD"; the name of a method may hold U+0080 to U+009F, 2.2). The callee `h<U+0085>` is refused by the lifter
; itself (a float conversion), so the caller `viaFloat` is refused by the lifter with `UNKNOWN_EXTERNAL` and the callee's id in the
; lifter's spelling, the one that the header writes. Java source cannot write the name (javac and ECJ drop U+0085, an
; identifier-ignorable character, from an identifier), so this is a listing, with a Kotlin twin. The checker's own spelling is
; `UnsupNelDetail`, whose callee the lifter accepts.
.class spec/UnsupNelDetailLifter 52
.method public static viaFloat (I)I
  iload_0
  invokestatic spec/NelFloat h (I)I
  iconst_1
  iadd
  ireturn
.end
.class spec/NelFloat 52
.method public static h (I)I
  iload_0
  i2f
  f2i
  ireturn
.end
