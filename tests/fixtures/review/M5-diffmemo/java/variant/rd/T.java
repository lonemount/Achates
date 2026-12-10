package rd;

/** Check 3: T with a changed hook (every x odd), copied over T.class at the same class path. */
public final class T {
    int x;

    static T gen(int seed) {
        T t = new T();
        t.x = 2 * seed + 1 + java.util.TimeZone.getDefault().getRawOffset() / 3_600_000;
        return t;
    }
}
