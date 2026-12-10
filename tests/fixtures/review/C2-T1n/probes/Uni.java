public class Uni {
    static final int[] TＡ = {1, 2, 3};
    static final int[] T𝐀 = {4, 5, 6};
    public static int fＡ(int x) { return x + TＡ[0]; }
    public static int f𝐀(int x) { return fＡ(x) + T𝐀[1]; }
    public static int run(int x) { return f𝐀(x) + fＡ(x) + UniＡ.at(x) + Uni𝐀.at(x); }
    public static int gＡ(int n) { if (n <= 0) return 0; return g𝐀(n - 1) + 1; }
    public static int g𝐀(int n) { if (n <= 0) return 1; return gＡ(n - 1) + 2; }
}
class UniＡ {
    static final int[] K = {7, 8};
    static int at(int i) { return K[i]; }
}
class Uni𝐀 {
    static final int[] K = {9, 10};
    static int at(int i) { return K[i]; }
}
