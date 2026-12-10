// P31's JVM temporary directory (architect, M5-mutdeep-f2 round 13): java.io.tmpdir is /tmp on Linux whatever TMPDIR says,
// and the CLI's suites make their temporary directories there (Harness's JVM side, among others). Prints where, or the refusal.
public class Tmp13 {
    public static void main(String[] args) throws Exception {
        System.out.println("tmpdir " + System.getProperty("java.io.tmpdir"));
        try {
            java.nio.file.Path d = java.nio.file.Files.createTempDirectory("r13-");
            System.out.println("made " + (d.startsWith(System.getProperty("java.io.tmpdir")) ? "under tmpdir" : d));
            java.nio.file.Files.delete(d);
        } catch (java.io.IOException e) {
            System.out.println("refused " + e.getClass().getSimpleName());
        }
    }
}
