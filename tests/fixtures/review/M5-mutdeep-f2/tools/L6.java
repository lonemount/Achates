// Reviewer step 0 of M5-mutdeep-f2, round 6: a helper of probes6.sh, not a fixture. Launched by the JDK's source launcher, it prints what
// round 6's RunCatalog checks of its own launch (table L): the environment's names, the JVM's input arguments, java.class.path and
// user.dir; and what a bare `git` resolves to (the JDK finds a bare program name on the parent's PATH).
public class L6 {
  public static void main(String[] a) throws Exception {
    System.out.println("env names " + new java.util.TreeSet<>(System.getenv().keySet()) + "; input args "
        + java.lang.management.ManagementFactory.getRuntimeMXBean().getInputArguments() + "; java.class.path " + System.getProperty("java.class.path")
        + "; user.dir " + System.getProperty("user.dir") + "; user.home " + System.getProperty("user.home") + "; java.io.tmpdir " + System.getProperty("java.io.tmpdir"));
    Process p = new ProcessBuilder("git", "--version").redirectErrorStream(true).start();
    System.out.println("a bare `git --version`: " + new String(p.getInputStream().readAllBytes()).strip());
  }
}
