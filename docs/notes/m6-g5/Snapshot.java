import achates.fixture.Assembler;
import java.nio.file.*;
import java.util.*;

class Snapshot {
  public static void main(String[] args) throws Exception {
    Path out = Path.of(args[0]);
    int listings = 0, classes = 0, errors = 0;
    for (String name : Files.readAllLines(Path.of("build/m6-g5-existing-asm.txt"))) {
      Path dir = out.resolve(name);
      Files.createDirectories(dir);
      listings++;
      try {
        var built = Assembler.assemble(Files.readString(Path.of(name)));
        for (var entry : built.entrySet()) {
          Path dest = dir.resolve(entry.getKey() + ".class");
          Files.createDirectories(dest.getParent());
          Files.write(dest, entry.getValue());
          classes++;
        }
        System.out.println("OK\t" + built.size() + "\t" + name);
      } catch (Assembler.AsmError e) {
        String message = e.line() + ": " + e.getMessage();
        Files.writeString(dir.resolve("listing.error"), message + "\n");
        System.out.println("ERROR\t" + name + "\t" + message);
        errors++;
      }
    }
    System.out.println("TOTAL listings=" + listings + " classes=" + classes + " listing-errors=" + errors);
  }
}
