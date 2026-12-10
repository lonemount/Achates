package p;

public class A {
    static int flag(boolean f) { return f ? 1 : 0; }

    static int small(byte b) { return b + 1; }

    static void fill(int[] a, int v) {
        for (int i = 0; i < a.length; i++) {
            a[i] = v;
        }
    }

    static int[] mk(int n) { return new int[n]; }

    public static int useFlag(int a) { return flag(a > 0); }

    public static int useByte(int a) { return small((byte) a); }

    public static int viaArrays(int n) {
        int[] a = mk(n);
        fill(a, 3);
        return a[0];
    }
}
