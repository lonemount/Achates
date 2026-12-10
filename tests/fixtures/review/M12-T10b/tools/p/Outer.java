package p;

/**
 * Control: an inner class whose delegating constructor passes the outer instance on, and whose delegated one stores this$0 before
 * super() (L32's case). No constructor of Outer$In holds both a putfield of Outer$In and an invokespecial of Outer$In.<init>.
 */
public final class Outer {
    int k;

    final class In {
        int[] a;

        In() {
            this(3);
        }

        In(int n) {
            a = new int[n + k];
        }
    }
}
