// Driver, not a verdict fixture. Models the unchecked static write in F13.
public class PreservationThrow {
    static final int[] T = {0};
    static int changeThenThrow() {
        T[0] = 1;
        throw new ArithmeticException();
    }
    public static void main(String[] args) {
        int before = T[0];
        try { changeThenThrow(); throw new AssertionError("returned"); }
        catch (ArithmeticException expected) {
            if (before != 0 || T[0] != 1) throw new AssertionError("scenario changed");
            System.out.println("read static changed before throw: 0 -> 1");
        }
    }
}
