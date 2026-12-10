// achates-fixture
// source: promoted:review-M2-T1e
// feature: Nestmate
// compilers: javac
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: ownPrivate(I)I
// method: viaInnerOpen(I)I
// method: viaBase(I)I
// method: viaInner(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: viaSub(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: Nestmate$Inner#viaOuter(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
package review;

// Reviewer fixture (M2-T1e): L19 "Linking" on what javac 21 writes. viaInner calls a private static method of the nested
// class, and Inner.viaOuter one of the outer class: javac writes a plain invokestatic (no accessor) and the nest makes the
// JVM link it; L19 reads no NestHost or NestMembers attribute, so both are UNKNOWN_EXTERNAL (the sound direction). viaSub
// calls `Sub.base`, which javac writes as `invokestatic review/Sub.base`: Sub declares no `base`, the JVM finds it in Base,
// L19 looks in Sub only: UNKNOWN_EXTERNAL. ownPrivate (a private method of the same class), viaInnerOpen (a package-private
// method of the nested class) and viaBase (a package-private method of a package-private class, same package) are modeled.
public class Nestmate {
    private static int secret(int x) { return x * 7; }
    static class Inner {
        private static int hidden(int x) { return x + 1; }
        static int open(int x) { return x + 2; }
        static int viaOuter(int x) { return secret(x); }
    }
    public static int viaInner(int x) { return Inner.hidden(x); }
    public static int viaInnerOpen(int x) { return Inner.open(x); }
    public static int ownPrivate(int x) { return secret(x); }
    public static int viaSub(int x) { return Sub.base(x); }
    public static int viaBase(int x) { return Base.base(x); }
}
class Base { static int base(int x) { return x - 1; } }
class Sub extends Base { }
