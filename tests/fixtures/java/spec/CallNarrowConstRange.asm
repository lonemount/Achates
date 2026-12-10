// achates-fixture
// source: jvm-spec
// feature: CallNarrowConstRange
// compilers: assembler
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: takeByte(B)I
// method: takeShort(S)I
// method: takeChar(C)I
// method: takeBool(Z)I
// method: passByteMax()I
// method: passByteMin()I
// method: passShortMax()I
// method: passShortMin()I
// method: passCharZero()I
// method: passCharMax()I
// method: passBoolZero()I
// method: passBoolOne()I
// method: passByte128()I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:spec.CallNarrowConstRange#takeByte(B)I
// evidence: none
// method: passByteMinus129()I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:spec.CallNarrowConstRange#takeByte(B)I
// evidence: none
// method: passByte255()I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:spec.CallNarrowConstRange#takeByte(B)I
// evidence: none
// method: passShort32768()I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:spec.CallNarrowConstRange#takeShort(S)I
// evidence: none
// method: passShortMinus32769()I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:spec.CallNarrowConstRange#takeShort(S)I
// evidence: none
// method: passShort65535()I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:spec.CallNarrowConstRange#takeShort(S)I
// evidence: none
// method: passCharMinus1()I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:spec.CallNarrowConstRange#takeChar(C)I
// evidence: none
// method: passChar65536()I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:spec.CallNarrowConstRange#takeChar(C)I
// evidence: none
// method: passBool2()I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:spec.CallNarrowConstRange#takeBool(Z)I
// evidence: none
// method: passBoolMinus1()I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:spec.CallNarrowConstRange#takeBool(Z)I
// evidence: none
// method: passBoolMinInt()I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:spec.CallNarrowConstRange#takeBool(Z)I
// evidence: none

; A call whose callee has a `boolean`, `byte`, `short` or `char` parameter passes an `int`, and the JVM does not narrow it on the way in
; (JVMS 6.5 `invokestatic`; docs/ir-spec.md A1), so a callee's model is right only where the IR shows the value to be in range of the
; parameter's type (L19 (d), 3.2.3). `CallNarrowArgRange` has the expression forms; this listing has the constant form (rule 1 of
; 3.2.3) and its edge: the constant itself is raw, with no `i2b`, `i2s` or `i2c` before the call, which source cannot write (javac, ECJ
; and kotlinc narrow a constant at compile time or with a conversion). The ranges are Z 0..1, B -128..127, S -32768..32767, C 0..65535.
; ACCEPT, the constant is in range: the two ends of each range (`passByteMax` .. `passBoolOne`).
; REJECT, the constant is one step outside or far outside, so the callee has no model for the call (`UNKNOWN_EXTERNAL`, 7.1):
; 128, -129 and 255 for a byte (255 is the unsigned view of -1, not a byte), 32768, -32769 and 65535 for a short (65535 is a char, not a
; short), -1 and 65536 for a char, 2, -1 and `MIN` for a boolean. The takers are plain models of the arguments: a model that took one
; of these would be wrong on the JVM, which passes the raw int in and returns it unchanged.
.class spec/CallNarrowConstRange 52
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
.method public static passByteMax ()I
  bipush 127
  invokestatic spec/CallNarrowConstRange takeByte (B)I
  ireturn
.end
.method public static passByteMin ()I
  bipush -128
  invokestatic spec/CallNarrowConstRange takeByte (B)I
  ireturn
.end
.method public static passShortMax ()I
  sipush 32767
  invokestatic spec/CallNarrowConstRange takeShort (S)I
  ireturn
.end
.method public static passShortMin ()I
  sipush -32768
  invokestatic spec/CallNarrowConstRange takeShort (S)I
  ireturn
.end
.method public static passCharZero ()I
  iconst_0
  invokestatic spec/CallNarrowConstRange takeChar (C)I
  ireturn
.end
.method public static passCharMax ()I
  ldc 65535
  invokestatic spec/CallNarrowConstRange takeChar (C)I
  ireturn
.end
.method public static passBoolZero ()I
  iconst_0
  invokestatic spec/CallNarrowConstRange takeBool (Z)I
  ireturn
.end
.method public static passBoolOne ()I
  iconst_1
  invokestatic spec/CallNarrowConstRange takeBool (Z)I
  ireturn
.end
.method public static passByte128 ()I
  sipush 128
  invokestatic spec/CallNarrowConstRange takeByte (B)I
  ireturn
.end
.method public static passByteMinus129 ()I
  sipush -129
  invokestatic spec/CallNarrowConstRange takeByte (B)I
  ireturn
.end
.method public static passByte255 ()I
  sipush 255
  invokestatic spec/CallNarrowConstRange takeByte (B)I
  ireturn
.end
.method public static passShort32768 ()I
  ldc 32768
  invokestatic spec/CallNarrowConstRange takeShort (S)I
  ireturn
.end
.method public static passShortMinus32769 ()I
  ldc -32769
  invokestatic spec/CallNarrowConstRange takeShort (S)I
  ireturn
.end
.method public static passShort65535 ()I
  ldc 65535
  invokestatic spec/CallNarrowConstRange takeShort (S)I
  ireturn
.end
.method public static passCharMinus1 ()I
  iconst_m1
  invokestatic spec/CallNarrowConstRange takeChar (C)I
  ireturn
.end
.method public static passChar65536 ()I
  ldc 65536
  invokestatic spec/CallNarrowConstRange takeChar (C)I
  ireturn
.end
.method public static passBool2 ()I
  iconst_2
  invokestatic spec/CallNarrowConstRange takeBool (Z)I
  ireturn
.end
.method public static passBoolMinus1 ()I
  iconst_m1
  invokestatic spec/CallNarrowConstRange takeBool (Z)I
  ireturn
.end
.method public static passBoolMinInt ()I
  ldc -2147483648
  invokestatic spec/CallNarrowConstRange takeBool (Z)I
  ireturn
.end
