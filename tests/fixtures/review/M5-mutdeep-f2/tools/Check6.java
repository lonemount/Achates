// Reviewer step 0 of M5-mutdeep-f2, round 6: a helper of probes6.sh, not a fixture. A stand-in of round 6's RunCatalog's check of its own
// launch (plan/M5-tasks.md, MC5 (a), "RunCatalog checks its own launch"), in the unnamed package as RunCatalog is: exit 2 unless
// java.class.path is <user.dir>/cp, the environment's names are PATH, LANG and LC_* only, and the input arguments are the launcher's own.
public class Check6 {
  public static void main(String[] a) {
    String dir = System.getProperty("user.dir");
    boolean cp = (dir + "/cp").equals(System.getProperty("java.class.path"));
    boolean env = System.getenv().keySet().stream().allMatch(n -> n.equals("PATH") || n.equals("LANG") || n.startsWith("LC_")) && System.getenv().containsKey("PATH");
    boolean args = java.lang.management.ManagementFactory.getRuntimeMXBean().getInputArguments().equals(java.util.List.of("--add-modules=ALL-DEFAULT"));
    System.out.println("check: class path " + cp + ", environment " + env + ", input arguments " + args);
    System.exit(cp && env && args ? 0 : 2);
  }
}
