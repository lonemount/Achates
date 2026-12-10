// achates-fixture
// source: promoted:review-M3-T4b
// feature: Roots
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed, rule:access-paths
// method: swapParams([I[I)V
// method: assignParamThenWrite([I[I)I
// method: writeThenAssign([I[I)I
// method: twoWrittenNested([I[II)I
// bound: n in -2..6
// method: voidLoopReturn([II)V
// bound: n in -2..6
// method: readOnlyBesideWritten([I[II)I
// bound: n in -2..6
// method: joinRoot([II)I
// method: switchStore([II)I
// method: twoWrittenOrder([I[I)V
// method: writtenOnOnePath([IZ)V
// method: outlineStore([II)I
// method: rowThenMoveWrite([[II)V
// bound: n in -2..6
// method: breakOuterWrites([I[II)I
// bound: n in -2..6
// method: returnInSwitchInLoop([II)I
// bound: n in -2..6
// method: writtenInLoopReadAfter([II)I
// bound: n in -2..6

package review;

// Reviewer fixture (M3-T4b: the roots of docs/ownership.md section 9 as variables of the function, docs/naming.md "Roots and snapshots").
// The root of a parameter is held apart from the parameter's local: `a = b` on array parameters (swapParams, assignParamThenWrite,
// writeThenAssign) must send each write to the array the local names at that point, and the result must hand back both roots in
// parameter order whatever the order of the writes (twoWrittenOrder: the writes are in reverse name order and reverse position order).
// Roots in control flow: a return inside two nested loops with two written parameters (twoWrittenNested), a void method with a return
// in a loop (voidLoopReturn), a root live into a loop and not written there beside one that is (readOnlyBesideWritten), a root written
// in both arms of an if and after the join (joinRoot), in the arms of a switch with a fall-through and a return (switchStore), written
// on one path only (writtenOnOnePath: handed back unchanged on the other), inside an outlined block with a return in it (outlineStore),
// through a slot right after a move in a loop (rowThenMoveWrite), with a labeled break and continue out of an inner loop (breakOuterWrites),
// with a continue and a return from a switch in a loop (returnInSwitchInLoop), and written in a loop and read after it.
public class Roots {
    static void swapParams(int[] a, int[] b) { a[0] = 1; int[] t = a; a = b; b = t; a[1] = 2; b[2] = 3; }
    static int assignParamThenWrite(int[] a, int[] b) { a = b; a[0] = 7; return b[0] + a.length; }
    static int writeThenAssign(int[] a, int[] b) { a[0] = 1; a = b; a[0] = 2; return a[0]; }
    static int twoWrittenNested(int[] a, int[] b, int n) {
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < n; j++) {
                a[i & 1] = j;
                if (b[j & 1] == 5) { return i; }
                b[j & 1] = i;
            }
        }
        return -1;
    }
    static void voidLoopReturn(int[] a, int n) {
        for (int i = 0; i < n; i++) {
            if (a[i & 1] == 0) { return; }
            a[i & 1] = a[i & 1] - 1;
        }
        a[0] = -1;
    }
    static int readOnlyBesideWritten(int[] a, int[] b, int n) {
        int s = 0;
        for (int i = 0; i < n; i++) { s += a[i & 1]; b[i & 1] = s; }
        return s;
    }
    static int joinRoot(int[] a, int c) { if (c > 0) { a[0] = 1; } else { a[1] = 2; } a[2] = c; return a[0] + a[1]; }
    static int switchStore(int[] a, int c) {
        switch (c & 3) {
            case 0: a[0] = 1;
            case 1: a[1] = 2; break;
            case 2: a[2] = 3; return a[0];
            default: a[0] = a[1] + a[2];
        }
        return a[0] + a[1];
    }
    static void twoWrittenOrder(int[] zb, int[] ya) { ya[0] = 1; zb[0] = 2; ya[1] = zb[1]; }
    static void writtenOnOnePath(int[] a, boolean c) { if (c) { a[0] = 1; } }
    static int outlineStore(int[] a, int c) {
        if (c > 0) { if (c > 1) { if (c > 2) { if (c > 3) { if (c > 4) { if (c > 5) { if (c > 6) { if (c > 7) {
        if (c > 8) { if (c > 9) { if (c > 10) { if (c > 11) { if (c > 12) { if (c > 13) { if (c > 14) { if (c > 15) {
        if (c > 16) { if (c > 17) { if (c > 18) { if (c > 19) { if (c > 20) { if (c > 21) { if (c > 22) { if (c > 23) {
        if (c > 24) { if (c > 25) { if (c > 26) { if (c > 27) { if (c > 28) { if (c > 29) { if (c > 30) { if (c > 31) {
        if (c > 32) { if (c > 33) {
            a[1] = 9;
            if (c > 40) { return a[1] + a[0]; }
            a[0] = c;
        } } } } } } } } } } } } } } } } } } } } } } } } } } } } } } } } } }
        return a[0] + c;
    }
    static void rowThenMoveWrite(int[][] m, int n) {
        for (int i = 0; i < n; i++) { int[] t = new int[2]; t[0] = i; m[i & 1] = t; m[i & 1][1] = i + 1; }
    }
    static int breakOuterWrites(int[] a, int[] b, int n) {
        int s = 0;
        outer:
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < n; j++) {
                a[j & 1] = i;
                if (b[j & 1] > i) { b[j & 1] = i; break outer; }
                if (a[0] == 3) { continue outer; }
                s += a[j & 1];
            }
            b[0] = s;
        }
        return s;
    }
    static int returnInSwitchInLoop(int[] a, int n) {
        for (int i = 0; i < n; i++) {
            switch (a[i & 1] & 3) {
                case 0: a[i & 1] = i; continue;
                case 1: return a[0];
                case 2: a[0] = 7; break;
                default: a[1] = i;
            }
            a[i & 1] = a[i & 1] + 1;
        }
        return a[0] - a[1];
    }
    static int writtenInLoopReadAfter(int[] a, int n) {
        for (int i = 0; i < n; i++) { a[i & 1] = a[i & 1] + i; }
        return a[0] * 10 + a[1];
    }
}
