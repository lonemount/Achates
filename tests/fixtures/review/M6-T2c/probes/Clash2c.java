// Reviewer probe for M6-T2c, round 2 (docs/reviews/M6-T2c.md, "Round 2"), with clash/Integer.java. No fixture marker. A program class
// `Jdk.Integer` whose methods have the Lean names of the J models (docs/naming.md: `Jdk.Integer.divideUnsigned`,
// `Jdk.Integer.toUnsignedLong`), called beside the real rows. Both are lifted and accepted (E2: the exact owner); the emitted package
// imports `AchatesExec.Jdk.Integer` and declares the same two names. docs/naming.md, "Names that cannot clash" and "What the emitter
// cannot see": Lean reports `already declared`, so the build of generated code fails and nothing is silently replaced (--deep).
package review2c;

/** Calls of the program's Jdk.Integer and of java.lang.Integer's rows side by side (helper program for review/M6-T2c). */
public final class Clash2c {
    public static int both(int a, int b) { return Jdk.Integer.divideUnsigned(a, b) + java.lang.Integer.divideUnsigned(a, b); }
    public static int real(int a, int b) { return java.lang.Integer.divideUnsigned(a, b); }
    public static long wide(int a) { return Jdk.Integer.toUnsignedLong(a) + java.lang.Integer.toUnsignedLong(a); }
}
