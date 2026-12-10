// achates-fixture
// source: jvm-spec
// feature: JdkUnlisted
// compilers: javac, ecj
// milestone: M5
// method: sum
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.Integer#sum(II)I
// evidence: none
// method: hashInt
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.Integer#hashCode(I)I
// evidence: none
// method: hashBool
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.Boolean#hashCode(Z)I
// evidence: none
// method: hashLong
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.Long#hashCode(J)I
// evidence: none
// method: strictAbs
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.StrictMath#abs(I)I
// evidence: none
// method: absExact
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.Math#absExact(I)I
// evidence: none
// method: signum
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.Integer#signum(I)I
// evidence: none
// method: compare
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.Integer#compare(II)I
// evidence: none
// method: reverse
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.Integer#reverse(I)I
// evidence: none
// method: highestBit
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.Integer#highestOneBit(I)I
// evidence: none
// method: integerMax
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.Integer#max(II)I
// evidence: none
// method: floorMod
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.Math#floorMod(II)I
// evidence: none
// method: mulHigh
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.Math#multiplyHigh(JJ)J
// evidence: none
// method: copyRange
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#copyOfRange([III)[I
// evidence: none
// method: equalArrays
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#equals([I[I)Z
// evidence: none

package spec;

// Calls of JDK methods that are pure and still outside the table (docs/ir-spec.md 7.2: the table is exact, "No unlisted method gains a
// model by satisfying G"; the text names `Integer.sum`, `Integer.hashCode`, `Boolean.hashCode`, `StrictMath.abs` and `Math.absExact`).
// Each caller is refused with `UNKNOWN_EXTERNAL` and the id of its callee: owner, name and the whole descriptor, so a neighbour of a
// listed row (`Integer.max` against `Math.max`, `Long.hashCode` against `Long.bitCount`, `Arrays.copyOfRange` against
// `Arrays.copyOf`, `Arrays.equals` against `Arrays.fill`) gets no model either. Nothing here is a lifted callee, so there is one
// reason in each method. The template (`JdkExternal_Template.lean`) gets one entry for each distinct callee.
public final class JdkUnlisted {
    static int sum(int a, int b) { return Integer.sum(a, b); }
    static int hashInt(int x) { return Integer.hashCode(x); }
    static int hashBool(boolean b) { return Boolean.hashCode(b); }
    static int hashLong(long x) { return Long.hashCode(x); }
    static int strictAbs(int x) { return StrictMath.abs(x); }
    static int absExact(int x) { return Math.absExact(x); }
    static int signum(int x) { return Integer.signum(x); }
    static int compare(int a, int b) { return Integer.compare(a, b); }
    static int reverse(int x) { return Integer.reverse(x); }
    static int highestBit(int x) { return Integer.highestOneBit(x); }
    static int integerMax(int a, int b) { return Integer.max(a, b); }
    static int floorMod(int a, int b) { return Math.floorMod(a, b); }
    static long mulHigh(long a, long b) { return Math.multiplyHigh(a, b); }
    static int[] copyRange(int[] a, int from, int to) { return java.util.Arrays.copyOfRange(a, from, to); }
    static boolean equalArrays(int[] a, int[] b) { return java.util.Arrays.equals(a, b); }
}
