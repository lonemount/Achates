import java.io.*;
import java.nio.file.*;
import java.util.*;

/** K(a): entries of every jar, hashed CLI classes and CLI resources. The only nest-set reader is ClassFiles.nests. */
public final class KeyCode {
    public record Install(Path cli, Map<String,Map<String,byte[]>> jars, Map<String,ClassFiles.Klass> classes) {}
    public static Set<String> declaration(Path file) throws IOException {
        var rows = Files.readAllLines(file); var result = new TreeSet<>(rows);
        if (result.isEmpty() || result.size() != rows.size() || result.stream().anyMatch(s -> !s.matches("[A-Za-z_$][A-Za-z0-9_$]*")))
            throw new IOException("invalid declared nest list");
        return Collections.unmodifiableSet(result);
    }
    public static Install install(Path directory) throws IOException {
        if (!Files.isDirectory(directory)) throw new IOException("install lib missing: " + directory);
        List<Path> paths;
        try (var files = Files.list(directory)) { paths = files.filter(p -> p.getFileName().toString().endsWith(".jar")).sorted().toList(); }
        List<Path> cli = paths.stream().filter(p -> References.cli(p.getFileName().toString())).toList();
        if (cli.size() != 1) throw new IOException("expected one cli-<v>.jar, found " + cli.size());
        // The listing's loaded-code assumptions, shared rather than copied into K(a).
        References.load(paths);
        Map<String,Map<String,byte[]>> jars = new TreeMap<>();
        Map<String,String> binary = new TreeMap<>(); Map<String,ClassFiles.Klass> classes = new TreeMap<>();
        for (Path path : paths) {
            String name = path.getFileName().toString(); var entries = ClassFiles.jar(path); jars.put(name, entries);
            for (var entry : entries.entrySet()) {
                String key = entry.getKey();
                if (!key.endsWith(".class") || key.startsWith("META-INF/")) continue;
                String identity = ClassFiles.binaryName(entry.getValue());
                if (identity != null) {
                    String owner = binary.putIfAbsent(identity, name);
                    if (owner != null && !owner.equals(name)) throw new IOException("binary name held by two jars: " + identity + " in " + owner + " and " + name);
                }
                if (path.equals(cli.getFirst())) {
                    var cls = ClassFiles.parse(entry.getValue());
                    if (!key.equals(cls.name() + ".class")) throw new IOException("CLI entry name differs from this_class: " + key);
                    classes.put(cls.name(), cls);
                }
            }
        }
        return new Install(cli.getFirst(), jars, classes);
    }
    public static boolean hashed(String name, Set<String> nests) {
        return ClassFiles.hashed(name, nests);
    }
    static boolean compared(String entry, Set<String> nests) {
        if (entry.endsWith(".class")) return hashed(entry.substring(0, entry.length() - 6), nests);
        return !entry.startsWith("META-INF/") && !entry.equals("achates-commands.tsv");
    }
    public static List<String> compare(Install a, Install b, Set<String> nests) throws IOException {
        List<String> differences = new ArrayList<>(); var jars = new TreeSet<>(a.jars.keySet()); jars.addAll(b.jars.keySet());
        for (String jar : jars) {
            Map<String,byte[]> left = a.jars.get(jar), right = b.jars.get(jar);
            if (left == null || right == null) { differences.add(jar + ": only in " + (left == null ? "B" : "A")); continue; }
            var entries = new TreeSet<>(left.keySet()); entries.addAll(right.keySet());
            for (String entry : entries) {
                if (References.cli(jar) && !compared(entry, nests)) continue;
                if (!Arrays.equals(left.get(entry), right.get(entry))) differences.add(jar + "!" + entry + ": "
                        + (left.containsKey(entry) ? right.containsKey(entry) ? "bytes" : "only in A" : "only in B"));
            }
        }
        for (String nest : nests) {
            String host = "achates/cli/" + nest;
            var cls = b.classes.get(host);
            if (cls == null) { differences.add(host + ": absent hashed host"); continue; }
            for (String member : cls.nestMembers()) {
                var held = b.classes.get(member);
                // ExtractionMemo.nestHash includes a named member only when it names this host.
                if (held != null && host.equals(held.nestHost()) && !hashed(member, nests))
                    differences.add(host + ": key hashes member outside compared pattern: " + member);
            }
        }
        return List.copyOf(differences);
    }
    public static void main(String[] args) {
        try {
            if (args.length != 3) throw new IOException("K(a) takes A_LIB B_LIB DECLARED_NESTS");
            Install a = install(Path.of(args[0])), b = install(Path.of(args[1]));
            Set<String> nests = ClassFiles.nests(a.cli, declaration(Path.of(args[2])));
            System.out.println("nests: " + String.join(" ", nests));
            List<String> differences = compare(a, b, nests);
            differences.forEach(s -> System.out.println("DIFF " + s));
            System.out.println("K(a): " + differences.size() + " differences; " + a.jars.size() + " A jars; " + b.jars.size() + " B jars");
            if (!differences.isEmpty()) System.exit(1);
        } catch (Throwable e) { System.out.println("STOP: K(a): " + e); System.exit(2); }
    }
}
