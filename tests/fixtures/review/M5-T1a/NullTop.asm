; Probe F5 of review M5-T1a step 0 (docs/reviews/M5-T1a.md): the field's own value is null. Not a judged fixture (no marker).
;
; D5 reads "Every element of reference type must be an array of a type D2 allows, never null": it speaks of the elements of the
; extracted value, not of the value. The form leaves a field null in two ways, with no aconst_null (which D3 refuses):
;   NullTop: no <clinit> at all ("D has no <clinit>" is in the form), so T:[I keeps its default, null;
;   NullCopy: <clinit> copies U, which nothing has written yet, into T (getstatic and putstatic of D's own static final fields).
; D1 to D4 hold for both, and the walk of D5 finds no element at all, so nothing in the text refuses the constant null. On the
; pinned JVM (run.sh) f() throws NullPointerException (arraylength of null); "same-behavior.md" section 2 gives null no model
; value outside a T? (plan/M5.md, "Carried from M3-T9d", which names a null inside a constant, not the constant itself).
; What would hold it: D5 walks the value itself as well as its elements: a null value of the field is refused like a null row.
; Round 2 (the redesign): D5 walks the value itself: both refused (the value is null). F5 handled.
.class review/NullTop 52
.field public static final T [I
.method public static f ()I
  getstatic review/NullTop T [I
  arraylength
  ireturn
.end

.class review/NullCopy 52
.field public static final T [I
.field public static final U [I
.method static <clinit> ()V
  getstatic review/NullCopy U [I
  putstatic review/NullCopy T [I
  return
.end
.method public static f ()I
  getstatic review/NullCopy T [I
  arraylength
  ireturn
.end
