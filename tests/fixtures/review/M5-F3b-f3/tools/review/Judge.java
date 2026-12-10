package review;

import java.io.IOException;
import java.io.StringWriter;
import java.lang.reflect.Method;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicReference;
import javax.tools.JavaCompiler;
import javax.tools.ToolProvider;

/**
 * The set's judge (one JVM):
 * <ol>
 *   <li>the checks of the four drivers ({@code achates.<component>.ReviewF3}) on the install's components, each in a fresh
 *       {@link Child}: every line "ok", and the lines equal expected/checks.txt (expected/g0.txt with {@code --g0});</li>
 *   <li>the planted copy (tools/plants.txt: every broken version behind its own switch, compiled once) with no switch on: the
 *       same lines as the product's;</li>
 *   <li>each plant alone: the checks it names run on the planted copy with its switch on, and at least one of them fails; which
 *       ones is pinned in expected/plants.txt (expected/g0-plants.txt with {@code --g0}).</li>
 * </ol>
 * Usage: {@code java -cp <this>:<install lib>/* review.Judge <root> <install lib> <tools> <scratch> <driver classes> [--g0] [--update]
 * [--planted=<scratch of an earlier run>]}.
 * The JVM takes no -D (L38.4's list is G0's; {@code --g0} is the run that is given one on purpose).
 *
 * <p>M12-S3a (P8 of the test review, docs/notes/m12-s3-test-review.md): run.sh starts this judge twice, and both runs compiled the
 * whole planted copy (the second, {@code --g0}, turns three of its switches on). With {@code --planted=<dir>} a run takes the classes
 * the run of scratch {@code <dir>} compiled, when that run finished its compile ({@code planted.ok}) and every planted text of this
 * run equals, byte for byte, the file that run compiled, and no other file was compiled there; both runs have the same class path
 * and options, so the classes are the ones this run would write. In any other case it compiles the copy itself, as before.
 */
public final class Judge {
    private Judge() {}

    record Plant(String id, String file, String old, String neu, List<String> checks, String what) {}

    static final String[] MODULES = {"ir", "lift", "structure", "own", "emit"};
    static final String[] DRIVERS = {"achates.lift.ReviewF3", "achates.structure.ReviewF3", "achates.own.ReviewF3", "achates.emit.ReviewF3"};

    static Path root, lib, tools, scratch, drivers, plantedFrom;
    static boolean g0, update;
    static int fails;
    static final List<String> out = new ArrayList<>();

    public static void main(String[] args) throws Exception {
        root = Path.of(args[0]).toAbsolutePath();
        lib = Path.of(args[1]).toAbsolutePath();
        tools = Path.of(args[2]).toAbsolutePath();
        scratch = Path.of(args[3]).toAbsolutePath();
        drivers = Path.of(args[4]).toAbsolutePath();
        for (int i = 5; i < args.length; i++) {
            switch (args[i]) {
                case "--g0" -> g0 = true;
                case "--update" -> update = true;
                default -> {
                    if (!args[i].startsWith("--planted=")) { throw new IllegalArgumentException(args[i]); }
                    plantedFrom = Path.of(args[i].substring(10)).toAbsolutePath();
                }
            }
        }
        Path expected = tools.getParent().resolve("expected");
        long t0 = System.nanoTime();
        List<URL> jars = new ArrayList<>();
        for (String m : MODULES) {
            try (var s = Files.list(lib)) {
                jars.add(s.filter(p -> p.getFileName().toString().matches(m + "-[0-9.]+\\.jar")).findFirst()
                        .orElseThrow(() -> new IllegalStateException("no " + m + " jar in " + lib)).toUri().toURL());
            }
        }

        // 1. the product
        List<String> product = runAll(urls(null, jars), null, null);
        for (String l : product) { if (!l.contains("\tok   ")) { fails++; } }
        pin(expected.resolve(g0 ? "g0.txt" : "checks.txt"), product, "the checks on the install's components", Map.of());

        // 2. and 3. the planted copy
        List<Plant> plants = plants(tools.resolve("plants.txt"));
        Path planted = compile(plants);
        if (planted != null) {
            List<String> control = runAll(urls(planted, jars), "", null);
            if (control.equals(product)) {
                out.add("ok   the planted copy with no plant on gives the product's lines (" + control.size() + ")");
            } else {
                fails++;
                out.add("FAIL the planted copy with no plant on differs from the product:");
                for (int i = 0; i < control.size(); i++) {
                    if (i >= product.size() || !control.get(i).equals(product.get(i))) { out.add("  " + control.get(i)); }
                }
            }
            // A plant is caught by a check that is ok on the product and whose line moves with the plant on: it fails ("FAIL"),
            // or its observation (the failure's form, message or cause) is no longer the product's ("moved").
            Map<String, String> base = new LinkedHashMap<>();
            for (String l : product) { base.put(l.substring(0, l.indexOf('\t')), l); }
            List<String> caught = new ArrayList<>();
            Map<String, List<String>> moves = new LinkedHashMap<>(); // a catch line: its lines, product and plant (M8-T8e)
            for (Plant p : plants) {
                if (g0 != p.checks().contains("G0")) { continue; }
                if (p.id().startsWith("repair-")) {
                    // Not a broken version: the smallest repair of a finding. With it on, the finding's checks are ok and every
                    // other line is the product's.
                    List<String> lines = runAll(urls(planted, jars), p.id(), null);
                    List<String> repaired = new ArrayList<>(), moved = new ArrayList<>();
                    for (String l : lines) {
                        String id = l.substring(0, l.indexOf('\t'));
                        boolean target = p.checks().stream().anyMatch(g -> id.startsWith(g + "."));
                        if (target && l.contains("\tok   ")) { repaired.add(id); }
                        if (target && !l.contains("\tok   ") || !target && !l.equals(base.get(id))) { moved.add(l); }
                    }
                    if (!moved.isEmpty() || repaired.isEmpty()) {
                        fails++;
                        out.add("FAIL " + p.id() + " (" + p.what() + "): not repaired, or another line moved:");
                        moved.forEach(l -> out.add("  " + l));
                    }
                    caught.add(p.id() + "\trepairs " + String.join(" ", repaired) + "; " + (lines.size() - repaired.size() - moved.size())
                            + " other lines are the product's" + (moved.isEmpty() ? "" : ", " + moved.size() + " moved") + "\t" + p.what());
                    continue;
                }
                List<String> lines = runAll(urls(planted, jars), p.id(), p.checks());
                List<String> by = new ArrayList<>(), moved = new ArrayList<>();
                for (String l : lines) {
                    String id = l.substring(0, l.indexOf('\t'));
                    String was = base.get(id);
                    if (was == null || !was.contains("\tok   ") || was.equals(l)) { continue; }
                    by.add(id + (l.contains("\tok   ") ? "(moved)" : "(FAIL)"));
                    moved.add("      product " + was);
                    moved.add("      plant   " + l);
                }
                if (by.isEmpty()) {
                    fails++;
                    out.add("FAIL plant " + p.id() + " (" + p.what() + ") is caught by no check of " + p.checks() + ":");
                    lines.forEach(l -> out.add("  " + l));
                }
                String line = p.id() + "\t" + (by.isEmpty() ? "not caught" : "caught by " + String.join(" ", by)) + "\t" + p.what();
                caught.add(line);
                moves.put(line, moved);
            }
            pin(expected.resolve(g0 ? "g0-caught.txt" : "caught.txt"), caught, "the plants and the checks that catch them", moves);
        }
        out.add(String.format("judge%s: %d check lines, %d plants, %.1f s", g0 ? " --g0" : "", product.size(),
                plants.stream().filter(p -> g0 == p.checks().contains("G0")).count(), (System.nanoTime() - t0) / 1e9));
        out.forEach(System.out::println);
        System.out.println(fails == 0 ? "judge: all ok" : "judge: " + fails + " FAIL");
        System.exit(fails == 0 ? 0 : 1);
    }

    static URL[] urls(Path planted, List<URL> jars) throws IOException {
        List<URL> u = new ArrayList<>();
        if (planted != null) { u.add(planted.toUri().toURL()); }
        u.add(drivers.toUri().toURL());
        u.addAll(jars);
        return u.toArray(new URL[0]);
    }

    /** Every check of every driver (or of the named groups) in a fresh child loader each, with plant {@code on}; "id\tline". */
    static List<String> runAll(URL[] urls, String on, List<String> groups) throws Exception {
        List<String> lines = new ArrayList<>();
        for (String d : DRIVERS) {
            List<String> checks = invoke(new Child(urls, Judge.class.getClassLoader()), d, g0 ? "g0Checks" : "checks");
            if (checks == null) { continue; }
            for (String c : checks) {
                if (groups != null && groups.stream().noneMatch(g -> c.equals(g) || c.startsWith(g + "."))) { continue; }
                Plants.set(on);
                try {
                    lines.add(c + "\t" + one(new Child(urls, Judge.class.getClassLoader()), d, c));
                } finally {
                    Plants.set("");
                    Hooks.reset();
                }
            }
        }
        return lines;
    }

    @SuppressWarnings("unchecked")
    static List<String> invoke(ClassLoader loader, String driver, String method) throws Exception {
        Class<?> c = Class.forName(driver, true, loader);
        try {
            return (List<String>) c.getMethod(method).invoke(null);
        } catch (NoSuchMethodException e) {
            return null;
        }
    }

    /**
     * One check on its own thread, with a limit: a plant that loops is a failure, not a hung set. The check's thread is in a
     * thread group of its own, and so is every thread it starts (the product's workers are {@code new Thread(null, ...)}, in
     * their creator's group): the line is returned only when every one of them has ended, so before {@link #runAll} turns the
     * plant off and disarms the hooks. A worker left by one check (S2.interrupt's and O2.interrupt's: the interrupted join
     * returns at once, and the worker may reach its hook only after the check) never meets the next check's hook, switch or
     * hit count, whatever the host's load (M8-T8e: S2e caught by S2.runtime too when such a worker took S2.runtime's armed
     * throwable).
     */
    static String one(ClassLoader loader, String driver, String check) throws Exception {
        Class<?> c = Class.forName(driver, true, loader);
        try {
            c.getMethod("setup", Path.class, Path.class).invoke(null, Files.createDirectories(scratch.resolve("check")), lib);
        } catch (NoSuchMethodException e) {
            // only the lifter's driver reads files
        }
        Method run = c.getMethod("run", String.class);
        AtomicReference<Object> result = new AtomicReference<>();
        ThreadGroup group = new ThreadGroup("review-check");
        Thread t = new Thread(group, () -> {
            try {
                result.set(run.invoke(null, check));
            } catch (java.lang.reflect.InvocationTargetException e) {
                result.set(e.getCause());
            } catch (Throwable e) {
                result.set(e);
            }
        }, "review-check", 64L << 20);
        t.setDaemon(true);
        t.start();
        t.join(120_000);
        if (t.isAlive()) { return "FAIL the check did not end within 120 s"; }
        String left = await(group, 120_000);
        if (left != null) { return "FAIL a thread the check started (" + left + ") did not end within 120 s after the check"; }
        Object r = result.get();
        if (r instanceof Throwable e) {
            StringWriter w = new StringWriter();
            w.write("FAIL the check threw " + e);
            for (Throwable x = e.getCause(); x != null; x = x.getCause()) { w.write(" < " + x); }
            return w.toString().replaceAll("[\\r\\n]+", " ");
        }
        return String.valueOf(r);
    }

    /** {@code detail}: lines printed under a line of {@code lines} that the pin does not have (the moved check lines). */
    /** Waits until no thread of {@code group} is alive: null, or the name of one still alive after {@code millis}. */
    static String await(ThreadGroup group, long millis) throws InterruptedException {
        long end = System.nanoTime() + millis * 1_000_000;
        while (true) {
            Thread[] live = new Thread[group.activeCount() + 16];
            int n = group.enumerate(live, true);
            if (n == 0) { return null; }
            for (int i = 0; i < n; i++) {
                long ms = (end - System.nanoTime()) / 1_000_000;
                if (ms > 0) { live[i].join(ms); }
                if (live[i].isAlive()) { return live[i].getName(); }
            }
        }
    }

    static void pin(Path file, List<String> lines, String what, Map<String, List<String>> detail) throws IOException {
        String text = String.join("\n", lines) + "\n";
        if (update) {
            Files.writeString(file, text, StandardCharsets.UTF_8);
            out.add("wrote " + file.getFileName() + " (" + lines.size() + " lines)");
            return;
        }
        String pinned = Files.exists(file) ? Files.readString(file, StandardCharsets.UTF_8) : "";
        List<String> want = pinned.lines().toList();
        if (want.equals(lines)) {
            out.add("ok   " + what + " equal expected/" + file.getFileName() + " (" + lines.size() + " lines)");
            return;
        }
        fails++;
        out.add("FAIL " + what + " differ from expected/" + file.getFileName() + " (- pinned, + now):");
        for (String l : want) { if (!lines.contains(l)) { out.add("  - " + l); } }
        for (String l : lines) {
            if (!want.contains(l)) {
                out.add("  + " + l);
                out.addAll(detail.getOrDefault(l, List.of()));
            }
        }
    }

    /**
     * tools/plants.txt: blocks of
     * <pre>
     * == id file checks:GROUP[,GROUP] what the broken version does
     * &lt;&lt;&lt;
     * old text (exactly once in the file)
     * ===
     * new text
     * &gt;&gt;&gt;
     * </pre>
     */
    static List<Plant> plants(Path file) throws IOException {
        List<Plant> ps = new ArrayList<>();
        List<String> lines = Files.readAllLines(file, StandardCharsets.UTF_8);
        for (int i = 0; i < lines.size(); i++) {
            String l = lines.get(i);
            if (!l.startsWith("== ")) { continue; }
            String[] h = l.substring(3).split(" ", 4);
            if (!h[2].startsWith("checks:")) { throw new IllegalArgumentException("plants.txt: no checks: in " + l); }
            StringBuilder old = new StringBuilder(), neu = new StringBuilder();
            int k = i + 1;
            if (!lines.get(k).equals("<<<")) { throw new IllegalArgumentException("plants.txt: no <<< after " + l); }
            for (k++; !lines.get(k).equals("==="); k++) { old.append(lines.get(k)).append('\n'); }
            for (k++; !lines.get(k).equals(">>>"); k++) { neu.append(lines.get(k)).append('\n'); }
            ps.add(new Plant(h[0], h[1], chop(old), chop(neu), List.of(h[2].substring(7).split(",")), h.length > 3 ? h[3] : ""));
            i = k;
        }
        return ps;
    }

    /** A block's lines without the newline after the last one: the text is exact, up to the end of its last line. */
    static String chop(StringBuilder b) {
        return b.length() > 0 && b.charAt(b.length() - 1) == '\n' ? b.substring(0, b.length() - 1) : b.toString();
    }

    /** Every plant applied to its file (each old text exactly once), the files compiled once against the install. */
    static Path compile(List<Plant> plants) throws Exception {
        Map<String, String> texts = new LinkedHashMap<>();
        boolean ok = true;
        for (Plant p : plants) {
            if (p.file().equals("-")) { continue; } // switched inside another plant's text
            String text = texts.computeIfAbsent(p.file(), f -> {
                try { return Files.readString(root.resolve(f), StandardCharsets.UTF_8); }
                catch (IOException e) { throw new java.io.UncheckedIOException(e); }
            });
            int at = text.indexOf(p.old());
            if (at < 0 || text.indexOf(p.old(), at + 1) >= 0) {
                fails++;
                ok = false;
                out.add("FAIL plant " + p.id() + ": its old text is " + (at < 0 ? "not in " : "more than once in ") + p.file() + " (the source moved: re-plant)");
                continue;
            }
            texts.put(p.file(), text.substring(0, at) + p.neu() + text.substring(at + p.old().length()));
        }
        if (!ok) { return null; }
        if (plantedFrom != null && sameTexts(texts, plantedFrom.resolve("planted-src")) && Files.isRegularFile(plantedFrom.resolve("planted.ok"))) {
            out.add("ok   the planted copy compiles (" + plants.size() + " plants in " + texts.size() + " files)");
            return plantedFrom.resolve("planted");
        }
        Path src = Files.createDirectories(scratch.resolve("planted-src"));
        Path cls = Files.createDirectories(scratch.resolve("planted"));
        List<String> files = new ArrayList<>();
        for (var e : texts.entrySet()) {
            Path f = src.resolve(e.getKey().replace('/', '_'));
            f = Files.createDirectories(f).resolve(Path.of(e.getKey()).getFileName());
            Files.writeString(f, e.getValue(), StandardCharsets.UTF_8);
            files.add(f.toString());
        }
        StringBuilder cp = new StringBuilder(System.getProperty("java.class.path"));
        JavaCompiler javac = ToolProvider.getSystemJavaCompiler();
        List<String> opts = new ArrayList<>(List.of("-d", cls.toString(), "-cp", cp.toString(), "-proc:none", "-nowarn", "-g",
                "-implicit:none", "-encoding", "UTF-8", "-Xlint:none", "--release", "21"));
        opts.addAll(files);
        StringWriter err = new StringWriter();
        int rc = javac.run(null, null, new java.io.PrintStream(new java.io.OutputStream() {
            @Override public void write(int b) { err.write(b); }
        }), opts.toArray(new String[0]));
        if (rc != 0) {
            fails++;
            out.add("FAIL the planted copy does not compile:");
            err.toString().lines().limit(40).forEach(x -> out.add("  " + x));
            return null;
        }
        Files.writeString(scratch.resolve("planted.ok"), "", StandardCharsets.UTF_8); // for a later run's --planted (M12-S3a)
        out.add("ok   the planted copy compiles (" + plants.size() + " plants in " + texts.size() + " files)");
        return cls;
    }

    /** The planted texts are exactly the files under {@code src} (the layout {@link #compile} writes), byte for byte. */
    static boolean sameTexts(Map<String, String> texts, Path src) throws IOException {
        if (!Files.isDirectory(src)) { return false; }
        for (var e : texts.entrySet()) {
            Path f = src.resolve(e.getKey().replace('/', '_')).resolve(Path.of(e.getKey()).getFileName());
            if (!Files.isRegularFile(f) || !java.util.Arrays.equals(Files.readAllBytes(f), e.getValue().getBytes(StandardCharsets.UTF_8))) { return false; }
        }
        try (var s = Files.walk(src)) { return s.filter(Files::isRegularFile).count() == texts.size(); }
    }
}
