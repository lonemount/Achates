package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.emit.Emitted;
import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.attribute.FileTime;
import java.util.ArrayList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import picocli.CommandLine;

/** {@code achates lean}: the package it writes, its exit codes, and that the package builds against {@code lean/}. */
@Tag("fast")
class LeanCommandTest {
    @TempDir Path tmp;

    private record Result(int exit, String out, String err) {}

    private static Result run(String... args) {
        StringWriter out = new StringWriter();
        StringWriter err = new StringWriter();
        CommandLine cl = Main.commandLine();
        cl.setOut(new PrintWriter(out, true));
        cl.setErr(new PrintWriter(err, true));
        int exit = cl.execute(args);
        return new Result(exit, out.toString(), err.toString());
    }

    private static Path leanDir() {
        return Path.of(System.getProperty("achates.lean.dir"));
    }

    private static final String SOURCE =
            "public class A {\n"
                    + "  public static int add(int a, int b) { return a + b; }\n"
                    + "  public static long q(long a, long b) { return a / b; }\n"
                    + "  public static double d(double a) { return a * 2.0; }\n"
                    + "}\n";

    /** Compiles {@code pkg.A} (the default package for an empty {@code pkg}) and extracts its methods to {@code ir.json}. */
    private Path ir(String pkg) throws IOException {
        return ir(pkg, SOURCE);
    }

    private Path ir(String pkg, String source) throws IOException {
        Path src = tmp.resolve("src" + (pkg.isEmpty() ? "" : "/" + pkg) + "/A.java");
        Files.createDirectories(src.getParent());
        Files.writeString(src, (pkg.isEmpty() ? "" : "package " + pkg + ";\n") + source);
        Path classes = tmp.resolve("classes-" + pkg);
        Files.createDirectories(classes);
        assertEquals(0, javax.tools.ToolProvider.getSystemJavaCompiler().run(null, null, null, "-g", "--release", "21", "-d", classes.toString(), src.toString()));
        String cls = (pkg.isEmpty() ? "" : pkg + ".") + "A";
        Path json = tmp.resolve("ir-" + pkg + ".json");
        Result r = run("extract", "--compiler", "javac", "--classpath", classes.toString(), "--entry", cls + "#add(II)I", "--entry", cls + "#q(JJ)J", "--entry", cls + "#d(D)D", "--out", json.toString());
        assertEquals(0, r.exit(), r.err());
        return json;
    }

    /** The manifest of {@code ir}, written by {@code achates check} beside it (`<name>.manifest.json`). */
    private Path manifest(Path ir) {
        Path m = ir.resolveSibling(ir.getFileName() + ".manifest.json");
        Result r = run("check", ir.toString(), "--out", m.toString());
        assertEquals(0, r.exit(), r.err());
        return m;
    }

    /** {@code achates lean} with the manifest of {@code ir} (when it has one: an invalid or unreadable document has none, and the path stays missing). */
    private Result lean(Path ir, Path out, String... more) {
        Path m = ir.resolveSibling(ir.getFileName() + ".manifest.json");
        if (!Files.exists(m) && Files.isRegularFile(ir) && run("check", ir.toString(), "--out", m.toString()).exit() != 0) {
            m = tmp.resolve("no-manifest.json");
        }
        return leanWith(ir, m, out, more);
    }

    private Result leanWith(Path ir, Path manifest, Path out, String... more) {
        String[] args = new String[more.length + 7];
        args[0] = "lean";
        args[1] = ir.toString();
        args[2] = "--manifest";
        args[3] = manifest.toString();
        args[4] = "--out";
        args[5] = out.toString();
        args[6] = "--lean-dir=" + leanDir();
        System.arraycopy(more, 0, args, 7, more.length);
        return run(args);
    }

    /** The files that a run writes for {@code ir}: the modules that the emitter writes for it, and the package files around them. */
    private static List<String> written(Path ir) throws Exception {
        List<String> files = new ArrayList<>(EmittedPackage.modules(EmittedPackage.of(ir)));
        files.addAll(List.of("lakefile.toml", "lean-toolchain"));
        return files;
    }

    @Test
    void writesTheModulesOfTheEmissionAndThePackageFilesAndSaysWhatItDid() throws Exception {
        Path ir = ir("p");
        Result r = lean(ir, tmp.resolve("out"));
        assertEquals(0, r.exit(), r.err());
        Emitted emitted = EmittedPackage.of(ir);
        List<String> modules = EmittedPackage.modules(emitted);
        assertTrue(modules.containsAll(List.of("Ir.lean", "Tv.lean")), "the package holds the term and the semantics products: " + modules);
        for (String f : written(ir)) {
            assertTrue(Files.isRegularFile(tmp.resolve("out").resolve(f)), f);
            if (modules.contains(f)) {
                assertEquals(emitted.files().get(f), Files.readString(tmp.resolve("out").resolve(f)), f);
            }
        }
        assertTrue(r.out().contains("2 method(s) modeled, 1 not emitted"), r.out());
        assertTrue(r.out().contains("names this document (ir_sha256 "), r.out());
        assertTrue(r.out().contains("not emitted p.A#d(D)D: [FLOAT]"), r.out());
        String funs = Files.readString(tmp.resolve("out/Funs.lean"));
        assertTrue(funs.contains("def p.A.add"), funs);
        assertFalse(funs.contains("def p.A.d "), "the refused method has no function");
        assertEquals(Files.readString(leanDir().resolve("lean-toolchain")), Files.readString(tmp.resolve("out/lean-toolchain")));
        String lakefile = Files.readString(tmp.resolve("out/lakefile.toml"));
        assertTrue(lakefile.contains("path = \"" + leanDir().toRealPath() + "\""), lakefile);
        // the library's roots are the modules the emitter wrote, in its order, without Main (the executable's root)
        String roots = modules.stream().filter(f -> !f.equals("Main.lean")).map(f -> "\"" + f.replace(".lean", "") + "\"").collect(java.util.stream.Collectors.joining(", "));
        assertTrue(lakefile.contains("roots = [" + roots + "]") && lakefile.contains("root = \"Main\""), lakefile);
        assertTrue(lakefile.contains("leanOptions = { autoImplicit = false, compiler.reuse = false }\n"), lakefile);
        assertTrue(lakefile.contains("moreLeancArgs = [\"-fno-inline-functions\"]\n"), lakefile);
    }

    @Test
    void twoRunsWriteTheSameBytesAndTheSecondTouchesNothing() throws Exception {
        Path ir = ir("p");
        assertEquals(0, lean(ir, tmp.resolve("a")).exit());
        Path funs = tmp.resolve("a/Funs.lean");
        Files.setLastModifiedTime(funs, FileTime.fromMillis(1_000_000_000L));
        assertEquals(0, lean(ir, tmp.resolve("a")).exit());
        assertEquals(1_000_000_000L, Files.getLastModifiedTime(funs).toMillis(), "an unchanged file is not written again");
        assertEquals(0, lean(ir, tmp.resolve("b")).exit());
        for (String f : written(ir)) {
            assertEquals(Files.readString(tmp.resolve("a").resolve(f)), Files.readString(tmp.resolve("b").resolve(f)), f);
        }
    }

    @Test
    void noManifestIsAUsageErrorAndNothingIsWritten() throws IOException {
        Path ir = ir("p");
        Result r = run("lean", ir.toString(), "--out", tmp.resolve("out").toString(), "--lean-dir=" + leanDir());
        assertEquals(2, r.exit());
        assertTrue(r.err().contains("Missing required option") && r.err().contains("--manifest"), r.err());
        assertFalse(Files.exists(tmp.resolve("out")));
    }

    /** The package's lakefile names the Lean directory, so a real path that is not plain ASCII, or holds a quote or a backslash, stops the command first (M8-T5s). */
    @Test
    void aLeanDirWhoseRealPathIsNotPlainAsciiIsAUsageErrorAndNothingIsWritten() throws IOException {
        Path ir = ir("p");
        Path manifest = manifest(ir);
        for (String bad : List.of("q\"uote", "back\\slash", "tab\tstop")) {
            Path lean = Files.createDirectories(tmp.resolve(bad).resolve("lean"));
            Files.writeString(lean.resolve("lean-toolchain"), Files.readString(leanDir().resolve("lean-toolchain")));
            Path out = tmp.resolve("out-" + Math.abs(bad.hashCode()));
            Result r = run("lean", ir.toString(), "--manifest", manifest.toString(), "--out", out.toString(), "--lean-dir=" + lean);
            assertEquals(2, r.exit(), bad + ": " + r.out());
            assertTrue(r.err().startsWith("achates lean: --lean-dir: ") && r.err().contains("printable ASCII"), r.err());
            assertFalse(Files.exists(out), bad + ": nothing is written");
        }
    }

    @Test
    void preservesEarlierGeneratedAndUserTemplatesWhenAnotherDocumentIsWritten() throws Exception {
        Path earlier = ir("earlier", SOURCE.replace("a + b", "Integer.sum(a, b)"));
        Path later = ir("later", SOURCE.replace("a + b", "Math.absExact(a) + b"));
        Path out = tmp.resolve("out");
        assertEquals(0, lean(earlier, out).exit());
        Path template = out.resolve("JdkExternal_Template.lean");
        String generated = Files.readString(template);
        assertTrue(generated.contains("java.lang.Integer#sum"), generated);
        Path fresh = tmp.resolve("fresh");
        assertEquals(0, lean(later, fresh).exit());
        assertTrue(Files.readString(fresh.resolve("JdkExternal_Template.lean")).contains("java.lang.Math#absExact"));
        assertFalse(generated.equals(Files.readString(fresh.resolve("JdkExternal_Template.lean"))));
        for (String existing : List.of(generated, "-- user declaration: λ\ndef userModel : Nat := 42\n")) {
            Files.writeString(template, existing);
            Files.setLastModifiedTime(template, FileTime.fromMillis(1_000_000_000L));
            Result r = lean(later, out);
            assertEquals(0, r.exit(), r.err());
            assertEquals(existing, Files.readString(template));
            assertEquals(1_000_000_000L, Files.getLastModifiedTime(template).toMillis());
            for (String file : written(later)) {
                assertEquals(Files.readString(fresh.resolve(file)), Files.readString(out.resolve(file)), file);
            }
        }
    }

    @Test
    void aManifestOfAnotherDocumentIsRefusedByItsDigest() throws IOException {
        Path ir = ir("p");
        Path other = ir("q");
        Result r = leanWith(ir, manifest(other), tmp.resolve("out"));
        assertEquals(2, r.exit(), r.out());
        assertTrue(r.err().contains("written for another document") && r.err().contains("ir_sha256"), r.err());
        assertTrue(r.err().contains("nothing is emitted"), r.err());
        assertFalse(Files.exists(tmp.resolve("out")), "nothing is written");
    }

    /** The file with a line break and an indent after every structural character outside a string: the same document in other bytes (ir-spec section 9 accepts any whitespace). */
    private static String reindented(String json) {
        StringBuilder sb = new StringBuilder();
        boolean inString = false;
        for (int i = 0; i < json.length(); i++) {
            char c = json.charAt(i);
            sb.append(c);
            if (inString) {
                if (c == '\\') sb.append(json.charAt(++i));
                else if (c == '"') inString = false;
            } else if (c == '"') {
                inString = true;
            } else if (c == '{' || c == '[' || c == ',') {
                sb.append("\n ");
            } else if (c == ':') {
                sb.append(' ');
            }
        }
        return sb.append('\n').toString();
    }

    /** The review's F2: a valid file that is not the canonical bytes keeps the manifest's {@code ir_sha256}, the file's SHA-256, in {@code Ir.sha256}. */
    @Test
    void irSha256IsTheDigestOfTheBytesReadAndTheManifestsForAFileNotInCanonicalBytes() throws Exception {
        Path ir = ir("p");
        String canonical = Files.readString(ir);
        String spaced = reindented(canonical);
        assertTrue(!spaced.equals(canonical), "the test file is not the canonical bytes");
        Files.writeString(ir, spaced);
        String digest = Manifests.sha256(Files.readAllBytes(ir));
        assertTrue(!digest.equals(Manifests.sha256(canonical.getBytes(StandardCharsets.UTF_8))), "another file, another digest");
        Path m = manifest(ir);
        Matcher named = Pattern.compile("\"ir_sha256\": \"([0-9a-f]{64})\"").matcher(Files.readString(m));
        assertTrue(named.find(), Files.readString(m));
        assertEquals(digest, named.group(1), "the manifest names the bytes of the file");
        Result r = leanWith(ir, m, tmp.resolve("out"));
        assertEquals(0, r.exit(), r.err());
        assertTrue(r.out().contains("(ir_sha256 " + digest + ")"), r.out());
        String irLean = Files.readString(tmp.resolve("out/Ir.lean"));
        assertTrue(irLean.contains("\ndef sha256 : _root_.String := \"" + digest + "\"\n"), "Ir.sha256 is the digest of the file as read: " + irLean.substring(Math.max(0, irLean.length() - 200)));
        // the document is the same one: the rest of the package is the canonical file's
        Path same = tmp.resolve("same");
        Path plain = tmp.resolve("canonical.json");
        Files.writeString(plain, canonical);
        assertEquals(0, lean(plain, same).exit());
        for (String f : written(plain)) {
            if (!f.equals("Ir.lean")) {
                assertEquals(Files.readString(same.resolve(f)), Files.readString(tmp.resolve("out").resolve(f)), f);
            }
        }
    }

    @Test
    void aDocumentEditedAfterItsManifestIsRefused() throws IOException {
        Path ir = ir("p");
        Path m = manifest(ir);
        // the same document with one more space: another file, the same methods
        Files.writeString(ir, Files.readString(ir) + " ");
        Result r = leanWith(ir, m, tmp.resolve("out"));
        assertEquals(2, r.exit(), r.out());
        assertTrue(r.err().contains("written for another document"), r.err());
        assertFalse(Files.exists(tmp.resolve("out")));
    }

    @Test
    void aTextThatIsNotAManifestIsRefused() throws IOException {
        Path ir = ir("p");
        Path m = tmp.resolve("m.json");
        for (String text : List.of("not json", "[]", "{}", "{\"schema\":\"achates-manifest/9\",\"ir_sha256\":\"0\",\"methods\":[]}",
                "{\"schema\":\"achates-manifest/0.1\",\"methods\":[]}")) {
            Files.writeString(m, text);
            Result r = leanWith(ir, m, tmp.resolve("out"));
            assertEquals(2, r.exit(), text + ": " + r.out());
            assertTrue(r.err().contains("not a manifest"), text + ": " + r.err());
        }
        assertFalse(Files.exists(tmp.resolve("out")));
    }

    @Test
    void aManifestThatDoesNotListTheMethodsOfTheDocumentIsRefused() throws IOException {
        Path ir = ir("p");
        Path m = manifest(ir);
        String text = Files.readString(m);
        Files.writeString(m, text.replace("\"id\": \"p.A#add(II)I\"", "\"id\": \"p.A#sub(II)I\""));
        Result r = leanWith(ir, m, tmp.resolve("out"));
        assertEquals(2, r.exit(), r.out());
        assertTrue(r.err().contains("does not list the methods of the document"), r.err());
        assertFalse(Files.exists(tmp.resolve("out")));
    }

    @Test
    void anAcceptedEntryWhoseLeanNameIsNotTheEmittersIsRefusedAndNothingIsWritten() throws IOException {
        Path ir = ir("p");
        Path m = manifest(ir);
        String text = Files.readString(m);
        assertTrue(text.contains("\"lean\": \"p.A.add\""), text);
        Path wrong = tmp.resolve("wrong.json");
        Files.writeString(wrong, text.replace("\"lean\": \"p.A.add\"", "\"lean\": \"p.A.add_\""));
        Result r = leanWith(ir, wrong, tmp.resolve("out"));
        assertEquals(2, r.exit(), r.out());
        assertTrue(r.err().contains("p.A#add(II)I") && r.err().contains("p.A.add_") && r.err().contains("p.A.add"), r.err());
        assertFalse(Files.exists(tmp.resolve("out")));
    }

    @Test
    void anEntryWhoseVerdictIsNotTheCheckersIsRefusedAndNothingIsWritten() throws IOException {
        Path ir = ir("p");
        Path m = manifest(ir);
        String text = Files.readString(m);
        assertTrue(text.contains("\"status\": \"ACCEPTED\""), text);
        // The first accepted entry is `add`: the same manifest with its verdict turned into a refusal, and with a reason that the checker never gives.
        Path edited = tmp.resolve("verdict.json");
        Files.writeString(edited, text.replaceFirst("\"status\": \"ACCEPTED\"", "\"status\": \"REJECTED\""));
        Result r = leanWith(ir, edited, tmp.resolve("out"));
        assertEquals(2, r.exit(), r.out());
        assertTrue(r.err().contains("differs from the checker's") && r.err().contains("\"status\"") && r.err().contains("nothing is emitted"), r.err());
        assertFalse(Files.exists(tmp.resolve("out")));
    }

    @Test
    void anEntryWithAnotherAssumptionListIsRefusedAndNothingIsWritten() throws IOException {
        Path ir = ir("p");
        Path m = manifest(ir);
        String text = Files.readString(m);
        Matcher assumes = Pattern.compile("\"assumes\": \\[[^\\]]*\\]").matcher(text);
        assertTrue(assumes.find(), text);
        Path edited = tmp.resolve("assumes.json");
        Files.writeString(edited, text.substring(0, assumes.start()) + "\"assumes\": [\"no-such-word\"]" + text.substring(assumes.end()));
        Result r = leanWith(ir, edited, tmp.resolve("out"));
        assertEquals(2, r.exit(), r.out());
        assertTrue(r.err().contains("differs from the checker's") && r.err().contains("\"assumes\"") && r.err().contains("no-such-word"), r.err());
        assertFalse(Files.exists(tmp.resolve("out")));
    }

    @Test
    void theManifestTheCheckerWroteIsAcceptedAsItIs() throws IOException {
        Path ir = ir("p");
        Result r = leanWith(ir, manifest(ir), tmp.resolve("out"));
        assertEquals(0, r.exit(), r.err());
    }

    @Test
    void anAcceptedEntryWithNoLeanMemberIsRefusedAndNothingIsWritten() throws IOException {
        Path ir = ir("p");
        Path m = manifest(ir);
        Path none = tmp.resolve("none.json");
        Files.writeString(none, Files.readString(m).replaceFirst("(?m)^\\s*\"lean\": \"p.A.add\",\\n", ""));
        assertFalse(Files.readString(none).contains("\"p.A.add\""));
        Result r = leanWith(ir, none, tmp.resolve("out"));
        assertEquals(2, r.exit(), r.out());
        assertTrue(r.err().contains("no lean member"), r.err());
        assertFalse(Files.exists(tmp.resolve("out")));
    }

    @Test
    void anUnreadableManifestIsExitTwo() throws IOException {
        Result r = leanWith(ir("p"), tmp.resolve("nowhere.json"), tmp.resolve("out"));
        assertEquals(2, r.exit());
        assertTrue(r.err().contains("cannot read"), r.err());
    }

    @Test
    void splitFilesIsRefusedAsTheEmitterRefusesIt() throws IOException {
        Result r = lean(ir("p"), tmp.resolve("out"), "--split-files");
        assertEquals(2, r.exit());
        assertTrue(r.err().contains("--split-files comes with M2"), r.err());
        assertFalse(Files.exists(tmp.resolve("out")), "nothing is written");
    }

    @Test
    void anInvalidDocumentIsExitOneWithEveryErrorAndNothingWritten() throws IOException {
        Path bad = tmp.resolve("bad.json");
        Files.writeString(bad, "{\"version\":\"achates-ir/9\"}");
        Result r = lean(bad, tmp.resolve("out"));
        assertEquals(1, r.exit());
        assertTrue(r.err().contains("bad.json") && r.err().contains("nothing is emitted"), r.err());
        assertFalse(Files.exists(tmp.resolve("out")));
    }

    @Test
    void anUnreadableDocumentIsExitTwo() {
        Result r = lean(tmp.resolve("nowhere.json"), tmp.resolve("out"));
        assertEquals(2, r.exit());
        assertTrue(r.err().contains("cannot read"), r.err());
    }

    @Test
    void aMissingLeanLibraryIsExitTwo() throws IOException {
        Path ir = ir("p");
        Result r = run("lean", ir.toString(), "--manifest", manifest(ir).toString(), "--out", tmp.resolve("out").toString(), "--lean-dir", tmp.resolve("nowhere").toString());
        assertEquals(2, r.exit());
        assertTrue(r.err().contains("no Lean library at"), r.err());
    }

    @Test
    void aNameThatNamingRefusesStopsAtTheCheckerAndNothingIsWritten() throws IOException {
        // a class whose first component is `registry` would meet the registry the emitter writes (docs/naming.md, "Names"); the checker, which names the
        // accepted methods in its manifest (docs/ownership.md section 8), refuses the document before the emitter is reached
        Path ir = ir("registry");
        Result c = run("check", ir.toString(), "--out", tmp.resolve("m.json").toString());
        assertEquals(2, c.exit(), c.out());
        assertTrue(c.err().startsWith("achates check: "), c.err());
        assertFalse(Files.exists(tmp.resolve("m.json")), "no manifest");
        Result r = lean(ir, tmp.resolve("out"));
        assertEquals(2, r.exit(), r.out());
        assertFalse(Files.exists(tmp.resolve("out")), "nothing is written");
    }

    @Test
    void thePackageBuildsWithNoWarningAndTheExecutableListsItsRegistry() throws IOException, InterruptedException {
        Path out = tmp.resolve("out");
        assertEquals(0, lean(ir("p"), out).exit());
        Process build = new ProcessBuilder(achates.verify.LakeRoute.command(achates.verify.LakeRoute.rootOf(leanDir()), out, "build")).redirectErrorStream(true).start();
        String log = new String(build.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        assertEquals(0, build.waitFor(), log);
        assertFalse(log.contains("warning") || log.contains("error") || log.contains("PANIC"), log);
        Process list = new ProcessBuilder(out.resolve(".lake/build/bin/main").toString(), "--list").start();
        String ids = new String(list.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        assertEquals(0, list.waitFor());
        assertEquals("p.A#add(II)I\np.A#q(JJ)J\n", ids);
    }
}
