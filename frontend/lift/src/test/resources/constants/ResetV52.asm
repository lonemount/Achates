; Probe N1 of review M5-T1a step 0 (docs/reviews/M5-T1a.md): ACC_FINAL makes a static field write-once only from class-file
; version 53 on. Not a judged fixture (no marker). A note: the promise carries it; the form could close it at no cost.
;
; Reset52 and Reset53 are the same class at versions 52 and 53: T:[I = {1} by a <clinit> in the form, and a static method reset()
; that does `putstatic T` with {99}. D2 holds (T has ACC_STATIC and ACC_FINAL), D3 reads only <clinit>. On the pinned JVM (run.sh)
; at version 52 reset() replaces T (f() reads 1, then 99); at 53 it throws IllegalAccessError (JVMS 6.5 putstatic, which HotSpot
; enforces from version 53). A lifted reset() is refused (MUTABLE_STATIC, L38), so only code outside the activation can call it,
; before the entry: then part 1 of extracted_constants fails (at the anchor T is not the extracted constant), and the execution is
; outside A. The same holds for a write of T's elements by code outside the activation, at any version: the array of a final
; field is not final. So this is not a hole in the promise. But D2 gives ACC_FINAL as if it meant "written by <clinit> alone":
; at version 53 and above it does, below it D3 could also require that no method of D other than <clinit> has a putstatic of D's
; fields (a scan of D's own bytes, closed), or the text could say that ACC_FINAL carries nothing below 53.
; Round 2 (the redesign): D2's scan finds putstatic T in reset(): both outside. N1 closed.
.class review/Reset52 52
.field public static final T [I
.method static <clinit> ()V
  iconst_1
  newarray int
  dup
  iconst_0
  iconst_1
  iastore
  putstatic review/Reset52 T [I
  return
.end
.method public static reset ()V
  iconst_1
  newarray int
  dup
  iconst_0
  bipush 99
  iastore
  putstatic review/Reset52 T [I
  return
.end
.method public static f ()I
  getstatic review/Reset52 T [I
  iconst_0
  iaload
  ireturn
.end

.class review/Reset53 53
.field public static final T [I
.method static <clinit> ()V
  iconst_1
  newarray int
  dup
  iconst_0
  iconst_1
  iastore
  putstatic review/Reset53 T [I
  return
.end
.method public static reset ()V
  iconst_1
  newarray int
  dup
  iconst_0
  bipush 99
  iastore
  putstatic review/Reset53 T [I
  return
.end
.method public static f ()I
  getstatic review/Reset53 T [I
  iconst_0
  iaload
  ireturn
.end
