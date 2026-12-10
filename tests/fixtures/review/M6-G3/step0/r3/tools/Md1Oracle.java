package review;

import achates.lift.ClassPath;
import java.io.IOException;
import java.nio.file.FileVisitOption;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Stream;

/**
 * M6-G3 step 0, round 3, Q17 (reviewer): MD1 against the class path's own reading.
 *
 * <p>The oracle is the product's {@code ClassPath.of(List.of(dir)).classes()} (frontend/lift), not a reading of its code: for each file
 * of a unit directory that ends in {@code .class} (at any depth, through links, as {@code classes} walks), a fresh directory holding only
 * a file at that same relative path, whose bytes are no class file ({@code XXXX}), is enumerated. If {@code classes()} then throws, it
 * reads a file of that name through the reader before the index (or asks for the name and finds nothing); if it returns, it never opens
 * it. (The file alone: in a directory that holds another candidate, classes() throws whatever this file holds.) MD1 as the note words it
 * (a regular file named {@code module-info.class} or whose name ends in {@code .module-info.class}) is computed beside it, and every
 * file where the two differ is printed as {@code DIFF}. The original directory's own enumeration is shown too.
 *
 * <p>Usage: Md1Oracle <scratch> <dir>...   (each dir a unit's class directory; directories under <scratch>/names are made first)
 */
public final class Md1Oracle {
    static boolean md1(Path file) {
        if (!Files.isRegularFile(file)) return false;               // the note: "a regular file" (Files.isRegularFile follows links)
        String n = file.getFileName().toString();
        return n.equals("module-info.class") || n.endsWith(".module-info.class");
    }

    static void copy(Path from, Path to) throws IOException {
        try (Stream<Path> s = Files.walk(from)) {
            for (Path p : s.toList()) {
                Path q = to.resolve(from.relativize(p).toString());
                if (Files.isSymbolicLink(p)) {
                    Files.createDirectories(q.getParent());
                    Files.createSymbolicLink(q, Files.readSymbolicLink(p));
                } else if (Files.isDirectory(p, LinkOption.NOFOLLOW_LINKS)) {
                    Files.createDirectories(q);
                } else {
                    Files.createDirectories(q.getParent());
                    Files.copy(p, q, StandardCopyOption.COPY_ATTRIBUTES);
                }
            }
        }
    }

    static String enumerate(Path dir) {
        try {
            return "ok " + ClassPath.of(List.of(dir)).classes().size();
        } catch (Throwable t) {
            Throwable r = t;
            while (r.getCause() != null && r.getCause() != r) r = r.getCause();
            return "THROWS " + t.getClass().getSimpleName() + ": " + String.valueOf(t.getMessage()).replace('\n', ' ')
                    + (r != t ? " (root " + r.getClass().getSimpleName() + ")" : "");
        }
    }

    static int seq = 0;

    public static void main(String[] args) throws Exception {
        Path scratch = Path.of(args[0]);
        Files.createDirectories(scratch);
        List<Path> dirs = new ArrayList<>();
        for (int i = 1; i < args.length; i++) dirs.add(Path.of(args[i]));
        int files = 0, read = 0, refused = 0, diffs = 0;
        for (Path dir : dirs) {
            String original = enumerate(dir);
            List<Path> cls;
            try (Stream<Path> s = Files.walk(dir, FileVisitOption.FOLLOW_LINKS)) {
                cls = s.filter(Files::isRegularFile).filter(p -> p.toString().endsWith(".class")).sorted().toList();
            }
            for (Path f : cls) {
                files++;
                Path copy = scratch.resolve("c" + (seq++));
                Path g = copy.resolve(dir.relativize(f).toString());
                Files.createDirectories(g.getParent());
                Files.write(g, "XXXX".getBytes());
                String e = enumerate(copy);
                boolean reads = e.startsWith("THROWS");
                boolean m = md1(f);
                if (reads) read++;
                if (m) refused++;
                boolean diff = reads != m;
                if (diff) diffs++;
                if (diff || m || reads || args.length < 40) {
                    System.out.printf("%s %-60s classes() on the original: %-30s | with this file broken: %-5s | MD1 refuses: %-5s | %s%n",
                            diff ? "DIFF" : "same", dir.getFileName() + "/" + dir.relativize(f), original.length() > 30 ? original.substring(0, 30) : original,
                            reads ? "READ" : "-", m ? "yes" : "-", reads ? e : "");
                }
            }
        }
        System.out.printf("files %d; read by classes() before the index %d; refused by MD1 %d; differences %d%n", files, read, refused, diffs);
    }
}
