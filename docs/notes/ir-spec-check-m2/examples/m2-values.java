package p;
public class A {
    public static int max(int a, int b) { return a > b ? a : b; }
    public static boolean both(int a, int b) { return a > 0 && b > 0; }
    public static int safe(int a, int b) { return b != 0 && a / b > 1 ? a / b : 0; }
    public static int grade(int a, int b) { return a > 0 ? (b > 0 ? 1 : 2) : 3; }
}
