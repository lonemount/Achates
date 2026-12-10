package rv;

/** A value record whose compact constructor changes a negative component: a line with a = -1 cannot be materialized exactly. */
public record RN(int a) {
    public RN {
        if (a < 0) a = 0;
    }

    static int get(RN r) { return r.a(); }
}
