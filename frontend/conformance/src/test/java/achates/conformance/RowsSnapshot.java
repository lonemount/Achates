package achates.conformance;

import achates.value.ValueCodec;
import achates.verify.Profile;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardOpenOption;
import java.util.Arrays;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HexFormat;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.security.MessageDigest;

/** Ordered row indexes, pools and harness input lines, pinned before M5-mutdeep-f3 changes the pool lookup. */
final class RowsSnapshot {
  private RowsSnapshot() {}

  static String line(Path path, Profile profile) {
    CaseFile file = CaseReader.read(path).file().orElseThrow();
    Rows.RowSet set = Rows.of(file, profile, Rows.DEFAULT_SEED);
    String rows = Hashes.lines(set.rows().stream().map(Arrays::toString).toList());
    // One line per axis preserves pool boundaries, including empty scalar pools, and every entry's position.
    String pools = Hashes.lines(set.pools().stream().map(ValueCodec::encodeInput).toList());
    String inputs = Hashes.lines(set.rows().stream().map(r -> Harness.inputLine(file.op(), r, set.pools())).toList());
    return profile.name() + "\t" + path.getFileName() + "\t" + set.counts() + "\t" + rows + "\t" + pools + "\t" + inputs;
  }

  /** The recorded fingerprints apply only to inputs with their original bytes. */
  static List<String> select(Path cases, List<String> recorded) throws Exception {
    Map<String, String> hashes = new HashMap<>();
    for (Path path : CaseLint.discover(cases)) {
      if (path.toString().endsWith(CaseReader.EXTENSION)) {
        hashes.put(path.getFileName().toString(), HexFormat.of().formatHex(
            MessageDigest.getInstance("SHA-256").digest(Files.readAllBytes(path))));
      }
    }
    Set<String> outside = new LinkedHashSet<>(hashes.keySet().stream().sorted().toList());
    List<String> selected = new ArrayList<>();
    for (String line : recorded) {
      String[] fields = line.split("\t", -1);
      if (fields.length != 7) {
        throw new IllegalArgumentException("snapshot line must include the original case SHA-256: " + line);
      }
      if (fields[6].equals(hashes.get(fields[1]))) {
        selected.add(line.substring(0, line.lastIndexOf('\t')));
        outside.remove(fields[1]);
      } else {
        outside.add(fields[1]);
      }
    }
    for (String name : outside) {
      System.err.println("outside the recorded snapshot (new, changed or gone): " + name);
    }
    if (selected.isEmpty()) {
      throw new IllegalStateException("no recorded snapshot line is judged");
    }
    return List.copyOf(selected);
  }

  /** Standalone capture for the baseline or the test's temporary result; the test's expectations stay committed. */
  public static void main(String[] args) throws Exception {
    Path output = Path.of(args[1]);
    Files.writeString(output, "");
    if (args.length == 3) {
      for (String expected : Files.readAllLines(Path.of(args[2]))) {
        String[] fields = expected.split("\t", -1);
        Files.writeString(output, line(Path.of(args[0]).resolve(fields[1]), Profile.byName(fields[0])) + "\n",
            StandardOpenOption.APPEND);
        System.err.println(fields[0] + " " + fields[1]);
      }
      return;
    }
    for (Profile profile : List.of(Profile.SMOKE, Profile.QUICK, Profile.DEEP)) {
      for (Path path : CaseLint.discover(Path.of(args[0]))) {
        if (path.toString().endsWith(CaseReader.EXTENSION)) {
          Files.writeString(output, line(path, profile) + "\n", StandardOpenOption.APPEND);
          System.err.println(profile.name() + " " + path.getFileName());
        }
      }
    }
  }
}
