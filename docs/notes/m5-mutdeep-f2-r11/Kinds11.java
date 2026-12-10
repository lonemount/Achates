// P28 (architect, 2026-10-12; decision "M5-mutdeep-f2, round 11's form", items 1 (e) and 3). Compiled against this branch's
// mutation/RunCatalog.java, it runs nothing: for each selection it prints the control kinds that RunCatalog runs (every kind that a selected
// entry's suites need, as controlKind names it, the way RunCatalog's run gathers them) and the mutant suite forms of the selection (each suite
// at each profile it runs, by kind of entry; a runtime entry's conformance at each of conformanceProfiles()), computed by RunCatalog's own
// parse, select, suitesOf, controlKind and conformanceProfiles over the catalog and conformance/cases.
//   d=$(mktemp -d); javac -nowarn -d "$d" mutation/RunCatalog.java; javac -cp "$d" -d "$d" docs/notes/m5-mutdeep-f2-r11/Kinds11.java
//   java -cp "$d" Kinds11 .
// Exit 0 when the deep line's control kinds are those of --targets all --tier deep that keep results (every kind but proofs), and the quick
// lines' together are those of --targets all --tier quick that keep results; 1 otherwise.
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.stream.Stream;

public class Kinds11 {
  static List<RunCatalog.Mutant> all;

  public static void main(String[] args) throws Exception {
    Path co = Path.of(args[0]);
    try (Stream<Path> s = Files.list(co.resolve("conformance/cases"))) {
      s.map(p -> p.getFileName().toString()).filter(n -> n.endsWith(".case")).sorted().forEach(n -> RunCatalog.caseOps.add(n.substring(0, n.length() - 5)));
    }
    all = RunCatalog.parse(Files.readString(co.resolve("mutation/catalog.toml")));
    System.out.println("catalog: " + all.size() + " entries; case list: " + RunCatalog.caseOps.size() + " operations");
    Set<String> deepAll = kinds("deep", List.<String[]>of(new String[] {"all", null}));
    Set<String> deepLine = kinds("deep", List.<String[]>of(new String[] {"runtime,structure,lift", "rt-ishl-mask6,ir-swap-arms,lift-icmp-operands-swapped"}));
    Set<String> quickAll = kinds("quick", List.<String[]>of(new String[] {"all", null}));
    Set<String> quickLines = kinds("quick", List.of(
        new String[] {"runtime", "rt-ishl-mask6,rt-ishl-nomask,rt-ishl-mask4"},
        new String[] {"structure,own", "ir-break-outer,own-off-alias-store-params-borrowed"},
        new String[] {"lift", "lift-icmp-operands-swapped,lift-iushr-as-ishr"}));
    int bad = 0;
    bad += same("the deep line's control kinds, against --targets all --tier deep's that keep results", deepLine, keeping(deepAll));
    bad += same("the quick lines' control kinds together, against --targets all --tier quick's that keep results", keeping(quickLines), keeping(quickAll));
    System.out.println(bad == 0 ? "Kinds11: ok" : "Kinds11: " + bad + " BAD");
    System.exit(bad == 0 ? 0 : 1);
  }

  /** The control kinds of one or more invocations (--targets, --only), and their mutant suite forms, printed. */
  static Set<String> kinds(String tier, List<String[]> runs) {
    RunCatalog.tier = tier;
    Set<String> needed = new TreeSet<>();
    Map<String, TreeSet<String>> forms = new TreeMap<>();
    Map<String, String> firstOfForm = new LinkedHashMap<>();
    List<String> labels = new ArrayList<>();
    int n = 0;
    for (String[] run : runs) {
      List<RunCatalog.Mutant> sel = RunCatalog.select(all, run[0], run[1]);
      n += sel.size();
      labels.add("--targets " + run[0] + (run[1] == null ? "" : " --only " + run[1]));
      for (RunCatalog.Mutant m : sel) {
        for (RunCatalog.Suite su : RunCatalog.suitesOf(m)) {
          needed.add(RunCatalog.controlKind(m, su));
          List<String> profiles = su.kind().equals("conformance") ? RunCatalog.conformanceProfiles() : List.of(su.kind().equals("diff") ? su.arg() : su.kind().equals("evidence") ? tier : "-");
          for (String p : profiles) {
            String form = su.kind() + (su.kind().equals("conformance") ? (su.arg().equals("all") ? " --ops all" : " --ops <op>") : su.kind().equals("proofs") ? " <module>" : "") + " @" + p;
            forms.computeIfAbsent(m.kind(), k -> new TreeSet<>()).add(form);
            firstOfForm.putIfAbsent(m.kind() + ": " + form, m.id());
          }
        }
      }
    }
    System.out.println("--tier " + tier + ", " + String.join(" + ", labels) + ": " + n + " entr" + (n == 1 ? "y" : "ies") + "; control kinds: " + needed);
    forms.forEach((k, f) -> System.out.println("   mutant suite forms of " + k + ": " + f));
    if (runs.size() == 1 && runs.get(0)[1] == null) {
      System.out.println("   the first entry of each form, in catalog order (one entry for each form, the rule for K (d)'s mutant lines):");
      firstOfForm.forEach((f, id) -> System.out.println("      " + f + " <- " + id));
    }
    return needed;
  }

  /** The kinds that keep results in the store: every kind but proofs (a build of proof modules in the root, MC6). */
  static Set<String> keeping(Set<String> kinds) {
    Set<String> out = new TreeSet<>(kinds);
    out.remove("proofs");
    return out;
  }

  static int same(String what, Set<String> got, Set<String> wanted) {
    boolean ok = got.equals(wanted);
    System.out.println((ok ? "ok   " : "BAD  ") + what + ": " + got + (ok ? "" : " (wanted " + wanted + ")"));
    return ok ? 0 : 1;
  }
}
