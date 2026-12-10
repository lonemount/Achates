; REVIEW C1-S4 (reviewer). Variants of the five assembler fixtures that separate the text's clause from any other cause of the same
; verdict; run.sh puts a header on a copy in a scratch root and drives the CLI on it (fixtures build, extract, check, evidence).
;   csOk    CsOk (major 49) has the closed-form <clinit>()V and a second <clinit>(I)V that holds `return` alone, which is in L38.3's list:
;           every method of the name is inspected and none is outside the list, so the read is accepted (the fixture's CsHolder differs
;           only by the nop).
;   lrC/lrD LrC.j joins an LrD and a String at major 49, LrD has no such method: the fresh loader of L38.4 fails to link LrC and links LrD,
;           so lrC is CLINIT_SIDE_EFFECT and lrD accepted (the fixture's two classes need each other, so both are refused).
;   woAt    WoHolder.poke holds `putstatic WoOther.T [I`, naming a class that is not WoHolder and not a subclass of it: L38.2 counts a
;           putstatic with F's name and descriptor "whatever owner that instruction names", so the read of WoHolder.T is MUTABLE_STATIC and
;           SR1 (b) names the writer. WoOther's own table is unread.
.class spec/Variants4 52
.method public static csOk (I)I
  getstatic spec/CsOk T [I
  iload_0
  iaload
  ireturn
.end
.method public static lrC (I)I
  getstatic spec/LrC T [I
  iload_0
  iaload
  ireturn
.end
.method public static lrD (I)I
  getstatic spec/LrD T [I
  iload_0
  iaload
  ireturn
.end
.method public static woAt (I)I
  getstatic spec/WoHolder T [I
  iload_0
  iaload
  ireturn
.end
.class final spec/CsOk 49
.field static final T [I
.method static <clinit> ()V
  iconst_3
  newarray int
  dup
  iconst_0
  iconst_5
  iastore
  dup
  iconst_1
  bipush 6
  iastore
  dup
  iconst_2
  bipush 7
  iastore
  putstatic spec/CsOk T [I
  return
.end
.method static <clinit> (I)V
  return
.end
.class final spec/LrC 49
.field static final T [I
.method static <clinit> ()V
  iconst_3
  newarray int
  dup
  iconst_0
  iconst_5
  iastore
  dup
  iconst_1
  bipush 6
  iastore
  dup
  iconst_2
  bipush 7
  iastore
  putstatic spec/LrC T [I
  return
.end
.method static j (Lspec/LrD;I)V
  iload_1
  ifeq L1
  aload_0
  goto L2
L1:
  ldc "s"
L2:
  pop
  return
.end
.class final spec/LrD 49
.field static final T [I
.method static <clinit> ()V
  iconst_3
  newarray int
  dup
  iconst_0
  iconst_5
  iastore
  dup
  iconst_1
  bipush 6
  iastore
  dup
  iconst_2
  bipush 7
  iastore
  putstatic spec/LrD T [I
  return
.end
.class final spec/WoHolder 52
.field static final T [I
.method static <clinit> ()V
  iconst_3
  newarray int
  dup
  iconst_0
  iconst_5
  iastore
  dup
  iconst_1
  bipush 6
  iastore
  dup
  iconst_2
  bipush 7
  iastore
  putstatic spec/WoHolder T [I
  return
.end
.method static poke ()V
  iconst_1
  newarray int
  putstatic spec/WoOther T [I
  return
.end
.class final spec/WoOther 52
.field static final T [I
.method static <clinit> ()V
  iconst_1
  newarray int
  putstatic spec/WoOther T [I
  return
.end
