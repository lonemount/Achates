import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.security.MessageDigest;
import java.util.*;
import java.util.regex.Pattern;

/** Reconstruct install_key from committed inputs; read git objects, never another checkout. */
class M5InstallHistory {
    static final Map<String, byte[]> blobs = new HashMap<>();
    static final Map<String, String> hashes = new HashMap<>();
    static Process cat;
    static String lastFiles;
    static InputStream catOut;
    static OutputStream catIn;
    static byte[] git(String... args) throws Exception {
        List<String> command = new ArrayList<>(List.of("git"));
        command.addAll(List.of(args));
        Process p = new ProcessBuilder(command).redirectError(ProcessBuilder.Redirect.INHERIT).start();
        byte[] bytes = p.getInputStream().readAllBytes();
        if (p.waitFor() != 0) throw new IOException(command.toString());
        return bytes;
    }
    static String line(InputStream in) throws IOException {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        int b;
        while ((b = in.read()) != -1 && b != '\n') out.write(b);
        if (b == -1) throw new EOFException();
        return out.toString(StandardCharsets.UTF_8);
    }
    static byte[] blob(String id) throws Exception {
        if (blobs.containsKey(id)) return blobs.get(id);
        catIn.write((id + "\n").getBytes(StandardCharsets.UTF_8)); catIn.flush();
        String[] header = line(catOut).split(" ");
        int size = Integer.parseInt(header[2]);
        byte[] bytes = catOut.readNBytes(size);
        if (bytes.length != size || catOut.read() != '\n') throw new IOException(id);
        blobs.put(id, bytes);
        return bytes;
    }
    static String sha(byte[] bytes) throws Exception {
        return HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(bytes));
    }
    static SortedMap<String, String> tree(String rev) throws Exception {
        SortedMap<String, String> result = new TreeMap<>();
        for (String row : new String(git("ls-tree", "-rz", rev), StandardCharsets.UTF_8).split("\0")) {
            int tab = row.indexOf('\t');
            if (tab < 0) continue;
            String[] fields = row.substring(0, tab).split(" ");
            if (!fields[1].equals("blob")) throw new IOException("non-blob: " + row);
            result.put(row.substring(tab + 1), fields[2]);
        }
        return result;
    }
    static boolean root(String path) {
        return path.matches("(frontend|generator|mutation|build-logic|gradle)/.*")
            || Set.of("build.gradle.kts", "settings.gradle.kts", "gradle.properties", "versions.toml", "gradlew", "gradlew.bat").contains(path);
    }
    static SortedMap<String, String> installInputs(SortedMap<String, String> tree) throws Exception {
        Set<String> scripts = new HashSet<>();
        Pattern named = Pattern.compile("scripts/[A-Za-z0-9._-]+\\.sh");
        for (var e : tree.entrySet()) {
            if (!root(e.getKey()) || !(e.getKey().endsWith(".java") || e.getKey().endsWith(".kts"))) continue;
            for (String ln : new String(blob(e.getValue()), StandardCharsets.UTF_8).split("\n")) {
                if (ln.matches("\\s*(//|\\*|/\\*).*")) continue;
                var m = named.matcher(ln);
                while (m.find()) scripts.add(m.group());
            }
        }
        SortedMap<String, String> inputs = new TreeMap<>();
        for (var e : tree.entrySet()) {
            String p = e.getKey();
            if ((root(p) && !p.matches("(frontend/[^/]+|generator|mutation)/src/test/.*")) || scripts.contains(p)) inputs.put(p, e.getValue());
        }
        return inputs;
    }
    static String key(SortedMap<String, String> inputs, String versions) throws Exception {
        StringBuilder files = new StringBuilder();
        // tree_files uses the host's sort collation, not Java's String order.
        Path paths = Files.createTempFile("m5-install-paths", ".txt");
        Files.writeString(paths, String.join("\0", inputs.keySet()) + "\0");
        Process sort = new ProcessBuilder("sort", "-z", paths.toString()).start();
        String ordered = new String(sort.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        if (sort.waitFor() != 0) throw new IOException("sort failed");
        Files.delete(paths);
        for (String path : ordered.split("\0")) {
            String id = inputs.get(path);
            String hash = hashes.get(id);
            if (hash == null) { hash = sha(blob(id)); hashes.put(id, hash); }
            files.append(hash).append("  ").append(path).append('\n');
        }
        String sum = sha(files.toString().getBytes(StandardCharsets.UTF_8)) + "  -";
        lastFiles = files.toString();
        return sha(("achates install\0" + sum + "\0" + versions + "\0").getBytes(StandardCharsets.UTF_8));
    }
    public static void main(String[] args) throws Exception {
        Path out = Path.of(args[0]); Files.createDirectories(out);
        String versions = Files.readString(Path.of(args[1])).replaceFirst("\\n+$", "");
        cat = new ProcessBuilder("git", "cat-file", "--batch").start();
        catOut = new BufferedInputStream(cat.getInputStream()); catIn = cat.getOutputStream();
        List<String> refs = Arrays.asList(new String(git("rev-list", "--first-parent", "--reverse", "eaa76b15..3f825762"), StandardCharsets.UTF_8).strip().split("\n"));
        List<String> rows = new ArrayList<>(List.of("merge\tparent\tbefore_key\tafter_key\tbefore_cached\tafter_cached\ttitle"));
        for (String ref : refs) {
            String parent = new String(git("rev-parse", ref + "^1"), StandardCharsets.UTF_8).strip();
            var beforeTree = tree(parent); var afterTree = tree(ref);
            var before = installInputs(beforeTree); var after = installInputs(afterTree);
            if (before.equals(after)) continue;
            String bk = key(before, versions);
            Files.writeString(out.resolve(parent + ".inputs.txt"), lastFiles);
            String ak = key(after, versions);
            Files.writeString(out.resolve(ref + ".inputs.txt"), lastFiles);
            String title = new String(git("show", "-s", "--format=%s", ref), StandardCharsets.UTF_8).strip();
            boolean bc = Files.isDirectory(Path.of(args[2], bk)), ac = Files.isDirectory(Path.of(args[2], ak));
            rows.add(String.join("\t", ref, parent, bk, ak, ""+bc, ""+ac, title));
            for (var pair : List.of(Map.entry(parent, beforeTree), Map.entry(ref, afterTree))) {
                List<String> listing = pair.getValue().entrySet().stream().map(e -> e.getKey() + "\t" + e.getValue()).toList();
                Files.write(out.resolve(pair.getKey() + ".tree.tsv"), listing);
            }
            System.out.println(ref.substring(0,8) + " " + title + " cached=" + bc + "/" + ac);
        }
        Files.write(out.resolve("installs.tsv"), rows);
        catIn.close(); cat.waitFor();
    }
}
