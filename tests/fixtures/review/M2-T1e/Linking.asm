// achates-fixture
// source: promoted:review-M2-T1e
// feature: Linking
// compilers: assembler
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: ownPrivate(I)I
// method: ownPkg(I)I
// method: otherProt(I)I
// method: otherPkg(I)I
// method: otherPub(I)I
// method: farPub(I)I
// method: otherPriv(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: instanceAsStatic(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: inherited(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: farPkg(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: farProt(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: farPriv(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: absent(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none

; Reviewer fixture (M2-T1e): L19 "Linking" on assembled classes in two packages (every class public: the assembler writes no
; other). A call is modeled only when the JVM would link it. ownPrivate, ownPkg: a private and a package-private method of
; the caller's own class. otherProt, otherPkg, otherPub: protected, package-private and public methods of another class of
; the package. farPub: a public method of a public class in another package. Refused with UNKNOWN_EXTERNAL at the call:
; otherPriv (a private method of another class: IllegalAccessError on the JVM, no nest here), instanceAsStatic (an instance
; method named by invokestatic: IncompatibleClassChangeError), inherited (Sub declares no `base`; the JVM finds it in Base,
; L19 looks in Sub only: the sound direction), farPkg, farProt, farPriv (package-private, protected and private methods of a
; class in another package: IllegalAccessError; the caller is no subclass), absent (a class on no class path:
; NoClassDefFoundError). `Linked doc` runs every one on the JVM: a modeled method links, and the notes say what the JVM does
; with the refused ones. The InterfaceMethodref cases and a class that is not public are built with ASM in `Linked itf`.
.class review/Link 52
.method private static secret (I)I
  iload_0
  bipush 7
  imul
  ireturn
.end
.method static pkg (I)I
  iload_0
  bipush 11
  imul
  ireturn
.end
.method public static ownPrivate (I)I
  iload_0
  invokestatic review/Link secret (I)I
  ireturn
.end
.method public static ownPkg (I)I
  iload_0
  invokestatic review/Link pkg (I)I
  ireturn
.end
.method public static otherPriv (I)I
  iload_0
  invokestatic review/Other priv (I)I
  ireturn
.end
.method public static otherProt (I)I
  iload_0
  invokestatic review/Other prot (I)I
  ireturn
.end
.method public static otherPkg (I)I
  iload_0
  invokestatic review/Other pkg (I)I
  ireturn
.end
.method public static otherPub (I)I
  iload_0
  invokestatic review/Other pub (I)I
  ireturn
.end
.method public static instanceAsStatic (I)I
  iload_0
  invokestatic review/Other inst (I)I
  ireturn
.end
.method public static inherited (I)I
  iload_0
  invokestatic review/Sub base (I)I
  ireturn
.end
.method public static farPkg (I)I
  iload_0
  invokestatic other/Open pkg (I)I
  ireturn
.end
.method public static farProt (I)I
  iload_0
  invokestatic other/Open prot (I)I
  ireturn
.end
.method public static farPriv (I)I
  iload_0
  invokestatic other/Open priv (I)I
  ireturn
.end
.method public static farPub (I)I
  iload_0
  invokestatic other/Open pub (I)I
  ireturn
.end
.method public static absent (I)I
  iload_0
  invokestatic review/Nowhere f (I)I
  ireturn
.end
.class review/Other 52
.method private static priv (I)I
  iload_0
  iconst_1
  iadd
  ireturn
.end
.method protected static prot (I)I
  iload_0
  iconst_2
  iadd
  ireturn
.end
.method static pkg (I)I
  iload_0
  iconst_3
  iadd
  ireturn
.end
.method public static pub (I)I
  iload_0
  iconst_4
  iadd
  ireturn
.end
.method public inst (I)I
  iload_1
  iconst_5
  iadd
  ireturn
.end
.class review/Base 52
.method public static base (I)I
  iload_0
  iconst_1
  isub
  ireturn
.end
.class review/Sub 52
.super review/Base
.class other/Open 52
.method static pkg (I)I
  iload_0
  bipush 13
  imul
  ireturn
.end
.method protected static prot (I)I
  iload_0
  bipush 17
  imul
  ireturn
.end
.method private static priv (I)I
  iload_0
  bipush 19
  imul
  ireturn
.end
.method public static pub (I)I
  iload_0
  bipush 23
  imul
  ireturn
.end
