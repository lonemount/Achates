package review;

// Finding 7 (M4-T1c review, round 1): q.Pub is package-private (patched) in another package, so the JVM throws IllegalAccessError at the
// `new` (JVMS 5.4.3.1); the lifter writes `throw q.Pub` (L35 checks no access; L33's link only covers object classes).
public class HiddenExn {
    public static void f() {
        throw new q.Pub();
    }
}
