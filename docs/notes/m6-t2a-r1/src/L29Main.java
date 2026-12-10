public class L29Main {
    public static void main(String[] a) {
        try {
            kotlin.jvm.internal.Intrinsics.checkNotNullParameter(new int[0], "x");
            System.out.println("checkNotNullParameter(non-null) returned");
        } catch (Throwable t) { System.out.println("threw " + t); }
    }
}
