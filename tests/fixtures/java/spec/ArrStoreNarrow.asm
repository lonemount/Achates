// achates-fixture
// source: jvm-spec
// feature: ArrStoreNarrow
// compilers: assembler
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:boolean-array, pitfall:narrow-cast

; The array stores narrow their value themselves (JVMS 6.5): bastore keeps the low 8 bits for a byte[] and the low bit
; for a boolean[], sastore and castore the low 16 bits. A compiler writes an i2b, i2s or i2c in front of the store, so
; no compiler's output shows this; here the int goes in as it is and is read back (baload sign-extends, caload
; zero-extends). byteStore(300) is 44, byteStore(200) is -56, boolStore(2) is 0 and boolStore(3) is 1,
; shortStore(70000) is 4464, charStore(-1) is 65535.
.class spec/ArrStoreNarrow 52
.method public static byteStore (I)I
  iconst_1
  newarray byte
  dup
  iconst_0
  iload_0
  bastore
  iconst_0
  baload
  ireturn
.end
.method public static boolStore (I)I
  iconst_1
  newarray boolean
  dup
  iconst_0
  iload_0
  bastore
  iconst_0
  baload
  ireturn
.end
.method public static shortStore (I)I
  iconst_1
  newarray short
  dup
  iconst_0
  iload_0
  sastore
  iconst_0
  saload
  ireturn
.end
.method public static charStore (I)I
  iconst_1
  newarray char
  dup
  iconst_0
  iload_0
  castore
  iconst_0
  caload
  ireturn
.end
.method public static byteStoreInto ([BII)V
  aload_0
  iload_1
  iload_2
  bastore
  return
.end
