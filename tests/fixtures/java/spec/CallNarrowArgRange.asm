// achates-fixture
// source: jvm-spec
// feature: CallNarrowArgRange
// compilers: assembler
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: takeByte
// method: takeShort
// method: takeChar
// method: takeBool
// method: passParamByte
// method: passByteToShort
// method: passConstByte
// method: passMask7
// method: passMaskChar
// method: passOr
// method: passBoolParam
// method: passBoolMask
// method: passInt
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:spec.CallNarrowArgRange#takeByte(B)I
// evidence: none
// method: passShort
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:spec.CallNarrowArgRange#takeByte(B)I
// evidence: none
// method: passChar
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:spec.CallNarrowArgRange#takeShort(S)I
// evidence: none
// method: passMask255
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:spec.CallNarrowArgRange#takeByte(B)I
// evidence: none
// method: passMaskFFFF
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:spec.CallNarrowArgRange#takeShort(S)I
// evidence: none
// method: passAdd
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:spec.CallNarrowArgRange#takeByte(B)I
// evidence: none
// method: passIntBool
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:spec.CallNarrowArgRange#takeBool(Z)I
// evidence: none
// method: passByteToChar
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:spec.CallNarrowArgRange#takeChar(C)I
// evidence: none

; A call whose callee has a `boolean`, `byte`, `short` or `char` parameter passes an `int`, and the JVM does not narrow it on the way
; in (JVMS 6.5 `invokestatic`; docs/ir-spec.md A1), so the callee's model is right only where the IR shows the value to be in range of the
; parameter's type (L19 (d), 3.2.3). Source cannot write an `int` for such a parameter without a cast, so the cases are assembled.
; ACCEPT, the value is shown in range: a parameter of the caller of the same type (`passParamByte`, `passBoolParam`), a `byte` where a
; `short` is wanted (`passByteToShort`: `ofByte` is in range of `S`), a constant (`passConstByte`), `x & c` with a constant `c` in the
; range of the type (rule 4: `passMask7` is 0..127 for a byte, `passMaskChar` 0..65535 for a char, `passBoolMask` 0..1) and `or` of two
; values that are in range (rule 3: `passOr`).
; REJECT, the value is not shown in range, so the callee has no model for the call (`UNKNOWN_EXTERNAL`, 7.1): an `int` parameter
; (`passInt`, `passIntBool`), a `short` where a `byte` is wanted (`passShort`), a `char` where a `short` is wanted (`passChar`), a
; `byte` where a `char` is wanted (`passByteToChar`: the negative values are out), a mask that is not in range of the type
; (`passMask255` for a byte, `passMaskFFFF` for a short: rule 4 wants a constant in the range) and a sum (`passAdd`: the value is at
; most 64, but only the forms of 3.2.3 count).
.class spec/CallNarrowArgRange 52
.method public static takeByte (B)I
  iload_0
  ireturn
.end
.method public static takeShort (S)I
  iload_0
  ireturn
.end
.method public static takeChar (C)I
  iload_0
  ireturn
.end
.method public static takeBool (Z)I
  iload_0
  ireturn
.end
.method public static passParamByte (B)I
  iload_0
  invokestatic spec/CallNarrowArgRange takeByte (B)I
  ireturn
.end
.method public static passByteToShort (B)I
  iload_0
  invokestatic spec/CallNarrowArgRange takeShort (S)I
  ireturn
.end
.method public static passConstByte ()I
  bipush 100
  invokestatic spec/CallNarrowArgRange takeByte (B)I
  ireturn
.end
.method public static passMask7 (I)I
  iload_0
  bipush 127
  iand
  invokestatic spec/CallNarrowArgRange takeByte (B)I
  ireturn
.end
.method public static passMaskChar (I)I
  iload_0
  ldc 65535
  iand
  invokestatic spec/CallNarrowArgRange takeChar (C)I
  ireturn
.end
.method public static passOr (II)I
  iload_0
  bipush 127
  iand
  iload_1
  bipush 63
  iand
  ior
  invokestatic spec/CallNarrowArgRange takeByte (B)I
  ireturn
.end
.method public static passBoolParam (Z)I
  iload_0
  invokestatic spec/CallNarrowArgRange takeBool (Z)I
  ireturn
.end
.method public static passBoolMask (I)I
  iload_0
  iconst_1
  iand
  invokestatic spec/CallNarrowArgRange takeBool (Z)I
  ireturn
.end
.method public static passInt (I)I
  iload_0
  invokestatic spec/CallNarrowArgRange takeByte (B)I
  ireturn
.end
.method public static passShort (S)I
  iload_0
  invokestatic spec/CallNarrowArgRange takeByte (B)I
  ireturn
.end
.method public static passChar (C)I
  iload_0
  invokestatic spec/CallNarrowArgRange takeShort (S)I
  ireturn
.end
.method public static passMask255 (I)I
  iload_0
  sipush 255
  iand
  invokestatic spec/CallNarrowArgRange takeByte (B)I
  ireturn
.end
.method public static passMaskFFFF (I)I
  iload_0
  ldc 65535
  iand
  invokestatic spec/CallNarrowArgRange takeShort (S)I
  ireturn
.end
.method public static passAdd (I)I
  iload_0
  bipush 63
  iand
  iconst_1
  iadd
  invokestatic spec/CallNarrowArgRange takeByte (B)I
  ireturn
.end
.method public static passIntBool (I)I
  iload_0
  invokestatic spec/CallNarrowArgRange takeBool (Z)I
  ireturn
.end
.method public static passByteToChar (B)I
  iload_0
  invokestatic spec/CallNarrowArgRange takeChar (C)I
  ireturn
.end
