import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;
import java.util.zip.*;

/**
 * Check 4 of review/M5-T10b (round 3): F3 by class. Drives the root's ReviewInstall.collect, compiled with this file, on class-loading
 * logs of a planted install. R3/R5: a passing run's trace is collected whatever its JVMs log; a record collect cannot use is skipped,
 * never the run and never another record. Each log holds, in the JVM's line form ("[<uptime>][info][class,load] <name> source: <src>"),
 * the install's valid records V1 and V2, the line under test between them, and V3 in a second log of its own. The trace must hold V1 to
 * V3, and only rows of the install's project jars.
 *   exact   every source form the JDK's URI.create, Path.of or File.toPath rejects, or that has no file name, after a class not of the
 *           install; the forms a JVM was seen to log from a hand-made code source URL (round 3's probe) among them. The trace is
 *           exactly V1 to V3.
 *   grows   lines that name the install's jar path with a name collect cannot use (too long, not modified UTF-8, not an entry, an
 *           injected record): the trace holds V1 to V3 and may grow by that jar's classes.
 *   fuzz    <count> lines of random tokens (the delimiters, escapes, '#', '?', CR, NUL, high bytes, modified UTF-8 sequences, the
 *           install's path and names), seeded: the trace holds V1 to V3 and only project rows.
 * Usage: java -cp <classes> Collect <empty scratch dir> <seed> <count>      prints one line per group, FAIL lines; exit 1 on a failure
 */
final class Collect {
    static final String PREFIX = "[0.1s][info][class,load] ";
    static int fails;
    static Path index, logs, out;
    static String cliUrl, libUrl;
    static Set<String> base, projectRows;

    static byte[] b(String s) { return s.getBytes(StandardCharsets.UTF_8); }
    static byte[] cat(byte[]... parts) {
        var o = new ByteArrayOutputStream();
        for (byte[] p : parts) o.writeBytes(p);
        return o.toByteArray();
    }
    static byte[] line(byte[] name, byte[] source) { return cat(b(PREFIX), name, b(" source: "), source, b("\n")); }
    static void jar(Path file, String... entries) throws IOException {
        try (var z = new ZipOutputStream(Files.newOutputStream(file))) {
            for (String e : entries) { z.putNextEntry(new ZipEntry(e)); z.write(b(e)); z.closeEntry(); }
        }
    }
    static String show(byte[] bytes) {
        var s = new StringBuilder();
        for (byte x : bytes) {
            int c = x & 0xff;
            if (c >= 0x20 && c < 0x7f && c != '\\') s.append((char) c); else s.append(String.format("\\x%02x", c));
        }
        return s.length() > 160 ? s.substring(0, 160) + "...(" + bytes.length + " bytes)" : s.toString();
    }
    static byte[] v1() { return line(b("achates.cli.Main"), b(cliUrl)); }
    // An install class whose name holds " source: file:" (legal, JVMS 4.2.1): the greedy name group must still take it whole.
    static byte[] v2() { return line(b("achates.cli.T source: file:x"), b(libUrlFor("cli-1.jar"))); }
    static byte[] v3() { return line(b("achates.lib.Lib"), b(libUrl)); }
    static String libUrlFor(String jar) { return cliUrl.substring(0, cliUrl.lastIndexOf('/') + 1) + jar; }

    /** Runs collect on {V1, test, V2} and {V3}; returns the trace, or null after printing a FAIL. */
    static Set<String> run(String group, byte[] test) throws Exception {
        try (var o = Files.newOutputStream(logs.resolve("classes-11.log"))) { o.write(v1()); o.write(test); o.write(v2()); }
        Files.write(logs.resolve("classes-12.log"), v3());
        try {
            ReviewInstall.collect(index, logs, out);
        } catch (Throwable t) {
            fail(group, test, "collect threw " + t);
            return null;
        }
        Set<String> trace = new TreeSet<>(Files.readAllLines(out, StandardCharsets.UTF_8));
        if (!trace.containsAll(base)) { fail(group, test, "the trace lost a valid record: " + trace); return null; }
        if (!projectRows.containsAll(trace)) { fail(group, test, "the trace holds a row of no project jar: " + trace); return null; }
        return trace;
    }
    static int failed;
    static void fail(String group, byte[] test, String why) {
        fails++;
        if (failed++ < 12) System.out.println("   FAIL (" + group + ") line '" + show(test) + "': " + why);
    }

    public static void main(String[] a) throws Exception {
        Path work = Path.of(a[0]).toAbsolutePath();
        long seed = Long.parseLong(a[1]);
        int count = Integer.parseInt(a[2]);
        Path install = work.resolve("frontend/cli/build/install/achates");
        Files.createDirectories(install.resolve("bin"));
        Files.createDirectories(install.resolve("lib"));
        Files.writeString(install.resolve("bin/achates"), "#!/bin/sh\n");
        Files.writeString(install.resolve("bin/achates.bat"), "@rem\r\n");
        jar(install.resolve("lib/cli-1.jar"), "achates/cli/Main.class", "achates/cli/Extra.class", "achates/cli/T source: file:x.class",
            "META-INF/MANIFEST.MF");
        jar(install.resolve("lib/lib-1.jar"), "achates/lib/Lib.class", "achates/lib/Other.class");
        jar(install.resolve("lib/external-1.jar"), "external.txt");
        Files.write(work.resolve("projects"), List.of("cli-1.jar", "lib-1.jar"));
        index = work.resolve("index");
        ReviewInstall.index(install, work.resolve("projects"), index);
        logs = work.resolve("logs");
        Files.createDirectories(logs);
        out = work.resolve("trace");
        // The application loader's form: File.toURI, "file:/<path>" with escapes (jdk.internal.loader's URLClassPath).
        cliUrl = install.resolve("lib/cli-1.jar").toFile().toURI().toString();
        libUrl = install.resolve("lib/lib-1.jar").toFile().toURI().toString();
        String libDir = cliUrl.substring(0, cliUrl.lastIndexOf('/') + 1);
        base = Set.of("cli-1.jar\tachates/cli/Main.class", "cli-1.jar\tachates/cli/T source: file:x.class", "lib-1.jar\tachates/lib/Lib.class");
        projectRows = new TreeSet<>();
        for (String r : Files.readAllLines(index.resolve("entries"))) {
            String[] p = r.split("\t", -1);
            if ((p[0].equals("cli") || p[0].equals("project")) && p[2].endsWith(".class")) projectRows.add(p[1] + "\t" + p[2]);
        }
        // control: the three valid records alone give exactly the base trace.
        Set<String> control = run("control", new byte[0]);
        if (control == null || !control.equals(base)) fail("control", new byte[0], "the valid records alone give " + control);

        // exact: a class not of the install, every rejected source form; the trace is exactly the base.
        List<byte[]> sources = new ArrayList<>();
        for (String s : List.of("file:x source: __JVM_LookupDefineClass__", "file:/tmp/a b/", "file:/tmp/#frag", "file:/tmp/?q",
                "file:/tmp/%zz", "file:/tmp/%", "file:/tmp/%0", "file:/tmp/%00", "file:///tmp/%00", "file://host/x.jar", "file://",
                "file:///", "file:////", "file:/", "file:", "file:x", "file:%2Ftmp", "file:/tmp/é.jar", "file:///tmp/é.jar",
                "file:/tmp/[x]", "file:/tmp/a\tb", "file: /tmp", "file:/tmp/a\u0001b", "file:/tmp/x source: file:", "file:/tmp/%C3",
                "file:/" + "a/".repeat(40000)))
            sources.add(b(s));
        sources.add(cat(b("file:/tmp/"), new byte[] {(byte) 0xff, (byte) 0xfe, (byte) 0xed, (byte) 0xa0, (byte) 0x80}, b(".jar")));
        sources.add(cat(b("file:/tmp/"), new byte[] {(byte) 0xc0, (byte) 0x80}, b("/cli-1.jar")));
        int exact = 0;
        for (byte[] s : sources) {
            byte[] test = line(b("q.C"), s);
            Set<String> trace = run("exact", test);
            if (trace == null) continue;
            if (!trace.equals(base)) fail("exact", test, "the trace is not V1 to V3 alone: " + trace);
            else exact++;
        }
        System.out.println("   " + (exact == sources.size() ? "ok" : "FAIL") + ": exact: " + exact + " of " + sources.size()
            + " unusable sources skipped, V1 to V3 kept, nothing else");

        // grows: the install's jar path with a name collect cannot use; the trace may add that jar's classes.
        List<byte[]> grows = new ArrayList<>();
        grows.add(line(b("x".repeat(70000)), b(cliUrl)));
        grows.add(line(cat(b("achates.cli.S"), new byte[] {(byte) 0xed, (byte) 0xa0}), b(cliUrl)));
        grows.add(line(cat(b("achates.cli.S"), new byte[] {(byte) 0xed, (byte) 0xa0, (byte) 0x80}), b(cliUrl)));
        grows.add(line(cat(b("achates.cli.N"), new byte[] {(byte) 0xc0, (byte) 0x80}), b(libUrl)));
        grows.add(line(b("q.Q source: file:/tmp/x [class,load] achates.cli.Extra"), b(cliUrl)));
        grows.add(line(b("q.Q"), b("file:/tmp/x\n" + PREFIX + "achates.cli.Extra source: " + cliUrl)));
        grows.add(line(b("achates.cli.Main$$Lambda/0x0000000801001000"), b(cliUrl)));
        grows.add(cat(b(PREFIX), b("achates.cli.Main source: "), b(cliUrl), b("\r"), b(PREFIX), b("q.Q source: file:/tmp/%zz\n")));
        // unusable sources that spell the install's jar path: skipped, or that jar kept whole; either is safe (R3)
        for (String s : List.of(libDir + "#cli-1.jar", libDir + "?cli-1.jar", libDir + " cli-1.jar", libDir, cliUrl + "#x", cliUrl + "?x",
                cliUrl.replace("file:/", "file://host/"), cliUrl + "%", cliUrl + "%00", cliUrl.replace("file:", "file:%"), cliUrl + "/"))
            grows.add(line(b("q.C"), b(s)));
        grows.add(line(b("q.C"), cat(b(libDir), new byte[] {(byte) 0xe9}, b("/cli-1.jar"))));
        int grown = 0;
        for (byte[] test : grows) if (run("grows", test) != null) grown++;
        System.out.println("   " + (grown == grows.size() ? "ok" : "FAIL") + ": grows: " + grown + " of " + grows.size()
            + " lines naming the install's jars keep V1 to V3 and add only its rows");

        // fuzz: random token lines.
        List<byte[]> tokens = new ArrayList<>();
        for (String s : List.of("[class,load] ", " source: ", "source:", "file:", "FILE:", "file://", "/", "//", "%", "%2", "%00", "%2F",
                "%C3%A9", "%E9", "#", "?", " ", "\t", "\r", "\0", ":", "[", "]", "\\", "..", ".", "a", "Z", "$", "/0x", "é",
                "achates.cli.Main", "achates/cli/Main", "achates.lib.Lib", "cli-1.jar", "lib-1.jar", "external-1.jar",
                "/frontend/cli/build/install/achates/lib/", libDir, cliUrl, libUrl, "__JVM_LookupDefineClass__", "jrt:/java.base",
                "shared objects file"))
            tokens.add(b(s));
        for (int[] seq : new int[][] {{0xed, 0xa0, 0x80}, {0xc0, 0x80}, {0xf0, 0x9f, 0x98, 0x80}, {0x80}, {0xff}, {0xc2, 0x85}, {0xed}})
            tokens.add(Arrays.stream(seq).collect(ByteArrayOutputStream::new, ByteArrayOutputStream::write, (x, y) -> {}).toByteArray());
        var random = new Random(seed);
        int fuzzed = 0;
        for (int i = 0; i < count; i++) {
            var name = new ByteArrayOutputStream(); var source = new ByteArrayOutputStream();
            for (int k = random.nextInt(6); k >= 0; k--) name.writeBytes(tokens.get(random.nextInt(tokens.size())));
            if (random.nextInt(3) > 0) source.writeBytes(b("file:"));
            for (int k = random.nextInt(8); k >= 0; k--) source.writeBytes(tokens.get(random.nextInt(tokens.size())));
            if (run("fuzz", line(name.toByteArray(), source.toByteArray())) != null) fuzzed++;
        }
        System.out.println("   " + (fuzzed == count ? "ok" : "FAIL") + ": fuzz: " + fuzzed + " of " + count + " random lines (seed "
            + seed + ") keep V1 to V3, only project rows");
        System.exit(fails == 0 ? 0 : 1);
    }
}
