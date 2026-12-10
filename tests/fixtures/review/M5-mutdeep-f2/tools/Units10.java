// A helper of probes10r.sh (review of M5-mutdeep-f2, step 0, round 10), not a fixture. In package achates.cli, compiled against an install's
// lib and run with that lib on the class path (one loader: DiffUnits is package-private):
//   java -cp <dir>:<lib>/* achates.cli.Units10 <root> <built> <store> <fixture file>...
// Makes the differential's units of the fixtures as `achates diff` does (DiffUnits.fixtures: the extraction, memoized in <store>; no Lean, no
// side), and prints, for each unit and method, the key fields that the unit's own data gives (Diff.java:158-191): `ranges` (scalar and elem()
// bounds), `lengths` (len() bounds, through DiffUnits.shapes), `nullable`, `writes` and the run shape. One line per method, sorted.
package achates.cli;

import achates.diff.Unit;
import achates.verify.MemoCache;
import java.io.PrintWriter;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.TreeSet;

public class Units10 {
  public static void main(String[] args) throws Exception {
    Path repo = Path.of(args[0]).toAbsolutePath().normalize();
    Path built = Path.of(args[1]).toAbsolutePath().normalize();
    MemoCache store = new MemoCache(Path.of(args[2]).toAbsolutePath());
    List<Path> paths = new ArrayList<>();
    for (int i = 3; i < args.length; i++) paths.add(Path.of(args[i]).toAbsolutePath());
    int ms = achates.fixture.Milestone.current(repo);
    DiffUnits made = new DiffUnits(repo, ms, built, paths, 1, 0, 1, store);
    List<Unit> units = new ArrayList<>();
    int code = made.fixtures(units, new ArrayList<>(), new PrintWriter(System.err, true));
    TreeSet<String> lines = new TreeSet<>();
    for (Unit u : units) {
      for (String m : u.methods()) {
        var shape = u.shape(m);
        String lengths = shape.map(s -> String.valueOf(s.arrays().lengths())).orElse("[]");
        String nullable = shape.map(s -> String.valueOf(s.arrays().nullable())).orElse("[]");
        String writes = shape.map(s -> String.valueOf(s.writes())).orElse("[]");
        String run = shape.map(s -> s.run().wire().split("\n", 2)[0]).orElse("static");
        lines.add(u.name() + "\t" + m + "\tranges=" + u.ranges(m) + "\tlengths=" + lengths + "\tnullable=" + nullable + "\twrites=" + writes + "\tshape=" + run);
      }
    }
    lines.forEach(System.out::println);
    System.out.println("units " + units.size() + ", methods " + lines.size() + ", DiffUnits.fixtures exit " + code);
    System.exit(code);
  }
}
