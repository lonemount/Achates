package rd;

public final class Q {
    int x;

    static Q gen(int seed) {
        Q q = new Q();
        q.x = seed * H2.V;
        return q;
    }
}
