// achates-fixture
// source: pitfall
// feature: PitBoundsLength
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:bounds-checks
// method: atLength
// method: storeAtLength
// method: fresh
// bound: n in -3..40
// method: lastPlusOne
// method: loopOneTooFar
// method: fillOneTooFar
// method: otherLength
// method: longAtLength
// method: byteAtLength
// method: charAtLength

package pitfall;

// Pitfall: the index equal to the length is one past the end. `a[a.length]` throws for every array, also an empty one; `fresh(n)`
// allocates n elements and reads element n, so it throws for every n that is not negative (and NegativeArraySizeException for
// a negative one, before the read). `loopOneTooFar` is the off-by-one `<=` loop: it reads every element and then one more,
// and so always throws, as `fillOneTooFar` does after writing them all. `otherLength` indexes one array by another's length.
public final class PitBoundsLength {
    static int atLength(int[] a) { return a[a.length]; }
    static void storeAtLength(int[] a) { a[a.length] = 1; }
    static int fresh(int n) { int[] a = new int[n]; return a[n]; }
    static int lastPlusOne(int[] a, int i) { return a[i + 1]; }
    static int loopOneTooFar(int[] a) {
        int s = 0;
        for (int i = 0; i <= a.length; i++) { s += a[i]; }
        return s;
    }
    static void fillOneTooFar(int[] a) {
        for (int i = 0; i <= a.length; i++) { a[i] = i; }
    }
    static int otherLength(int[] a, int[] b) { return a[b.length]; }
    static long longAtLength(long[] a) { return a[a.length]; }
    static int byteAtLength(byte[] a) { return a[a.length]; }
    static int charAtLength(char[] a) { return a[a.length]; }
}
