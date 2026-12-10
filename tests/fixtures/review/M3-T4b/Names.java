// achates-fixture
// source: promoted:review-M3-T4b
// feature: Names
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: globals([I[IIII)I
// method: temporaries(IIIIII)[I
// method: lenTaken([I)I
// method: rowArrTaken([[II)I
// method: fuel([II)I
// bound: n in -2..6

package review;

// Reviewer fixture (M3-T4b, docs/naming.md "Names" and "The numbers of the temporaries"): locals spelled like the globals the M3 text
// writes from the root (`some`, `none`, `Option`, `JArrayRef`, `JArray`, `Nat`, `Java`, `Bridge`, `List`), like the temporaries of M3
// (`len1`, `row1`, `arr1`: the emitter's counters must skip them), like the temporaries of M1 and M2 (`q1`, `r1`, `sel1`, `ret1`, `tag1`,
// `b1`) and like the fuel of D2's fallback (`fuel`), each in a method that makes the emitter write the operation or the temporary of
// that name next to the local.
public class Names {
    static int globals(int[] some, int[] none, int Option, int Nat, int Java) {
        int[] JArrayRef = some;
        int[] JArray = none;
        int[][] Bridge = new int[2][2];
        int List = Bridge[0][0] + Bridge.length;
        JArrayRef[0] = Option + Nat + Java + List;
        JArray[0] = JArrayRef[0] + JArray.length;
        return JArray[0] - some[0] + none.length;
    }
    static int[] temporaries(int q1, int r1, int sel1, int ret1, int tag1, int b1) {
        int[] arr1 = new int[3];
        arr1[0] = q1 / (r1 | 1) + (sel1 % (tag1 | 1));
        int len1 = arr1.length;
        int row1 = arr1[len1 - 1] + ret1 + b1;
        arr1[1] = row1;
        switch (sel1 & 1) { case 0: arr1[2] = len1; break; default: arr1[2] = -len1; }
        return arr1;
    }
    static int lenTaken(int[] len) { int len2 = len.length; int len1 = len[0]; int len3 = len.length + len1; return len1 + len2 + len3 + len.length; }
    static int rowArrTaken(int[][] row, int arr) { int[] row1 = row[arr & 1]; int[] arr1 = new int[2]; arr1[0] = row1[0]; row[arr & 1] = arr1; int row2 = row[arr & 1][0]; return row2 + arr1.length; }
    static int fuel(int[] fuel, int n) { int s = 0; for (int i = 0; i < n; i++) { fuel[i & 1] = fuel[i & 1] + i; s += fuel[0]; } return s; }
}
