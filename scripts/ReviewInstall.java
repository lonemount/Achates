import java.io.*;
import java.net.URI;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.security.MessageDigest;
import java.util.*;
import java.util.regex.Pattern;
import java.util.zip.*;

/** R2/R4: one entry inventory per tier; traces select bytes, never certify a pass. */
final class ReviewInstall {
    record Row(String kind, String file, String entry, String hash) {
        String line() { return String.join("\t", kind, file, entry, hash); }
    }
    static String hash(byte[] bytes) throws Exception {
        return HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(bytes));
    }
    static List<Row> inventory(Path index) throws Exception {
        List<Row> rows = new ArrayList<>();
        for (String line : Files.readAllLines(index.resolve("entries"))) {
            String[] p = line.split("\t", -1);
            if (p.length != 4) throw new IOException("bad install inventory");
            rows.add(new Row(p[0], p[1], p[2], p[3]));
        }
        return rows;
    }
    static Set<String> trace(Path path) throws Exception {
        Set<String> result = new TreeSet<>();
        for (String line : Files.readAllLines(path)) {
            String[] p = line.split("\t", -1);
            if (p.length != 2 || p[0].contains("/") || !p[1].endsWith(".class") || p[1].contains(".."))
                throw new IOException("bad class trace: " + line);
            result.add(line);
        }
        return result;
    }
    static List<Row> select(Path index, String hint) throws Exception {
        List<Row> rows = inventory(index);
        if (hint.equals("whole")) return rows.stream().filter(r -> r.kind.equals("raw") || r.kind.equals("whole")).toList();
        Set<String> t = trace(Path.of(hint));
        Set<String> jars = new HashSet<>();
        for (String line : t) jars.add(line.substring(0, line.indexOf('\t')));
        return rows.stream().filter(r -> switch (r.kind) {
            case "cli" -> !r.entry.endsWith(".class") || t.contains(r.file + "\t" + r.entry);
            case "project" -> jars.contains(r.file);
            case "whole" -> false;
            default -> true;
        }).toList();
    }
    static void index(Path install, Path projects, Path out) throws Exception {
        Files.createDirectories(out);
        Files.writeString(out.resolve("install"), install.toAbsolutePath().toString());
        Set<String> names = new HashSet<>(Files.readAllLines(projects));
        List<Row> rows = new ArrayList<>();
        for (String script : List.of("bin/achates", "bin/achates.bat"))
            rows.add(new Row("raw", script, "", hash(Files.readAllBytes(install.resolve(script)))));
        int cliCount = 0;
        try (var files = Files.list(install.resolve("lib"))) {
            for (Path file : files.sorted().toList()) {
                String name = file.getFileName().toString();
                if (!name.endsWith(".jar")) throw new IOException("unexpected install file: " + file);
                if (!names.contains(name)) {
                    rows.add(new Row("raw", "lib/" + name, "", hash(Files.readAllBytes(file))));
                    continue;
                }
                rows.add(new Row("whole", "lib/" + name, "", hash(Files.readAllBytes(file))));
                try (ZipFile zip = new ZipFile(file.toFile())) {
                    String kind = zip.getEntry("achates/cli/Main.class") == null ? "project" : "cli";
                    if (kind.equals("cli")) cliCount++;
                    Set<String> seen = new HashSet<>();
                    var entries = zip.entries();
                    while (entries.hasMoreElements()) {
                        var entry = entries.nextElement();
                        String e = entry.getName();
                        if (!seen.add(e) || e.contains("\t") || e.contains("\n")) throw new IOException("ambiguous jar entry: " + e);
                        try (var in = zip.getInputStream(entry)) {
                            rows.add(new Row(kind, name, e, hash(in.readAllBytes())));
                        }
                    }
                }
            }
        }
        if (cliCount != 1) throw new IOException("expected one jar holding achates.cli.Main, got " + cliCount);
        Files.write(out.resolve("entries"), rows.stream().map(Row::line).toList());
    }
    static void key(Path index, String hint) throws Exception {
        MessageDigest digest = MessageDigest.getInstance("SHA-256");
        digest.update("review-install/1\0".getBytes(StandardCharsets.UTF_8));
        for (Row row : select(index, hint)) {
            digest.update(row.line().getBytes(StandardCharsets.UTF_8)); digest.update((byte)0);
        }
        System.out.println(HexFormat.of().formatHex(digest.digest()));
    }
    static void copy(Path index, String hint, Path out) throws Exception {
        Path install = Path.of(Files.readString(index.resolve("install")));
        Map<String, List<Row>> jars = new LinkedHashMap<>();
        for (Row row : select(index, hint)) {
            if (row.kind.equals("raw") || row.kind.equals("whole")) {
                Path target = out.resolve(row.file); Files.createDirectories(target.getParent());
                Files.copy(install.resolve(row.file), target, StandardCopyOption.COPY_ATTRIBUTES);
            } else jars.computeIfAbsent(row.file, k -> new ArrayList<>()).add(row);
        }
        for (var jar : jars.entrySet()) {
            Path target = out.resolve("lib").resolve(jar.getKey()); Files.createDirectories(target.getParent());
            // Project keys identify entries, not ZIP timestamps/compression.
            // Canonical copies make the world's archive bytes a function of
            // exactly those entries, including for libraries of a cut world.
            // The whole comparison/fallback instead copies original archives.
            try (ZipFile zip = new ZipFile(install.resolve("lib").resolve(jar.getKey()).toFile());
                 ZipOutputStream dest = new ZipOutputStream(Files.newOutputStream(target))) {
                for (Row row : jar.getValue()) {
                    ZipEntry entry = new ZipEntry(row.entry); entry.setTime(0); dest.putNextEntry(entry);
                    try (var in = zip.getInputStream(zip.getEntry(row.entry))) { in.transferTo(dest); }
                    dest.closeEntry();
                }
            }
        }
    }
    // HotSpot logs Symbol names in modified UTF-8, including C0 80 for NUL
    // and three bytes per surrogate. Decode only the name, not the log's
    // UTF-8/ASCII file URI. readUTF is the JDK's modified UTF-8 decoder.
    static String className(String raw) throws IOException {
        byte[] bytes = raw.getBytes(StandardCharsets.ISO_8859_1);
        if (bytes.length > 65535) throw new UTFDataFormatException("class name too long");
        var framed = new ByteArrayOutputStream(bytes.length + 2);
        try (var data = new DataOutputStream(framed)) {
            data.writeShort(bytes.length); data.write(bytes);
        }
        try (var data = new DataInputStream(new ByteArrayInputStream(framed.toByteArray()))) {
            return data.readUTF();
        }
    }
    // A logged source is untrusted text, including text from a class name
    // that matched the delimiter. Contain decoding/provider/path failures
    // here, without discarding any other record of a passing run's trace.
    static Optional<Path> sourcePath(String raw) {
        try {
            String uri = new String(raw.getBytes(StandardCharsets.ISO_8859_1), StandardCharsets.UTF_8);
            Path source = Path.of(URI.create(uri));
            return source.getFileName() == null ? Optional.empty() : Optional.of(source);
        } catch (RuntimeException unparseable) {
            return Optional.empty();
        }
    }
    static void collect(Path index, Path logs, Path out) throws Exception {
        Map<String, Set<String>> projects = new HashMap<>();
        for (Row row : inventory(index)) if (row.kind.equals("cli") || row.kind.equals("project")) {
            Set<String> entries = projects.computeIfAbsent(row.file, k -> new TreeSet<>());
            if (row.entry.endsWith(".class")) entries.add(row.file + "\t" + row.entry);
        }
        var pattern = Pattern.compile(".*\\[class,load\\] (.*) source: (file:.*)", Pattern.DOTALL);
        Set<String> result = new TreeSet<>();
        if (Files.isDirectory(logs)) try (var paths = Files.list(logs)) {
            for (Path log : paths.filter(p -> p.getFileName().toString().matches("classes-[0-9]+\\.log")).toList()) {
                // Preserve every byte even in unrelated dynamically defined
                // names; a strict UTF-8 reader rejects valid JVM output.
                for (String line : Files.readAllLines(log, StandardCharsets.ISO_8859_1)) {
                    var match = pattern.matcher(line); if (!match.matches()) continue;
                    var parsed = sourcePath(match.group(2));
                    if (parsed.isEmpty()) continue;
                    Path source = parsed.get();
                    // Only project jars of a world's installed CLI, never a set's own compiled helper.
                    String name = source.getFileName().toString();
                    if (!projects.containsKey(name) || !source.toString().contains("/frontend/cli/build/install/achates/lib/")) continue;
                    if (match.group(1).contains("/0x")) continue; // synthesized hidden class, no jar entry
                    try {
                        String entry = className(match.group(1)).replace('.', '/') + ".class";
                        String row = name + "\t" + entry;
                        if (projects.get(name).contains(row)) result.add(row);
                        else result.addAll(projects.get(name));
                    } catch (UTFDataFormatException malformed) {
                        // Unrepresentable/unrecognized names grow the trace to
                        // all classes of this jar; never silently shrink it.
                        result.addAll(projects.get(name));
                    }
                }
            }
        }
        Files.write(out, result);
    }
    public static void main(String[] args) throws Exception {
        Path index = Path.of(args[1]);
        switch (args[0]) {
            case "index" -> index(index, Path.of(args[2]), Path.of(args[3]));
            case "key" -> key(index, args[2]);
            case "copy" -> copy(index, args[2], Path.of(args[3]));
            case "trace" -> collect(index, Path.of(args[2]), Path.of(args[3]));
            case "adds" -> {
                Set<String> added = trace(Path.of(args[3]));
                added.removeAll(trace(Path.of(args[2])));
                System.out.println(!added.isEmpty());
            }
            default -> throw new IOException("unknown ReviewInstall operation");
        }
    }
}
