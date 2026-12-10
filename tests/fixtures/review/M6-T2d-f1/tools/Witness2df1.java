import java.lang.invoke.MethodHandle;
import java.lang.invoke.MethodHandles;
import java.lang.invoke.MethodType;

/**
 * Review M6-T2d-f1: the pinned JVM's own behaviour, in a child JVM whose application class path starts with a planted jar
 * (Probe2df1.witness). "make <class> ...": the application loader resolves each name (Class.forName, initialized), makes one with
 * its public ()V constructor and prints where it and its superclass were defined from. "n9": calls
 * kotlin.jvm.internal.Intrinsics.checkNotNull(Object)V with an object of the program's own class, whose toString prints a line.
 * "row46": calls kotlin.UnsignedKt.uintCompare(1, 2) and prints what it returned or threw.
 */
public final class Witness2df1 {
    public static void main(String[] args) throws Throwable {
        if (args[0].equals("make")) {
            for (int i = 1; i < args.length; i++) {
                try {
                    Class<?> c = Class.forName(args[i]);
                    Object o = c.getConstructor().newInstance();
                    System.out.println("made " + args[i] + " from " + where(c) + " RuntimeException=" + (o instanceof RuntimeException));
                    System.out.println("superclass " + c.getSuperclass().getName() + " from " + where(c.getSuperclass()));
                } catch (Throwable t) {
                    System.out.println("failed " + args[i] + ": " + t);
                }
            }
        } else if (args[0].equals("n9")) {
            MethodHandle h = MethodHandles.lookup().findStatic(Class.forName("kotlin.jvm.internal.Intrinsics"), "checkNotNull",
                    MethodType.methodType(void.class, Object.class));
            h.invoke(new Object() {
                @Override public String toString() {
                    System.out.println("review: the program's toString ran inside Intrinsics.checkNotNull");
                    return "program";
                }
            });
            System.out.println("returned");
        } else if (args[0].equals("row46")) {
            // Row 46 of the listing, kotlin/UnsignedKt.uintCompare(II)I, called as a program calls it (round 3, F3).
            MethodHandle h = MethodHandles.lookup().findStatic(Class.forName("kotlin.UnsignedKt"), "uintCompare",
                    MethodType.methodType(int.class, int.class, int.class));
            try {
                System.out.println("uintCompare returned " + (int) h.invoke(1, 2));
            } catch (Throwable t) {
                System.out.println("threw " + t);
            }
        }
    }

    static String where(Class<?> c) {
        var source = c.getProtectionDomain().getCodeSource();
        if (source == null || source.getLocation() == null) return "(no code source, " + c.getModule() + ")";
        String path = source.getLocation().getPath();
        return path.substring(path.lastIndexOf('/') + 1);
    }
}
