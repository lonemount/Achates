package review6d;

/**
 * Runs under JDI (tools/Probe6d.java), the pinned kotlin-stdlib jar on the application class path: args are the app dir and the
 * drivers, by binary name. It first loads, through the application loader and without initializing them, the classes that the app
 * dir's review6d/preload.txt names (so that no window holds the loader's Java code for a driver's first reference), then runs each
 * driver's go(): its arguments, Gate.open, the calls (each in a handler), Gate.close. Prints "ran <driver>" or "threw <driver> ...".
 */
public final class Debuggee {
    private Debuggee() {}
    public static void main(String[] args) throws Exception {
        ClassLoader loader = ClassLoader.getSystemClassLoader();
        for (String name : java.nio.file.Files.readAllLines(java.nio.file.Path.of(args[0], "review6d", "preload.txt"))) {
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
