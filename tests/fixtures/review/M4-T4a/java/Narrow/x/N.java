package x;

public final class N {
    boolean f; byte b; short s; char c; long j;
    public N() { }
    public void set(int v) { f = v > 0; b = (byte) v; s = (short) v; c = (char) v; j = v; }
    public int get() { return (f ? 1 : 0) + b + s + c + (int) j; }
    static short half(short s) { return (short) (s + 1); }
    public static int useHalf(int v) { return half((short) v); }
    static char up(char c) { return (char) (c + 1); }
    public static int useUp(int v) { return up((char) v); }
}
