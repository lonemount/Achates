// achates-fixture
// source: tricky-source
// feature: AlgoBinSearch
// compilers: javac, ecj
// milestone: M8
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:algo-binary-search, tricky:loop-zero-iterations, pitfall:overflow@int, rule:params-borrowed

package tricky;

// Theorem targets for binary search over a sorted array parameter, a loop with two variables (M8-F1). `search` is the closed
// interval form (`lo`, `hi` start at 0 and `length - 1`; the midpoint is `(lo + hi) >>> 1`) and returns the index of a match or
// `-(insertion point) - 1`; `searchSafe` takes the midpoint as `lo + (hi - lo) / 2`; `lowerBound` is the half-open form that returns
// the first index whose element is not below the key; `searchLong` is `search` over a `long[]`. The loop invariant is the
// statement that matters: every index below `lo` holds an element below the key and every index above `hi` an element above it
// (for `lowerBound`: below `lo`, below the key; from `hi`, not below it). The methods also run on arrays that are not sorted,
// where they still end (the interval shrinks every round) and the results are whatever the loop gives; a proof assumes `Sorted a`
// for what it says about the result and none for termination or for the absence of an exception. The midpoint cannot overflow
// for any array the model holds (a length below 2^31 - 1), so both midpoints agree.
public final class AlgoBinSearch {
    static int search(int[] a, int key) {
        int lo = 0;
        int hi = a.length - 1;
        while (lo <= hi) {
            int mid = (lo + hi) >>> 1;
            int v = a[mid];
            if (v < key) {
                lo = mid + 1;
            } else if (v > key) {
                hi = mid - 1;
            } else {
                return mid;
            }
        }
        return -(lo + 1);
    }
    static int searchSafe(int[] a, int key) {
        int lo = 0;
        int hi = a.length - 1;
        while (lo <= hi) {
            int mid = lo + (hi - lo) / 2;
            if (a[mid] < key) {
                lo = mid + 1;
            } else if (a[mid] > key) {
                hi = mid - 1;
            } else {
                return mid;
            }
        }
        return -(lo + 1);
    }
    static int lowerBound(int[] a, int key) {
        int lo = 0;
        int hi = a.length;
        while (lo < hi) {
            int mid = (lo + hi) >>> 1;
            if (a[mid] < key) {
                lo = mid + 1;
            } else {
                hi = mid;
            }
        }
        return lo;
    }
    static int searchLong(long[] a, long key) {
        int lo = 0;
        int hi = a.length - 1;
        while (lo <= hi) {
            int mid = (lo + hi) >>> 1;
            long v = a[mid];
            if (v < key) {
                lo = mid + 1;
            } else if (v > key) {
                hi = mid - 1;
            } else {
                return mid;
            }
        }
        return -(lo + 1);
    }
}
