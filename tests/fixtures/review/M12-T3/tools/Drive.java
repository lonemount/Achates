package spec;

/** The JVM's values of spec.StaticTableScalar's narrow constants (review of M12-T3, F1). */
public final class Drive {
    public static void main(String[] args) {
        System.out.println(StaticTableScalar.z() + " " + StaticTableScalar.b() + " " + StaticTableScalar.s() + " "
            + (int) StaticTableScalar.c() + " " + StaticTableScalar.i() + " " + StaticTableScalar.widened());
    }
}
