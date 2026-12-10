package rd;

/** H1 first: K = 2, V = 1. H2 first: V = 2, K = 1 (JLS 12.4.2: a class being initialized by this thread reads as its defaults). */
final class H1 {
    static final int K = H2.V + 1;
}
