import java.io.*;
import java.nio.file.*;
import java.util.*;

/** Item 2's check as a process, using RunCatalog's actual builders; its root is the supplied frozen inputs. */
public final class ControlCheck {
    public static void main(String[] args) {
        try {
            if (args.length != 1) throw new IOException("control check takes the frozen input tree");
            Path root = Path.of(args[0]);
            if (!Files.isDirectory(root)) throw new IOException("frozen input tree absent");
            RunCatalog.root = root;
            List<String> failed = new ArrayList<>(); RunCatalog.commandListingChecks(failed);
            failed.forEach(s -> System.out.println("FAIL " + s));
            System.out.println("control check: " + failed.size() + " failures");
            if (!failed.isEmpty()) System.exit(1);
        } catch (Throwable e) { System.out.println("STOP: control check: " + e); System.exit(2); }
    }
}
