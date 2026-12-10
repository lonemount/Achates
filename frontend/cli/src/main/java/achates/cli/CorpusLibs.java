package achates.cli;

import achates.fixture.FixtureError;
import achates.fixture.HeaderParser;
import achates.fixture.Part;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.HexFormat;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.regex.Pattern;
import java.util.stream.Collectors;

/**
 * {@code realworld/libs.toml} (M7-T1, {@code docs/scan.md} section 8): the libraries that {@code achates eval-corpus} evaluates, each with the jar it reads and
 * the jars of its runtime dependencies. The file is a small subset of TOML, read here as {@code plan/coverage.toml} is read elsewhere: {@code [[library]]}
 * tables with string and string-array keys, a {@code [[library.dependencies]]} table for each dependency, comments, and the one integer {@code schema = 1}.
 * Nothing is downloaded: the operator puts each {@code file} into a directory by its {@code url} and the command checks the SHA-256 before it reads a byte.
 */
final class CorpusLibs {
    private CorpusLibs() {}

    /** A jar and its pin: {@code file} is a plain file name below the jar directory. */
    record Jar(String name, String language, String coordinates, String file, String url, String sha256, List<String> platform) {}

    /**
     * A bound on one method of a library (a {@code [[library.bounds]]} table): {@code method} is the scan's id, {@code <binary name>#<name><descriptor>}, and
     * {@code bound} one entry of {@code docs/fixture-format.md} 9.2's grammar, {@code <target> in <lo>..<hi>}. The lines are those of the keys in the file.
     */
    record Bound(String method, int methodLine, String bound, int boundLine, Part.Bound parsed) {}

    /** A library: its own jar, the jars of its dependencies in the order of the class path, and the per-method bounds of its inputs. */
    record Library(Jar jar, List<Jar> dependencies, List<Bound> bounds) {
        Library(Jar jar, List<Jar> dependencies) {
            this(jar, dependencies, List.of());
        }

        String name() {
            return jar.name();
        }

        /** The jars of the class path: the library's, then each dependency's, never a module path. */
        List<Jar> classPath() {
            List<Jar> all = new ArrayList<>();
            all.add(jar);
            all.addAll(dependencies);
            return all;
        }

        /** Whether the library's classes link against the pinned Kotlin standard library (the platform, never listed as a dependency). */
        boolean usesKotlinStdlib() {
            return jar.platform().contains("kotlin-stdlib") || jar.language().equals("kotlin");
        }
    }

    /** The file is not readable as this subset, a field is missing or wrong, or a jar is absent or does not match its pin. */
    static final class LibsException extends Exception {
        private static final long serialVersionUID = 1L;

        LibsException(String message) {
            super(message);
        }
    }

    private static final Pattern KEY = Pattern.compile("[A-Za-z0-9_-]+");
    private static final Pattern HASH = Pattern.compile("[0-9a-f]{64}");
    private static final Pattern PLAIN_FILE = Pattern.compile("[A-Za-z0-9][A-Za-z0-9._+-]*");
    private static final Set<String> LANGUAGES = Set.of("java", "kotlin");
    /** The scan's method id: a binary name, {@code #}, the method's name and its descriptor. */
    private static final Pattern METHOD_ID = Pattern.compile("[A-Za-z_$][A-Za-z0-9_$]*(?:\\.[A-Za-z_$][A-Za-z0-9_$]*)*#[^\\s#(]+\\([^\\s#()]*\\)[^\\s#()]+");

    /** The keys of a {@code [[library.bounds]]} table with the line each stands on. */
    private record BoundTable(Map<String, Object> values, Map<String, Integer> lines, int header) {}

    /** The libraries of {@code file}, in the file's order. */
    static List<Library> read(Path file) throws IOException, LibsException {
        return parse(file.toString(), Files.readString(file, StandardCharsets.UTF_8));
    }

    static List<Library> parse(String where, String text) throws LibsException {
        List<Map<String, Object>> libraries = new ArrayList<>();
        List<List<Map<String, Object>>> dependencies = new ArrayList<>();
        List<List<BoundTable>> boundTables = new ArrayList<>();
        Map<String, Object> current = null;
        Map<String, Integer> currentLines = null;
        int n = 0;
        for (String raw : text.split("\\R", -1)) {
            n++;
            String line = raw.strip();
            if (line.isEmpty() || line.startsWith("#")) {
                continue;
            }
            if (line.startsWith("[")) {
                switch (line.replaceAll("\\s*#.*$", "")) {
                    case "[[library]]" -> {
                        current = new LinkedHashMap<>();
                        libraries.add(current);
                        dependencies.add(new ArrayList<>());
                        boundTables.add(new ArrayList<>());
                        currentLines = null;
                    }
                    case "[[library.dependencies]]" -> {
                        if (libraries.isEmpty()) {
                            throw new LibsException(where + ":" + n + ": a [[library.dependencies]] table before any [[library]]");
                        }
                        current = new LinkedHashMap<>();
                        dependencies.get(dependencies.size() - 1).add(current);
                        currentLines = null;
                    }
                    case "[[library.bounds]]" -> {
                        if (libraries.isEmpty()) {
                            throw new LibsException(where + ":" + n + ": a [[library.bounds]] table before any [[library]]");
                        }
                        BoundTable table = new BoundTable(new LinkedHashMap<>(), new LinkedHashMap<>(), n);
                        boundTables.get(boundTables.size() - 1).add(table);
                        current = table.values();
                        currentLines = table.lines();
                    }
                    default -> throw new LibsException(where + ":" + n + ": unknown table " + line);
                }
                continue;
            }
            int eq = line.indexOf('=');
            if (eq <= 0 || !KEY.matcher(line.substring(0, eq).strip()).matches()) {
                throw new LibsException(where + ":" + n + ": expected key = value, found: " + line);
            }
            String key = line.substring(0, eq).strip();
            Object value = value(where, n, line.substring(eq + 1).strip());
            if (current == null) {
                if (key.equals("schema") && value instanceof Long s && s == 1) {
                    continue;
                }
                throw new LibsException(where + ":" + n + ": only `schema = 1` may stand before the first table");
            }
            if (current.put(key, value) != null) {
                throw new LibsException(where + ":" + n + ": the key " + key + " is given twice in one table");
            }
            if (currentLines != null) {
                currentLines.put(key, n);
            }
        }
        List<Library> out = new ArrayList<>();
        Set<String> names = new LinkedHashSet<>();
        for (int i = 0; i < libraries.size(); i++) {
            Jar jar = jar(where, libraries.get(i));
            if (!names.add(jar.name())) {
                throw new LibsException(where + ": the library " + jar.name() + " is listed twice");
            }
            List<Jar> deps = new ArrayList<>();
            for (Map<String, Object> d : dependencies.get(i)) {
                deps.add(jar(where, d));
            }
            out.add(new Library(jar, List.copyOf(deps), bounds(where, jar.name(), boundTables.get(i))));
        }
        if (out.isEmpty()) {
            throw new LibsException(where + ": no [[library]] table");
        }
        return List.copyOf(out);
    }

    /**
     * The bounds of a library, each checked for its syntax (the grammar of {@code docs/fixture-format.md} 9.2, one entry per table) and for naming a parameter
     * of a method once; that the method exists, and the target and range with it, is checked against the class files by {@link CorpusBounds}.
     */
    private static List<Bound> bounds(String where, String library, List<BoundTable> tables) throws LibsException {
        List<Bound> out = new ArrayList<>();
        Set<String> targets = new LinkedHashSet<>();
        for (BoundTable t : tables) {
            for (String key : t.values().keySet()) {
                if (!key.equals("method") && !key.equals("bound")) {
                    throw new LibsException(where + ":" + t.lines().get(key) + ": " + library + ": a [[library.bounds]] table has `method` and `bound`, not `" + key + "`");
                }
            }
            if (!(t.values().get("method") instanceof String method) || !(t.values().get("bound") instanceof String bound)) {
                throw new LibsException(where + ":" + t.header() + ": " + library + ": a [[library.bounds]] table needs the strings `method` and `bound`");
            }
            int methodLine = t.lines().get("method");
            int boundLine = t.lines().get("bound");
            if (!METHOD_ID.matcher(method).matches()) {
                throw new LibsException(where + ":" + methodLine + ": " + library + ": method is the scan's id, <binary name>#<name><descriptor>, not " + method);
            }
            List<FixtureError> errors = new ArrayList<>();
            List<Part.Bound> parsed = HeaderParser.parseBounds(where, boundLine, bound, errors);
            if (parsed == null || !errors.isEmpty()) {
                throw new LibsException(where + ":" + boundLine + ": " + library + ": " + errors.stream().map(e -> e.rule() + ": " + e.message()).collect(Collectors.joining("; ")));
            }
            if (parsed.size() != 1) {
                throw new LibsException(where + ":" + boundLine + ": " + library + ": a [[library.bounds]] table has one bound entry, found " + parsed.size() + ": " + bound);
            }
            String target = parsed.get(0).target();
            if (!targets.add(method + " " + target)) {
                throw new LibsException(where + ":" + boundLine + ": " + library + ": " + target + " of " + method + " is bounded twice");
            }
            out.add(new Bound(method, methodLine, bound, boundLine, parsed.get(0)));
        }
        return List.copyOf(out);
    }

    private static Jar jar(String where, Map<String, Object> table) throws LibsException {
        String name = string(where, table, "name");
        String language = string(where, table, "language");
        if (!LANGUAGES.contains(language)) {
            throw new LibsException(where + ": " + name + ": language is java or kotlin, not " + language);
        }
        String file = string(where, table, "file");
        if (!PLAIN_FILE.matcher(file).matches() || file.contains("..") || !file.endsWith(".jar")) {
            throw new LibsException(where + ": " + name + ": file is a plain *.jar file name below the jar directory, not " + file);
        }
        String sha = string(where, table, "sha256");
        if (!HASH.matcher(sha).matches()) {
            throw new LibsException(where + ": " + name + ": sha256 is 64 lower-case hex digits, not " + sha);
        }
        Object platform = table.getOrDefault("platform", List.of());
        List<String> platformNames = new ArrayList<>();
        if (!(platform instanceof List<?> l)) {
            throw new LibsException(where + ": " + name + ": platform is a list of strings");
        }
        for (Object o : l) {
            platformNames.add((String) o);
        }
        return new Jar(name, language, table.get("coordinates") instanceof String c ? c : "", file, string(where, table, "url"), sha, List.copyOf(platformNames));
    }

    private static String string(String where, Map<String, Object> table, String key) throws LibsException {
        Object v = table.get(key);
        if (!(v instanceof String s) || s.isEmpty()) {
            throw new LibsException(where + ": " + (table.get("name") instanceof String n ? n : "a table") + ": the string `" + key + "` is missing");
        }
        return s;
    }

    private static Object value(String where, int n, String text) throws LibsException {
        if (text.startsWith("\"")) {
            int[] end = new int[1];
            String s = quoted(where, n, text, 0, end);
            rest(where, n, text.substring(end[0]));
            return s;
        }
        if (text.startsWith("[")) {
            List<String> items = new ArrayList<>();
            int i = 1;
            while (true) {
                while (i < text.length() && (text.charAt(i) == ' ' || text.charAt(i) == '\t')) {
                    i++;
                }
                if (i >= text.length()) {
                    throw new LibsException(where + ":" + n + ": an array that does not end on its line");
                }
                if (text.charAt(i) == ']') {
                    rest(where, n, text.substring(i + 1));
                    return items;
                }
                if (text.charAt(i) != '"') {
                    throw new LibsException(where + ":" + n + ": an array of strings, found: " + text);
                }
                int[] end = new int[1];
                items.add(quoted(where, n, text, i, end));
                i = end[0];
                while (i < text.length() && (text.charAt(i) == ' ' || text.charAt(i) == '\t')) {
                    i++;
                }
                if (i < text.length() && text.charAt(i) == ',') {
                    i++;
                }
            }
        }
        String bare = text.replaceAll("\\s*#.*$", "");
        if (bare.matches("[0-9]+")) {
            return Long.parseLong(bare);
        }
        throw new LibsException(where + ":" + n + ": a value is a string, an array of strings or an integer, found: " + text);
    }

    private static String quoted(String where, int n, String text, int from, int[] end) throws LibsException {
        StringBuilder sb = new StringBuilder();
        int i = from + 1;
        while (i < text.length()) {
            char c = text.charAt(i);
            if (c == '"') {
                end[0] = i + 1;
                return sb.toString();
            }
            if (c == '\\') {
                if (i + 1 >= text.length()) {
                    break;
                }
                char e = text.charAt(i + 1);
                switch (e) {
                    case '"', '\\' -> sb.append(e);
                    case 'n' -> sb.append('\n');
                    case 't' -> sb.append('\t');
                    default -> throw new LibsException(where + ":" + n + ": the escape \\" + e + " is not in the subset (only \\\", \\\\, \\n, \\t)");
                }
                i += 2;
                continue;
            }
            sb.append(c);
            i++;
        }
        throw new LibsException(where + ":" + n + ": a string that does not end on its line");
    }

    private static void rest(String where, int n, String tail) throws LibsException {
        String t = tail.strip();
        if (!t.isEmpty() && !t.startsWith("#")) {
            throw new LibsException(where + ":" + n + ": unexpected text after the value: " + t);
        }
    }

    // ---- the jars ----------------------------------------------------------------------------------------------------------------

    /** The path of {@code jar} below {@code dir}. */
    static Path path(Path dir, Jar jar) {
        return dir.resolve(jar.file());
    }

    /**
     * Stops unless the jar of every member of {@code library}'s class path is in {@code dir} and has the SHA-256 the file pins. Nothing else is read before this
     * returns: the first problem is the message.
     */
    static void verify(Path dir, Library library) throws IOException, LibsException {
        for (Jar jar : library.classPath()) {
            Path file = path(dir, jar);
            if (!Files.isRegularFile(file)) {
                throw new LibsException(library.name() + ": " + file + " is not there; fetch it from " + jar.url() + " (scripts/fetch-corpus-jars.sh does, and checks the hash)");
            }
            String actual = sha256(file);
            if (!actual.equals(jar.sha256())) {
                throw new LibsException(library.name() + ": " + file + " has SHA-256 " + actual + ", the file pins " + jar.sha256() + " (" + jar.url() + ")");
            }
        }
    }

    static String sha256(Path file) throws IOException {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            try (var in = Files.newInputStream(file)) {
                byte[] buffer = new byte[1 << 16];
                for (int n; (n = in.read(buffer)) >= 0;) {
                    md.update(buffer, 0, n);
                }
            }
            return HexFormat.of().formatHex(md.digest());
        } catch (NoSuchAlgorithmException e) {
            throw new IllegalStateException(e);
        }
    }
}
