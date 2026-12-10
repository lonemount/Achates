package p;

public class A {
    public static class MyExn extends RuntimeException {
        public MyExn(String m) { super(m); }
    }

    public static int check(int a) {
        if (a < 0) {
            throw new IllegalArgumentException("negative");
        }
        return a;
    }

    public static int app(int a) {
        if (a == 0) {
            throw new MyExn("zero");
        }
        return 10 / a;
    }

    public static void bare(int a) {
        if (a > 5) {
            throw new IllegalStateException();
        }
    }
}
