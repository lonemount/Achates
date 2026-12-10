public class Mixed1 {
    static int mutA(int n) { if (n > 0) { return mutB(n - 1); } return n; }
    static int mutB(int n) { int[] a = new int[1]; a[0] = n; return mutA(a[0]); }
    static int outside(int n) { return mutA(n) + 1; }
}
