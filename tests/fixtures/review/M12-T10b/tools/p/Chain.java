package p;

/** Control: javac's delegation, this(...) first and the stores in the delegated constructor. No constructor stores early. */
public final class Chain {
    int[] a;
    int n;

    Chain(int n) {
        this(new int[n], n);
    }

    Chain(int[] a, int n) {
        this.a = a;
        this.n = n;
    }

    static int len(int n) {
        return new Chain(n).a.length;
    }
}
