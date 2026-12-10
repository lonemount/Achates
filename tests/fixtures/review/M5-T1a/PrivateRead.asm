; Probe P2 of review M5-T1a step 0 (docs/reviews/M5-T1a.md): field resolution includes access control (JVMS 5.4.3.2, last
; paragraph, and 5.4.4). Not a judged fixture (no marker). A pass as written, with a word for the text.
;
; PrD declares a private static final T:[I = {7}, and PrC, a class of no nest, reads it; review/other/PkD declares a package
; static final T:[I = {8}, and review/PkC, in another package, reads it. Each declaring class is in the form. D1 resolves F "by
; JVMS 5.4.3.2", whose last paragraph throws IllegalAccessError when the field is not accessible: there is no F, and nothing to
; extract. On the pinned JVM (run.sh) both f() throw IllegalAccessError, while reflection with setAccessible reads 7 and 8, so
; an extraction that skipped the check would give a model that returns 7 and 8. The text should say what a failed resolution is
; (no such field, or not accessible, nestmates included), and with which code, as L32 does for getfield ("is not accessible").
; Round 2 (the redesign): D1 refuses a failed resolution (not accessible), with a code M5-T1a names. P2 holds.
.class review/PrD 52
.field private static final T [I
.method static <clinit> ()V
  iconst_1
  newarray int
  dup
  iconst_0
  bipush 7
  iastore
  putstatic review/PrD T [I
  return
.end

.class review/PrC 52
.method public static f ()I
  getstatic review/PrD T [I
  iconst_0
  iaload
  ireturn
.end

.class review/other/PkD 52
.field static final T [I
.method static <clinit> ()V
  iconst_1
  newarray int
  dup
  iconst_0
  bipush 8
  iastore
  putstatic review/other/PkD T [I
  return
.end

.class review/PkC 52
.method public static f ()I
  getstatic review/other/PkD T [I
  iconst_0
  iaload
  ireturn
.end
