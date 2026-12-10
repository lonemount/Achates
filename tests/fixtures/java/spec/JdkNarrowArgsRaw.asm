// achates-fixture
// source: jvm-spec
// feature: JdkNarrowArgsRaw
// compilers: assembler
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: fillBParam
// method: fillBMask7
// method: fillBConst
// method: fillSFromByte
// method: fillSParam
// method: fillCMaskFFFF
// method: fillCParam
// method: fillZMask1
// method: fillZParam
// method: fillBInt
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#fill([BB)V
// evidence: none
// method: fillB200
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#fill([BB)V
// evidence: none
// method: fillBMinus129
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#fill([BB)V
// evidence: none
// method: fillBFromShort
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#fill([BB)V
// evidence: none
// method: fillSInt
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#fill([SS)V
// evidence: none
// method: fillSFromChar
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#fill([SS)V
// evidence: none
// method: fillCMinusOne
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#fill([CC)V
// evidence: none
// method: fillCFromByte
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#fill([CC)V
// evidence: none
// method: fillCInt
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#fill([CC)V
// evidence: none
// method: fillZInt
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#fill([ZZ)V
// evidence: none
// method: fillZTwo
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#fill([ZZ)V
// evidence: none
// method: fillZFromByte
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#fill([ZZ)V
// evidence: none

; Calls of listed `Arrays.fill` rows with a raw `int` for a `boolean`, `byte`, `short` or `char` parameter. javac, ECJ and kotlinc narrow
; such an argument at the call site, so only an assembler file can pass an `int` that is not shown to be in range. The JVM does not
; narrow it on the way in (JVMS 6.5 `invokestatic`), so E2 links the call only where docs/ir-spec.md 3.2.3 shows the value to be in
; range of the parameter's type (7.2 E2 item 2, L19 (d)).
; ACCEPT: a parameter of the callee's type (`fillBParam`, `fillSParam`, `fillCParam`, `fillZParam`), a `byte` where a `short` is wanted
; (`fillSFromByte`), a constant in range (`fillBConst`), `x & c` with a constant `c` in range of the type (rule 4: `fillBMask7`
; 0..127, `fillCMaskFFFF` 0..65535, `fillZMask1` 0..1).
; REJECT, `UNKNOWN_EXTERNAL` with the id of the row: an `int` parameter (`fillBInt`, `fillSInt`, `fillCInt`, `fillZInt`), a constant
; out of range (`fillB200`, `fillBMinus129`, `fillCMinusOne`, `fillZTwo`), a `short` where a `byte` is wanted (`fillBFromShort`), a `char`
; where a `short` is wanted (`fillSFromChar`), a `byte` where a `char` or a `boolean` is wanted (`fillCFromByte`, `fillZFromByte`: the
; negative values and the values above 1 are out).
.class spec/JdkNarrowArgsRaw 52
.method public static fillBParam ([BB)V
  aload_0
  iload_1
  invokestatic java/util/Arrays fill ([BB)V
  return
.end
.method public static fillBMask7 ([BI)V
  aload_0
  iload_1
  bipush 127
  iand
  invokestatic java/util/Arrays fill ([BB)V
  return
.end
.method public static fillBConst ([B)V
  aload_0
  bipush 100
  invokestatic java/util/Arrays fill ([BB)V
  return
.end
.method public static fillSFromByte ([SB)V
  aload_0
  iload_1
  invokestatic java/util/Arrays fill ([SS)V
  return
.end
.method public static fillSParam ([SS)V
  aload_0
  iload_1
  invokestatic java/util/Arrays fill ([SS)V
  return
.end
.method public static fillCMaskFFFF ([CI)V
  aload_0
  iload_1
  ldc 65535
  iand
  invokestatic java/util/Arrays fill ([CC)V
  return
.end
.method public static fillCParam ([CC)V
  aload_0
  iload_1
  invokestatic java/util/Arrays fill ([CC)V
  return
.end
.method public static fillZMask1 ([ZI)V
  aload_0
  iload_1
  iconst_1
  iand
  invokestatic java/util/Arrays fill ([ZZ)V
  return
.end
.method public static fillZParam ([ZZ)V
  aload_0
  iload_1
  invokestatic java/util/Arrays fill ([ZZ)V
  return
.end
.method public static fillBInt ([BI)V
  aload_0
  iload_1
  invokestatic java/util/Arrays fill ([BB)V
  return
.end
.method public static fillB200 ([B)V
  aload_0
  sipush 200
  invokestatic java/util/Arrays fill ([BB)V
  return
.end
.method public static fillBMinus129 ([B)V
  aload_0
  sipush -129
  invokestatic java/util/Arrays fill ([BB)V
  return
.end
.method public static fillBFromShort ([BS)V
  aload_0
  iload_1
  invokestatic java/util/Arrays fill ([BB)V
  return
.end
.method public static fillSInt ([SI)V
  aload_0
  iload_1
  invokestatic java/util/Arrays fill ([SS)V
  return
.end
.method public static fillSFromChar ([SC)V
  aload_0
  iload_1
  invokestatic java/util/Arrays fill ([SS)V
  return
.end
.method public static fillCMinusOne ([C)V
  aload_0
  iconst_m1
  invokestatic java/util/Arrays fill ([CC)V
  return
.end
.method public static fillCFromByte ([CB)V
  aload_0
  iload_1
  invokestatic java/util/Arrays fill ([CC)V
  return
.end
.method public static fillCInt ([CI)V
  aload_0
  iload_1
  invokestatic java/util/Arrays fill ([CC)V
  return
.end
.method public static fillZInt ([ZI)V
  aload_0
  iload_1
  invokestatic java/util/Arrays fill ([ZZ)V
  return
.end
.method public static fillZTwo ([Z)V
  aload_0
  iconst_2
  invokestatic java/util/Arrays fill ([ZZ)V
  return
.end
.method public static fillZFromByte ([ZB)V
  aload_0
  iload_1
  invokestatic java/util/Arrays fill ([ZZ)V
  return
.end
