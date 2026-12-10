import java.nio.file.*;
import java.util.*;
/** C1-codecache probe: kotlinc alone, through the tool's own Compilers.compile, one file after another, as the tool's runs do. */
public class KotlincAlone {
  public static void main(String[] a) throws Exception {
    List<String> files = Files.readAllLines(Path.of(a[0]));
    Path out = Path.of(a[1]);
    int bad = 0;
    for (String f : files) {
      Path dir = Files.createTempDirectory(out, "k");
      var problems = achates.fixture.Compilers.compile("kotlinc", Path.of(f), dir);
      if (!problems.isEmpty()) { bad++; System.out.println(f + ": " + problems.get(0)); }
    }
    System.out.println("compiled " + files.size() + ", with problems " + bad);
  }
}
