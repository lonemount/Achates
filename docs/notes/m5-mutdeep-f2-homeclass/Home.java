import java.io.IOException;
import java.nio.file.*;
import java.nio.file.attribute.BasicFileAttributes;
import java.util.*;

/**
 * The twentieth note's probe (docs/notes/m5-mutdeep-f2-homeclass.md): S6's listing of the passwd home, as Zh1 has it.
 *   list  <out> <vendor> whole|top|typed   the passwd home (user.home) listed into <out>
 *   diff  <before> <after>                 prints each line on one side only, then "S6 equal" or "S6 red: <n> differences"
 * whole: every entry beneath the home, no link followed (relative path, kind, size, mode, modification and change times), the top-level
 * entries named "."+vendor or beginning "."+vendor+"." left out with everything beneath them; an empty vendor leaves out
 * nothing. top: the home's own entries only, with the helper's fields at d7103325 (kind, size, modification time). typed: top, leaving out
 * ".claude" and ".claude.json" whatever the vendor (N36's list, as the helper has it).
 */
public final class Home {
    static boolean agents(String name, String vendor, String form) {
        if (form.equals("typed")) return Set.of(".claude", ".claude.json").contains(name);
        return !vendor.isEmpty() && (name.equals("." + vendor) || name.startsWith("." + vendor + "."));
    }
    static String kind(BasicFileAttributes a) {
        return a.isSymbolicLink() ? "link" : a.isDirectory() ? "directory" : a.isRegularFile() ? "file" : "other";
    }
    static List<String> list(Path home, String vendor, String form) throws IOException {
        if (!vendor.isEmpty() && !vendor.matches("[a-z][a-z0-9-]*")) throw new IOException("vendor is not a word: <" + vendor + ">");
        var rows = new ArrayList<String>();
        int depth = form.equals("whole") ? Integer.MAX_VALUE : 1;
        Files.walkFileTree(home, EnumSet.noneOf(FileVisitOption.class), depth, new SimpleFileVisitor<Path>() {
            boolean left(Path path) { return home.equals(path.getParent()) && agents(path.getFileName().toString(), vendor, form); }
            void add(Path path, BasicFileAttributes a) {
                String row = home.relativize(path) + "\t" + kind(a) + "\t" + a.size();
                if (form.equals("whole")) {
                    try {
                        var unix = Files.readAttributes(path, "unix:mode,ctime", LinkOption.NOFOLLOW_LINKS);
                        row += "\t" + Integer.toOctalString((Integer) unix.get("mode")) + "\t" + a.lastModifiedTime().toInstant() + "\t" + unix.get("ctime");
                    } catch (IOException e) { throw new java.io.UncheckedIOException(e); }
                } else row += "\t" + a.lastModifiedTime().toInstant();
                rows.add(row);
            }
            @Override public FileVisitResult preVisitDirectory(Path dir, BasicFileAttributes a) {
                if (dir.equals(home)) return FileVisitResult.CONTINUE;
                if (left(dir)) return FileVisitResult.SKIP_SUBTREE;
                add(dir, a); return FileVisitResult.CONTINUE;
            }
            @Override public FileVisitResult visitFile(Path file, BasicFileAttributes a) {
                if (!left(file)) add(file, a);
                return FileVisitResult.CONTINUE;
            }
            @Override public FileVisitResult visitFileFailed(Path file, IOException e) throws IOException {
                if (left(file)) return FileVisitResult.CONTINUE;   // an agent's entry gone between the directory's read and its stat
                throw e;
            }
        });
        Collections.sort(rows);
        return rows;
    }
    public static void main(String[] args) throws IOException {
        switch (args[0]) {
            case "list" -> {
                Path home = Path.of(System.getProperty("user.home"));
                Files.write(Path.of(args[1]), list(home, args[2], args[3]));
            }
            case "diff" -> {
                var before = new TreeSet<>(Files.readAllLines(Path.of(args[1])));
                var after = new TreeSet<>(Files.readAllLines(Path.of(args[2])));
                int n = 0;
                for (String row : before) if (!after.contains(row)) { System.out.println("  - " + row); n++; }
                for (String row : after) if (!before.contains(row)) { System.out.println("  + " + row); n++; }
                System.out.println(n == 0 ? "S6 equal (" + before.size() + " entries)" : "S6 red: " + n + " differences");
            }
            default -> throw new IllegalArgumentException(args[0]);
        }
    }
}
