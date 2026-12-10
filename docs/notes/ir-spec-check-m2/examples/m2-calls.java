package p;
public class A {
    static int twice(int x) { return x + x; }
    public static int chain(int a) { return twice(twice(a) + 1); }
    public static int drop(int a) { twice(a); return a; }
    public static int gcd(int a, int b) { return b == 0 ? a : gcd(b, a % b); }
    public static boolean even(int n) { return n == 0 || odd(n - 1); }
    public static boolean odd(int n) { return n != 0 && even(n - 1); }
    public static int hyp(int a) { return Math.abs(a) + 1; }
    public static int viaHyp(int a) { return hyp(a); }
    static int flag(boolean f) { return f ? 1 : 0; }
    public static int useFlag(int a) { return flag(a > 0); }
}
