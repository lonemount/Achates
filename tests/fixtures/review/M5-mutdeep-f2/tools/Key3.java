// Reviewer step 0 of M5-mutdeep-f2, round 3: a helper of probes3.sh, not a fixture. It calls the code that keys the verdict memo
// (mutation/RunCatalog.java, compiled beside it into the unnamed package) and the code that the CLI reads the milestone with
// (achates.fixture.Milestone, from the install's fixture jar), so the record shows what each of them reads from the same bytes.
//
//   java -cp <RunCatalog classes>:<this class>:<install>/lib/* Key3 code <git dir>          RunCatalog.codeKey(dir), first 16 hex
//   java ... Key3 status <STATUS.md>                                                         sha of RunCatalog.statusKey(text), and its first line
//   java ... Key3 milestone <dir>                                                            achates.fixture.Milestone.current(dir): what the CLI reads
//   java ... Key3 hash <dir> <file of relative paths>                                        RunCatalog.hashFiles(dir, paths), first 16 hex
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;

public class Key3 {
  public static void main(String[] a) throws Exception {
    switch (a[0]) {
      case "code" -> System.out.println(RunCatalog.codeKey(Path.of(a[1])).substring(0, 16));
      case "status" -> {
        String s = RunCatalog.statusKey(Files.readString(Path.of(a[1])));
        System.out.println(RunCatalog.sha(s).substring(0, 16) + " (" + s.lines().findFirst().orElse("") + ")");
      }
      case "milestone" -> System.out.println(achates.fixture.Milestone.current(Path.of(a[1])));
      case "hash" -> {
        List<String> rels = Files.readAllLines(Path.of(a[2])).stream().filter(l -> !l.isEmpty()).toList();
        System.out.println(RunCatalog.hashFiles(Path.of(a[1]), rels).substring(0, 16));
      }
      default -> throw new IllegalArgumentException(a[0]);
    }
  }
}
