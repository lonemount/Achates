// A helper of probes10r.sh (review of M5-mutdeep-f2, step 0, round 10), not a fixture. Compiled against this branch's mutation/RunCatalog.java
// (javac -d <dir> mutation/RunCatalog.java; javac -cp <dir> -d <dir> Deep10.java), run as java -cp <dir> Deep10 <checkout>:
//   1. for a selection (--targets, --tier, --only), the control kinds that RunCatalog runs: the kinds that its entries' suites need (`needed`,
//      RunCatalog.java:266-275; `control` skips every other kind, :890), as controlKind names them;
//   2. for each runtime entry at --tier quick, the conformance commands that a mutant runs (`--ops <opOf>` at each of conformanceProfiles(),
//      :610-611) against the control's (`--ops all` at quick, :906).
// It reads the catalog and conformance/cases/*.case (as RunCatalog's phase A does, :237), and runs nothing.
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.stream.Stream;

public class Deep10 {
  public static void main(String[] args) throws Exception {
    Path co = Path.of(args[0]);
    try (Stream<Path> s = Files.list(co.resolve("conformance/cases"))) {
      s.map(p -> p.getFileName().toString()).filter(n -> n.endsWith(".case")).forEach(n -> RunCatalog.caseOps.add(n.substring(0, n.length() - 5)));
    }
    List<RunCatalog.Mutant> all = RunCatalog.parse(Files.readString(co.resolve("mutation/catalog.toml")));
    String[][] runs = {{"deep", "runtime", "rt-ishl-mask6"}, {"deep", "all", null}, {"quick", "runtime", "rt-ishl-mask6,rt-ishl-nomask,rt-ishl-mask4"}};
    for (String[] run : runs) {
      RunCatalog.tier = run[0];
      List<RunCatalog.Mutant> sel = RunCatalog.select(all, run[1], run[2]);
      Set<String> needed = new TreeSet<>();
      for (RunCatalog.Mutant m : sel) {
        for (RunCatalog.Suite su : RunCatalog.suitesOf(m)) needed.add(RunCatalog.controlKind(m, su));
      }
      System.out.println("--targets " + run[1] + " --tier " + run[0] + (run[2] == null ? "" : " --only " + run[2]) + ": " + sel.size()
          + " entr" + (sel.size() == 1 ? "y" : "ies") + "; control kinds run: " + needed);
    }
    RunCatalog.tier = "quick";
    TreeMap<String, Integer> forms = new TreeMap<>();
    for (RunCatalog.Mutant m : RunCatalog.select(all, "runtime", null)) {
      for (RunCatalog.Suite su : RunCatalog.suitesOf(m)) {
        if (!su.kind().equals("conformance")) continue;
        for (String p : RunCatalog.conformanceProfiles()) forms.merge("conformance --ops " + (su.arg().equals("all") ? "all" : "<one op>") + " --profile " + p, 1, Integer::sum);
      }
    }
    System.out.println("--tier quick, runtime entries: the mutants' conformance commands (count of entry runs by form): " + forms);
    System.out.println("--tier quick: the conformance control's command: conformance --ops all --profile quick (RunCatalog.java:905-906)");
  }
}
