package achates.cli;

import achates.lift.ClassPath;
import achates.own.Manifest;
import achates.own.OwnChecker;
import achates.scan.ScanReport;
import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Opcodes;
import picocli.CommandLine;

/**
 * Reviewer's judge for M6-T2h (docs/reviews/M6-T2h.md): `achates scan`'s units against the class-path index and against
 * `achates extract --closure` + `achates check` over each unit's search path, with the JVM as the oracle of what loads.
 *
 * <p>Each scenario is a class path built here with ASM, the units that docs/scan.md section 2 gives it (the reviewer's reading,
 * written by hand per scenario), and the class the JVM loads that decides p.Base's leaf status. The judge requires, for both
 * scan modes (--entry and --all):
 * <ol>
 *   <li>the report's units are the expected units, by name, each with the number of classes that the product's index
 *       ({@code ClassPath.of(<the unit's search path>).classes()}) gives that search path;
 *   <li>each row of {@code p.Use#get(Lp/Base;)I} has the verdict and reasons that extract + check give over its unit's search
 *       path, and the unit's outside constraints for the entry are the ones that extract's document gives;
 *   <li>a unit the index stops on has a failure and no row, and the other units still have theirs; the command exits 2, with
 *       no stack trace.
 * </ol>
 * Usage: {@code java -cp <these classes>:<install lib>/* achates.cli.Units2h <work dir> [<scenario>...]}. One line per check:
 * {@code ok   <scenario> ...} or {@code FAIL <scenario> ...}; exit 1 when a check fails.
 */
public final class Units2h {
    static final String ENTRY = "p.Use#get(Lp/Base;)I";
    static int fails;
    /** The compiler that every command of the current scenario is given. */
    static String compiler = "javac";

    // ---- class files ----------------------------------------------------------------------------------------------------

    static byte[] cls(String name, String parent, boolean field, int version, int extra) {
        ClassWriter w = new ClassWriter(0);
        w.visit(version, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER | extra, name, null, parent, null);
        if (field) w.visitField(Opcodes.ACC_PUBLIC, "n", "I", null, null).visitEnd();
        var init = w.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "()V", null, null);
        init.visitCode();
        init.visitVarInsn(Opcodes.ALOAD, 0);
        init.visitMethodInsn(Opcodes.INVOKESPECIAL, parent, "<init>", "()V", false);
        init.visitInsn(Opcodes.RETURN);
        init.visitMaxs(1, 1);
        init.visitEnd();
        w.visitEnd();
        return w.toByteArray();
    }

    static byte[] base() {
        return cls("p/Base", "java/lang/Object", true, Opcodes.V21, 0);
    }

    static byte[] sub(String name) {
        return cls(name, "p/Base", false, Opcodes.V21, 0);
    }

    static byte[] use() {
        ClassWriter w = new ClassWriter(0);
        w.visit(Opcodes.V21, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "p/Use", null, "java/lang/Object", null);
        var get = w.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "get", "(Lp/Base;)I", null, null);
        get.visitCode();
        get.visitVarInsn(Opcodes.ALOAD, 0);
        get.visitFieldInsn(Opcodes.GETFIELD, "p/Base", "n", "I");
        get.visitInsn(Opcodes.IRETURN);
        get.visitMaxs(1, 1);
        get.visitEnd();
        w.visitEnd();
        return w.toByteArray();
    }

    /** A genuine module descriptor (JVMS 4.1: ACC_MODULE from 53.0), as javac writes for module-info.java. */
    static byte[] descriptor() {
        ClassWriter w = new ClassWriter(0);
        w.visit(Opcodes.V9, Opcodes.ACC_MODULE, "module-info", null, null, null);
        var m = w.visitModule("review.m", 0, null);
        m.visitRequire("java.base", Opcodes.ACC_MANDATED, null);
        m.visitExport("p", 0);
        m.visitEnd();
        w.visitEnd();
        return w.toByteArray();
    }

    static Path put(Path dir, String rel, byte[] bytes) throws IOException {
        Path f = dir.resolve(rel);
        Files.createDirectories(f.getParent());
        Files.write(f, bytes);
        return dir;
    }

    /** p.Base and p.Use directly under a new directory. */
    static Path baseUse(Path dir) throws IOException {
        put(dir, "p/Base.class", base());
        return put(dir, "p/Use.class", use());
    }

    static Path jar(Path jar, Map<String, byte[]> entries) throws IOException {
        Files.createDirectories(jar.getParent());
        try (ZipOutputStream z = new ZipOutputStream(Files.newOutputStream(jar))) {
            for (Map.Entry<String, byte[]> e : entries.entrySet()) {
                z.putNextEntry(new ZipEntry(e.getKey()));
                z.write(e.getValue());
                z.closeEntry();
            }
        }
        return jar;
    }

    // ---- the oracle and the product ------------------------------------------------------------------------------------

    /** Whether the JVM, on this class path in this order, loads {@code name} as a subclass of the p.Base it loads. */
    static boolean jvmLoadsSub(List<Path> cp, String name) throws Exception {
        URL[] urls = new URL[cp.size()];
        for (int i = 0; i < urls.length; i++) urls[i] = cp.get(i).toUri().toURL();
        try (URLClassLoader l = new URLClassLoader(urls, ClassLoader.getPlatformClassLoader())) {
            Class<?> c = Class.forName(name, false, l);
            return c.getSuperclass() == Class.forName("p.Base", false, l);
        } catch (ClassNotFoundException | LinkageError e) {
            return false;
        }
    }

    record Run(int exit, String out) {}

    static Run cli(String... args) {
        StringWriter o = new StringWriter();
        CommandLine c = Main.commandLine();
        c.setOut(new PrintWriter(o, true));
        c.setErr(new PrintWriter(o, true));
        int exit = c.execute(args);
        return new Run(exit, o.toString());
    }

    static String joined(List<Path> cp) {
        return String.join(":", cp.stream().map(Path::toString).toList());
    }

    /** extract --closure + check over this search path: the entry's verdict and reasons, or "exit n". */
    record Extracted(String verdict, List<ScanReport.Reason> reasons, List<ScanReport.Outside> outside) {}

    static Extracted extract(Path work, String unit, List<Path> search) throws Exception {
        Path ir = work.resolve("ir.json");
        Files.deleteIfExists(ir);
        Run r = cli("extract", "--classpath", joined(search), "--compiler", compiler, "--closure", "--entry", ENTRY, "--out", ir.toString());
        if (r.exit() != 0) return new Extracted("exit " + r.exit(), List.of(), List.of());
        byte[] bytes = Files.readAllBytes(ir);
        var checked = OwnChecker.check(bytes);
        Manifest.Entry e = checked.manifest().methods().stream().filter(x -> x.id().equals(ENTRY)).findFirst().orElseThrow();
        List<ScanReport.Reason> reasons = e instanceof Manifest.Rejected rj
                ? rj.reasons().stream().map(x -> new ScanReport.Reason(x.code(), x.detail(), x.at(), x.line())).toList() : List.of();
        List<ScanReport.Outside> outside = ClosedWorldAnalysis.outside(unit, achates.ir.IrReader.read(bytes), checked, Set.of(ENTRY)).stream()
                .filter(o -> o.id().equals(ENTRY)).toList();
        return new Extracted(e instanceof Manifest.Accepted ? ScanReport.ACCEPTED : ScanReport.REJECTED, reasons, outside);
    }

    record Scanned(Run run, ScanReport report) {}

    static Scanned scan(Path work, List<Path> cp, boolean all) throws Exception {
        Path json = work.resolve(all ? "scan-all.json" : "scan-entry.json");
        Files.deleteIfExists(json);
        Run r = all ? cli("scan", "--classpath", joined(cp), "--compiler", compiler, "--all", "--json", json.toString())
                : cli("scan", "--classpath", joined(cp), "--compiler", compiler, "--entry", ENTRY, "--json", json.toString());
        return new Scanned(r, Files.exists(json) ? ScanReport.read(Files.readAllBytes(json)) : null);
    }

    // ---- the judge ------------------------------------------------------------------------------------------------------

    /**
     * A unit as docs/scan.md section 2 gives it: its name, its search path, and what the text says the scan does with it.
     * {@code SCAN}: the unit's entry has the outcome that extract + check give over its search path, a verdict or, where extract
     * stops, no row and a failure of the unit. {@code INDEX}: the index stops on the search path, so the unit stops ("unit
     * stopped: cannot read the class-path index", no class counted). {@code NONE}: the unit has no verdict (a failure of the
     * unit, no row). Extract over the search path of an INDEX or NONE unit stops, or the scenario is wrong.
     */
    enum Kind { SCAN, INDEX, NONE }

    record Want(String name, List<Path> search, Kind kind) {}

    static void ok(String s) {
        System.out.println("ok   " + s);
    }

    static void fail(String s) {
        System.out.println("FAIL " + s);
        fails++;
    }

    /** The number of classes the product's index lists for this search path; -1 when the index stops on it. */
    static int indexSize(List<Path> search) {
        try {
            return ClassPath.of(search).classes().size();
        } catch (IOException | RuntimeException e) {
            return -1;
        }
    }

    /**
     * Whether a report's unit name names the expected unit: the same text, or one directory by its real path (S1: a name must
     * name the root's directory, as written below the element or as its real path; a lexical fold across a link names another).
     */
    static boolean sameUnit(String got, String want) {
        if (got.equals(want)) return true;
        try {
            Path g = Path.of(got), w = Path.of(want);
            return Files.isDirectory(g) && Files.isDirectory(w) && g.toRealPath().equals(w.toRealPath());
        } catch (IOException | RuntimeException e) {
            return false;
        }
    }

    static boolean indexHas(List<Path> search, String name) {
        try {
            return ClassPath.of(search).classes().contains(name);
        } catch (IOException | RuntimeException e) {
            return false;
        }
    }

    static void judge(String id, Path work, List<Path> cp, List<Want> want, String oracleName, boolean oracleLoads) throws Exception {
        Files.createDirectories(work);
        String w0 = work.toString();
        boolean loads = jvmLoadsSub(cp, oracleName);
        if (loads != oracleLoads) {
            fail(id + ": the JVM on " + joined(cp).replace(w0, "") + (loads ? " loads " : " does not load ") + oracleName + " as a subclass of p.Base (the scenario is wrong)");
            return;
        }
        String jvm = "the JVM on the class path " + (loads ? "loads " : "does not load ") + oracleName + (loads ? " as a subclass of p.Base" : "");
        // extract + check over each unit's search path: the outcome the unit's entry must have
        Map<String, Extracted> byUnit = new LinkedHashMap<>();
        boolean stops = false;
        for (Want w : want) {
            int idx = indexSize(w.search());
            if (w.kind() != Kind.SCAN || idx < 0 || indexHas(w.search(), "p.Use")) {
                Extracted x = extract(work, w.name(), w.search());
                if (w.kind() != Kind.SCAN && !x.verdict().startsWith("exit ")) {
                    fail(id + ": extract over " + joined(w.search()).replace(w0, "") + " gives " + x.verdict() + ", not a stop (the scenario is wrong)");
                    return;
                }
                byUnit.put(w.name(), x);
                stops |= x.verdict().startsWith("exit ");
            }
        }
        for (boolean all : List.of(false, true)) {
            String mode = all ? "--all" : "--entry";
            Scanned s = scan(work, cp, all);
            List<String> problems = new ArrayList<>();
            int exit = s.run().exit();
            if (stops ? exit != 2 : (all ? exit != 0 && exit != 2 : exit != 0)) {
                problems.add("exit " + exit + " (want " + (stops ? "2" : all ? "0 or 2" : "0") + ")");
            }
            if (s.run().out().contains("\tat ")) {
                problems.add("a stack trace: " + s.run().out().lines().limit(2).toList());
            }
            List<String> outcomes = new ArrayList<>();
            if (s.report() == null) {
                problems.add("no report");
            } else {
                List<String> gotUnits = s.report().units().stream()
                        .map(u -> want.stream().map(Want::name).filter(n -> sameUnit(u.name(), n)).findFirst().orElse(u.name()) + "=" + u.classes()).sorted().toList();
                List<String> wantUnits = want.stream().sorted(java.util.Comparator.comparing(Want::name))
                        .map(w -> w.name() + "=" + (w.kind() == Kind.INDEX ? 0 : Math.max(0, indexSize(w.search())))).sorted().toList();
                if (!gotUnits.equals(wantUnits)) problems.add("units " + gotUnits + ", want " + wantUnits + " (name=classes, the index's count)");
                for (Want w : want) {
                    List<ScanReport.Row> rows = s.report().rows().stream().filter(r -> sameUnit(r.unit(), w.name()) && r.id().equals(ENTRY)).toList();
                    Extracted x = byUnit.get(w.name());
                    if (x == null) continue;
                    String shown = w.name().replace(w0, "");
                    if (w.kind() != Kind.SCAN || x.verdict().startsWith("exit ")) {
                        String stop = w.kind() == Kind.INDEX ? "unit stopped: cannot read the class-path index" : "";
                        if (!rows.isEmpty()) problems.add(shown + ": a row (" + rows.get(0).verdict() + ") where extract over its search path gives " + x.verdict());
                        if (s.report().failures().stream().noneMatch(f -> sameUnit(f.unit(), w.name()) && f.message().startsWith(stop))) {
                            problems.add(shown + ": no failure" + (stop.isEmpty() ? "" : " '" + stop + "'") + ": " + s.report().failures());
                        }
                        outcomes.add(shown + " no verdict (extract " + x.verdict() + ")");
                        continue;
                    }
                    if (rows.size() != 1) {
                        problems.add(rows.size() + " rows of the entry in " + shown + " (extract + check over " + joined(w.search()) + ": " + x.verdict() + ")");
                        continue;
                    }
                    ScanReport.Row row = rows.get(0);
                    if (!row.verdict().equals(x.verdict())) {
                        problems.add(shown + ": scan " + row.verdict() + ", extract + check over " + joined(w.search()) + " " + x.verdict());
                    } else if (!row.reasons().equals(x.reasons())) {
                        problems.add(shown + ": reasons " + row.reasons() + " vs " + x.reasons());
                    }
                    List<ScanReport.Outside> out = s.report().outside().stream().filter(o -> sameUnit(o.unit(), w.name()) && o.id().equals(ENTRY))
                            .map(o -> new ScanReport.Outside(w.name(), o.id(), o.leafClasses(), o.chaTargets())).toList();
                    if (!out.equals(x.outside())) problems.add(shown + ": outside " + out + " vs extract's " + x.outside());
                    outcomes.add(shown + " " + row.verdict());
                }
                // every row of the entry is in a unit of the text
                for (ScanReport.Row r : s.report().rows()) {
                    if (r.id().equals(ENTRY) && want.stream().noneMatch(w -> sameUnit(r.unit(), w.name()))) {
                        problems.add("a row in " + r.unit() + ": " + r.verdict() + (r.verdict().equals(ScanReport.ACCEPTED) ? " with leaf classes "
                                + s.report().outside().stream().filter(o -> o.unit().equals(r.unit()) && o.id().equals(ENTRY)).flatMap(o -> o.leafClasses().stream()).toList() : ""));
                    }
                }
            }
            if (problems.isEmpty()) {
                ok(id + " " + mode + ": " + jvm + "; units " + want.stream().map(w -> w.name().replace(w0, "")).toList() + "; the entry: " + outcomes
                        + ", as extract + check over each unit's search path");
            } else {
                fail(id + " " + mode + ": " + jvm + "; " + String.join("; ", problems).replace(w0, ""));
            }
        }
    }

    // ---- scenarios ------------------------------------------------------------------------------------------------------

    static Want unit(List<Path> search) {
        return new Want(joined(search), search, Kind.SCAN);
    }

    static Want stopped(List<Path> search) {
        return new Want(joined(search), search, Kind.INDEX);
    }

    static Want noVerdict(List<Path> search) {
        return new Want(joined(search), search, Kind.NONE);
    }

    static final Map<String, Scenario> SCENARIOS = new LinkedHashMap<>();

    interface Scenario {
        void run(Path work) throws Exception;
    }

    static {
        // C0: control. Two directories, the subclass in the second: one plain unit, rejected as extract rejects.
        SCENARIOS.put("C0", w -> {
            Path a = baseUse(w.resolve("a")), b = put(w.resolve("b"), "p/Sub.class", sub("p/Sub"));
            judge("C0", w, List.of(a, b), List.of(unit(List.of(a, b))), "p.Sub", true);
        });
        // D1-D3: a genuine module descriptor below a directory's top. A descriptor declares no class (ir-spec 2.6), so it has no
        // root (scan.md 2: "the root of a class is its file's path minus the path of the name the class declares") and the
        // directory stays a plain one, searched with the other plain elements.
        SCENARIOS.put("D1", w -> {
            Path a = put(baseUse(w.resolve("a")), "META-INF/versions/9/module-info.class", descriptor());
            Path b = put(w.resolve("b"), "p/Sub.class", sub("p/Sub"));
            judge("D1", w, List.of(a, b), List.of(unit(List.of(a, b))), "p.Sub", true);
        });
        SCENARIOS.put("D2", w -> {
            Path a = put(baseUse(w.resolve("a")), "m/module-info.class", descriptor());
            Path lib = jar(w.resolve("lib.jar"), Map.of("p/Sub.class", sub("p/Sub")));
            judge("D2", w, List.of(a, lib), List.of(unit(List.of(a, lib))), "p.Sub", true);
        });
        SCENARIOS.put("D3", w -> {
            Path lib = jar(w.resolve("lib.jar"), Map.of("p/Sub.class", sub("p/Sub")));
            Path a = put(baseUse(w.resolve("a")), "META-INF/versions/11/module-info.class", descriptor());
            judge("D3", w, List.of(lib, a), List.of(unit(List.of(lib, a))), "p.Sub", true);
        });
        // D4: control: the descriptor at the directory's top, as javac writes it.
        SCENARIOS.put("D4", w -> {
            Path a = put(baseUse(w.resolve("a")), "module-info.class", descriptor());
            Path b = put(w.resolve("b"), "p/Sub.class", sub("p/Sub"));
            judge("D4", w, List.of(a, b), List.of(unit(List.of(a, b))), "p.Sub", true);
        });
        // P1-P3: the request's three plants, each alone on its class path; P4-P7 more names the index reads as classes.
        SCENARIOS.put("P1", w -> {
            Path a = put(baseUse(w.resolve("a")), "p/module-info.class", sub("p/module-info"));
            judge("P1", w, List.of(a), List.of(unit(List.of(a))), "p.module-info", true);
        });
        SCENARIOS.put("P2", w -> {
            Path j = jar(w.resolve("a.jar"), Map.of("p/Base.class", base(), "p/Use.class", use(), "p/module-info.class", sub("p/module-info")));
            judge("P2", w, List.of(j), List.of(unit(List.of(j))), "p.module-info", true);
        });
        SCENARIOS.put("P3", w -> {
            Path j = jar(w.resolve("a.jar"), Map.of("p/Base.class", base(), "p/Use.class", use(), "META-INF/x/Sub.class", sub("META-INF/x/Sub")));
            judge("P3", w, List.of(j), List.of(unit(List.of(j))), "META-INF.x.Sub", true);
        });
        SCENARIOS.put("P4", w -> {
            // A jar without a Multi-Release manifest is read flat by the JVM: META-INF/versions/21/p/Sub is a class of that name.
            Path j = jar(w.resolve("a.jar"), Map.of("p/Base.class", base(), "p/Use.class", use(),
                    "META-INF/versions/21/p/Sub.class", sub("META-INF/versions/21/p/Sub")));
            judge("P4", w, List.of(j), List.of(unit(List.of(j))), "META-INF.versions.21.p.Sub", true);
        });
        SCENARIOS.put("P5", w -> {
            // ACC_MODULE below 53.0 is no descriptor (JVMS 4.1): a class called p/module-info that HotSpot loads.
            Path a = put(baseUse(w.resolve("a")), "p/module-info.class", cls("p/module-info", "p/Base", false, Opcodes.V1_8, Opcodes.ACC_MODULE));
            judge("P5", w, List.of(a), List.of(unit(List.of(a))), "p.module-info", true);
        });
        SCENARIOS.put("P6", w -> {
            // The plants in a second element behind the first: the plain unit searches both.
            Path a = baseUse(w.resolve("a"));
            Path j = jar(w.resolve("b.jar"), Map.of("META-INF/x/Sub.class", sub("META-INF/x/Sub")));
            judge("P6", w, List.of(a, j), List.of(unit(List.of(a, j))), "META-INF.x.Sub", true);
        });
        SCENARIOS.put("P7", w -> {
            // ACC_MODULE at 53.0 on p/module-info: no class (HotSpot refuses it), so p.Base is a leaf, as extract says.
            Path a = put(baseUse(w.resolve("a")), "p/module-info.class", cls("p/module-info", "p/Base", false, Opcodes.V9, Opcodes.ACC_MODULE));
            judge("P7", w, List.of(a), List.of(unit(List.of(a))), "p.module-info", false);
        });
        // L1-L3: directory links. The index follows them (ClassPath.of: Files.walk with FOLLOW_LINKS), and so must the unit.
        SCENARIOS.put("L1", w -> {
            // A linked package directory: the JVM loads q.Sub through the link.
            Path out = put(w.resolve("outside"), "q/Sub.class", sub("q/Sub"));
            Path a = baseUse(w.resolve("a"));
            Files.createSymbolicLink(a.resolve("q"), out.resolve("q"));
            judge("L1", w, List.of(a), List.of(unit(List.of(a))), "q.Sub", true);
        });
        SCENARIOS.put("L2", w -> {
            // A link loop in one build root: the index stops on it, so that unit stops; the other root is scanned.
            Path build = w.resolve("build");
            Path good = baseUse(build.resolve("good")), bad = baseUse(build.resolve("bad"));
            Files.createSymbolicLink(bad.resolve("p/loop"), bad.resolve("p"));
            judge("L2", w, List.of(build), List.of(unit(List.of(good)), stopped(List.of(bad))), "p.Sub", false);
        });
        SCENARIOS.put("L3", w -> {
            // A link loop in a second class path element: the JVM loads from both; the index stops the plain unit.
            Path a = baseUse(w.resolve("a"));
            Path b = put(w.resolve("b"), "p/Sub.class", sub("p/Sub"));
            Files.createSymbolicLink(b.resolve("loop"), b);
            judge("L3", w, List.of(a, b), List.of(stopped(List.of(a, b))), "p.Sub", true);
        });
    }

    static {
        // N1: a build directory whose roots nest (build/x and build/x/y). Each root searches only itself, and the index of
        // build/x names y/q/Sub.class y.q.Sub, a class file that declares q.Sub: extract over build/x stops, and so does that unit.
        SCENARIOS.put("N1", w -> {
            Path build = w.resolve("build");
            Path x = baseUse(build.resolve("x"));
            Path y = put(x.resolve("y"), "q/Sub.class", sub("q/Sub"));
            judge("N1", w, List.of(build), List.of(noVerdict(List.of(x)), unit(List.of(y))), "q.Sub", false);
        });
        // R1: root selection by design: a directory whose classes are all rooted one level down is a build directory, its root
        // a unit that searches itself alone, apart from the plain unit of the other element (p.Base a leaf there, as extract over
        // that root says, under closed_world). The JVM on a:b loads no p.Base at all (it is at a/classes/p/Base.class).
        SCENARIOS.put("R1", w -> {
            Path a = w.resolve("a");
            Path classes = baseUse(a.resolve("classes"));
            Path b = put(w.resolve("b"), "p/Sub.class", sub("p/Sub"));
            judge("R1", w, List.of(a, b), List.of(unit(List.of(classes)), unit(List.of(b))), "p.Sub", false);
        });
        // R2: an unreadable class-file header below a plain directory's top roots nothing new: the plain unit holds it, and the
        // unit has no verdict (CF3), as extract over the same path stops.
        SCENARIOS.put("R2", w -> {
            Path a = put(baseUse(w.resolve("a")), "x/Bad.class", new byte[]{(byte) 0xca, (byte) 0xfe, (byte) 0xba, (byte) 0xbe, 0, 0, 0, 65, 0});
            Path b = put(w.resolve("b"), "p/Sub.class", sub("p/Sub"));
            judge("R2", w, List.of(a, b), List.of(noVerdict(List.of(a, b))), "p.Sub", true);
        });
        // K1: a kotlinc unit searches the pinned Kotlin standard library too (scan.md 2), whose classes are searched, not
        // counted: the unit's classes are the index's over the directory and the library, as extract's over the same path.
        SCENARIOS.put("K1", w -> {
            compiler = "kotlinc";
            try {
                Path a = put(baseUse(w.resolve("a")), "META-INF/x/Sub.class", sub("META-INF/x/Sub"));
                List<Path> search = List.of(a, achates.fixture.Compilers.kotlinStdlib());
                judge("K1", w, List.of(a), List.of(new Want(joined(List.of(a)), search, Kind.SCAN)), "META-INF.x.Sub", true);
            } finally {
                compiler = "javac";
            }
        });
        // P8: a class name that holds a backslash, in a directory (M4-T2a S26: HotSpot loads p\Sub).
        SCENARIOS.put("P8", w -> {
            Path a = put(baseUse(w.resolve("a")), "p\\Sub.class", sub("p\\Sub"));
            judge("P8", w, List.of(a), List.of(unit(List.of(a))), "p\\Sub", true);
        });
    }

    // ---- round 2 ---------------------------------------------------------------------------------------------------------

    interface Check {
        void run() throws Exception;
    }

    /**
     * Runs a scenario's judge with these paths at mode 000, then restores them. A user who still reads them (root) cannot
     * build the scenario: its two lines say so and pass, so the count of lines stays the same.
     */
    static void unreadable(String id, List<Path> paths, Check judge) throws Exception {
        for (Path p : paths) Files.setPosixFilePermissions(p, Set.of());
        try {
            if (paths.stream().anyMatch(Files::isReadable)) {
                ok(id + " --entry: not built: this user reads a path of mode 000");
                ok(id + " --all: not built: this user reads a path of mode 000");
                return;
            }
            judge.run();
        } finally {
            for (Path p : paths) {
                Files.setPosixFilePermissions(p, java.nio.file.attribute.PosixFilePermissions.fromString(Files.isDirectory(p) ? "rwx------" : "rw-------"));
            }
        }
    }

    static {
        // U1-U3: a directory that cannot be read. The index stops on it (ClassPath.of: Files.walk; ir-spec 2.6, "a file that is
        // not a readable directory or zip stops"); scan.md 2: "a class path that the index stops on stops the unit", "Other units
        // continue"; scan.md 6: exit 2 when "the report is written and some class could not be analysed". So the unit that holds
        // the directory stops, the other units are scanned, and the command exits 2 with its report.
        SCENARIOS.put("U1", w -> {
            // An unreadable directory in one build root.
            Path build = w.resolve("build");
            Path good = baseUse(build.resolve("good")), bad = baseUse(build.resolve("bad"));
            Path locked = Files.createDirectories(bad.resolve("p/locked"));
            unreadable("U1", List.of(locked), () -> judge("U1", w, List.of(build), List.of(unit(List.of(good)), stopped(List.of(bad))), "p.Sub", false));
        });
        SCENARIOS.put("U2", w -> {
            // An unreadable directory in the second element of the plain unit: that unit stops, with its report.
            Path a = baseUse(w.resolve("a"));
            Path b = put(w.resolve("b"), "p/Sub.class", sub("p/Sub"));
            Path locked = Files.createDirectories(b.resolve("q"));
            unreadable("U2", List.of(locked), () -> judge("U2", w, List.of(a, b), List.of(stopped(List.of(a, b))), "p.Sub", true));
        });
        SCENARIOS.put("U3", w -> {
            // A link in one build root to an unreadable directory outside the class path (main did not follow it).
            Path build = w.resolve("build");
            Path good = baseUse(build.resolve("good")), bad = baseUse(build.resolve("bad"));
            Path locked = Files.createDirectories(w.resolve("locked"));
            Files.createSymbolicLink(bad.resolve("p/ext"), locked);
            unreadable("U3", List.of(locked), () -> judge("U3", w, List.of(build), List.of(unit(List.of(good)), stopped(List.of(bad))), "p.Sub", false));
        });
        // S1: a build directory written through a link and "..": the element s/link/.. is the directory real/build, whose root
        // real/build/r1 holds p.Sub beside p.Base and p.Use. The root of a class is its file's path minus the path of the name it
        // declares (scan.md 2): s/link/../r1, the directory real/build/r1, never s/r1, a lexical fold of that path, which is no
        // part of the class path (here a directory with p.Base and p.Use alone). Extract over s/link/../r1 rejects the entry.
        SCENARIOS.put("S1", w -> {
            Path r1 = put(baseUse(w.resolve("real/build/r1")), "p/Sub.class", sub("p/Sub"));
            baseUse(w.resolve("s/r1"));
            Files.createSymbolicLink(w.resolve("s/link"), r1);
            Path element = w.resolve("s/link/..");
            judge("S1", w, List.of(element), List.of(unit(List.of(element.resolve("r1")))), "p.Sub", false);
        });
    }

    public static void main(String[] args) throws Exception {
        Path work = Path.of(args[0]).toAbsolutePath();
        List<String> pick = args.length > 1 ? List.of(args).subList(1, args.length) : List.copyOf(SCENARIOS.keySet());
        for (String id : pick) {
            Path w = work.resolve(id);
            try {
                SCENARIOS.get(id).run(w);
            } catch (Exception | Error e) {
                fail(id + ": the judge threw " + e);
            }
        }
        System.out.println(fails == 0 ? "sum  all " + pick.size() + " scenarios ok" : "sum  " + fails + " failure(s)");
        System.exit(fails == 0 ? 0 : 1);
    }
}
