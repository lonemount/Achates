package io.acme;

// Round 3: the first component of another package's name. `io` is spelled `io_`: w1 stops as on main since round 4 (a
// row marked `open`); the second component and the class's name are not reserved, keep their spelling and close.
public final class W {
    static int w1(int[] xs) { int io = 0; for (int i = 0; i < xs.length; i++) { io += xs[i]; } return io; }
    static int w2(int[] xs) { int acme = 0; for (int i = 0; i < xs.length; i++) { acme += xs[i]; } return acme; }
    static int w3(int[] xs) { int W = 0; for (int i = 0; i < xs.length; i++) { W += xs[i]; } return W; }
}
