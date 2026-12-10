// achates-fixture
// source: ownership-rule
// feature: OwnParamWriteArray
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed

package ownership;

// A write into a parameter's array at an index, in place: the array is borrowed, never stored or returned, so the model's
// updated parameter is the whole effect (docs/ownership.md section 6, `params-borrowed`, section 11 example 1).
public final class OwnParamWriteArray {
    static void write(int[] a, int i, int x) { a[i] = x; }
    static void writeLong(long[] a, int i, long x) { a[i] = x; }
    static void increment(int[] a, int i) { a[i]++; }
    static void fill(int[] a, int v) {
        for (int i = 0; i < a.length; i++) { a[i] = v + i; }
    }
}
