package p;

public class A {
    public static byte neg(byte b) {
        return (byte) -b;
    }

    public static int widen(char c, short s, boolean z) {
        return z ? c + s : c - s;
    }

    public static short half(int x) {
        return (short) (x >> 1);
    }

    public static char up(char c) {
        return (char) (c + 1);
    }

    public static boolean flip(boolean[] f, int i) {
        f[i] = !f[i];
        return f[i];
    }

    public static int unsigned(byte[] a, int i) {
        return a[i] & 0xff;
    }

    public static void bump(byte[] a, int i) {
        a[i] += 1;
    }
}
