package rd;

/** Hook deterministic in its seed; it also sets the worker JVM's default time zone, which T's hook reads (state no class loader holds). */
public final class U {
    int x;

    static U gen(int seed) {
        java.util.TimeZone.setDefault(java.util.TimeZone.getTimeZone("Asia/Tokyo"));
        U u = new U();
        u.x = 2 * seed;
        return u;
    }
}
