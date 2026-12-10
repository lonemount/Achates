; Probe F4 of review M5-T1a step 0 (docs/reviews/M5-T1a.md): a field is a name and a descriptor (JVMS 4.5: two fields of a
; class may share a name when their descriptors differ). Not a judged fixture (no marker).
;
; DupNames declares T:[I = {11} and T:[J = {22L}; its <clinit> is in the form. f() reads T:[J, so D1 resolves F to
; DupNames.T:[J, D2 holds (static final, type [J) and D3 holds. D4 says only "reads each static final field of D by reflection",
; and D5 records "the extracted value of each field". On the pinned JVM (run.sh) Class.getDeclaredField("T") returns the [I field,
; whose value is {11}, while f() returns 22. Read by name, the constant recorded for F is the other field's value, of another
; type: a wrong model, or a document that does not validate, depending on what M5-T1b's validator checks.
; What would hold it: D4 selects the field by name and descriptor (Class.getDeclaredFields() filtered by both, or
; MethodHandles.Lookup.findStaticGetter(D, name, type), which resolves as getstatic does and loads no other field's type: see
; MissingType.asm), and D5's record names each constant by both.
; Round 2 (the redesign): D4 reads by name and descriptor (findStaticGetter): {22}, as the JVM. F4 handled.
.class review/DupNames 52
.field public static final T [I
.field public static final T [J
.method static <clinit> ()V
  iconst_1
  newarray int
  dup
  iconst_0
  bipush 11
  iastore
  putstatic review/DupNames T [I
  iconst_1
  newarray long
  dup
  iconst_0
  ldc 22L
  lastore
  putstatic review/DupNames T [J
  return
.end
.method public static f ()J
  getstatic review/DupNames T [J
  iconst_0
  laload
  lreturn
.end
