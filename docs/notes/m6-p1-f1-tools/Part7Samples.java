import java.nio.file.*;
import java.util.*;

/** Save the latest P1 calls and replays from each judge without rerunning a call. */
public final class Part7Samples {
  public static void main(String[] args) throws Exception {
    Path root = Path.of(args[0]);
    Path records = root.resolve("docs/notes/m6-p1-f1-data/part7");
    for (String phase : List.of("red", "green")) {
      Path dir = root.resolve("build/m6-p1-f1/part7/" + phase + "-jvmrun.CutCallTest");
      for (String mode : List.of("after-tab", "inside-outcome", "control", "held-control")) {
        List<Path> calls;
        try (var files = Files.walk(dir)) {
          calls = files.filter(p -> p.endsWith("call.log") && p.getParent().endsWith(mode)).toList();
        }
        Path latest = null;
        for (Path call : calls) {
          if (latest == null || Files.getLastModifiedTime(call).compareTo(Files.getLastModifiedTime(latest)) > 0) latest = call;
        }
        if (latest == null) throw new AssertionError("missing sample: " + phase + " " + mode);
        for (String kind : List.of("call", "replay")) {
          Path file = latest.getParent().resolve(kind + ".log");
          Files.copy(file, records.resolve("p1-" + phase + "-" + mode + "-" + kind + ".log"), StandardCopyOption.REPLACE_EXISTING);
          System.out.println(phase + " " + mode + " " + kind + ": " + Files.readString(file).strip());
        }
      }
    }
  }
}
