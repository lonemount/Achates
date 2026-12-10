package review;

/**
 * The program's JVM for section 5b of {@link Probe1f2}: run as {@code java -cp <class path>:<tools> review.AppLoad <binary name>...}, it asks
 * the application class loader of a plain {@code java -cp} JVM for each class without initializing it, and prints one line a name:
 * {@code <name> TAB module <module>} (a class of the image), {@code <name> TAB class path} (the class path's file, defined), or
 * {@code <name> TAB <error's simple name>: <message>} ({@code ClassFormatError} when the loader read the class path's file and HotSpot
 * refused it, {@code ClassNotFoundException} when the loader never looked there).
 */
public final class AppLoad {
    private AppLoad() {}

    public static void main(String[] args) {
        for (String name : args) {
            String outcome;
            try {
                Class<?> c = Class.forName(name, false, ClassLoader.getSystemClassLoader());
                outcome = c.getModule().isNamed() ? "module " + c.getModule().getName() : "class path";
            } catch (Throwable t) {
                outcome = t.getClass().getSimpleName() + ": " + t.getMessage();
            }
            System.out.println(name + "\t" + outcome);
        }
    }
}
