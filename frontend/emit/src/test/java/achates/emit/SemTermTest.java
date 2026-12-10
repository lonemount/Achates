package achates.emit;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import achates.ir.IrLeanWriter;
import achates.ir.IrReader;
import achates.ir.IrWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.HexFormat;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** The independent printer comparison required by M12-T4, through the checked Lake route. */
@Tag("gate")
class SemTermTest {
    @Test
    void leanPrintsExactlyTheGoldenProjectionAndFullDocumentDigest(@TempDir Path temp) throws Exception {
        Path lean = LeanScratch.leanDir().toRealPath();
        Path root = lean.getParent();
        LeanScratch.Proc names = LeanScratch.run(List.of(root.resolve("scripts/proof-models.sh").toString(), "--named"), root, "", 300);
        assertEquals(0, names.exit(), names.err());
        var docs = new LinkedHashMap<String, Ir.Document>();
        for (String name : names.out().lines().filter(s -> s.endsWith(".ir.json")).toList()) {
            docs.put(name, IrReader.read(Files.readAllBytes(root.resolve(name))));
        }
        for (String compiler : List.of("javac", "ecj", "kotlinc")) {
            String language = compiler.equals("kotlinc") ? "kotlin" : "java";
            Path file = root.resolve("tests/fixtures/expected/ir/" + compiler + "/" + language + "/spec/TvConstants.ir.json");
            docs.put(file.toString(), IrReader.read(Files.readAllBytes(file)));
        }
        assertFalse(docs.isEmpty(), "the proof suite must name its IR goldens");
        // The specs add the other node, class and refusal forms to the suite's numerical models.
        var examples = new ArrayList<SpecExamples.Example>();
        for (var set : List.of(SpecExamples.load(), SpecExamples.loadM2(), SpecExamples.loadM3(), SpecExamples.loadM4())) {
            examples.addAll(set.values());
        }
        for (var example : examples) docs.put(example.name(), example.document());
        docs.put("descriptor-valued constants", narrowConstants());
        docs.put("statement blocks", statementShapes());
        docs.putAll(RecordListsTest.documents());
        docs.put("escaped strings", new Ir.Document(List.of(new Ir.Refused("p.ſorry#f()V", Ir.Compiler.javac,
                List.of(new Ir.Reason("UNSUPPORTED_INSN", Optional.of("quote\" backslash\\ sorry axiom unsafe implemented_by İ ı ſ K 😀 Kxiom KXIOM Kzxiom"),
                        Optional.of(0), Optional.of(1)))))));

        StringBuilder source = new StringBuilder();
        StringBuilder expected = new StringBuilder();
        int i = 0;
        for (var doc : docs.values()) {
            String ns = "Case" + i++;
            String digest = HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(IrWriter.write(doc)));
            String term = IrLeanWriter.text(doc, digest);
            LeanEmitter.check(java.util.Map.of("Ir.lean", term));
            assertEquals(term, IrLeanWriter.text(doc, digest));
            source.append(term.replace("import AchatesExec.Sem\n", "")
                    .replace("\nnamespace Ir\n", "\nnamespace " + ns + "\n")
                    .replace("\nend Ir\n", "\nend " + ns + "\n"));
            source.append("\n#eval IO.print (Sem.Ir.canonical ").append(ns).append(".doc)\n")
                    .append("#eval IO.println ").append(ns).append(".sha256\n");
            expected.append(IrWriter.projectionText(doc)).append(HexFormat.of().formatHex(
                    MessageDigest.getInstance("SHA-256").digest(IrWriter.write(doc)))).append('\n');
        }
        Path file = temp.resolve("Terms.lean");
        Files.writeString(file, "import AchatesExec.Sem\n" + source);
        LeanScratch.Proc printed = LeanScratch.run(LeanScratch.lake(lean, "env", "lean", file.toString()), lean, "", 300);
        assertEquals(0, printed.exit(), printed.out() + printed.err());
        assertEquals("", printed.err());
        assertEquals(expected.toString(), printed.out(), "term printer versus Java projection for " + docs.keySet());
    }

    /** All statement-list sites, both individually large and jointly larger than one definition. */
    static Ir.Document statementShapes() {
        var none = Optional.<Integer>empty();
        var cond = new Ir.Cmp(Ir.CmpOp.icmpeq, Samples.load("x"), Samples.ci(0));
        var body = new ArrayList<Ir.Code>(assignments(513));
        body.add(new Ir.If(cond, assignments(256), assignments(256), none));
        body.add(new Ir.Switch(Samples.load("x"), List.of(new Ir.Case(List.of(0), assignments(130)),
                new Ir.Case(List.of(1), assignments(130))), assignments(130), none));
        body.add(new Ir.Block(0, assignments(257)));
        var loopBody = new ArrayList<Ir.Code>(assignments(257));
        loopBody.add(new Ir.Break(1));
        body.add(new Ir.Loop(1, loopBody));
        body.add(new Ir.Outlined(0));
        body.add(Samples.ret(Samples.load("x")));
        var large = new Ir.Lifted("p.Blocks#large(I)I", Ir.Compiler.javac,
                List.of(Samples.param("x", Ir.Type.I)), new Ir.Ret(Ir.Type.I, false, false), List.of(), body,
                List.of(new Ir.Outline(0, assignments(257))));
        var small = new ArrayList<Ir.Code>(assignments(130));
        small.add(new Ir.Outlined(0));
        small.add(Samples.ret(Samples.load("x")));
        var outlines = new Ir.Lifted("p.Blocks#outlines(I)I", Ir.Compiler.javac,
                List.of(Samples.param("x", Ir.Type.I)), new Ir.Ret(Ir.Type.I, false, false), List.of(), small,
                List.of(new Ir.Outline(0, assignments(130))));
        return new Ir.Document(List.of(large, outlines));
    }

    private static List<Ir.Code> assignments(int n) {
        var body = new ArrayList<Ir.Code>();
        for (int i = 0; i < n; i++) body.add(new Ir.Assign("x", Samples.ci(i), Optional.empty()));
        return body;
    }

    @Test
    void mainPrintsProjectionAndServesBothRegistries() throws Exception {
        var doc = SpecExamples.load().get("add").document();
        var emitted = LeanEmitter.emit(doc);
        try (var model = LeanScratch.build(emitted)) {
            var printed = model.serveRaw(List.of("--sem", "print"), "");
            assertEquals(0, printed.exit(), printed.err());
            assertEquals(IrWriter.projectionText(doc), printed.out());
            var listed = model.serveRaw(List.of("--sem", "run", "--list"), "");
            assertEquals(0, listed.exit(), listed.err());
            assertEquals(String.join("\n", model.list()) + "\n", listed.out());
            String id = emitted.methods().getFirst().id();
            String inputs = "{\"v\":\"achates-value/0.1\",\"args\":[1,2]}\n{\"v\":\"achates-value/0.1\",\"args\":[2147483647,1]}\n";
            var ordinary = model.serveRaw(List.of(id), inputs);
            var sem = model.serveRaw(List.of("--sem", "run", id), inputs);
            assertEquals(0, ordinary.exit(), ordinary.err());
            assertEquals(0, sem.exit(), sem.err());
            assertEquals(ordinary.out(), sem.out());
            assertEquals(2, model.serveRaw(List.of("--sem", "run", "missing"), "").exit());
            assertEquals(2, model.serveRaw(List.of("--sem", "print", "extra"), "").exit());
            assertEquals(1, model.serveRaw(List.of("--sem", "run", id), "{}\n").exit());
        }
    }

    /** M12-T3 review rounds 1/2: constants retain narrow descriptor values until loaded. */
    private static Ir.Document narrowConstants() {
        var methods = new ArrayList<Ir.Method>();
        var constants = new ArrayList<Ir.Constant>();
        var types = List.of(Ir.Type.Z, Ir.Type.B, Ir.Type.S, Ir.Type.C);
        var values = List.of("1", "-100", "-20000", "65535");
        for (int i = 0; i < types.size(); i++) {
            Ir.Type ty = types.get(i);
            var key = new Ir.FieldKey("p.N", "K" + i, ty);
            constants.add(new Ir.ScalarConstant(key, values.get(i)));
            methods.add(new Ir.Lifted("p.N#k" + i + "()I", Ir.Compiler.assembler, List.of(),
                    new Ir.Ret(Ir.Type.I, false, false), List.of(new Ir.Local("v", Ir.Type.I)), List.of(
                    new Ir.Assign("v", new Ir.Load(new Ir.StaticPlace(key)), Optional.empty()),
                    new Ir.Return(new Ir.Load(new Ir.LocalPlace("v")), Optional.empty()))));
        }
        return new Ir.Document(methods, List.of(), constants);
    }

    @Test
    void semanticsLoadsNonzeroNarrowConstantsWithTheirSignedness() throws Exception {
        try (var model = LeanScratch.build(LeanEmitter.emit(narrowConstants()))) {
            var expected = List.of("1", "-100", "-20000", "65535");
            for (int i = 0; i < expected.size(); i++) {
                String id = "p.N#k" + i + "()I";
                var sem = model.serveRaw(List.of("--sem", "run", id), "{\"v\":\"achates-value/0.1\",\"args\":[]}\n");
                assertEquals(0, sem.exit(), sem.err());
                assertEquals("{\"v\":\"achates-value/0.1\",\"ok\":" + expected.get(i) + ",\"post\":[]}\n", sem.out());
                assertEquals(model.serveRaw(List.of(id), "{\"v\":\"achates-value/0.1\",\"args\":[]}\n").out(), sem.out());
            }
        }
    }
}
