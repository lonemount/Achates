import achates.cli.Main;
import achates.fixture.Compilers;
import achates.fixture.SourceSet;
import java.nio.file.*;
/** The diff CLI does not print SourceSet's counters. Observe its lazy server after a whole run, then replay its 50 keys. */
public class WarmRead {
  public static void main(String[] args) throws Exception {
    int code = Main.commandLine().execute("diff", "--method", "all", "--profile", "smoke", "--built", args[0]);
    if (code != 0) throw new IllegalStateException("diff exit " + code);
    var field = Compilers.class.getDeclaredField("server");
    field.setAccessible(true);
    if (field.get(null) != null) throw new IllegalStateException("whole warmed diff started kotlinc");
    Path sourceDir = Path.of("build/gen/s1-n50/src/gen");
    try (var files = Files.list(sourceDir)) {
      var sources = files.filter(p -> p.toString().endsWith(".kt")).sorted().toList();
      var outcome = SourceSet.compile("kotlinc", sources, Files.createDirectories(Path.of(args[1])), Path.of(System.getenv("ACHATES_CACHE")));
      System.out.println("Kotlin compile memo: " + outcome.cached() + " from the store, " + outcome.compiled() + " compiled; server started=" + (field.get(null) != null));
      if (outcome.cached() != 50 || outcome.compiled() != 0 || !outcome.errors().isEmpty() || field.get(null) != null)
        throw new IllegalStateException(outcome.toString());
    }
  }
}
