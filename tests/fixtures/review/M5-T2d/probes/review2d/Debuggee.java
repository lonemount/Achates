package review2d;

/**
 * Runs under JDI (tools/Probe2d.java): args are the app dir and the drivers, by binary name. First it loads, through the
 * application loader and without initializing them, the classes that the app dir's review2d/preload.txt names (the roots' classes,
 * on the boot class path): a driver resolves them through that loader, whose loadClass is Java code of the call site, and must
 * not do so inside a window. Then each driver's go() makes its arguments, opens the window (Gate.open), calls the root, closes it.
 * Prints "ran <driver>" or "threw <driver> <throwable>" for each.
 */
public final class Debuggee {
    private Debuggee() {}
    public static void main(String[] args) throws Exception {
        ClassLoader loader = ClassLoader.getSystemClassLoader();
        for (String name : java.nio.file.Files.readAllLines(java.nio.file.Path.of(args[0], "review2d", "preload.txt"))) {
            if (!name.isBlank()) Class.forName(name, false, loader);
        }
        for (int i = 1; i < args.length; i++) {
            try {
                Class.forName(args[i], false, loader).getMethod("go").invoke(null);
                System.out.println("ran " + args[i]);
            } catch (Throwable t) {
                System.out.println("threw " + args[i] + " " + (t.getCause() != null ? t.getCause() : t));
            }
        }
    }
}
