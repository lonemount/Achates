package rd;

/** Hook deterministic in its seed in any one JVM; it reads the JVM's default time zone. */
public final class T {
    int x;

    static T gen(int seed) {
        T t = new T();
        t.x = 2 * seed + java.util.TimeZone.getDefault().getRawOffset() / 3_600_000;
        return t;
    }
}
