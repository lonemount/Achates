// achates-fixture
// source: tricky-source
// feature: ArrBubbleSort
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:nested-loops-array, pitfall:signed-bytes, pitfall:char-width, pitfall:compare-signed

package tricky;

// Bubble sorts over every element type. The order is the element type's own: a `byte[]` sorts signed (-128 first), a `char[]`
// unsigned (0 first, '￿' last), a `long[]` over 64 bits. `sortBySubtraction` compares with `a[j] - a[j + 1] > 0`, the
// classic bug: the difference overflows for elements far apart (MAX - MIN is negative), so the order it produces is wrong for
// extreme values, and the result must be exactly the JVM's wrong one. `sortFlag` stops when a pass swaps nothing and returns the
// number of passes; `sortSwaps` returns the number of swaps; `isSorted` reads only. The loops index `j + 1` below `length - 1 - i`,
// so no index leaves the array and nothing throws, whatever the length (0 included).
public final class ArrBubbleSort {
    static void sort(int[] a) {
        for (int i = 0; i < a.length - 1; i++) {
            for (int j = 0; j < a.length - 1 - i; j++) {
                if (a[j] > a[j + 1]) { int t = a[j]; a[j] = a[j + 1]; a[j + 1] = t; }
            }
        }
    }
    static void sortDescending(int[] a) {
        for (int i = 0; i < a.length - 1; i++) {
            for (int j = 0; j < a.length - 1 - i; j++) {
                if (a[j] < a[j + 1]) { int t = a[j]; a[j] = a[j + 1]; a[j + 1] = t; }
            }
        }
    }
    static void sortBySubtraction(int[] a) {
        for (int i = 0; i < a.length - 1; i++) {
            for (int j = 0; j < a.length - 1 - i; j++) {
                if (a[j] - a[j + 1] > 0) { int t = a[j]; a[j] = a[j + 1]; a[j + 1] = t; }
            }
        }
    }
    static void sortBytes(byte[] a) {
        for (int i = 0; i < a.length - 1; i++) {
            for (int j = 0; j < a.length - 1 - i; j++) {
                if (a[j] > a[j + 1]) { byte t = a[j]; a[j] = a[j + 1]; a[j + 1] = t; }
            }
        }
    }
    static void sortChars(char[] a) {
        for (int i = 0; i < a.length - 1; i++) {
            for (int j = 0; j < a.length - 1 - i; j++) {
                if (a[j] > a[j + 1]) { char t = a[j]; a[j] = a[j + 1]; a[j + 1] = t; }
            }
        }
    }
    static void sortLongs(long[] a) {
        for (int i = 0; i < a.length - 1; i++) {
            for (int j = 0; j < a.length - 1 - i; j++) {
                if (a[j] > a[j + 1]) { long t = a[j]; a[j] = a[j + 1]; a[j + 1] = t; }
            }
        }
    }
    static int sortFlag(int[] a) {
        int passes = 0;
        boolean swapped = true;
        while (swapped) {
            swapped = false;
            passes++;
            for (int j = 0; j < a.length - 1; j++) {
                if (a[j] > a[j + 1]) { int t = a[j]; a[j] = a[j + 1]; a[j + 1] = t; swapped = true; }
            }
        }
        return passes;
    }
    static int sortSwaps(int[] a) {
        int swaps = 0;
        for (int i = 0; i < a.length - 1; i++) {
            for (int j = 0; j < a.length - 1 - i; j++) {
                if (a[j] > a[j + 1]) { int t = a[j]; a[j] = a[j + 1]; a[j + 1] = t; swaps++; }
            }
        }
        return swaps;
    }
    static boolean isSorted(int[] a) {
        for (int i = 1; i < a.length; i++) { if (a[i - 1] > a[i]) { return false; } }
        return true;
    }
}
