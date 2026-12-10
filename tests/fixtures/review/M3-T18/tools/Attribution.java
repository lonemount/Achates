package review;

/** Programs where docs/ownership.md section 6 lets both ALIAS_STORE rules claim the store, or where one slot plays both parts. */
public final class Attribution {
    // the named cases, as controls: params-borrowed (rowAlias), fresh-allocations (moveTwice, partOfFresh)
    static void rowAlias(int[][] m) { m[0] = m[1]; }
    static void moveTwice(int[][] m) { int[] t = new int[4]; m[0] = t; m[1] = t; }
    static int[][] partOfFresh(int[][] m) { int[][] g = new int[2][3]; m[0] = g[0]; return g; }
    // a fresh array moved into another fresh array, then stored again: its path is (A(g), 0), a fresh root with a step
    static int[][] movedIntoFreshThenStored(int[][] m) { int[][] g = new int[2][3]; int[] t = new int[4]; g[0] = t; m[0] = t; return g; }
    // a moved fresh array read back from its slot and stored again: a row read from a parameter, and a fresh array already moved
    static void readBackMoved(int[][] m) { m[0] = new int[2]; int[] t = m[0]; m[1] = t; }
    // the slot m[0] is a move target on one branch and the parameter's own row on the other
    static void branchMoved(int[][] m, boolean c) { if (c) { m[0] = new int[2]; } else { int[] t = m[0]; m[1] = t; } }
    // one store statement: the parameter's row in the first iteration, a moved fresh array in the later ones
    static void loopRowThenMove(int[][] m, int[][] n, int k) { for (int i = 0; i < k; i++) { int[] t = m[i]; n[i] = t; m[i] = new int[2]; } }
    // another slot of the same parameter than the move target: a parameter's row as passed in
    static void otherSlot(int[][] m) { m[0] = new int[2]; int[] r = m[1]; m[0] = r; }
    // the same slot of another parameter
    static void sameIndexOtherParam(int[][] m, int[][] n) { n[0] = new int[2]; int[] r = m[0]; n[1] = r; }
    // the same two arms in the other order: the move first in the text
    static void branchMovedMirror(int[][] m, boolean c) { if (c) { int[] t = m[0]; m[1] = t; } else { m[0] = new int[2]; } }
}
