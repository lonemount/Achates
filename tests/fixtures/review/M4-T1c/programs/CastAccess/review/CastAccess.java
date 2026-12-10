package review;

// Finding 8 (M4-T1c review, round 1): the analysis knows o is a q.Sub, whose superclass is q.Hidden, so L36 says the cast cannot throw and
// the lifter writes no statement (f returns 1); q.Hidden is package-private (patched), so the JVM throws IllegalAccessError resolving the
// cast's class (JVMS 5.4.3.1, one of 6.5 checkcast's linking exceptions).
public class CastAccess {
    public static int f() {
        Object o = new q.Sub();
        q.Hidden h = (q.Hidden) o;
        return 1;
    }
}
