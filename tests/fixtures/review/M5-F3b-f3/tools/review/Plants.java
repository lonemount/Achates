package review;

/**
 * The switch of the planted copy (tools/plants.txt): every broken version is compiled into one copy of the product's files,
 * each behind {@code Plants.on("<id>")}, so that with no id on the copy is the product. {@link Judge} turns one id on at a time.
 */
public final class Plants {
    private Plants() {}

    private static volatile String on = "";

    public static boolean on(String id) { return on.equals(id); }

    public static void set(String id) { on = id == null ? "" : id; }

    /** A checked exception thrown from a method that declares none: the shape of a plant that throws an IOException (V3). */
    public static RuntimeException sneaky(Throwable t) { Hooks.<RuntimeException>sneaky(t); return null; }
}
