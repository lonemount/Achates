package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import achates.fixture.*;
import achates.ir.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import picocli.CommandLine;

/** DP2–DP4: real scratch documents, and failures injected strictly within the extraction unit. */
@Tag("fast")
class DocumentFixtureTest {
    @TempDir Path root;
    static final String METHOD = """
        {"id":"document.D#f()I","compiler":"javac","params":[],
         "ret":{"type":"I","nullable":false,"unsigned":false},"locals":[],
         "body":[{"k":"return","value":{"k":"const","type":"I","value":"1"},"line":1}]}
        """;
    static final String DOC = "{\"schema\":\"achates-ir/0.1\",\"methods\":[" + METHOD + "]}";
    static final String HEADER = "// achates-fixture\n// source: ir-document\n// feature: D\n// compilers: document\n// milestone: M6\n// method: f\n// verdict: ACCEPT\n";

    private Path fixture(String name, String body, boolean accepts) throws IOException {
        Path file = root.resolve("tests/fixtures/java/document/" + name + ".ir");
        Files.createDirectories(file.getParent());
        Files.writeString(file, (accepts ? HEADER : HEADER.replace("verdict: ACCEPT", "verdict: REJECT\n// reason: STATIC_ARRAY_WRITE")) + body);
        Files.writeString(root.resolve("STATUS.md"), "**Milestone:** M6\n");
        Files.createDirectories(root.resolve("lean"));
        Files.writeString(root.resolve("lean/lean-toolchain"), "leanprover/lean4:v4.0.0\n");
        return file;
    }
    private FixtureSet set() { return FixtureSet.load(root, List.of()); }
    private Path built() { return root.resolve("build/fixtures"); }
    private void build() {
        assertEquals(List.of(), set().errors());
        assertEquals(List.of(), FixtureBuild.buildDocuments(set(), 6, built(), null, DocumentInput::index).errors());
    }

    @Test void buildChecksDf2AndDoesNotUseACompiler() throws Exception {
        fixture("D", DOC, true); build();
        assertArrayEquals(DOC.getBytes(java.nio.charset.StandardCharsets.UTF_8), Files.readAllBytes(built().resolve("document/java/document/D/" + DocumentFixture.COPY)));
        assertEquals("lifted\tdocument.D#f()I\n", Files.readString(built().resolve("document/java/document/D/" + DocumentFixture.INDEX)));
        fixture("D", document(METHOD, METHOD.replace("#f()I", "#gø()I"), METHOD.replace("#f()I", "#z!()I")), true);
        build(); // unselected IDs use IR 2.2, not the header selector's narrower ASCII name grammar
        assertTrue(extract(DocumentInput::read).errors().isEmpty());
        fixture("D", "\r\n" + DOC + "\r\n", true); build();
        assertArrayEquals(bytes("\r\n" + DOC + "\r\n"), Files.readAllBytes(built().resolve("document/java/document/D/" + DocumentFixture.COPY)));
        assertTrue(extract(DocumentInput::read).errors().isEmpty());
        for (String bad : List.of("{", DOC.replace("achates-ir/0.1", "unknown"), DOC.replace("\"locals\":[]", "\"locals\":[],\"extra\":true"),
                DOC.replace("\"methods\":", "\"classes\":[],\"methods\":"), DOC.replace("javac", "ecj"), DOC.replace("javac", "kotlinc"),
                DOC.replace("document.D", "elsewhere.D"), DOC.replace("#f()I", "#_x()I"),
                DOC.replace("\"k\":\"return\"", "\"k\":\"throw\""),
                DOC.replace("\"k\":\"const\",\"type\":\"I\",\"value\":\"1\"", "\"k\":\"call\",\"target\":\"document.D#f()I\",\"args\":[]"))) {
            fixture("D", bad, true);
            assertFalse(FixtureBuild.buildDocuments(set(), 6, built(), null, DocumentInput::index).errors().isEmpty(), bad);
        }
        fixture("D", DOC, true);
        Files.writeString(root.resolve("tests/fixtures/java/document/D.ir"), HEADER.replace("method: f", "method: missing") + DOC);
        assertTrue(FixtureBuild.buildDocuments(set(), 6, built(), null, DocumentInput::index).errors().stream().anyMatch(e -> e.rule().equals("no-method")));
    }

    @Test void unitFailuresAreDecidedAndIoIsFatal() throws Exception {
        fixture("D", DOC, true); build();
        var found = extract(DocumentInput::read);
        assertTrue(found.errors().isEmpty(), found.errors().toString());
        assertEquals(1, found.documents().size()); assertEquals(1, found.manifests().size()); assertTrue(found.lean().isEmpty());
        DocumentInput.Reader drops = bytes -> {
            return IrReader.read(new String(bytes, java.nio.charset.StandardCharsets.UTF_8).replace(",\"line\":1", "").getBytes(java.nio.charset.StandardCharsets.UTF_8));
        };
        assertRule("document-mismatch", drops);
        assertRule("manifest-failed", bytes -> { throw new IrException(List.of()); });
        assertRule("manifest-failed", bytes -> { throw new achates.own.OwnException("Limits: array path"); });
        assertRule("internal-error", bytes -> { throw new IllegalStateException("unit seam"); });
        assertRule("internal-failure", bytes -> { throw achates.own.OwnException.internal("unit seam", new IllegalStateException("root")); });
        assertThrows(IllegalStateException.class, () -> extract(bytes -> { throw new IOException("disk"); }));
        assertThrows(IllegalStateException.class, () -> extract(bytes -> { throw new IllegalStateException("wrapped", new IOException("disk")); }));
        assertThrows(IllegalStateException.class, () -> extract(bytes -> { throw achates.own.OwnException.internal("wrapped", new IOException("disk")); }));
    }

    private GoldenIr.Extraction extract(DocumentInput.Reader reader) {
        return GoldenIr.extract(set(), 6, built(), Rewrites.NONE, (ExtractionMemo) null, reader);
    }
    private void assertRule(String rule, DocumentInput.Reader reader) {
        var found = extract(reader);
        assertEquals(rule, found.errors().getFirst().rule());
        assertTrue(found.documents().isEmpty());
        assertEquals(rule.startsWith("internal-") ? "error" : "fail", PartFailures.status(found.errors().getFirst()));
    }

    @Test void everyDocumentPathClassAndBothBuildFilesMoveTheMemoKey() throws Exception {
        fixture("A", DOC, true); build();
        var cache = new achates.verify.MemoCache(root.resolve("memo"));
        String identity = ExtractionMemo.identity(List.of(), "jdk");
        var memo = new ExtractionMemo(cache, identity, "jdk");
        Path directory = built().resolve("document/java/document/A");
        String content = ExtractionMemo.classPathHash(List.of(directory));
        String key = memo.unitKey("fixture", "document", content, List.of("document.D#f()I")).hex();
        for (Class<?> changed : ExtractionMemo.OWN_CLASSES) {
            Class<?> isolated = new ResourcePlant(changed.getName()).loadClass(ExtractionMemo.class.getName());
            var identityMethod = isolated.getDeclaredMethod("identity", List.class, String.class);
            identityMethod.setAccessible(true);
            String altered = (String) identityMethod.invoke(null, List.of(), "jdk");
            assertNotEquals(key, new ExtractionMemo(cache, altered, "jdk").unitKey("fixture", "document", content, List.of("document.D#f()I")).hex(), changed.getName());
        }
        for (String file : List.of(DocumentFixture.COPY, DocumentFixture.INDEX)) {
            Path path = directory.resolve(file); byte[] original = Files.readAllBytes(path);
            Files.writeString(path, Files.readString(path) + "\n");
            assertNotEquals(key, memo.unitKey("fixture", "document", ExtractionMemo.classPathHash(List.of(directory)), List.of("document.D#f()I")).hex(), file);
            Files.write(path, original);
        }
        var first = GoldenIr.extract(set(), 6, built(), Rewrites.NONE, memo);
        assertTrue(first.errors().isEmpty());
        var again = GoldenIr.extract(set(), 6, built(), Rewrites.NONE, memo, bytes -> { fail("memo hit must not read again"); return null; });
        assertArrayEquals(first.documents().values().iterator().next(), again.documents().values().iterator().next());
        assertTrue(memo.hits() > 0);
    }

    /** Change one resource byte, as a rebuilt class would, without modifying the loaded implementation. */
    static final class ResourcePlant extends ClassLoader {
        private final String target;
        ResourcePlant(String name) { super(DocumentFixtureTest.class.getClassLoader()); target = name.replace('.', '/') + ".class"; }
        @Override protected Class<?> loadClass(String name, boolean resolve) throws ClassNotFoundException {
            if (!name.startsWith("achates.cli.")) return super.loadClass(name, resolve);
            synchronized (getClassLoadingLock(name)) {
                Class<?> found = findLoadedClass(name);
                if (found == null) try (var in = getParent().getResourceAsStream(name.replace('.', '/') + ".class")) {
                    if (in == null) throw new ClassNotFoundException(name);
                    byte[] bytes = in.readAllBytes(); found = defineClass(name, bytes, 0, bytes.length);
                } catch (IOException e) { throw new ClassNotFoundException(name, e); }
                if (resolve) resolveClass(found);
                return found;
            }
        }
        @Override public java.io.InputStream getResourceAsStream(String name) {
            var in = getParent().getResourceAsStream(name);
            if (!name.equals(target) || in == null) return in;
            try (in) { byte[] bytes = in.readAllBytes(); return new java.io.ByteArrayInputStream(java.util.Arrays.copyOf(bytes, bytes.length + 1)); }
            catch (IOException e) { throw new java.io.UncheckedIOException(e); }
        }
    }

    @Test void forbiddenConstructsAreValidIrButNeverDocumentFixtureInputs() throws Exception {
        String callValue = METHOD.replace("\"locals\":[]", "\"locals\":[{\"name\":\"t\",\"type\":\"I\"}]")
            .replace("\"body\":[", "\"body\":[{\"k\":\"assign\",\"local\":\"t\",\"value\":{\"k\":\"call\",\"target\":\"document.D#f()I\",\"args\":[]}},");
        String helper = "{\"id\":\"document.D#g()V\",\"compiler\":\"javac\",\"params\":[],\"ret\":{\"type\":\"V\",\"nullable\":false,\"unsigned\":false},\"locals\":[],\"body\":[{\"k\":\"return\"}]}";
        String callStatement = METHOD.replace("\"body\":[", "\"body\":[{\"k\":\"call\",\"target\":\"document.D#g()V\",\"args\":[]},");
        String thrown = METHOD.replace("{\"k\":\"return\",\"value\":{\"k\":\"const\",\"type\":\"I\",\"value\":\"1\"},\"line\":1}", "{\"k\":\"throw\",\"class\":\"java.lang.IllegalStateException\"}");
        for (String document : List.of(document(callValue), document(callStatement, helper), document(thrown),
                DOC.replace("\"methods\":", "\"classes\":[{\"name\":\"document.D\",\"kind\":\"final\",\"super\":\"java.lang.Object\",\"fields\":[]}],\"methods\":")
                    .replace("#f()I", "#f(Ldocument/D;)I").replace("\"params\":[]", "\"params\":[{\"name\":\"a\",\"type\":\"Ldocument/D;\",\"nullable\":false,\"unsigned\":false}]"),
                DOC.replace("javac", "ecj"), DOC.replace("javac", "kotlinc"))) {
            IrReader.read(bytes(document)); // it is this kind's clause that must reject, not the validator
            fixture("D", document, true);
            var report = FixtureBuild.buildDocuments(set(), 6, built(), null, DocumentInput::index);
            assertTrue(report.errors().stream().anyMatch(e -> e.rule().equals("document")), document);
        }
        String marker = DOC.replace("\"params\":[]", "\"params\":[{\"name\":\"marker\",\"type\":\"I\",\"nullable\":false,\"unsigned\":false,\"kind\":\"marker\"}]").replace("#f()I", "#f(I)I");
        fixture("D", marker, true);
        assertFalse(FixtureBuild.buildDocuments(set(), 6, built(), null, DocumentInput::index).errors().isEmpty());
    }

    @Test void validatorFamiliesAndAllMethodNamingFailuresStayBuildErrors() throws Exception {
        String staticLoad = "{\"k\":\"assign\",\"local\":\"a\",\"value\":{\"k\":\"load\",\"place\":{\"k\":\"static\",\"class\":\"document.T\",\"name\":\"F\",\"type\":\"[I\"}}}";
        String reader = METHOD.replace("\"locals\":[]", "\"locals\":[{\"name\":\"a\",\"type\":\"[I\"}]").replace("\"body\":[", "\"body\":[" + staticLoad + ",");
        String constant = "{\"class\":\"document.T\",\"name\":\"F\",\"type\":\"[I\",\"root\":0,\"arrays\":[{\"id\":0,\"type\":\"[I\",\"elements\":[\"1\"]}]}";
        String withConstant = document(reader).replaceFirst("}$", ",\"constants\":[" + constant + "]}");
        assertDoesNotThrow(() -> DocumentInput.read(bytes(withConstant)));
        var cases = new java.util.LinkedHashMap<String,String>();
        cases.put("V-SYN-1", "{");
        cases.put("V-SYN-2", DOC.replace("\"locals\":[]", "\"locals\":[],\"bogus\":1"));
        cases.put("V-CST-3", withConstant.replace("\"root\":0", "\"root\":9"));
        cases.put("V-STATIC-1", document(reader));
        cases.put("V-NN-1", DOC.replace("\"params\":[]", "\"params\":[{\"name\":\"a\",\"type\":\"[I\",\"nullable\":false,\"unsigned\":false}]")
            .replace("#f()I", "#f([I)I").replace("{\"k\":\"const\",\"type\":\"I\",\"value\":\"1\"}", "{\"k\":\"alen\",\"array\":{\"k\":\"local\",\"name\":\"a\"}}"));
        for (var entry : cases.entrySet()) {
            IrException error = assertThrows(IrException.class, () -> IrReader.read(bytes(entry.getValue())));
            assertTrue(error.errors().stream().anyMatch(e -> e.rule().equals(entry.getKey())), error.getMessage());
            fixture("D", entry.getValue(), true);
            assertFalse(FixtureBuild.buildDocuments(set(), 6, built(), null, DocumentInput::index).errors().isEmpty());
        }
        String refused = "{\"id\":\"document.D#_y()I\",\"compiler\":\"javac\",\"refused\":[{\"code\":\"STATIC_ARRAY_WRITE\",\"at\":0}]}";
        String intOverload = METHOD.replace("#f()I", "#f(I)I").replace("\"params\":[]", "\"params\":[{\"name\":\"x\",\"type\":\"I\",\"nullable\":false,\"unsigned\":false}]");
        String longOverload = intOverload.replace("#f(I)I", "#f(J)J").replace("\"type\":\"I\"", "\"type\":\"J\"");
        for (String document : List.of(DOC.replace("#f()I", "#_x()I"), document(refused), document(intOverload, longOverload, METHOD.replace("#f()I", "#f_I_I()I")))) {
            IrReader.read(bytes(document));
            fixture("D", document, true);
            assertTrue(FixtureBuild.buildDocuments(set(), 6, built(), null, DocumentInput::index).errors().stream().anyMatch(e -> e.rule().equals("document")), document);
        }
        fixture("D", document(METHOD, METHOD.replace("#f()I", "#f(I)I").replace("\"params\":[]", "\"params\":[{\"name\":\"x\",\"type\":\"I\",\"nullable\":false,\"unsigned\":false}]")), true);
        assertTrue(FixtureBuild.buildDocuments(set(), 6, built(), null, DocumentInput::index).errors().stream().anyMatch(e -> e.rule().equals("ambiguous-selector")));
    }

    private static byte[] bytes(String text) { return text.getBytes(java.nio.charset.StandardCharsets.UTF_8); }
    private static String document(String... methods) { return "{\"schema\":\"achates-ir/0.1\",\"methods\":[" + String.join(",", methods) + "]}"; }

    @Test void realDocumentReaderOverPlantedIrReaderRefusesOnlyInsideTheUnit() throws Exception {
        fixture("D", DOC, true); build(); // only the control builds the copy and method index
        Path repo = Path.of(System.getProperty("achates.lean.dir")).getParent();
        String source = Files.readString(repo.resolve("frontend/ir/src/main/java/achates/ir/IrReader.java"));
        var paths = new java.util.LinkedHashSet<String>(List.of(System.getProperty("java.class.path").split(java.io.File.pathSeparator)));
        for (ClassLoader loader = getClass().getClassLoader(); loader != null; loader = loader.getParent()) {
            if (loader instanceof java.net.URLClassLoader urls)
                for (var url : urls.getURLs()) if (url.getProtocol().equals("file")) paths.add(Path.of(url.toURI()).toString());
        }
        String cp = String.join(java.io.File.pathSeparator, paths);
        String[][] plants = {
            {"compiler", "Ir.Compiler compiler = Ir.Compiler.valueOf(str(o, \"compiler\"));",
                "Ir.Compiler compiler = Ir.Compiler.ecj;", "every method's compiler is javac"},
            {"package", "String id = str(o, \"id\");",
                "String id = str(o, \"id\").replace(\"document.\", \"document.sub.\");", "every class belongs to package document"},
            {"id-no-class", "String id = str(o, \"id\");",
                "String id = str(o, \"id\").substring(str(o, \"id\").indexOf('#') + 1);", "every class belongs to package document"},
            {"document-null", "return document((Obj) root);",
                "return null;", "every class belongs to package document"}
        };
        for (String[] plant : plants) {
            assertEquals(1, source.split(java.util.regex.Pattern.quote(plant[1]), -1).length - 1, plant[0]);
            Path dir = root.resolve(plant[0]);
            Path planted = dir.resolve("src/achates/ir/IrReader.java");
            Files.createDirectories(planted.getParent());
            Files.writeString(planted, source.replace(plant[1], plant[2]));
            Path classes = Files.createDirectories(dir.resolve("classes"));
            var diagnostics = new java.io.ByteArrayOutputStream();
            assertEquals(0, javax.tools.ToolProvider.getSystemJavaCompiler().run(null, diagnostics, diagnostics,
                "--release", "21", "-proc:none", "-cp", cp, "-d", classes.toString(), planted.toString()), diagnostics.toString());
            Process process = new ProcessBuilder(Path.of(System.getProperty("java.home"), "bin", "java").toString(),
                "-XX:ActiveProcessorCount=1", "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC", "-cp",
                classes + java.io.File.pathSeparator + cp, ReaderRefusalProbe.class.getName(), root.toString(), plant[0], plant[3])
                .redirectErrorStream(true).start();
            String output = new String(process.getInputStream().readAllBytes(), java.nio.charset.StandardCharsets.UTF_8);
            assertEquals(0, process.waitFor(), plant[0] + ": " + output);
        }
    }

    /** A fresh JVM loads a planted IrReader below the unchanged, real DF2 reader. */
    public static final class ReaderRefusalProbe {
        public static void main(String[] args) throws Exception {
            var test = new DocumentFixtureTest();
            test.root = Path.of(args[0]);
            String name = args[1], message = args[2];
            var callers = new ArrayList<List<StackTraceElement>>();
            DocumentInput.Reader reader = input -> {
                callers.add(List.of(Thread.currentThread().getStackTrace()));
                return DocumentInput.read(input);
            };
            var errors = new ArrayList<FixtureError>();
            assertTrue(FixtureList.json(test.set(), 6, test.built(), errors).contains("document.D#f()I"));
            assertTrue(errors.isEmpty(), errors.toString());
            assertTrue(callers.isEmpty());
            test.assertRule("manifest-failed", reader);
            var dump = new FixturesCommand.Dump(); dump.documentReader = reader;
            var dumped = test.run(new CommandLine(dump), "--root", test.root.toString(), "--generated", "0",
                "--out", test.root.resolve(name + "-dump").toString(), "--cache", test.root.resolve(name + "-dump-cache").toString());
            assertEquals(0, dumped.exit, dumped.err);
            String part = Files.readString(test.root.resolve(name + "-dump/document/java/document/D.error"));
            assertTrue(part.startsWith("manifest-failed:"), part);
            assertTrue(part.contains(message), part);
            var evidence = new EvidenceCommand(); evidence.documentReader = reader;
            var judged = test.run(new CommandLine(evidence), "--root", test.root.toString(), "--all", "--mutation-rows",
                "--cache", test.root.resolve(name + "-evidence-cache").toString());
            assertEquals(1, judged.exit, judged.err);
            assertTrue(judged.err.contains(message), judged.err);
            assertTrue(judged.out.contains("mutation-close\tevidence\tfail\t1\t1\t0\t1\t0\t"), judged.out);
            assertEquals(3, callers.size());
            assertTrue(callers.stream().allMatch(stack -> stack.stream().anyMatch(f ->
                f.getClassName().equals(GoldenIr.class.getName()) && f.getMethodName().equals("unit"))));
        }
    }

    @Test void readersUseOnlyTheIndexBeforeTheCaughtUnit() throws Exception {
        fixture("A", DOC, true); fixture("B", DOC, false);
        Path javaFile = root.resolve("tests/fixtures/java/spec/No.java");
        Files.createDirectories(javaFile.getParent());
        Files.writeString(javaFile, "// achates-fixture\n// source: jvm-spec\n// feature: No\n// compilers: javac\n// milestone: M6\n// verdict: REJECT\n// reason: FLOAT\n// evidence: none\npackage spec;\npublic class No { public static float f(float x) { return x; } }\n");
        build();
        var lint = run(new CommandLine(new FixturesCommand.Lint()), "--root", root.toString());
        assertEquals(0, lint.exit, lint.err);
        var listed = run(new CommandLine(new FixturesCommand.ListCmd()), "--root", root.toString(), "--json");
        assertEquals(0, listed.exit, listed.err); assertTrue(listed.out.contains("document.D#f()I"));
        var written = run(new CommandLine(new FixturesCommand.WriteIr()), "--root", root.toString(), "--out", root.resolve("ir-out").toString());
        assertEquals(0, written.exit, written.err);
        assertTrue(Files.isRegularFile(root.resolve("ir-out/document/java/document/A.ir.json")));
        var recorded = run(new CommandLine(new FixturesCommand.Golden()), "--root", root.toString(), "--update", "--cache", root.resolve("control-cache").toString());
        assertEquals(0, recorded.exit, recorded.err);
        var compared = run(new CommandLine(new FixturesCommand.Golden()), "--root", root.toString(), "--cache", root.resolve("control-cache").toString());
        assertEquals(0, compared.exit, compared.err);
        assertFalse(Files.exists(root.resolve("tests/fixtures/expected/lean/document")));
        var callers = java.util.Collections.synchronizedList(new ArrayList<List<StackTraceElement>>());
        DocumentInput.Reader refusing = bytes -> {
            callers.add(List.of(Thread.currentThread().getStackTrace()));
            throw new IrException(List.of());
        };
        var errors = new ArrayList<FixtureError>();
        String listing = FixtureList.json(set(), 6, built(), errors);
        assertTrue(errors.isEmpty(), errors.toString()); assertTrue(listing.contains("document.D#f()I")); assertTrue(listing.contains("\"primaryClass\": \"document.D\""));
        assertTrue(callers.isEmpty());
        var found = extract(refusing);
        assertEquals(2, found.errors().size());
        assertTrue(found.errors().stream().allMatch(e -> e.rule().equals("manifest-failed")));
        assertTrue(callers.stream().allMatch(stack -> stack.stream().anyMatch(f -> f.getClassName().equals(GoldenIr.class.getName()) && f.getMethodName().equals("unit"))));
        var goldenObject = new FixturesCommand.Golden(); goldenObject.documentReader = refusing;
        var golden = run(new CommandLine(goldenObject), "--root", root.toString(), "--cache", root.resolve("golden-cache").toString());
        assertEquals(1, golden.exit); assertTrue(golden.err.contains("manifest-failed"), golden.err);
        var dumpObject = new FixturesCommand.Dump(); dumpObject.documentReader = refusing;
        var dump = run(new CommandLine(dumpObject), "--root", root.toString(), "--out", root.resolve("dump").toString(), "--cache", root.resolve("dump-cache").toString(), "--generated", "0");
        assertEquals(0, dump.exit, dump.err);
        assertTrue(Files.readString(root.resolve("dump/document/java/document/A.error")).startsWith("manifest-failed:"));
        var evidence = new EvidenceCommand(); evidence.documentReader = refusing;
        var result = run(new CommandLine(evidence), "--root", root.toString(), "--all", "--mutation-rows", "--cache", root.resolve("cache").toString());
        assertEquals(1, result.exit, result.err);
        assertTrue(result.out.contains("mutation-close\tevidence\tfail\t1\t2\t0\t2\t0\t"), result.out);
        assertTrue(callers.stream().allMatch(stack -> stack.stream().anyMatch(f -> f.getClassName().equals(GoldenIr.class.getName()) && f.getMethodName().equals("unit"))));
        Files.delete(built().resolve("document/java/document/A/" + DocumentFixture.INDEX));
        assertEquals("not-built", extract(refusing).errors().getFirst().rule());
    }

    @Test void goldensEvidenceAndExecutableReadersKeepTheirSeparateContracts() throws Exception {
        fixture("A", DOC, true); fixture("B", DOC, false); build();
        var found = extract(DocumentInput::read);
        assertTrue(PackagePlan.plan(found).isEmpty());
        Path expected = root.resolve("tests/fixtures/expected");
        GoldenIr.update(found, expected, false);
        assertEquals(2, GoldenIr.compare(found, expected, 6, false).matched());
        assertEquals(2, GoldenIr.compareManifests(found, expected, 6, false).matched());
        assertFalse(Files.exists(expected.resolve("lean")));
        Path staleLean = expected.resolve("lean/document/java/document/A/Funs.lean");
        Files.createDirectories(staleLean.getParent()); Files.writeString(staleLean, "stale");
        assertEquals(1, GoldenIr.compareLean(found, expected, 6, true).failures());
        GoldenIr.update(found, expected, true); assertFalse(Files.exists(staleLean));
        var result = run(new CommandLine(new EvidenceCommand()), "--root", root.toString(), "--all", "--mutation-rows", "--cache", root.resolve("cache").toString());
        assertEquals(1, result.exit, result.err);
        assertTrue(result.out.contains("evidence: 2 method(s) judged, 1 pass, 0 pending, 1 fail"), result.out);
        assertTrue(result.out.contains("0 differential result(s) read"));
        assertTrue(result.err.contains("the header says REJECT"), result.err);
        assertEquals(2, result.err.lines().filter(l -> l.startsWith("mutation-unit\tevidence\t")).count());
        assertTrue(result.err.lines().filter(l -> l.startsWith("mutation-unit\tevidence\t")).allMatch(l -> l.endsWith("\t")), result.err);
        assertFalse(Files.exists(expected.resolve("evidence")));
        Path staleEvidence = expected.resolve("evidence/document/java/document/A.evidence.json");
        Files.createDirectories(staleEvidence.getParent()); Files.writeString(staleEvidence, "stale");
        var scoped = run(new CommandLine(new EvidenceCommand()), "--root", root.toString(), root.resolve("tests/fixtures/java/document/A.ir").toString());
        assertEquals(1, scoped.exit); assertTrue(scoped.err.contains("STALE evidence result"), scoped.err);
        var updated = run(new CommandLine(new EvidenceCommand()), "--root", root.toString(), "--update", root.resolve("tests/fixtures/java/document/A.ir").toString());
        assertEquals(0, updated.exit, updated.err); assertFalse(Files.exists(staleEvidence));
        var units = new ArrayList<achates.diff.Unit>();
        assertEquals(0, new DiffUnits(root, 6, built(), List.of(), 1, 0, 1, null).fixtures(set(), found, units, new ArrayList<>()));
        assertTrue(units.isEmpty());
        Files.delete(built().resolve("document/java/document/A/" + DocumentFixture.COPY));
        var lean = run(new CommandLine(new FixturesCommand.WriteLean()), "--root", root.toString(), "--out", root.resolve("packs").toString());
        assertEquals(0, lean.exit, lean.err);
        var diff = run(new CommandLine(new DiffCommand()), "--method", "all", "--root", root.toString(), "--generated", "0", "--cache", root.resolve("diff-cache").toString());
        assertEquals(0, diff.exit, diff.err);
    }

    record Result(int exit, String out, String err) {}
    private Result run(CommandLine command, String... args) {
        StringWriter out = new StringWriter(), err = new StringWriter();
        command.setOut(new PrintWriter(out, true)).setErr(new PrintWriter(err, true));
        return new Result(command.execute(args), out.toString(), err.toString());
    }
}
