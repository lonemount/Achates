package rd;

/**
 * Round 2: the object input of r is its receiver alone (MethodId adds it to the parameters for an instance shape); its int parameter is
 * scalar. The hook reads the JVM's default time zone, as T's does.
 */
public final class V {
    int x;

    static V gen(int seed) {
        V v = new V();
        v.x = 2 * seed + java.util.TimeZone.getDefault().getRawOffset() / 3_600_000;
        return v;
    }

    int r(int i) { return x; }
}
