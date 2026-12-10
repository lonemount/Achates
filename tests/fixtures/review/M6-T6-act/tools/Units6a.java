package achates.cli;

import achates.diff.DiffInputs;
import achates.diff.Unit;
import achates.fixture.Compilers;
import achates.lift.ClassPath;
import achates.lift.Lifter;
import achates.verify.MemoCache;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Reviewer driver of review/M6-T6-act (no fixture marker), in the CLI's package against the install's jars (or a planted class ahead of
 * them). It asks the product for what the differential and the dump of its goldens select, and prints it for tools/act6a.py to judge
 * against the generator's manifest, read on its own:
 *
 * <pre>
 *   java -cp [plant:]tools:lib/* achates.cli.Units6a [dump|nodump] &lt;scratch root&gt; &lt;seed&gt; &lt;count&gt; &lt;chunk&gt; &lt;dump dir&gt; &lt;store&gt;
 * </pre>
 *
 * Lines: {@code dumped N}; {@code generated exit C units N} and {@code err ...}; {@code unit <name> <n>}; {@code mod <unit> <module> <sha256>} and
 * {@code reg <unit> <id>} for each method the package's {@code Main.lean} registers (a model the run can call); {@code m <unit> <id>}; {@code r <unit>
 * <id> <k> <lo> <hi>} for each input range the unit gives a parameter; {@code o <compiler> <id>} for the class files' selection of m5 and before
 * ({@code DiffUnits.generatedIds(ClassPath, String)}) on the same classes; {@code c <compiler> <id> <access>} for every method of every class of
 * a program; {@code replay <selector> exit C} and {@code ru <selector> <unit> <id>} for the replay of one method (docs/generator.md section 13);
 * {@code hook <compiler> <program> ok|FAIL ...} for the data class's input hook (docs/fixture-format.md 9.1), called on the JVM.
 */
public final class Units6a {
    private static final String[] SUFFIXES = {"", "Obj", "Data", "Constants", "Shape", "Point", "Pair", "Empty"};

    public static void main(String[] a) throws Exception {
        boolean dump = a[0].equals("dump");
        Path repo = Path.of(a[1]).toAbsolutePath();
        long seed = Long.parseLong(a[2]);
        int count = Integer.parseInt(a[3]);
        int chunk = Integer.parseInt(a[4]);
        Path dumpDir = Path.of(a[5]);
        MemoCache store = new MemoCache(Path.of(a[6]));
        PrintWriter out = new PrintWriter(System.out, true);

        DiffCommand selection = GeneratedDump.defaults();
        selection.genSeed = seed;
        selection.generated = count;
        selection.genChunk = chunk;
        if (dump) out.println("dumped " + GeneratedDump.write(repo, store, dumpDir, selection));

        List<Unit> units = new ArrayList<>();
        StringWriter err = new StringWriter();
        int code = new DiffUnits(repo, 6, repo.resolve("built"), List.of(), seed, count, chunk, store).generated(units, new PrintWriter(err, true));
        out.println("generated exit " + code + " units " + units.size());
        for (String line : err.toString().split("\n")) if (!line.isBlank()) out.println("err " + line);
        Pattern registered = Pattern.compile("\\(\"([^\"]+)\", ");
        for (Unit u : units) {
            out.println("unit " + u.name() + " " + u.methods().size());
            for (var module : new java.util.TreeMap<>(u.modules()).entrySet()) {
                out.println("mod " + u.name() + " " + module.getKey() + " " + sha256(module.getValue()));
                if (module.getKey().equals("Main.lean")) {
                    Matcher reg = registered.matcher(module.getValue());
                    while (reg.find()) out.println("reg " + u.name() + " " + reg.group(1));
                }
            }
            for (String m : u.methods()) {
                out.println("m " + u.name() + " " + m);
                List<DiffInputs.Range> ranges = u.ranges(m);
                for (int k = 0; ranges != null && k < ranges.size(); k++) {
                    DiffInputs.Range r = ranges.get(k);
                    if (r != null) out.println("r " + u.name() + " " + m + " " + k + " " + r.lo() + " " + r.hi());
                }
            }
        }

        Path run = repo.resolve("build/gen").resolve("s" + seed + "-n" + count);
        for (String compiler : DiffUnits.seedSetCompilers()) {
            List<Path> path = Compilers.classPath(compiler, run.resolve("classes").resolve(compiler));
            GoldenIr.GeneratedClassPaths paths = new GoldenIr.GeneratedClassPaths(path);
            URL[] urls = new URL[path.size()];
            for (int i = 0; i < urls.length; i++) urls[i] = path.get(i).toUri().toURL();
            try (URLClassLoader loader = new URLClassLoader(urls, ClassLoader.getPlatformClassLoader())) {
                for (int p = 0; p < count; p++) {
                    String program = "gen.G%04d".formatted(p);
                    ClassPath cp = paths.chunk(List.of(program));
                    for (String id : DiffUnits.generatedIds(cp, program)) out.println("o " + compiler + " " + id);
                    for (String suffix : SUFFIXES) {
                        try {
                            for (Lifter.MethodInfo m : Lifter.methods(cp, program + suffix)) out.println("c " + compiler + " " + m.id() + " " + m.access());
                        } catch (Exception e) {
                            // a class this feature set does not write
                        }
                    }
                    hook(out, loader, compiler, program);
                }
            }
        }

        // The replay of one method: the last program's Kotlin-only entry, its first data-class entry and its first entry.
        String manifest = Files.readString(run.resolve("gen-manifest.json"));
        String last = "gen.G%04d".formatted(count - 1);
        Set<String> selectors = new LinkedHashSet<>();
        Matcher line = Pattern.compile("\\{\"id\": \"(" + Pattern.quote(last) + "[^\"]*)\"[^\\n]*").matcher(manifest);
        String first = null, data = null, kotlin = null;
        while (line.find()) {
            String id = line.group(1);
            if (first == null) first = id;
            if (data == null && id.startsWith(last + "Data#")) data = id;
            if (kotlin == null && line.group().contains("\"lang\": \"kotlin\"")) kotlin = id;
        }
        for (String s : new String[] {kotlin, data, first}) if (s != null) selectors.add(s);
        for (String s : selectors) {
            List<Unit> mine = new ArrayList<>();
            StringWriter e2 = new StringWriter();
            int c2 = new DiffUnits(repo, 6, repo.resolve("built"), List.of(), seed, count, chunk, store).generated(mine, new PrintWriter(e2, true), s);
            out.println("replay " + s + " exit " + c2);
            for (String l : e2.toString().split("\n")) if (!l.isBlank()) out.println("err " + l);
            for (Unit u : mine) for (String m : u.methods()) out.println("ru " + s + " " + u.name() + " " + m);
        }
    }

    private static String sha256(String text) throws java.security.NoSuchAlgorithmException {
        return java.util.HexFormat.of().formatHex(java.security.MessageDigest.getInstance("SHA-256").digest(text.getBytes(java.nio.charset.StandardCharsets.UTF_8)));
    }

    /** docs/fixture-format.md 9.1: {@code static C gen(int seed)}, deterministic, fresh, non-null, of class C itself; section 14: (seed - 3, 5 * seed). */
    private static void hook(PrintWriter out, ClassLoader loader, String compiler, String program) {
        String name = program + "Data";
        try {
            Class<?> c = Class.forName(name, false, loader);
            Method gen = c.getDeclaredMethod("gen", int.class);
            if (!Modifier.isStatic(gen.getModifiers()) || gen.getReturnType() != c) {
                out.println("hook " + compiler + " " + program + " FAIL gen(int) is not static " + c.getSimpleName());
                return;
            }
            gen.setAccessible(true);
            Field x = c.getDeclaredField("x"), y = c.getDeclaredField("y");
            x.setAccessible(true);
            y.setAccessible(true);
            for (int seed : new int[] {0, 1, 2, 3, 7, 41, -1, Integer.MAX_VALUE}) {
                Object one = gen.invoke(null, seed), two = gen.invoke(null, seed);
                if (one == null || one == two || one.getClass() != c || two.getClass() != c) {
                    out.println("hook " + compiler + " " + program + " FAIL seed " + seed + ": null, shared or not of class " + c.getSimpleName());
                    return;
                }
                int x1 = x.getInt(one), y1 = y.getInt(one);
                if (x1 != x.getInt(two) || y1 != y.getInt(two) || x1 != seed - 3 || y1 != seed * 5) {
                    out.println("hook " + compiler + " " + program + " FAIL seed " + seed + ": (" + x1 + ", " + y1 + "), not (seed - 3, 5 * seed) twice");
                    return;
                }
            }
            out.println("hook " + compiler + " " + program + " ok");
        } catch (ReflectiveOperationException | LinkageError e) {
            out.println("hook " + compiler + " " + program + " FAIL " + e);
        }
    }
}
