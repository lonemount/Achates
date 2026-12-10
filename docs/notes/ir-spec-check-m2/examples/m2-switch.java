package p;
public class A {
    public static int sw(int x) {
        int r = 0;
        switch (x) {
            case 1: r += 1;
            case 2: r += 2; break;
            default: r = 9;
            case 5: r += 5; break;
            case 7: return 70;
        }
        return r;
    }
    public static int sparse(int x) {
        switch (x) {
            case -2147483648: return 4;
            case -1000: return 1;
            case 7: return 2;
            case 100000: return 3;
            default: return 0;
        }
    }
    public static int inLoop(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            switch (i & 3) {
                case 0: continue;
                case 1: s += 1; break;
                default: s += 10;
            }
            s += 100;
        }
        return s;
    }
}
