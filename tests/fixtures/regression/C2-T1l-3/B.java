package gen;








































final class B {
    static int r0(int a, int b) {
        if ((b <= 0) || (b > 8)) {
            return b;
        }
        return r0(((int) ((long) a)), (b - 1));
    }
}
