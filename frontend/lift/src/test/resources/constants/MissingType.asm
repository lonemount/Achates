; Probe N4 of review M5-T1a step 0 (docs/reviews/M5-T1a.md): core reflection loads the type of every declared field. Not a
; judged fixture (no marker). A note on D4's "by reflection": a refusal, never a wrong value.
;
; MissingType declares T:[I = {4} by a <clinit> in the form, and a field X of a class that is on no class path. On the pinned JVM
; (run.sh) f() returns 4 (the JVM loads no field type to read T), but Class.getDeclaredField("T") and getDeclaredFields() throw
; NoClassDefFoundError (they make a Field for X too), so an extraction by core reflection fails and the method is refused where
; the JVM runs. MethodHandles.Lookup.findStaticGetter(D, "T", int[].class) reads 4: it resolves the field by name and type as
; getstatic does, which also answers DupNames.asm (F4).
; Round 2 (the redesign): D4 reads by findStaticGetter, which loads no other class: {4}. N4 closed.
.class review/MissingType 52
.field public static final T [I
.field public static final X Lreview/NoSuchClassAnywhere;
.method static <clinit> ()V
  iconst_1
  newarray int
  dup
  iconst_0
  iconst_4
  iastore
  putstatic review/MissingType T [I
  return
.end
.method public static f ()I
  getstatic review/MissingType T [I
  iconst_0
  iaload
  ireturn
.end
