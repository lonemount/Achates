; Probes of review M5-T1a step 0, round 2 (docs/reviews/M5-T1a.md, "Step 0, round 2"): D5 as redesigned, "the walk starts at F's
; value", "the value, and every element of reference type, must be an array of a type D2 allows, never null", and "two rows that
; are one array, or two fields that name one array, are either recorded as such ... or refused. M5-T1a decides". Not a judged
; fixture (no marker).
;   ScalarConst  T:I = 5 and U:J = -3, by putstatic in a <clinit> in the form. D2 allows the descriptors I and J, but D5's
;                sentence, read as written, asks the value to be an array: a scalar constant would be refused. A word for the
;                text: the sentence speaks of a value of reference type. JVM: f() returns 5.
;                Round 3 (the second redesign, R2-N3's words): a scalar constant, 5, read by findStaticGetter D alone.
;   SharedFields T:[I and U:[I name one array {7} (dup, putstatic, putstatic). The walk from T meets one array; the record of the
;                class has two fields that name it. The text's choice (M5-T1a), pinned here for the record and Consts.lean.
;   SharedRow    T:[[I = {r, r} with one row r = {7}: two rows that are one array. The walk by identity meets 2 arrays, not 3.
.class review/ScalarConst 52
.field public static final T I
.field public static final U J
.method static <clinit> ()V
  iconst_5
  putstatic review/ScalarConst T I
  ldc -3L
  putstatic review/ScalarConst U J
  return
.end
.method public static f ()I
  getstatic review/ScalarConst T I
  ireturn
.end

.class review/SharedFields 52
.field public static final T [I
.field public static final U [I
.method static <clinit> ()V
  iconst_1
  newarray int
  dup
  iconst_0
  bipush 7
  iastore
  dup
  putstatic review/SharedFields T [I
  putstatic review/SharedFields U [I
  return
.end
.method public static f ()I
  getstatic review/SharedFields T [I
  iconst_0
  iaload
  ireturn
.end

.class review/SharedRow 52
.field public static final T [[I
.method static <clinit> ()V
  iconst_2
  anewarray [I
  iconst_1
  newarray int
  dup
  iconst_0
  bipush 7
  iastore
  astore_0
  dup
  iconst_0
  aload_0
  aastore
  dup
  iconst_1
  aload_0
  aastore
  putstatic review/SharedRow T [[I
  return
.end
.method public static f ()I
  getstatic review/SharedRow T [[I
  iconst_1
  aaload
  iconst_0
  iaload
  ireturn
.end
