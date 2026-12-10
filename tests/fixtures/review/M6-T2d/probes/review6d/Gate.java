package review6d;

/** The witness window: tools/Probe6d.java records the JVM's method entries between open and close. */
public final class Gate {
    private Gate() {}
    public static void open(String label) {}
    public static void close() {}
}
