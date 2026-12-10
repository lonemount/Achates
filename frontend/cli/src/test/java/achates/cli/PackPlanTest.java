package achates.cli;

import static org.junit.jupiter.api.Assertions.assertArrayEquals;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.emit.LeanEmitter;
import achates.ir.Ir;
import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.stream.Stream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import picocli.CommandLine;

/** The packs of {@code achates fixtures lean}: several fixtures to a Lake package, each member's golden text inside it (M2-T9). */
@Tag("fast")
class PackPlanTest {
    @Test
    void packCarriesConstantUnionInTripleOrderAndRejectsConflictingValues() throws Exception {
        Ir.Document table = DocumentDerivationTest.tableDocument();
        var intKey = new Ir.FieldKey("p.Tables", "A", Ir.Type.I);
        var longKey = new Ir.FieldKey("p.Tables", "A", Ir.Type.J);
        var integer = new Ir.ScalarConstant(intKey, "3");
        var longer = new Ir.ScalarConstant(longKey, "4");
        var reading = (Ir.Lifted) table.methods().getFirst();
        var anotherRead = new Ir.Lifted("spec.B#g(Lp/Box;)I", reading.compiler(), reading.params(), reading.ret(),
                reading.locals(), reading.code(), reading.outlines());
        Ir.Document other = new Ir.Document(List.of(scalarRead(intKey, "i"), scalarRead(longKey, "j"), anotherRead), table.classes(),
                List.of(integer, longer, table.constants().getFirst()));
        var left = new PackagePlan.Member(null, "javac", "a", LeanEmitter.emit(table).files(), table);
        var right = new PackagePlan.Member(null, "javac", "b", LeanEmitter.emit(other).files(), other);
        Ir.Document merged = PackagePlan.mergedDocument(List.of(right, left));
        assertEquals(List.of(integer, longer, table.constants().getFirst()), merged.constants());
        assertEquals(merged, PackagePlan.mergedDocument(List.of(left, right)), "member order does not choose definitions");
        var errors = achates.ir.IrValidator.validate(achates.ir.IrWriter.write(merged));
        assertTrue(errors.isEmpty(), errors.toString());
        LeanEmitter.emit(merged);
        var original = (Ir.ArrayConstant) table.constants().getFirst();
        var changed = new Ir.ArrayConstant(original.key(), 0, List.of(new Ir.ConstantArray(0,
                (Ir.ArrayType) original.key().type(), List.of(new Ir.ScalarElement("8")))));
        var conflict = new PackagePlan.Member(null, "javac", "c", right.modules(),
                new Ir.Document(other.methods(), other.classes(), List.of(changed)));
        assertEquals(null, PackagePlan.mergedDocument(List.of(left, conflict)));
        assertEquals(null, PackagePlan.mergedModules(List.of(left, conflict)));
    }

    private static Ir.Lifted scalarRead(Ir.FieldKey key, String name) {
        return new Ir.Lifted("p.Reader#" + name + "()" + key.type().descriptor(), Ir.Compiler.javac, List.of(),
                new Ir.Ret(key.type(), false, false), List.of(new Ir.Local("x", key.type())), List.of(
                    new Ir.Assign("x", new Ir.Load(new Ir.StaticPlace(key)), java.util.Optional.empty()),
                    new Ir.Return(new Ir.Load(new Ir.LocalPlace("x")), java.util.Optional.empty())), List.of());
    }

    @Test
    void packRetainsAndChecksTheCompleteClassSet() throws Exception {
        var box = new Ir.ClassRecord("p.Box", Ir.ClassKind.CLASS, "java.lang.Object", List.of());
        var extra = new Ir.ClassRecord("p.Z", Ir.ClassKind.CLASS, "p.Box", List.of());
        var a = member("spec.A#f()I");
        var b = member("spec.B#g()I");
        Ir.Lifted f = (Ir.Lifted) a.document().methods().getFirst();
        var named = new Ir.Lifted("spec.A#f(Lp/Box;)I", f.compiler(), List.of(new Ir.Param("b", new Ir.ClassType("p.Box"), false, false)),
                f.ret(), f.locals(), f.code(), f.outlines());
        var left = new PackagePlan.Member(null, "javac", "a", a.modules(), new Ir.Document(List.of(named), List.of(box)));
        var right = new PackagePlan.Member(null, "javac", "b", b.modules(), new Ir.Document(b.document().methods(), List.of(box, extra)));
        Ir.Document merged = PackagePlan.mergedDocument(List.of(right, left));
        assertEquals(List.of(box, extra), merged.classes(), "duplicates agree; a subclass record is still part of the analysed world");
        assertEquals(List.of("spec.A#f(Lp/Box;)I", "spec.B#g()I"), merged.methods().stream().map(Ir.Method::id).toList());
        var errors = achates.ir.IrValidator.validate(achates.ir.IrWriter.write(merged));
        assertTrue(errors.isEmpty(), errors.toString());
        var different = new Ir.ClassRecord("p.Box", Ir.ClassKind.FINAL, "java.lang.Object", List.of());
        var conflict = new PackagePlan.Member(null, "javac", "c", b.modules(), new Ir.Document(b.document().methods(), List.of(different)));
        assertEquals(null, PackagePlan.mergedDocument(List.of(left, conflict)));
        assertEquals(null, PackagePlan.mergedModules(List.of(left, conflict)));
    }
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

    private static final String HEADER = "// achates-fixture\n// source: %s\n// feature: %s\n// compilers: javac\n// milestone: M1\n// verdict: ACCEPT\n// evidence: diff+monitor\n%s\n";

    /** A fixture {@code dir/name.java}: class {@code pkg.name} (default package when {@code pkg} is empty) with the static methods {@code methods} (name to body). */
    private void fixture(String dir, String pkg, String name, Map<String, String> methods) throws IOException {
        StringBuilder src = new StringBuilder(HEADER.formatted(dir.equals("spec") ? "jvm-spec" : dir, name, dir.equals("spec") ? "" : "// covers: pitfall:overflow@int\n"));
        if (!pkg.isEmpty()) {
            src.append("package ").append(pkg).append(";\n\n");
        }
        src.append("public final class ").append(name).append(" {\n");
        new TreeMap<>(methods).forEach((m, body) -> src.append("    static int ").append(m).append("(int a) { return ").append(body).append("; }\n"));
        src.append("}\n");
        Path d = Files.createDirectories(tmp.resolve("tests/fixtures/java").resolve(dir));
        Files.writeString(d.resolve(name + ".java"), src.toString());
    }

    @Test
    void helperWritesTheSameBytesForEitherMethodEntryOrder() throws IOException {
        var methods = new LinkedHashMap<String, String>();
        methods.put("inc", "a + 1");
        methods.put("dbl", "a * 2");
        fixture("spec", "spec", "Ordered", methods);
        Path source = tmp.resolve("tests/fixtures/java/spec/Ordered.java");
        byte[] first = Files.readAllBytes(source);
        methods.clear();
        methods.put("dbl", "a * 2");
        methods.put("inc", "a + 1");
        fixture("spec", "spec", "Ordered", methods);
        assertArrayEquals(first, Files.readAllBytes(source));
    }

    private Path lean() throws IOException {
        Files.writeString(tmp.resolve("STATUS.md"), "**Milestone:** M1 (plan)\n");
        Path built = tmp.resolve("build/fixtures");
        Result b = run("fixtures", "build", "--root", tmp.toString(), "--out", built.toString());
        assertEquals(0, b.exit(), b.err());
        Path lean = Files.createDirectories(tmp.resolve("lean"));
        Files.writeString(lean.resolve("lean-toolchain"), "leanprover/lean4:v4.0.0\n");
        Path out = tmp.resolve("out");
        Result r = run("fixtures", "lean", "--root", tmp.toString(), "--built", built.toString(), "--lean-dir", lean.toString(), "--out", out.toString());
        assertEquals(0, r.exit(), r.err());
        return out;
    }

    /** The package directories under {@code out}, relative, sorted. */
    private static List<String> packages(Path out) throws IOException {
        try (Stream<Path> s = Files.walk(out)) {
            return s.filter(p -> p.getFileName().toString().equals("lakefile.toml")).map(p -> out.relativize(p.getParent()).toString()).sorted().toList();
        }
    }

    @Test
    void aLoneFixtureKeepsItsOwnPackage() throws IOException {
        fixture("spec", "spec", "Solo", Map.of("add", "a + 1"));
        assertEquals(List.of("javac/java/spec/Solo"), packages(lean()));
    }

    @Test
    void fixturesOfADirectoryShareAPackageUpToTheChunkAndEachGoldenBlockIsInIt() throws Exception {
        for (int i = 0; i < PackagePlan.CHUNK + 2; i++) {
            fixture("spec", "spec", "F%02d".formatted(i), Map.of("inc", "a + " + i, "dbl", "a * 2"));
        }
        Path out = lean();
        assertEquals(List.of("javac/java/spec/_pack-F00", "javac/java/spec/_pack-F16"), packages(out));
        String funs = Files.readString(out.resolve("javac/java/spec/_pack-F00/Funs.lean"));
        String main = Files.readString(out.resolve("javac/java/spec/_pack-F00/Main.lean"));
        // the pack holds each module that the emitter writes
        for (String module : EmittedPackage.modules(EmittedPackage.small())) {
            assertTrue(Files.isRegularFile(out.resolve("javac/java/spec/_pack-F00/" + module)), module);
        }
        for (int i = 0; i < PackagePlan.CHUNK; i++) {
            assertTrue(funs.contains("def spec.F%02d.inc ".formatted(i)), funs);
            assertTrue(main.contains("\"spec.F%02d#inc(I)I\"".formatted(i)), main);
        }
        assertFalse(funs.contains("spec.F16"), "the seventeenth fixture is in the next pack");
        assertEquals(1, main.split("def registry", -1).length - 1);
    }

    @Test
    void theModulesOfAPackAreTheEmissionOfTheMembersTogether() throws IOException {
        fixture("spec", "spec", "A", Map.of("f", "a + 1"));
        fixture("spec", "spec", "B", Map.of("g", "a - 1"));
        Path out = lean();
        String main = Files.readString(out.resolve("javac/java/spec/_pack-A/Main.lean"));
        assertTrue(main.contains("  [ (\"spec.A#f(I)I\""), main);
        assertTrue(main.contains("  , (\"spec.B#g(I)I\""), main);
        assertTrue(Files.readString(out.resolve("javac/java/spec/_pack-A/Bridge.lean")).contains("spec.B.g.«#call»"));
    }

    @Test
    void fixturesOfDifferentDirectoriesDoNotShareAPackage() throws IOException {
        fixture("spec", "spec", "A", Map.of("f", "a + 1"));
        fixture("pitfall", "pitfall", "B", Map.of("g", "a - 1"));
        assertEquals(List.of("javac/java/pitfall/B", "javac/java/spec/A"), packages(lean()));
    }

    private static PackagePlan.Member member(String id) throws Exception {
        Ir.Document doc = EmittedPackage.document(id);
        return new PackagePlan.Member(null, "javac", "javac/" + id, LeanEmitter.emit(doc).files(), doc);
    }

    @Test
    void twoDocumentsMergeToTheTextOfEach() throws Exception {
        Map<String, String> merged = PackagePlan.mergedModules(List.of(member("spec.B#g()I"), member("spec.A#f()I")));
        assertTrue(merged != null);
        assertTrue(merged.get("Main.lean").indexOf("spec.A#f()I") < merged.get("Main.lean").indexOf("spec.B#g()I"), "in the order of the ids");
        // every module of a member is a module of the merge, whatever the package holds, and the merge has the term of each member
        assertEquals(member("spec.A#f()I").modules().keySet(), merged.keySet());
        for (String module : List.of("Ir.lean", "Tv.lean")) {
            if (merged.containsKey(module)) {
                assertTrue(merged.get(module).contains("spec.A#f()I") && merged.get(module).contains("spec.B#g()I"), module);
            }
        }
    }

    @Test
    void aMergeThatTheEmitterRefusesIsNotUsed() throws Exception {
        // class p.f with a method g is the function p.f.g, class p with a method f is p.f: one is under the other (decision M1-T6, 4d)
        assertEquals(null, PackagePlan.mergedModules(List.of(member("p.f#g()I"), member("p#f()I"))));
    }

    @Test
    void aMergeWhoseTextIsNotTheMembersIsNotUsed() throws Exception {
        PackagePlan.Member a = member("spec.A#f()I");
        Map<String, String> changed = new java.util.LinkedHashMap<>(a.modules());
        changed.put("Funs.lean", changed.get("Funs.lean").replace("def spec.A.f ", "def spec.A.fx "));
        assertFalse(PackagePlan.sameText(changed, LeanEmitter.emit(EmittedPackage.document("spec.A#f()I")).files()));
        assertTrue(PackagePlan.sameText(a.modules(), a.modules()));
        Map<String, String> noEntry = new java.util.LinkedHashMap<>(a.modules());
        noEntry.put("Main.lean", noEntry.get("Main.lean").replace("spec.A#f()I", "spec.A#h()I"));
        assertFalse(PackagePlan.sameText(noEntry, a.modules()));
    }

    // ---- the module of the term, Ir.lean, and Tv.lean (M12-T4b) ----

    /** The modules of the pack of {@code members}: the emission of their merged document. */
    private static Map<String, String> packOf(PackagePlan.Member... members) throws Exception {
        return LeanEmitter.emit(PackagePlan.mergedDocument(List.of(members))).files();
    }

    @Test
    void theIrAndTvModulesOfMembersMergeToTheTermAndTheHeaderOfEach() throws Exception {
        var a = member("spec.A#f()I");
        var b = member("spec.B#g()I");
        assertTrue(a.modules().containsKey("Ir.lean") && a.modules().containsKey("Tv.lean"));
        for (Map<String, String> merged : List.of(packOf(a, b), packOf(b, a))) {
            assertEquals(a.modules().keySet(), merged.keySet());
            assertTrue(PackagePlan.sameText(a.modules(), merged), failing(a.modules(), merged).toString());
            assertTrue(PackagePlan.sameText(b.modules(), merged), failing(b.modules(), merged).toString());
            assertTrue(PackagePlan.sameIr(a.modules().get("Ir.lean"), merged.get("Ir.lean")));
            assertTrue(PackagePlan.sameIr(b.modules().get("Ir.lean"), merged.get("Ir.lean")));
            // the pack's term is the document's: its methods in the order of the ids, each numbered in its place
            assertTrue(merged.get("Ir.lean").indexOf("\"spec.A#f()I\"") < merged.get("Ir.lean").indexOf("\"spec.B#g()I\""), "in the order of the ids");
            assertTrue(merged.get("Tv.lean").contains("-- tv-method: \"spec.A#f()I\"") && merged.get("Tv.lean").contains("-- tv-method: \"spec.B#g()I\""));
        }
        assertFalse(PackagePlan.sameText(a.modules(), b.modules()), "a member's term is not another member's");
        assertFalse(PackagePlan.sameIr(a.modules().get("Ir.lean"), b.modules().get("Ir.lean")));
    }

    @Test
    void aMergedIrModuleThatDoesNotHoldTheMembersTermIsNotUsed() throws Exception {
        var a = member("spec.A#f()I");
        var b = member("spec.B#g()I");
        Map<String, String> merged = packOf(a, b);
        String own = a.modules().get("Ir.lean");
        String pack = merged.get("Ir.lean");
        // a method of the member that the pack writes differently (the constant, the id)
        assertFalse(PackagePlan.sameIr(own.replace("(.const .I \"1\")", "(.const .I \"2\")"), pack));
        assertFalse(PackagePlan.sameIr(own.replace("\"spec.A#f()I\"", "\"spec.A#h()I\""), pack));
        // a pack that lacks a member's method
        assertFalse(PackagePlan.sameIr(own, packOf(b).get("Ir.lean")));
        assertFalse(PackagePlan.sameIr(own, pack.replace("(.const .I \"1\")", "(.const .I \"3\")")));
        // a pack that lacks the digest of its document, or the header
        assertFalse(PackagePlan.sameIr(own, pack.replace("def sha256 :", "def digest :")));
        assertFalse(PackagePlan.sameIr(own, pack.replace("namespace Ir\n", "namespace Other\n")));
        assertFalse(PackagePlan.sameIr(own, pack.replace("import AchatesExec.Sem\n", "import AchatesExec\n")));
        // a pack with no doc, or with a doc of another shape, and a member's doc of another shape
        assertFalse(PackagePlan.sameIr(own, pack.replace("def doc :", "def document :")));
        assertFalse(PackagePlan.sameIr(own, pack.replace("  classes := ", "  extra := []\n  classes := ")));
        assertFalse(PackagePlan.sameIr(own.replace("  classes := ", "  extra := []\n  classes := "), pack));
        assertFalse(PackagePlan.sameIr(own.replace("  classes := ", "  kinds := "), pack));
        // a block of the member that is of no known kind is a block that the pack must hold word for word
        assertFalse(PackagePlan.sameIr(own.replace("end Ir", "def stray := 1\n\nend Ir"), pack));
        // a Tv header that lists a method the pack does not
        assertFalse(PackagePlan.sameText(Map.of("Tv.lean", a.modules().get("Tv.lean")), Map.of("Tv.lean", b.modules().get("Tv.lean"))));
        // a module of the member that the pack does not have
        Map<String, String> withoutTv = new LinkedHashMap<>(merged);
        withoutTv.remove("Tv.lean");
        assertFalse(PackagePlan.sameText(a.modules(), withoutTv));
    }

    /** The modules of {@code own} that are not in {@code merged} as they are, by the rule of {@link PackagePlan#sameText} (for the message of an assertion). */
    private static List<String> failing(Map<String, String> own, Map<String, String> merged) {
        return own.keySet().stream().filter(m -> !merged.containsKey(m) || !PackagePlan.sameText(Map.of(m, own.get(m)), Map.of(m, merged.get(m)))).toList();
    }

    /** {@code ir} with the element {@code drop} left out of its list {@code field}. */
    private static String without(String ir, String field, String drop) {
        List<String> lines = new java.util.ArrayList<>(List.of(ir.split("\n", -1)));
        for (int i = 0; i < lines.size(); i++) {
            if (lines.get(i).startsWith(field)) {
                List<String> kept = new java.util.ArrayList<>(PackagePlan.elements(lines.get(i).substring(field.length())));
                assertTrue(kept.remove(drop), drop + " is in " + lines.get(i));
                lines.set(i, field + "[" + String.join(", ", kept) + "]");
            }
        }
        return String.join("\n", lines);
    }

    private static final Ir.ClassRecord BOX = new Ir.ClassRecord("p.Box", Ir.ClassKind.CLASS, "java.lang.Object", List.of());

    /** A member that takes a {@code p.Box} and one that takes a {@code p.Z}, which is the class {@code z} (the second member holds both classes). */
    private static List<PackagePlan.Member> boxAndZ(Ir.ClassRecord z) throws Exception {
        Ir.Lifted f = (Ir.Lifted) member("spec.A#f()I").document().methods().getFirst();
        Ir.Lifted g = (Ir.Lifted) member("spec.B#g()I").document().methods().getFirst();
        var onBox = new Ir.Document(List.of(new Ir.Lifted("spec.A#f(Lp/Box;)I", f.compiler(), List.of(new Ir.Param("b", new Ir.ClassType("p.Box"), false, false)),
                f.ret(), f.locals(), f.code(), f.outlines())), List.of(BOX));
        var onZ = new Ir.Document(List.of(new Ir.Lifted("spec.B#g(Lp/Z;)I", g.compiler(), List.of(new Ir.Param("z", new Ir.ClassType("p.Z"), false, false)),
                g.ret(), g.locals(), g.code(), g.outlines())), List.of(BOX, z));
        return List.of(new PackagePlan.Member(null, "javac", "a", LeanEmitter.emit(onBox).files(), onBox),
                new PackagePlan.Member(null, "javac", "b", LeanEmitter.emit(onZ).files(), onZ));
    }

    @Test
    void theClassesAndConstantsOfAMemberAreElementsOfThePacks() throws Exception {
        // p.Z reaches p.Box by a field, not by super: the pack is one that the plan uses, whole
        var holdsBox = new Ir.ClassRecord("p.Z", Ir.ClassKind.CLASS, "java.lang.Object", List.of(new Ir.FieldRecord("b", "Lp/Box;", false, false, false)));
        var members = boxAndZ(holdsBox);
        var left = members.get(0);
        var right = members.get(1);
        Map<String, String> merged = packOf(left, right);
        assertTrue(merged.get("Ir.lean").contains("classes := [{ name := \"p.Box\""), merged.get("Ir.lean"));
        assertTrue(PackagePlan.sameText(left.modules(), merged), failing(left.modules(), merged).toString());
        assertTrue(PackagePlan.sameText(right.modules(), merged), failing(right.modules(), merged).toString());
        assertTrue(PackagePlan.sameIr(left.modules().get("Ir.lean"), merged.get("Ir.lean")), "a class both members hold is one element of the pack's list");
        assertTrue(PackagePlan.sameIr(right.modules().get("Ir.lean"), merged.get("Ir.lean")));
        assertTrue(left.modules().get("Ir.lean").contains("  , [(\"spec.A#f(Lp/Box;)I\"") && right.modules().get("Ir.lean").contains("  , [(\"spec.B#g(Lp/Z;)I\""),
                "each member accepts its method");
        assertTrue(merged.get("Ir.lean").contains("  , [(\"spec.A#f(Lp/Box;)I\"") && merged.get("Ir.lean").contains("  , [(\"spec.B#g(Lp/Z;)I\""),
                "the pack's entries hold the entry of each, word for word");
        // the class that the pack's list lacks is the difference; the methods and everything else are the pack's
        String lackingZ = without(merged.get("Ir.lean"), "  classes := ", PackagePlan.elements(right.modules().get("Ir.lean").lines()
                .filter(l -> l.startsWith("  classes := ")).findFirst().orElseThrow().substring("  classes := ".length())).get(1));
        assertTrue(lackingZ.contains("p.Box") && !lackingZ.contains("{ name := \"p.Z\""), lackingZ);
        assertTrue(PackagePlan.sameIr(left.modules().get("Ir.lean"), lackingZ), "the first member holds only p.Box");
        assertFalse(PackagePlan.sameIr(right.modules().get("Ir.lean"), lackingZ), "the second holds p.Z");
        assertFalse(PackagePlan.sameIr(left.modules().get("Ir.lean"), packOf(member("spec.A#f()I"), member("spec.B#g()I")).get("Ir.lean")),
                "p.Box is not in the pack of two members that have no class");
    }

    @Test
    void aSubclassOfTheOtherMemberChangesWhatTheCheckerAcceptsAndTheMemberIsNotInThePack() throws Exception {
        // p.Z extends p.Box: in the pack p.Box has a subclass, and the checker no longer accepts a method that takes a p.Box (UNSUPPORTED_TYPE)
        var members = boxAndZ(new Ir.ClassRecord("p.Z", Ir.ClassKind.CLASS, "p.Box", List.of()));
        var left = members.get(0);
        var right = members.get(1);
        Map<String, String> merged = packOf(left, right);
        String own = left.modules().get("Ir.lean");
        String pack = merged.get("Ir.lean");
        String entry = own.lines().filter(l -> l.startsWith("  , [(\"spec.A#f(Lp/Box;)I\"")).findFirst().orElseThrow();
        assertFalse(pack.contains("spec.A#f(Lp/Box;)I\", ["), "the pack has no entry for the method that the member's checker accepts: " + pack);
        // the entry is compared word for word, as every other block is: the member is not in the pack, and it is the entry that says so
        assertFalse(PackagePlan.sameIr(own, pack));
        assertFalse(PackagePlan.sameText(left.modules(), merged));
        assertTrue(PackagePlan.sameIr(own.replace("\n\n" + entry, ""), pack), "the term, the classes and the rest of the module are the pack's");
        // the second member's method is refused alone and in the pack (UNSUPPORTED_TYPE both ways): the subclass changes nothing for it
        assertTrue(PackagePlan.sameIr(right.modules().get("Ir.lean"), pack));
        assertTrue(PackagePlan.sameText(right.modules(), merged), failing(right.modules(), merged).toString());
    }

    @Test
    void theConstantsOfAMemberAreElementsOfThePacks() throws Exception {
        Ir.Document table = DocumentDerivationTest.tableDocument();
        var intKey = new Ir.FieldKey("p.Tables", "A", Ir.Type.I);
        var longKey = new Ir.FieldKey("p.Tables", "A", Ir.Type.J);
        var integer = new Ir.ScalarConstant(intKey, "3");
        var longer = new Ir.ScalarConstant(longKey, "4");
        var reading = (Ir.Lifted) table.methods().getFirst();
        var anotherRead = new Ir.Lifted("spec.B#g(Lp/Box;)I", reading.compiler(), reading.params(), reading.ret(),
                reading.locals(), reading.code(), reading.outlines());
        Ir.Document other = new Ir.Document(List.of(scalarRead(intKey, "i"), scalarRead(longKey, "j"), anotherRead), table.classes(),
                List.of(integer, longer, table.constants().getFirst()));
        var left = new PackagePlan.Member(null, "javac", "a", LeanEmitter.emit(table).files(), table);
        var right = new PackagePlan.Member(null, "javac", "b", LeanEmitter.emit(other).files(), other);
        Map<String, String> merged = packOf(right, left);
        assertTrue(PackagePlan.sameText(left.modules(), merged));
        assertTrue(PackagePlan.sameText(right.modules(), merged));
        String own = left.modules().get("Ir.lean").lines().filter(l -> l.startsWith("  constants := ")).findFirst().orElseThrow();
        String table0 = PackagePlan.elements(own.substring("  constants := ".length())).getFirst();
        String lacking = without(merged.get("Ir.lean"), "  constants := ", table0);
        assertFalse(PackagePlan.sameIr(left.modules().get("Ir.lean"), lacking), "the pack lacks the member's constant");
        assertTrue(PackagePlan.sameIr(left.modules().get("Ir.lean"), merged.get("Ir.lean")));
    }

    @Test
    void theElementsOfAListLiteralAreFoundOutsideStringsAndBrackets() {
        assertEquals(List.of(), PackagePlan.elements("[]"));
        assertEquals(List.of("a"), PackagePlan.elements("[a]"));
        assertEquals(List.of("{ x := \"a, b]\", y := [1, 2] }", "(.s \"q\\\",\" none)", "z"),
                PackagePlan.elements("[{ x := \"a, b]\", y := [1, 2] }, (.s \"q\\\",\" none), z]"));
        // a text that is not a balanced list is one element, the text itself, which no pack's list holds
        for (String bad : List.of("{}", "[a", "a]", "[{ a ]", "[a, \"open]", "[a)]", "[(]")) {
            assertEquals(List.of(bad), PackagePlan.elements(bad), bad);
        }
    }

    @Test
    void theSamePacksAreWrittenTwice() throws IOException {
        for (int i = 0; i < 3; i++) {
            fixture("spec", "spec", "F%02d".formatted(i), Map.of("inc", "a + " + i));
        }
        Path out = lean();
        TreeSet<String> first = new TreeSet<>();
        try (Stream<Path> s = Files.walk(out)) {
            s.filter(Files::isRegularFile).forEach(f -> first.add(out.relativize(f) + ":" + f.toFile().length()));
        }
        Path again = tmp.resolve("again");
        Result r = run("fixtures", "lean", "--root", tmp.toString(), "--built", tmp.resolve("build/fixtures").toString(), "--lean-dir", tmp.resolve("lean").toString(), "--out", again.toString());
        assertEquals(0, r.exit(), r.err());
        TreeSet<String> second = new TreeSet<>();
        try (Stream<Path> s = Files.walk(again)) {
            s.filter(Files::isRegularFile).forEach(f -> second.add(again.relativize(f) + ":" + f.toFile().length()));
        }
        assertEquals(first, second);
    }
}
