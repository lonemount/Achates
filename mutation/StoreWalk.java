import java.io.*;
import java.nio.file.*;
import java.nio.file.attribute.*;
import java.security.*;
import java.util.*;

/** Item 8: whole stores, no followed links, no timestamps in a verdict. */
public final class StoreWalk {
    public record Entry(String kind, String path, String sha) {}
    static String sha(byte[] bytes) throws IOException {
        try { return HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(bytes)); }
        catch (NoSuchAlgorithmException e) { throw new IOException(e); }
    }
    static void root(Path root) throws IOException {
        var attrs = Files.readAttributes(root, BasicFileAttributes.class, LinkOption.NOFOLLOW_LINKS);
        if (!attrs.isDirectory() || attrs.isSymbolicLink()) throw new IOException("store is not a real directory: " + root);
    }
    /** Raw URI encoding keeps distinct Unix path bytes distinct, including invalid UTF8 names. */
    static String path(Path root, Path entry) {
        String parent = root.toAbsolutePath().toUri().getRawPath();
        if (!parent.endsWith("/")) parent += "/";
        String raw = entry.toAbsolutePath().toUri().getRawPath();
        if (raw.endsWith("/")) raw = raw.substring(0, raw.length() - 1);
        return raw.substring(parent.length());
    }
    static String hash(Path file, boolean times, String relative) throws IOException {
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            if (times && (relative.startsWith("diff/") || relative.startsWith("conformance/"))) {
                try (var in = new BufferedInputStream(Files.newInputStream(file, LinkOption.NOFOLLOW_LINKS))) {
                    byte[] first = line(in);
                    String head = new String(first, java.nio.charset.StandardCharsets.UTF_8);
                    boolean diff = relative.startsWith("diff/") && head.equals("achates-diff-result/2\n");
                    boolean conform = relative.startsWith("conformance/") && head.equals("achates-conformance-result/2\n");
                    boolean clock = relative.startsWith("conformance/") && head.matches("[0-9]+\n");
                    digest.update(clock ? "<millis>\n".getBytes(java.nio.charset.StandardCharsets.UTF_8) : first);
                    if (diff || conform) for (byte[] row; (row = line(in)).length != 0;) {
                        if (new String(row, java.nio.charset.StandardCharsets.UTF_8).startsWith("millis\t"))
                            digest.update("millis\t<time>\n".getBytes(java.nio.charset.StandardCharsets.UTF_8));
                        else digest.update(row);
                    } else in.transferTo(new OutputStream() { public void write(int b) { digest.update((byte)b); } public void write(byte[] b, int o, int n) { digest.update(b, o, n); } });
                }
            } else try (var in = Files.newInputStream(file, LinkOption.NOFOLLOW_LINKS)) {
                byte[] buffer = new byte[8192]; for (int n; (n = in.read(buffer)) >= 0;) if (n != 0) digest.update(buffer, 0, n);
            }
            return HexFormat.of().formatHex(digest.digest());
        } catch (NoSuchAlgorithmException e) { throw new IOException(e); }
    }
    static byte[] line(InputStream in) throws IOException {
        var bytes = new ByteArrayOutputStream(); for (int b; (b = in.read()) >= 0;) { bytes.write(b); if (b == '\n') break; } return bytes.toByteArray();
    }
    public static List<Entry> walk(Path root, boolean times) throws IOException {
        root(root); List<Entry> out = new ArrayList<>();
        Files.walkFileTree(root, new SimpleFileVisitor<>() {
            public FileVisitResult preVisitDirectory(Path dir, BasicFileAttributes attrs) {
                if (!dir.equals(root)) out.add(new Entry("dir", path(root, dir), "")); return FileVisitResult.CONTINUE;
            }
            public FileVisitResult visitFile(Path file, BasicFileAttributes attrs) throws IOException {
                String kind;
                if (attrs.isRegularFile()) kind = "file";
                else {
                    int mode = (int)Files.getAttribute(file, "unix:mode", LinkOption.NOFOLLOW_LINKS);
                    kind = "other:" + Integer.toOctalString(mode & 0170000);
                }
                String rel = path(root, file);
                out.add(new Entry(kind, rel, attrs.isRegularFile() ? hash(file, times, rel) : ""));
                return FileVisitResult.CONTINUE;
            }
        });
        out.sort(Comparator.comparing(Entry::path)); return List.copyOf(out);
    }
    public static List<Entry> gateMemo(Path root, Set<String> names) throws IOException {
        Set<String> costs = new HashSet<>();
        for (String name : names) costs.add(sha(name.getBytes(java.nio.charset.StandardCharsets.UTF_8)).substring(0,16));
        List<Entry> bad = new ArrayList<>();
        for (Entry entry : walk(root, false)) {
            String[] parts = entry.path.split("/", -1); boolean ok = false;
            if (entry.kind.equals("dir")) ok = entry.path.equals("gate") || entry.path.equals("gate/cost")
                    || parts.length == 2 && parts[0].equals("gate") && parts[1].matches("[0-9a-f]{2}");
            else if (entry.kind.equals("file") && parts.length == 3) {
                boolean cost = parts[0].equals("gate") && parts[1].equals("cost") && costs.contains(parts[2]);
                boolean memo = parts[0].equals("gate") && parts[2].matches("[0-9a-f]{64}") && parts[1].equals(parts[2].substring(0,2));
                if (cost || memo) {
                    String contents = new String(Files.readAllBytes(root.resolve(entry.path)), java.nio.charset.StandardCharsets.UTF_8);
                    ok = cost ? contents.matches("[0-9]+\n") : contents.endsWith("\n") && contents.indexOf('\n') == contents.length()-1
                            && names.contains(contents.substring(0, contents.length()-1));
                }
            }
            if (!ok) bad.add(entry);
        }
        return List.copyOf(bad);
    }
    public static List<String> layout(Path root, List<Path> except) throws IOException {
        root(root); List<Path> skips = new ArrayList<>();
        for (Path path : except) {
            Path absolute = path.toAbsolutePath().normalize(), existing = absolute;
            while (!Files.exists(existing, LinkOption.NOFOLLOW_LINKS)) existing = existing.getParent();
            skips.add(existing.toRealPath().resolve(existing.relativize(absolute)).normalize());
        }
        List<String> found = new ArrayList<>();
        Files.walkFileTree(root, new SimpleFileVisitor<>() {
            public FileVisitResult preVisitDirectory(Path dir, BasicFileAttributes attrs) throws IOException {
                Path real = dir.toRealPath();
                for (Path skip : skips) if (real.startsWith(skip)) return FileVisitResult.SKIP_SUBTREE;
                if (!dir.equals(root)) inspect(dir); return FileVisitResult.CONTINUE;
            }
            public FileVisitResult visitFile(Path file, BasicFileAttributes attrs) { inspect(file); return FileVisitResult.CONTINUE; }
            private void inspect(Path file) {
                Path parent = file.getParent(); if (parent == null) return;
                String aa = parent.getFileName().toString(), key = file.getFileName().toString();
                if (aa.matches("[0-9a-f]{2}") && key.matches(aa + "[0-9a-f]{62}")) found.add(path(root, file));
            }
        });
        found.sort(String::compareTo); return List.copyOf(found);
    }
    public static void main(String[] args) {
        try {
            if (args.length < 2) throw new IOException("list|empty|gate-memo|same|same-times|layout STORE [arguments]");
            Path root = Path.of(args[1]);
            int exit = switch (args[0]) {
                case "list" -> { walk(root, false).forEach(System.out::println); yield 0; }
                case "empty" -> { var entries = walk(root, false); entries.forEach(System.out::println); yield entries.isEmpty() ? 0 : 1; }
                case "gate-memo" -> { var bad = gateMemo(root, new HashSet<>(Files.readAllLines(Path.of(args[2])))); bad.forEach(System.out::println); yield bad.isEmpty() ? 0 : 1; }
                case "same", "same-times" -> {
                    boolean times = args[0].equals("same-times");
                    var a = walk(root, times); var b = walk(Path.of(args[2]), times);
                    Set<Entry> both = new HashSet<>(a); both.retainAll(b);
                    for (var e : a) if (!both.contains(e)) System.out.println("only A: " + e);
                    for (var e : b) if (!both.contains(e)) System.out.println("only B: " + e);
                    yield a.equals(b) ? 0 : 1;
                }
                case "layout" -> {
                    var found = layout(root, Arrays.stream(args).skip(2).map(Path::of).toList()); found.forEach(System.out::println); yield found.isEmpty() ? 0 : 1;
                }
                default -> throw new IOException("unknown walker mode: " + args[0]);
            };
            System.exit(exit);
        } catch (Throwable e) { System.out.println("STOP: walker failed: " + e); System.exit(2); }
    }
}
