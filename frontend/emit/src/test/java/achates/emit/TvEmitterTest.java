package achates.emit;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.stream.IntStream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

class TvEmitterTest {
    @Test
    @Tag("fast")
    void metadataTreesBoundRowsAndNamesAtEveryLevelWithoutChangingTheirOrder() {
        for (String name : List.of("entries", "helpers")) {
            for (int size : new int[] {0, 1, 255, 256, 257, 255 * 256, 255 * 256 + 1, 256 * 256 + 1}) {
                var rows = java.util.stream.IntStream.range(0, size)
                        .mapToObj(i -> "[(" + LeanNames.literal("p.T#m" + i % 17 + "[,\\\"雪]()V")
                                + ", [" + i % 257 + "], [.clinitOk, .noOom])]").toList();
                String text = TvEmitter.metadata(name, rows);
                checkMetadataTree(name, text, rows);
                if (size <= 255) {
                    assertEquals(legacyMetadata(name, rows), text, "bytes below the outer-list bound");
                }
            }
        }
    }

    @Test
    @Tag("fast")
    void productionMetadataUsesTheBoundedWriterAndKeepsEachSingletonBlock() throws Exception {
        var base = (Ir.Lifted) unaryDocument().methods().getFirst();
        var marker = (Ir.Lifted) markerDocument().methods().getFirst();
        var row = achates.own.OwnChecker.check(unaryDocument()).accepted(base.id()).orElseThrow();
        var helper = achates.own.OwnChecker.check(markerDocument()).callable().get(marker.id());
        for (int size : new int[] {0, 1, 255, 256, 257}) {
            var methods = new java.util.ArrayList<Ir.Method>();
            var manifest = new java.util.ArrayList<achates.own.Manifest.Entry>();
            var callable = new java.util.TreeMap<String, achates.own.Checked.Callable>();
            var entries = new java.util.ArrayList<String>();
            var helpers = new java.util.ArrayList<String>();
            for (int i = 0; i < size; i++) {
                String id = "p.T#m" + i + "(I)I";
                methods.add(new Ir.Lifted(id, base.compiler(), base.params(), base.ret(), base.locals(), base.code()));
                manifest.add(new achates.own.Manifest.Accepted(id, "unused", row.reads(), row.writes(), row.returns(),
                        row.assumes(), row.externals(), row.callees(), row.hazards()));
                entries.add("[(" + LeanNames.literal(id) + ", [], [.clinitOk, .noStackOverflow, .noOom])]");
                String helperId = "p.T#m" + i + "$default(ILjava/lang/Object;)I";
                methods.add(new Ir.Lifted(helperId, marker.compiler(), marker.params(), marker.ret(), marker.locals(), marker.code()));
                callable.put(helperId, helper);
                helpers.add("[(" + LeanNames.literal(helperId) + ", [], [.clinitOk, .noStackOverflow, .noOom])]");
            }
            // Table emission does not validate this synthetic document. The absent accepted
            // rows for helpers and absent callable rows for entries test the two filters.
            var doc = new Ir.Document(methods);
            var checked = new achates.own.Checked(new achates.own.Manifest("0".repeat(64), manifest),
                    new java.util.TreeMap<>(), new java.util.TreeMap<>(), callable);
            String entryText = TvEmitter.entries(doc, checked);
            String helperText = TvEmitter.helpers(doc, checked);
            checkMetadataTree("entries", entryText, entries);
            if (size == 0) assertEquals("", helperText);
            else checkMetadataTree("helpers", helperText, helpers);
            if (size <= 255) {
                assertEquals(legacyMetadata("entries", entries), entryText);
                assertEquals(size == 0 ? "" : legacyMetadata("helpers", helpers), helperText);
            }
            assertFalse(entryText.contains("«#helperspart"));
            assertFalse(helperText.contains("«#entriespart"));
            for (String block : entries) assertTrue(entryText.contains("  , " + block + "\n"));
            for (String block : helpers) assertTrue(helperText.contains("  , " + block + "\n"));
            String tv = TvEmitter.module(doc, checked);
            var sources = tv.lines().filter(line -> line.startsWith("achates_tv_metadata_source "))
                    .map(line -> line.substring("achates_tv_metadata_source ".length())).toList();
            var written = (entryText + helperText).lines().filter(line -> line.startsWith("def "))
                    .map(line -> line.substring(4, line.indexOf(" : ")))
                    .map(name -> irReference(name.replace("«", "").replace("»", ""))).toList();
            assertEquals(size == 0 ? List.of() : written, sources);
        }
    }

    private static String irReference(String name) {
        return "(achates_tv_ir% _root_.Ir.doc " + LeanNames.literal(name) + ")";
    }

    private static String legacyMetadata(String name, List<String> rows) {
        String header = "\ndef " + name
                + " : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=\n"
                + "  _root_.List.flatten [ []\n";
        return header + rows.stream().map(row -> "\n  , " + row + "\n")
                .collect(java.util.stream.Collectors.joining()) + "\n  ]\n";
    }

    /** Parse the emitted graph independently; consuming each name also detects sharing/cycles.
     * Compare complete row terms, so order, duplicates, parameter indices and words are checked.
     */
    private static void checkMetadataTree(String name, String text, List<String> rows) {
        var declarations = new java.util.LinkedHashMap<String, String>();
        var pattern = java.util.regex.Pattern.compile("(?ms)^def ([^\\n]+) : [^\\n]+ :=\\n  (.*?)(?=\\ndef |\\z)");
        for (var match : pattern.matcher(text).results().toList()) {
            String label = match.group(1);
            assertTrue(label.equals(name) || label.startsWith("«#" + name + "part"), label);
            assertNull(declarations.put(label, match.group(2).strip()), "duplicate declaration");
        }
        var actual = new java.util.ArrayList<String>();
        expandMetadata(name, declarations, actual);
        assertEquals(rows, actual, "ordered complete rows after joining every part");
        assertTrue(declarations.isEmpty(), "unused parts");
    }

    private static void expandMetadata(String name, java.util.Map<String, String> declarations, List<String> rows) {
        String term = declarations.remove(name);
        assertNotNull(term, "missing, reused or cyclic part: " + name);
        String prefix = "_root_.List.flatten ";
        assertTrue(term.startsWith(prefix), name);
        var children = metadataChildren(term.substring(prefix.length()));
        assertTrue(children.size() <= 256, "oversized literal in " + name);
        for (String child : children) {
            if (child.startsWith("«#")) expandMetadata(child, declarations, rows);
            else {
                var singleton = metadataChildren(child);
                assertTrue(singleton.size() <= 1, "row block must stay singleton");
                if (!singleton.isEmpty()) rows.add(child);
            }
        }
    }

    private static List<String> metadataChildren(String text) {
        assertTrue(text.startsWith("[") && text.endsWith("]"), "not a list literal");
        if (text.equals("[]")) return List.of();
        var children = new java.util.ArrayList<String>();
        int depth = 0, start = 1;
        boolean quoted = false;
        for (int i = 1; i < text.length() - 1; i++) {
            char c = text.charAt(i);
            if (quoted && c == '\\') { i++; continue; }
            if (c == '"') { quoted = !quoted; continue; }
            if (quoted) continue;
            if (c == '[' || c == '(' || c == '{') depth++;
            if (c == ']' || c == ')' || c == '}') depth--;
            if (c == ',' && depth == 0) {
                children.add(text.substring(start, i).strip());
                start = i + 1;
            }
            assertTrue(depth >= 0, "unbalanced list");
        }
        assertFalse(quoted);
        assertEquals(0, depth);
        children.add(text.substring(start, text.length() - 1).strip());
        return children;
    }

    private static String stageThreeTable() throws java.io.IOException {
        try (var resource = TvEmitter.class.getResourceAsStream("/achates/emit/tv-covered.txt")) {
            return new String(resource.readAllBytes(), java.nio.charset.StandardCharsets.UTF_8)
                    .lines().filter(line -> !line.stripLeading().startsWith("4 "))
                    .collect(java.util.stream.Collectors.joining("\n"));
        }
    }

    @Test
    @Tag("fast")
    void scalarProofWithoutClassQueriesKeepsItsWordChecks() throws Exception {
        var doc = unaryDocument();
        String tv = TvEmitter.module(doc, achates.own.OwnChecker.check(doc));
        assertTrue(tv.contains("achates_tv_words _root_.Ir.doc \"p.A#neg(I)I\""));
        assertTrue(tv.contains("-- tv-covered: yes"));
        assertFalse(tv.contains(irReference("classes")));
        assertFalse(tv.contains("achates_tv_reference_direction "));
    }

    @Test
    @Tag("fast")
    void documentRecordBoundAppliesToEachListIndependently() throws Exception {
        var scalar = unaryDocument();
        var checked = achates.own.OwnChecker.check(scalar);
        var refusal = new Ir.Reason("UNSUPPORTED_INSN", Optional.empty(), Optional.empty(), Optional.empty());
        for (int count : new int[] {16_384, 16_385}) {
            var records = new ArrayList<Ir.Method>(scalar.methods());
            for (int i = 1; i < count; i++) {
                records.add(new Ir.Refused("p.A#unused%05d()V".formatted(i), Ir.Compiler.javac, List.of(refusal)));
            }
            assertDocumentCoverage(new Ir.Document(records), checked, count == 16_384, 1);

            var constants = IntStream.range(0, count).mapToObj(i -> (Ir.Constant) new Ir.ScalarConstant(
                    new Ir.FieldKey("p.Holder", "k%05d".formatted(i), Ir.Type.I), "0")).toList();
            assertDocumentCoverage(new Ir.Document(scalar.methods(), List.of(), constants),
                    checked, count == 16_384, 1);
        }
    }

    @Test
    @Tag("fast")
    void documentClassBoundIncludesNamesWithoutRecords() throws Exception {
        var scalar = unaryDocument();
        var checked = achates.own.OwnChecker.check(scalar);
        for (int count : new int[] {2_048, 2_049}) {
            // The records share an absent superclass. The first record also names
            // an absent object field type. Both are class-side names.
            var classes = IntStream.range(0, count - 2).mapToObj(i -> new Ir.ClassRecord(
                    "p.C%04d".formatted(i), Ir.ClassKind.FINAL, "java.lang.Object",
                    i == 0 ? List.of(new Ir.FieldRecord("field", "Lp/Missing;", true, false, false))
                            : List.of())).toList();
            assertDocumentCoverage(new Ir.Document(scalar.methods(), classes), checked, count == 2_048, 1);
        }
    }

    @Test
    @Tag("fast")
    void documentTheoremBoundCountsOnlyEligibleEntries() throws Exception {
        var base = (Ir.Lifted) unaryDocument().methods().getFirst();
        for (int count : new int[] {512, 513}) {
            var methods = IntStream.range(0, count).mapToObj(i -> (Ir.Method) new Ir.Lifted(
                    "p.A#neg%04d(I)I".formatted(i), base.compiler(), base.params(), base.ret(),
                    base.locals(), base.code())).toList();
            var doc = new Ir.Document(methods);
            var checked = achates.own.OwnChecker.check(doc);
            assertDocumentCoverage(doc, checked, count == 512, count);
            if (count == 513) {
                String partial = TvEmitter.module(doc, checked, "1 type.I\n");
                assertEquals(513, partial.lines().filter(line -> line.equals("-- tv-covered: no")).count());
                assertFalse(partial.contains("document.size"));
            }
        }
    }

    private static void assertDocumentCoverage(Ir.Document doc, achates.own.Checked checked,
                                               boolean covered, int entries) throws Exception {
        String tv = TvEmitter.module(doc, checked);
        assertEquals(covered ? entries : 0,
                tv.lines().filter(line -> line.equals("-- tv-covered: yes")).count());
        assertEquals(covered ? 0 : entries,
                tv.lines().filter(line -> line.startsWith("-- tv-kinds: ") && line.contains("document.size")).count());
        assertEquals(covered ? entries : 0, tv.lines().filter(line -> line.startsWith("theorem ")).count());
        assertEquals(covered, tv.lines().anyMatch(line -> line.startsWith("achates_tv_")));
    }

    private static Ir.Document unaryDocument() {
        return new Ir.Document(List.of(new Ir.Lifted("p.A#neg(I)I", Ir.Compiler.assembler,
                List.of(new Ir.Param("x", Ir.Type.I, false, false)), new Ir.Ret(Ir.Type.I, false, false),
                List.of(), List.of(new Ir.Return(new Ir.Unop(Ir.UnOp.ineg,
                        new Ir.Load(new Ir.LocalPlace("x"))), Optional.empty())))));
    }

    @Test
    @Tag("fast")
    void sealedVariantsFinishChildrenFirstAndCheckWriterOrder() throws Exception {
        var leaf = new Ir.ClassRecord("p.A", Ir.ClassKind.FINAL, "p.Root", List.of());
        var mid = new Ir.ClassRecord("p.Mid", Ir.ClassKind.ABSTRACT, "p.Root", List.of(), true, List.of("p.Z"));
        var root = new Ir.ClassRecord("p.Root", Ir.ClassKind.ABSTRACT, "java.lang.Object", List.of(), true,
                List.of("p.Mid", "p.A"));
        var zed = new Ir.ClassRecord("p.Z", Ir.ClassKind.FINAL, "p.Mid", List.of());
        var scalar = unaryDocument();
        var doc = new Ir.Document(scalar.methods(), List.of(leaf, mid, root, zed));
        String tv = TvEmitter.module(doc, achates.own.OwnChecker.check(scalar));
        List<String> stages = List.of(
                "subclass_index _root_.Ir.doc \"java.lang.Object\"",
                "class_node_index _root_.Ir.doc \"java.lang.Object\"",
                "subclass_index _root_.Ir.doc \"p.Root\"",
                "class_node_index _root_.Ir.doc \"p.Root\"",
                "subclass_index _root_.Ir.doc \"p.A\"",
                "class_node_index _root_.Ir.doc \"p.A\"",
                "variants _root_.Ir.doc \"p.Z\"",
                "permits_finish _root_.Ir.doc \"p.Mid\" 0 \"p.Z\"",
                "variants _root_.Ir.doc \"p.Mid\"",
                "permits_visit _root_.Ir.doc \"p.Root\" 0 \"p.Mid\"",
                "permits_visit _root_.Ir.doc \"p.Root\" 1 \"p.A\"",
                "permits_end _root_.Ir.doc \"p.Root\" 2",
                "permits_finish _root_.Ir.doc \"p.Root\" 1 \"p.A\"",
                "permits_finish _root_.Ir.doc \"p.Root\" 0 \"p.Mid\"",
                "variants _root_.Ir.doc \"p.Root\"",
                "variant_parent_index _root_.Ir.doc \"java.lang.Object\"",
                "variant_parent_index _root_.Ir.doc \"p.Root\"",
                "variant_parent_index _root_.Ir.doc \"p.Mid\"",
                "variant_selected _root_.Ir.doc \"p.Z\"",
                "source " + irReference("classes"),
                "tree_fields " + irReference("doc") + " " + irReference("classes") + " \"p.Root\"",
                "class_type_plain " + irReference("doc") + " true \"p.Z\"",
                "class_type_list " + irReference("doc") + " false (achates_tv_permit_values% _root_.Ir.doc \"p.Root\" 0)",
                "class_type_tree " + irReference("doc") + " false \"p.Root\"",
                "class_type_tree " + irReference("doc") + " true \"p.Root\"");
        int previous = -1;
        for (String stage : stages) {
            int position = tv.indexOf("\nachates_tv_" + stage + "\n");
            assertTrue(position > previous, stage);
            previous = position;
        }
        assertFalse(tv.contains("\nachates_tv_variant_parent "));
        assertFalse(tv.contains("\nachates_tv_contains (achates_tv_permit_values%"));
        assertFalse(tv.contains("\nachates_tv_subclass "));
        assertFalse(tv.contains("\nachates_tv_subclass_prefix "));
        assertFalse(tv.contains("\nachates_tv_class_node_member "));
        assertTrue(tv.indexOf("theorem p.A.neg.tv") > previous);
    }

    @Test
    @Tag("fast")
    void explicitFileDigestReachesTheIrTermAndDefaultDigestRemainsCanonical() throws Exception {
        var doc = SpecExamples.load().get("add").document();
        String digest = "0123456789abcdef".repeat(4);
        assertTrue(LeanEmitter.emit(doc, LeanEmitter.Options.defaults(), digest).files().get("Ir.lean")
                .contains("def sha256 : _root_.String := \"" + digest + "\""));
        String canonical = java.util.HexFormat.of().formatHex(java.security.MessageDigest.getInstance("SHA-256")
                .digest(achates.ir.IrWriter.write(doc)));
        assertEquals(LeanEmitter.emit(doc, LeanEmitter.Options.defaults(), canonical).files(), LeanEmitter.emit(doc).files());
        assertThrows(IllegalArgumentException.class, () -> LeanEmitter.emit(doc, LeanEmitter.Options.defaults(), "A".repeat(64)));
    }

    @Test
    @Tag("fast")
    void statementDefinitionsBoundAllNestedListsAndAreStableAcrossPacks() throws Exception {
        var doc = SemTermTest.statementShapes();
        String packed = LeanEmitter.emit(doc).files().get("Ir.lean");
        var nodes = java.util.regex.Pattern.compile("\\(\\.(?:assign|ret|ite|switch|block|loop|brk|outlined)\\b");
        for (String definition : packed.split("\n\ndef ")) {
            assertTrue(nodes.matcher(definition).results().count() <= 256, definition.substring(0, Math.min(150, definition.length())));
        }
        assertTrue(packed.contains("_root_.List.flatten"));
        for (var m : doc.methods()) {
            String single = LeanEmitter.emit(new Ir.Document(List.of(m))).files().get("Ir.lean");
            for (String block : single.split("\n\n")) {
                if (block.startsWith("def «#statements")) assertTrue(packed.contains(block), block);
            }
        }
    }

    @Test
    @Tag("fast")
    void entriesTranslateNamesToOrdinaryParameterPositionsInManifestOrder() throws Exception {
        var array = Ir.Type.valueOf("[I");
        var method = new Ir.Lifted("p.A#f([I[IB)V", Ir.Compiler.assembler,
                List.of(new Ir.Param("a", array, false, false), new Ir.Param("b", array, false, false),
                        new Ir.Param("n", Ir.Type.B, false, false)),
                new Ir.Ret(Ir.Type.V, false, false), List.of(new Ir.Local("n0", Ir.Type.I)), List.of(
                new Ir.Assign("n0", new Ir.Conv(Ir.ConvOp.ofByte, new Ir.Load(new Ir.LocalPlace("n"))), Optional.empty()),
                new Ir.CheckNonNull(new Ir.LocalPlace("b"), Optional.empty()),
                new Ir.CheckIndex(new Ir.LocalPlace("b"), new Ir.Const(Ir.Type.I, "0"), Optional.empty()),
                new Ir.Store(new Ir.ElemPlace(new Ir.LocalPlace("b"), new Ir.Const(Ir.Type.I, "0")),
                        new Ir.Const(Ir.Type.I, "1"), Optional.empty()), new Ir.ReturnVoid(Optional.empty())));
        var emitted = LeanEmitter.emit(new Ir.Document(List.of(method)));
        assertTrue(emitted.files().get("Ir.lean").contains(", [(\"p.A#f([I[IB)V\", [1], [(.nonnull 0), (.nonnull 1), "
                + "(.unshared 0), (.unshared 1), (.disjoint 0 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom])]"));
    }

    @Test
    @Tag("fast")
    void theStagedApiAndTheDefaultWriteTheSameSevenProducts() throws Exception {
        var doc = SpecExamples.load().get("add").document();
        var plain = LeanEmitter.emit(doc);
        var sem = LeanEmitter.emitWithSemProducts(doc);
        assertEquals(List.of("Types.lean", "Consts.lean", "Funs.lean", "Ir.lean", "Tv.lean", "Bridge.lean", "Main.lean"),
                List.copyOf(plain.files().keySet()));
        assertEquals(List.of("Types.lean", "Consts.lean", "Funs.lean", "Ir.lean", "Tv.lean", "Bridge.lean", "Main.lean"),
                List.copyOf(sem.files().keySet()));
        assertEquals(plain.methods(), sem.methods());
        assertEquals(plain.notEmitted(), sem.notEmitted());
        plain.files().forEach((name, text) -> assertEquals(text, sem.files().get(name), name));
    }

    @Test
    @Tag("fast")
    void aFrozenScalarArrayArgumentAllowsScalarStaticReadsInItsCallee() throws Exception {
        var none = Optional.<Integer>empty();
        Ir.Type array = Ir.Type.valueOf("[I");
        var row = new Ir.FieldKey("p.C", "A", array);
        var scalar = new Ir.FieldKey("p.C", "S", Ir.Type.I);
        var f = new Ir.Lifted("p.C#f([I)I", Ir.Compiler.javac,
                List.of(new Ir.Param("a", array, false, false)), new Ir.Ret(Ir.Type.I, false, false),
                List.of(new Ir.Local("s", Ir.Type.I)), List.of(
                        new Ir.Assign("s", new Ir.Load(new Ir.StaticPlace(scalar)), none),
                        new Ir.Return(new Ir.Load(new Ir.LocalPlace("s")), none)));
        var g = new Ir.Lifted("p.C#g()I", Ir.Compiler.javac, List.of(), new Ir.Ret(Ir.Type.I, false, false),
                List.of(new Ir.Local("x", array), new Ir.Local("r", Ir.Type.I)), List.of(
                        new Ir.Assign("x", new Ir.Load(new Ir.StaticPlace(row)), none),
                        new Ir.AssignCall("r", new Ir.Call(f.id(), List.of(new Ir.Load(new Ir.LocalPlace("x")))), none),
                        new Ir.Return(new Ir.Load(new Ir.LocalPlace("r")), none)));
        var doc = new Ir.Document(List.of(f, g), List.of(), List.of(
                new Ir.ArrayConstant(row, 0, List.of(new Ir.ConstantArray(0, (Ir.ArrayType) array, List.of()))),
                new Ir.ScalarConstant(scalar, "3")));
        var emitted = LeanEmitter.emitWithSemProducts(doc);
        assertEquals(2, emitted.methods().size());
        String tv = emitted.files().get("Tv.lean");
        assertTrue(tv.contains("call.static"), tv);
        assertFalse(tv.contains("call.overlap"), tv);
        String preparation = "achates_tv_reference_direction " + irReference("doc")
                + " " + LeanNames.literal(f.id()) + " _root_.p.C.f _root_.Sem.Tv.Direction.";
        int forward = tv.indexOf(preparation + "forward");
        int backward = tv.indexOf(preparation + "backward");
        assertTrue(forward >= 0 && forward < backward, tv);
        assertTrue(backward < tv.indexOf("theorem p.C.f.tv"), tv);
        assertTrue(tv.indexOf("theorem p.C.f.tv") < tv.indexOf("theorem p.C.g.tv"), tv);
    }

    @Test
    @Tag("fast")
    void programNamesCannotOverwriteTheIrConstantsOrTheirAuxiliaries() throws Exception {
        String json = SpecExamples.load().get("add").json();
        for (String id : java.util.List.of("Ir#doc(II)I", "Ir#sha256(II)I", "Ir#helpers(II)I", "Ir.helpers.Child#f(II)I", "Ir.doc.Child#f(II)I")) {
            var doc = achates.ir.IrReader.read(json.replace("p.A#add(II)I", id).getBytes(java.nio.charset.StandardCharsets.UTF_8));
            var error = assertThrows(EmitException.class, () -> LeanEmitter.emitWithSemProducts(doc));
            assertTrue(error.getMessage().contains("reserved by Ir."), error.getMessage());
        }
    }

    @Test
    @Tag("fast")
    void stageOneListsConstructKindsAndWritesCoveredTheorems() throws Exception {
        var model = LeanEmitter.emitWithSemProducts(unaryDocument());
        String tv = model.files().get("Tv.lean");
        assertTrue(tv.startsWith("import AchatesProof\nimport Ir\nimport Funs\n"), tv);
        assertTrue(tv.contains("-- tv-method: \"p.A#neg(I)I\"\n"), tv);
        assertTrue(tv.contains("expr.unop") && tv.contains("op.ineg") && tv.contains("stmt.return") && tv.contains("type.I"), tv);
        assertEquals(1, tv.lines().filter(s -> s.equals("-- tv-covered: yes")).count());
        assertTrue(tv.contains("theorem p.A.neg.tv : _root_.Sem.tv _root_.Ir.doc \"p.A#neg(I)I\" _root_.p.A.neg [] [.clinitOk, .noStackOverflow, .noOom]"), tv);
        assertTrue(tv.contains("  achates_tv\n"), tv);
        assertFalse(tv.contains("achates_tv_checked "));
        var refused = LeanEmitter.emitWithSemProducts(SpecExamples.load().get("refused").document());
        assertEquals(List.of("-- tv-method: \"p.A#add(II)I\""), refused.files().get("Tv.lean").lines()
                .filter(s -> s.startsWith("-- tv-method:")).toList());
        assertTrue(refused.files().get("Ir.lean").contains(".refused"));
    }

    @Test
    @Tag("fast")
    void largePackagesJoinPendingChecksAfterEachBatchOfTheorems() throws Exception {
        var base = (Ir.Lifted) unaryDocument().methods().getFirst();
        List<Ir.Method> methods = IntStream.range(100, 357)
                .mapToObj(i -> (Ir.Method) new Ir.Lifted("p.A#m" + i + "(I)I", base.compiler(),
                        base.params(), base.ret(), base.locals(), base.body()))
                .toList();
        var doc = new Ir.Document(methods, List.of(), List.of());
        String tv = TvEmitter.module(doc, achates.own.OwnChecker.check(doc));
        String lastTheorem = null;
        int sinceCheck = 0;
        int checks = 0;
        for (String line : tv.lines().toList()) {
            if (line.startsWith("theorem ")) {
                int nameStart = "theorem ".length();
                lastTheorem = line.substring(nameStart, line.indexOf(' ', nameStart));
                assertTrue(++sinceCheck <= 8, line);
            } else if (line.startsWith("achates_tv_checked ")) {
                assertEquals(8, sinceCheck, line);
                assertEquals("achates_tv_checked _root_." + lastTheorem, line);
                checks++;
                sinceCheck = 0;
            }
        }
        assertEquals(32, checks);
        assertEquals(1, sinceCheck);
    }

    @Test
    @Tag("fast")
    void documentPartsArePreparedBeforePointSelectionAndTheorems() throws Exception {
        var base = (Ir.Lifted) unaryDocument().methods().getFirst();
        var methods = new ArrayList<Ir.Method>();
        var constants = new ArrayList<Ir.Constant>();
        methods.add(base);
        for (int i = 100; i < 357; i++) {
            var key = new Ir.FieldKey("p.Constants", "f" + i, Ir.Type.I);
            constants.add(new Ir.ScalarConstant(key, "1"));
            String parameterClass = switch (i) {
                case 100 -> "p.B";
                case 101 -> "p.C";
                default -> null;
            };
            List<Ir.Param> params = parameterClass == null ? base.params()
                    : List.of(new Ir.Param("x", new Ir.ClassType(parameterClass), false, false));
            String parameter = params.getFirst().type().descriptor();
            methods.add(new Ir.Lifted("p.A#other" + i + "(" + parameter + ")I", base.compiler(),
                    params, base.ret(), List.of(new Ir.Local("r", Ir.Type.I)),
                    List.of(new Ir.Assign("r", new Ir.Load(new Ir.StaticPlace(key)), Optional.empty()),
                            new Ir.Return(new Ir.Load(new Ir.LocalPlace("r")), Optional.empty()))));
        }
        var fields = IntStream.range(0, 128)
                .mapToObj(i -> new Ir.FieldRecord("f" + i, "I", true, false, false)).toList();
        var classes = List.of(new Ir.ClassRecord("p.B", Ir.ClassKind.FINAL, "p.C", fields),
                new Ir.ClassRecord("p.C", Ir.ClassKind.FINAL, "java.lang.Object", fields.subList(0, 127)));
        var doc = new Ir.Document(methods, classes, constants);
        var checked = achates.own.OwnChecker.check(unaryDocument());
        String ir = achates.ir.IrLeanWriter.text(doc, achates.ir.IrLeanWriter.canonicalSha256(doc));
        String tv = TvEmitter.module(doc, checked);

        for (String field : List.of("methods", "classes", "constants")) {
            String firstPart = "#" + field + field + "part0";
            String secondPart = "#" + field + field + "part1";
            assertTrue(ir.contains("def «" + firstPart + "»") && ir.contains("def «" + secondPart + "»"), ir);
            String schedule = "achates_tv_source " + irReference(firstPart) + "\n"
                    + "achates_tv_source " + irReference(secondPart) + "\n"
                    + "achates_tv_writer_source " + irReference(field) + "\n";
            assertTrue(tv.contains(schedule), tv);
        }
        String firstMethods = irReference("#methodsmethodspart0");
        String secondMethods = irReference("#methodsmethodspart1");
        String documentMethods = irReference("methods");
        String selection = "\nachates_tv_select_ordered " + documentMethods + " \"p.A#neg(I)I\"\n";
        assertTrue(tv.contains(selection), tv);
        for (String preparation : List.of("achates_tv_order_key " + firstMethods + " 0",
                "achates_tv_order_key " + secondMethods + " 0", "achates_tv_order " + documentMethods)) {
            int offset = tv.indexOf(preparation);
            assertTrue(offset >= 0 && offset < tv.indexOf(selection), preparation);
        }
        assertEquals(1, tv.lines().filter(line -> line.startsWith("achates_tv_select_ordered ")
                && line.endsWith(" \"p.A#neg(I)I\"")).count());
        assertTrue(tv.indexOf(selection) < tv.indexOf("theorem p.A.neg.tv"), tv);
        String active = "(achates_tv_active% \"active:p.A#neg(I)I:0\")";
        assertTrue(tv.contains("achates_tv_order_key " + active + " 0\n"));
        assertTrue(tv.contains("achates_tv_reached_member " + active + " \"p.A#neg(I)I\"\n"));
        assertFalse(tv.contains("achates_tv_sparse_inactive "));
        assertFalse(tv.contains("achates_tv_live_select "));
        assertFalse(tv.contains("achates_tv_call_part_subset "));
        assertTrue(tv.contains("achates_tv_reached_index " + irReference("doc") + " " + active + "\n"));
        assertTrue(tv.contains("achates_tv_activation_complete _root_.Ir.doc \"p.A#neg(I)I\" (achates_tv_active% \"active:p.A#neg(I)I:0\")\n\n"
                + "achates_tv_reads _root_.Ir.doc \"p.A#neg(I)I\"\n\n"
                + "achates_tv_empty_reads _root_.Ir.doc \"p.A#neg(I)I\"\n"));
        String wordClosure = "achates_tv_word_closed_part " + irReference("doc") + " "
                + irReference("classes") + "\n";
        String wordScan = "achates_tv_reached_part " + irReference("doc") + " " + active + " " + active + "\n";
        String words = "achates_tv_words _root_.Ir.doc \"p.A#neg(I)I\"\n";
        assertTrue(tv.contains(wordClosure) && tv.indexOf(wordClosure) < tv.indexOf(wordScan), tv);
        assertTrue(tv.contains(wordScan) && tv.indexOf(wordScan) < tv.indexOf(words), tv);
        assertTrue(tv.contains(words) && tv.indexOf(words) < tv.indexOf("theorem p.A.neg.tv"), tv);
        assertFalse(tv.contains("achates_tv_word_seen "));
        assertFalse(tv.contains("PreparedClassWords.superPredicate"));
        var classStages = List.of(
                "achates_tv_super_slice " + irReference("#classesclassespart0") + " 0",
                "achates_tv_super_slice_after " + irReference("#classesclassespart1") + " 0 "
                        + irReference("#classesclassespart0"),
                "achates_tv_super_index " + irReference("classes"),
                "achates_tv_select_ordered " + irReference("classes") + " \"p.C\"",
                "achates_tv_class_chain _root_.Ir.doc \"java.lang.Object\"",
                "achates_tv_class_chain _root_.Ir.doc \"p.C\"",
                "achates_tv_class_fields _root_.Ir.doc \"p.C\"",
                "achates_tv_class_chain _root_.Ir.doc \"p.B\"",
                "achates_tv_class_fields _root_.Ir.doc \"p.B\"",
                "achates_tv_class_predicate " + irReference("#classesclassespart0") + " _root_.AchatesProof.Tv.ClassFacts.notValueCandidate",
                "achates_tv_source " + irReference("classes"),
                "achates_tv_class_type_plain " + irReference("doc") + " false \"p.B\"",
                "theorem p.A.neg.tv");
        int previous = -1;
        for (String stage : classStages) {
            int position = tv.indexOf(stage);
            assertTrue(position > previous, stage);
            previous = position;
        }
    }

    @Test
    @Tag("fast")
    void stageTwoDoesNotCoverMissingLiftedTargetsEvenWithAnAcceptedVerdict() throws Exception {
        var original = unaryDocument();
        var checked = achates.own.OwnChecker.check(achates.ir.IrWriter.write(original));
        var caller = new Ir.Lifted("p.A#neg(I)I", Ir.Compiler.assembler,
                List.of(new Ir.Param("x", Ir.Type.I, false, false)), new Ir.Ret(Ir.Type.I, false, false),
                List.of(), List.of(new Ir.AssignCall("x", new Ir.Call("lib.Unknown#f(I)I",
                        List.of(new Ir.Load(new Ir.LocalPlace("x")))), Optional.empty()),
                        new Ir.Return(new Ir.Load(new Ir.LocalPlace("x")), Optional.empty())));
        String tv = TvEmitter.module(new Ir.Document(List.of(caller)), checked);
        assertTrue(tv.contains("call.external"), tv);
        assertTrue(tv.contains("call.static"), tv);
        assertTrue(tv.contains("-- tv-covered: no\n"), tv);
        assertFalse(tv.contains("theorem p.A.neg.tv"), tv);
    }

    /** An unsigned return is a stage-4 kind (flag.unsigned), uncovered by stages 1 to 3;
     * the flag needs an entirely kotlinc document (V-FLAG-1). */
    private static Ir.Lifted scalarCall(String id, String target, boolean unsupported) {
        var locals = new java.util.ArrayList<Ir.Local>();
        locals.add(new Ir.Local("r", Ir.Type.I));
        var code = new java.util.ArrayList<Ir.Code>();
        code.add(new Ir.AssignCall("r", new Ir.Call(target, List.of(new Ir.Load(new Ir.LocalPlace("x")))), Optional.empty()));
        code.add(new Ir.Return(new Ir.Load(new Ir.LocalPlace("r")), Optional.empty()));
        return new Ir.Lifted(id, Ir.Compiler.kotlinc,
                List.of(new Ir.Param("x", Ir.Type.I, false, false)), new Ir.Ret(Ir.Type.I, false, unsupported), locals, code);
    }

    @Test
    @Tag("fast")
    void coveredCallersRequireCoveredCalleesTransitively() throws Exception {
        String leafId = "p.C#cLeaf(I)I", middleId = "p.C#bMiddle(I)I", rootId = "p.C#aRoot(I)I";
        var leaf = new Ir.Lifted(leafId, Ir.Compiler.kotlinc,
                List.of(new Ir.Param("x", Ir.Type.I, false, false)), new Ir.Ret(Ir.Type.I, false, true),
                List.of(), List.of(new Ir.Return(new Ir.Load(new Ir.LocalPlace("x")), Optional.empty())));
        var doc = new Ir.Document(List.of(scalarCall(rootId, middleId, false), scalarCall(middleId, leafId, false), leaf));
        var checked = achates.own.OwnChecker.check(achates.ir.IrWriter.write(doc));
        for (String id : List.of(rootId, middleId, leafId)) assertTrue(checked.accepted(id).isPresent(), id);
        String tv = TvEmitter.module(doc, checked, stageThreeTable());
        assertEquals(3, tv.lines().filter(s -> s.equals("-- tv-covered: no")).count());
        assertFalse(tv.contains("theorem "), tv);
    }

    @Test
    @Tag("fast")
    void coverageKeepsScalarRecursiveSccsAndPropagatesAnUnsupportedMember() throws Exception {
        String a = "p.C#a(I)I", b = "p.C#b(I)I";
        for (boolean unsupported : List.of(false, true)) {
            var doc = new Ir.Document(List.of(scalarCall(a, b, false), scalarCall(b, a, unsupported)));
            var checked = achates.own.OwnChecker.check(achates.ir.IrWriter.write(doc));
            assertTrue(checked.accepted(a).isPresent());
            assertTrue(checked.accepted(b).isPresent());
            String tv = TvEmitter.module(doc, checked, stageThreeTable());
            assertEquals(unsupported ? 0 : 2, tv.lines().filter(s -> s.startsWith("theorem ")).count(), tv);
            assertEquals(2, tv.lines().filter(s -> s.equals("-- tv-covered: " + (unsupported ? "no" : "yes"))).count(), tv);
        }
    }

    @Test
    @Tag("fast")
    void validationBoundaryCoversTheLoopAndItsCallerOnlyAtTheFace() throws Exception {
        String runId = "p.C#run(II[I)I";
        String callerId = "p.C#caller(II[I)I";
        var params = List.of(new Ir.Param("n", Ir.Type.I, false, false),
                new Ir.Param("y", Ir.Type.I, false, false),
                new Ir.Param("t", new Ir.ArrayType(Ir.Type.I), false, false));
        var returns = new Ir.Ret(Ir.Type.I, false, false);
        var n = new Ir.Load(new Ir.LocalPlace("n"));
        var y = new Ir.Load(new Ir.LocalPlace("y"));
        var t = new Ir.Load(new Ir.LocalPlace("t"));
        var x = new Ir.Load(new Ir.LocalPlace("x"));
        var i = new Ir.Load(new Ir.LocalPlace("i"));
        var z = new Ir.Load(new Ir.LocalPlace("z"));
        var zero = new Ir.Const(Ir.Type.I, "0");
        var one = new Ir.Const(Ir.Type.I, "1");
        var caller = new Ir.Lifted(callerId, Ir.Compiler.javac, params, returns,
                List.of(new Ir.Local("r", Ir.Type.I)),
                List.of(new Ir.AssignCall("r", new Ir.Call(runId, List.of(n, y, t)), Optional.empty()),
                        new Ir.Return(new Ir.Load(new Ir.LocalPlace("r")), Optional.empty())));
        for (int size : List.of(384, 385)) {
            var body = new java.util.ArrayList<Ir.Code>();
            body.add(new Ir.If(new Ir.Cmp(Ir.CmpOp.icmpge, i, n),
                    List.of(new Ir.Break(0)), List.of(), Optional.empty()));
            var step = new Ir.Assign("x", new Ir.Binop(Ir.BinOp.iadd, x, y), Optional.empty());
            for (int j = 0; j < size; j++) body.add(step);
            body.add(new Ir.If(new Ir.Cmp(Ir.CmpOp.icmpne, new Ir.Binop(Ir.BinOp.iand, i, one), zero),
                    List.of(new Ir.Assign("x", new Ir.Binop(Ir.BinOp.iadd, x, new Ir.Const(Ir.Type.I, "-1")), Optional.empty())),
                    List.of(new Ir.Assign("x", new Ir.Binop(Ir.BinOp.iadd, x, one), Optional.empty())), Optional.empty()));
            body.add(new Ir.Assign("i", new Ir.Binop(Ir.BinOp.iadd, i, one), Optional.empty()));
            var run = new Ir.Lifted(runId, Ir.Compiler.javac, params, returns,
                    List.of(new Ir.Local("x", Ir.Type.I), new Ir.Local("z", Ir.Type.J), new Ir.Local("i", Ir.Type.I)),
                    List.of(new Ir.Assign("x", one, Optional.empty()),
                            new Ir.Assign("z", new Ir.Const(Ir.Type.J, "2"), Optional.empty()),
                            new Ir.Assign("i", zero, Optional.empty()), new Ir.Loop(0, body),
                            new Ir.Return(new Ir.Binop(Ir.BinOp.iadd, x, new Ir.Conv(Ir.ConvOp.l2i, z)), Optional.empty())));
            var doc = new Ir.Document(List.of(caller, run));
            var checked = achates.own.OwnChecker.check(doc);
            assertTrue(checked.accepted(runId).isPresent());
            assertTrue(checked.accepted(callerId).isPresent());
            var files = LeanEmitter.emit(doc).files();
            assertTrue(files.get("Funs.lean").contains("def p.C.run.loop0 "));
            String tv = files.get("Tv.lean");
            assertEquals(2, tv.lines().filter(s -> s.startsWith("-- tv-method:")).count(), tv);
            if (size == 384) {
                assertEquals(2, tv.lines().filter(s -> s.startsWith("theorem ")).count(), tv);
                assertTrue(tv.contains("theorem p.C.caller.tv "), tv);
                assertTrue(tv.indexOf("theorem p.C.run.tv ") < tv.indexOf("theorem p.C.caller.tv "), tv);
            } else {
                assertTrue(tv.contains("-- tv-kinds: call.component,"), tv);
                assertEquals(2, tv.lines().filter(s -> s.equals("-- tv-covered: no")).count(), tv);
                assertFalse(tv.contains("theorem "), tv);
            }
        }
    }

    @Test
    @Tag("fast")
    void validationBoundaryLimitsTheWidthOfLoopFunctions() throws Exception {
        var params = scalarParameters(1);
        var returnType = new Ir.Ret(Ir.Type.I, false, false);
        var zero = new Ir.Const(Ir.Type.I, "0");
        var one = new Ir.Const(Ir.Type.I, "1");
        var n = new Ir.Load(new Ir.LocalPlace("p0"));
        var i = new Ir.Load(new Ir.LocalPlace("i"));
        var acc = new Ir.Load(new Ir.LocalPlace("acc"));
        String id = "p.C#run(I)I";
        var caller = cycleCall("caller", params, id, List.of(n), false);
        for (int width : List.of(48, 49)) {
            var locals = new ArrayList<>(List.of(new Ir.Local("i", Ir.Type.I), new Ir.Local("acc", Ir.Type.I)));
            var body = new ArrayList<Ir.Code>(List.of(new Ir.Assign("i", zero, Optional.empty()),
                    new Ir.Assign("acc", zero, Optional.empty())));
            Ir.Expr sum = acc;
            for (int j = 0; j < width - 3; j++) {
                String name = "v" + j;
                locals.add(new Ir.Local(name, Ir.Type.I));
                body.add(new Ir.Assign(name, new Ir.Const(Ir.Type.I, Integer.toString(j)), Optional.empty()));
                sum = new Ir.Binop(Ir.BinOp.ixor, sum, new Ir.Load(new Ir.LocalPlace(name)));
            }
            var loop = List.<Ir.Code>of(
                    new Ir.If(new Ir.Cmp(Ir.CmpOp.icmpge, i, n), List.of(new Ir.Break(0)), List.of(), Optional.empty()),
                    new Ir.Assign("acc", sum, Optional.empty()),
                    new Ir.If(new Ir.Cmp(Ir.CmpOp.icmpeq, new Ir.Binop(Ir.BinOp.iand, i, one), zero),
                            List.of(new Ir.Assign("v0", n, Optional.empty())),
                            List.of(new Ir.Assign("v0", i, Optional.empty())), Optional.empty()),
                    new Ir.Assign("i", new Ir.Binop(Ir.BinOp.iadd, i, one), Optional.empty()));
            body.add(new Ir.Loop(0, loop));
            body.add(new Ir.Return(acc, Optional.empty()));
            var run = new Ir.Lifted(id, Ir.Compiler.javac, params, returnType, locals, body);
            var doc = new Ir.Document(List.of(caller, run));
            var block = achates.own.OwnChecker.check(doc).fixpointBlocks().values().iterator().next();
            assertEquals(width, block.functions().stream().mapToLong(f -> f.parameters()).max().orElseThrow());
            assertComponentCoverage(doc, List.of("p.C.run"), width == 48);
        }
    }

    @Test
    @Tag("fast")
    void validationBoundaryLimitsMethodWidthAndTotalMethodParameters() throws Exception {
        checkCycleCoverage(List.of(16, 16), true);
        checkCycleCoverage(List.of(17, 17), false);
        checkCycleCoverage(IntStream.range(0, 13).mapToObj(i -> i < 11 ? 10 : 9).toList(), true);
        checkCycleCoverage(java.util.Collections.nCopies(13, 10), false);
    }

    private static List<Ir.Param> scalarParameters(int count) {
        return IntStream.range(0, count).mapToObj(i -> new Ir.Param("p" + i, Ir.Type.I, false, false)).toList();
    }

    private static String scalarId(String name, int width) {
        return "p.C#" + name + "(" + "I".repeat(width) + ")I";
    }

    private static Ir.Lifted cycleCall(String name, List<Ir.Param> params, String target,
                                       List<Ir.Expr> args, boolean recursive) {
        var code = new ArrayList<Ir.Code>();
        var zero = new Ir.Const(Ir.Type.I, "0");
        if (recursive) {
            var p0 = new Ir.Load(new Ir.LocalPlace("p0"));
            code.add(new Ir.If(new Ir.Cmp(Ir.CmpOp.icmple, p0, zero),
                    List.of(new Ir.Return(zero, Optional.empty())), List.of(), Optional.empty()));
        }
        code.add(new Ir.AssignCall("r", new Ir.Call(target, args), Optional.empty()));
        var result = new Ir.Load(new Ir.LocalPlace("r"));
        code.add(new Ir.Return(result, Optional.empty()));
        return new Ir.Lifted(scalarId(name, params.size()), Ir.Compiler.javac, params,
                new Ir.Ret(Ir.Type.I, false, false), List.of(new Ir.Local("r", Ir.Type.I)), code);
    }

    private static void checkCycleCoverage(List<Integer> widths, boolean covered) throws Exception {
        var methods = new ArrayList<Ir.Method>();
        var names = new ArrayList<String>();
        var callerArgs = scalarParameters(widths.getFirst());
        methods.add(cycleCall("caller", callerArgs, scalarId("m0", widths.getFirst()),
                callerArgs.stream().<Ir.Expr>map(p -> new Ir.Load(new Ir.LocalPlace(p.name()))).toList(), false));
        for (int i = 0; i < widths.size(); i++) {
            String name = "m" + i;
            int width = widths.get(i);
            int next = (i + 1) % widths.size();
            int nextWidth = widths.get(next);
            var p0 = new Ir.Load(new Ir.LocalPlace("p0"));
            var one = new Ir.Const(Ir.Type.I, "1");
            var args = new ArrayList<Ir.Expr>();
            args.add(new Ir.Binop(Ir.BinOp.isub, p0, one));
            for (int j = 1; j < nextWidth; j++) {
                args.add(new Ir.Load(new Ir.LocalPlace("p" + Math.min(j, width - 1))));
            }
            methods.add(cycleCall(name, scalarParameters(width), scalarId("m" + next, nextWidth), args, true));
            names.add("p.C." + name);
        }
        methods.sort(java.util.Comparator.comparing(Ir.Method::id));
        var doc = new Ir.Document(methods);
        var block = achates.own.OwnChecker.check(doc).fixpointBlocks().values().iterator().next();
        assertEquals(widths.size(), block.n());
        assertEquals(widths.stream().mapToLong(Integer::longValue).sum(),
                block.functions().stream().mapToLong(f -> f.parameters()).sum());
        assertComponentCoverage(doc, names, covered);
    }

    private static void assertComponentCoverage(Ir.Document doc, List<String> members, boolean covered) throws Exception {
        var checked = achates.own.OwnChecker.check(doc);
        for (Ir.Method method : doc.methods()) assertTrue(checked.accepted(method.id()).isPresent(), method.id());
        var files = LeanEmitter.emit(doc).files();
        String funs = files.get("Funs.lean");
        String tv = files.get("Tv.lean");
        assertTrue(funs.contains("def p.C.caller "), funs);
        assertEquals(covered, tv.contains("theorem p.C.caller.tv "), tv);
        for (String name : members) {
            assertTrue(funs.contains("def " + name + " "), funs);
            assertEquals(covered, tv.contains("theorem " + name + ".tv "), tv);
        }
        assertEquals(covered ? 0 : members.size(),
                tv.lines().filter(s -> s.startsWith("-- tv-kinds: call.component")).count(), tv);
        assertEquals(covered ? 0 : members.size() + 1L,
                tv.lines().filter(s -> s.equals("-- tv-covered: no")).count(), tv);
    }

    @Test
    @Tag("fast")
    void proofsVisitTransitiveCalleesBeforeCallers() throws Exception {
        String a = "p.C#a(I)I", b = "p.C#b(I)I", z = "p.C#z(I)I";
        var leaf = new Ir.Lifted(z, Ir.Compiler.kotlinc,
                List.of(new Ir.Param("x", Ir.Type.I, false, false)), new Ir.Ret(Ir.Type.I, false, false),
                List.of(), List.of(new Ir.Return(new Ir.Load(new Ir.LocalPlace("x")), Optional.empty())));
        var doc = new Ir.Document(List.of(scalarCall(a, b, false), scalarCall(b, z, false), leaf));
        var checked = achates.own.OwnChecker.check(achates.ir.IrWriter.write(doc));
        String tv = TvEmitter.module(doc, checked);
        assertEquals(3, tv.lines().filter(s -> s.startsWith("theorem ")).count(), tv);
        assertTrue(tv.indexOf("theorem p.C.z.tv") < tv.indexOf("theorem p.C.b.tv"), tv);
        assertTrue(tv.indexOf("theorem p.C.b.tv") < tv.indexOf("theorem p.C.a.tv"), tv);
        assertEquals(tv, TvEmitter.module(doc, checked));
    }

    @Test
    @Tag("fast")
    void singletonFactsPrecedePublicationAndProofs() throws Exception {
        String id = "p.C#recur(I)I";
        var doc = new Ir.Document(List.of(scalarCall(id, id, false)));
        var checked = achates.own.OwnChecker.check(doc);
        String tv = TvEmitter.module(doc, checked);
        String[] steps = {
            "achates_tv_scalar_row " + irReference("doc"),
            "achates_tv_scalar_part " + irReference("doc"),
            "achates_tv_scalar_frame " + irReference("doc"),
            "achates_tv_singleton_component " + irReference("doc") + " _root_.p.C.recur \"method\"",
            "achates_tv_fixed_point_equation " + irReference("doc") + " ? _root_.p.C.recur",
            "achates_tv_singleton_step " + irReference("doc") + " _root_.p.C.recur",
            "achates_tv_source " + irReference("methods"),
            "achates_tv_source " + irReference("constants"),
            "theorem p.C.recur.tv"
        };
        int previous = -1;
        for (String step : steps) {
            int position = tv.indexOf(step);
            assertTrue(position > previous, step + "\n" + tv);
            previous = position;
        }
    }

    @Test
    @Tag("fast")
    void recursiveComponentFollowsItsExternalCalleesAndKeepsDocumentOrder() throws Exception {
        String a = "p.C#a(I)I", b = "p.C#b(I)I", z = "p.C#z(I)I";
        var base = scalarCall(b, a, false);
        var code = new java.util.ArrayList<Ir.Code>(base.code());
        code.add(1, new Ir.AssignCall("r", new Ir.Call(z, List.of(new Ir.Load(new Ir.LocalPlace("x")))),
                Optional.empty()));
        var middle = new Ir.Lifted(base.id(), base.compiler(), base.params(), base.ret(), base.locals(), code);
        var leaf = new Ir.Lifted(z, Ir.Compiler.kotlinc,
                List.of(new Ir.Param("x", Ir.Type.I, false, false)), new Ir.Ret(Ir.Type.I, false, false),
                List.of(), List.of(new Ir.Return(new Ir.Load(new Ir.LocalPlace("x")), Optional.empty())));
        var doc = new Ir.Document(List.of(scalarCall(a, b, false), middle, leaf));
        var checked = achates.own.OwnChecker.check(achates.ir.IrWriter.write(doc));
        String tv = TvEmitter.module(doc, checked);
        assertEquals(3, tv.lines().filter(s -> s.startsWith("theorem ")).count(), tv);
        assertTrue(tv.indexOf("theorem p.C.z.tv") < tv.indexOf("theorem p.C.a.tv"), tv);
        assertTrue(tv.indexOf("theorem p.C.a.tv") < tv.indexOf("theorem p.C.b.tv"), tv);
        assertTrue(tv.contains("achates_tv_helper_scope " + irReference("doc") + " _root_.p.C.b \"excluded\""), tv);
        int order = tv.indexOf("achates_tv_helper_order_finish " + irReference("doc") + " _root_.p.C.a \"method\" 2");
        assertTrue(order >= 0 && order < tv.indexOf("theorem p.C.z.tv"), tv);
        assertEquals(4, tv.lines().filter(line -> line.startsWith("achates_tv_scalar_row ")).count(), tv);
        assertEquals(3, tv.lines().filter(line -> line.startsWith("achates_tv_scalar_frame ")).count(), tv);
        assertEquals(tv, TvEmitter.module(doc, checked));
    }

    @Test
    @Tag("fast")
    void stageFourCoversUnsignedBoundariesAfterTheirKindIsActivated() throws Exception {
        var leaf = new Ir.Lifted("p.C#u(I)I", Ir.Compiler.kotlinc,
                List.of(new Ir.Param("x", Ir.Type.I, false, true)), new Ir.Ret(Ir.Type.I, false, true),
                List.of(), List.of(new Ir.Return(new Ir.Load(new Ir.LocalPlace("x")), Optional.empty())));
        var doc = new Ir.Document(List.of(leaf));
        var checked = achates.own.OwnChecker.check(achates.ir.IrWriter.write(doc));
        assertTrue(checked.accepted(leaf.id()).isPresent());
        String tv = TvEmitter.module(doc, checked);
        assertTrue(tv.contains("-- Translation validation, stage 4 "), tv);
        assertTrue(tv.contains("flag.unsigned"), tv);
        assertTrue(tv.contains("-- tv-covered: yes\n"), tv);
        assertEquals(1, tv.lines().filter(line -> line.startsWith("theorem ")).count(), tv);
        assertFalse(TvEmitter.module(doc, checked, stageThreeTable()).contains("theorem "));
    }

    @Test
    @Tag("fast")
    void stageTwoTableLabelsCoveredPackagesAndKeepsUncoveredPackagesAtZero() throws Exception {
        var doc = unaryDocument();
        var checked = achates.own.OwnChecker.check(achates.ir.IrWriter.write(doc));
        String firstStage = "1 expr.unop\n1 expr.load\n1 place.local\n1 op.ineg\n"
                + "1 stmt.return\n1 type.I\n1 word.clinit_ok\n1 word.no_stack_overflow\n1 word.no_oom\n";
        String tv = TvEmitter.module(doc, checked, firstStage + "2 stmt.loop\n");
        assertTrue(tv.contains("-- Translation validation, stage 2 "), tv);
        assertTrue(tv.contains("-- tv-covered: yes\n"), tv);
        assertTrue(tv.contains("theorem p.A.neg.tv"), tv);
        String none = TvEmitter.module(doc, checked, "2 stmt.loop\n");
        assertTrue(none.contains("-- Translation validation, stage 0 "), none);
        assertTrue(none.contains("-- tv-covered: no\n"), none);
        assertFalse(none.contains("theorem p.A.neg.tv"), none);
    }

    @Test
    @Tag("fast")
    void stageTableRejectsMalformedFutureAndDuplicateEntries() throws Exception {
        var doc = unaryDocument();
        var checked = achates.own.OwnChecker.check(achates.ir.IrWriter.write(doc));
        for (String data : List.of("0 stmt.loop", "5 stmt.loop", "02 stmt.loop", "2", "2 stmt.loop extra",
                "1 stmt.return\n2 stmt.return", "2 stmt.loop\n2 stmt.loop")) {
            assertThrows(IllegalStateException.class, () -> TvEmitter.module(doc, checked, data), data);
        }
    }

    @Test
    @Tag("fast")
    void theScalarStageCoversBinaryExpressionsAndBlocks() throws Exception {
        var binary = LeanEmitter.emit(SpecExamples.load().get("add").document());
        assertEquals(1, binary.methods().size());
        assertTrue(binary.files().get("Tv.lean").contains("expr.binop"));
        assertTrue(binary.files().get("Tv.lean").contains("-- tv-covered: yes\n"));
        assertEquals(1, binary.files().get("Tv.lean").lines().filter(s -> s.startsWith("theorem ")).count());
        var original = (Ir.Lifted) unaryDocument().methods().getFirst();
        var blocked = new Ir.Lifted(original.id(), original.compiler(), original.params(), original.ret(),
                original.locals(), List.of(new Ir.Block(0, original.code())));
        var model = LeanEmitter.emit(new Ir.Document(List.of(blocked)));
        assertEquals(1, model.methods().size());
        String tv = model.files().get("Tv.lean");
        assertTrue(tv.contains("stmt.block"), tv);
        assertTrue(tv.contains("-- tv-covered: yes\n"), tv);
        assertTrue(tv.contains("theorem p.A.neg.tv"), tv);
    }

    @Test
    @Tag("fast")
    void theScalarStageCoversIfWithoutBinaryExpressions() throws Exception {
        var original = (Ir.Lifted) unaryDocument().methods().getFirst();
        var branch = new Ir.If(new Ir.Cmp(Ir.CmpOp.icmpge, new Ir.Load(new Ir.LocalPlace("x")),
                new Ir.Const(Ir.Type.I, "0")), original.code(), original.code(), Optional.empty());
        var model = LeanEmitter.emit(new Ir.Document(List.of(new Ir.Lifted(original.id(), original.compiler(),
                original.params(), original.ret(), original.locals(), List.of(branch)))));
        assertEquals(1, model.methods().size());
        String tv = model.files().get("Tv.lean");
        assertTrue(tv.contains("stmt.if"), tv);
        assertFalse(tv.contains("expr.binop"), tv);
        assertTrue(tv.contains("-- tv-covered: yes\n"), tv);
        assertTrue(tv.contains("theorem p.A.neg.tv"), tv);
    }

    @Test
    @Tag("fast")
    void tvImportsExactlyTheThreeModulesInNaming() throws Exception {
        for (var doc : List.of(unaryDocument(), SpecExamples.load().get("refused").document())) {
            String tv = LeanEmitter.emit(doc).files().get("Tv.lean");
            assertEquals(List.of("import AchatesProof", "import Ir", "import Funs"),
                    tv.lines().filter(line -> line.startsWith("import ")).toList(), tv);
            LeanEmitter.check(java.util.Map.of("Tv.lean", tv));
        }
        for (String module : List.of("AchatesProof.Tv.Tactic", "AchatesProof.Result", "AchatesExec",
                "AchatesExec.Sem", "Lean", "Types", "Consts", "Bridge", "Main", "Tv")) {
            var error = assertThrows(EmitException.class, () -> LeanEmitter.check(java.util.Map.of(
                    "Tv.lean", "import AchatesProof\nimport Ir\nimport Funs\nimport " + module + "\n")), module);
            assertTrue(error.getMessage().contains("has the import 'import " + module + "'"), error.getMessage());
        }
    }

    @Test
    @Tag("gate")
    void theDataAndProofProductsElaborateIndependentlyOfMain() throws Exception {
        var model = LeanEmitter.emitWithSemProducts(unaryDocument());
        try (var packageBuild = LeanScratch.build(model)) {
            var result = packageBuild.buildModule("Tv");
            assertEquals(0, result.exit(), result.out() + result.err());
            assertFalse((result.out() + result.err()).contains("warning:"), result.out() + result.err());
        }
    }

    @Test
    @Tag("gate")
    void scalarConstantsCloseBothHeapPreservationAndResultAgreement() throws Exception {
        var method = new Ir.Lifted("p.A#negatedThree()I", Ir.Compiler.assembler,
                List.of(), new Ir.Ret(Ir.Type.I, false, false), List.of(),
                List.of(new Ir.Return(new Ir.Unop(Ir.UnOp.ineg, new Ir.Const(Ir.Type.I, "3")), Optional.empty())));
        var model = LeanEmitter.emit(new Ir.Document(List.of(method)));
        assertTrue(model.files().get("Tv.lean").contains("theorem p.A.negatedThree.tv"));
        try (var packageBuild = LeanScratch.build(model)) {
            var result = packageBuild.buildModule("Tv");
            assertEquals(0, result.exit(), result.out() + result.err());
            assertFalse((result.out() + result.err()).contains("warning:"), result.out() + result.err());
        }
    }

    @Test
    @Tag("gate")
    void aChangedArithmeticModelFailsTranslationValidation() throws Exception {
        var model = LeanEmitter.emit(unaryDocument());
        var files = new java.util.LinkedHashMap<>(model.files());
        String original = files.get("Funs.lean");
        String changed = original.replace("_root_.Java.ineg", "(fun x => x)");
        assertNotEquals(original, changed);
        files.put("Funs.lean", changed);
        try (var packageBuild = LeanScratch.build(new Emitted(files, model.methods(), model.notEmitted()))) {
            var result = packageBuild.buildModule("Tv");
            assertNotEquals(0, result.exit(), result.out() + result.err());
            assertTrue((result.out() + result.err()).contains("achates_tv: p.A#neg(I)I: stuck at statement /body/0 (return), forward"), result.out() + result.err());
        }
    }
    private static Ir.Document markerDocument() {
        return markerDocument("neg");
    }

    private static Ir.Document markerDocument(String stem) {
        var none = Optional.<Integer>empty();
        var neg = (Ir.Lifted) unaryDocument().methods().getFirst();
        var helper = new Ir.Lifted("p.A#" + stem + "$default(ILjava/lang/Object;)I", Ir.Compiler.assembler,
                List.of(new Ir.Param("x", Ir.Type.I, false, false),
                        new Ir.Param("marker", new Ir.ClassType("java.lang.Object"), false, false, true)),
                new Ir.Ret(Ir.Type.I, false, false), List.of(new Ir.Local("r", Ir.Type.I)), List.of(
                        new Ir.AssignCall("r", new Ir.Call(neg.id(), List.of(new Ir.Load(new Ir.LocalPlace("x")))), none),
                        new Ir.Return(new Ir.Load(new Ir.LocalPlace("r")), none)));
        var caller = new Ir.Lifted("p.A#useDefault(I)I", Ir.Compiler.assembler,
                List.of(new Ir.Param("x", Ir.Type.I, false, false)), new Ir.Ret(Ir.Type.I, false, false),
                List.of(new Ir.Local("r", Ir.Type.I)), List.of(
                        new Ir.AssignCall("r", new Ir.Call(helper.id(), List.of(new Ir.Load(new Ir.LocalPlace("x")))), none),
                        new Ir.Return(new Ir.Load(new Ir.LocalPlace("r")), none)));
        return new Ir.Document(java.util.stream.Stream.of(helper, neg, caller)
                .sorted(java.util.Comparator.comparing(Ir.Lifted::id)).map(m -> (Ir.Method) m).toList());
    }

    @Test
    @Tag("fast")
    void callableMarkerHelpersDoNotRemoveTheirOrdinaryCallersFromCoverage() throws Exception {
        var doc = markerDocument();
        var helper = (Ir.Lifted) doc.methods().getFirst();
        var checked = achates.own.OwnChecker.check(doc);
        assertTrue(checked.accepted(helper.id()).isEmpty());
        assertTrue(checked.callable().containsKey(helper.id()));
        String tv = TvEmitter.module(doc, checked);
        assertEquals(2, tv.lines().filter(l -> l.startsWith("theorem ")).count(), tv);
        String command = "achates_tv_helper _root_.Ir.doc " + LeanNames.literal(helper.id())
                + " _root_." + checked.callable().get(helper.id()).lean();
        assertEquals(1, tv.lines().filter(line -> line.equals(command)).count(), tv);
        assertTrue(tv.indexOf(command) < tv.indexOf("theorem p.A.useDefault.tv"), tv);
        assertTrue(tv.indexOf("theorem p.A.neg.tv") < tv.indexOf(command), tv);
        assertFalse(tv.contains("theorem " + checked.callable().get(helper.id()).lean() + ".tv"), tv);
        assertFalse(TvEmitter.module(doc, checked, stageThreeTable()).contains("achates_tv_helper"));
        assertFalse(tv.contains("def "), tv);
        assertTrue(tv.contains("theorem p.A.useDefault.tv"), tv);
        assertFalse(tv.contains("-- tv-covered: no"), tv);
        assertFalse(TvEmitter.entries(doc, checked).contains(helper.id()));
    }

    @Test
    @Tag("fast")
    void calleeReadScopeAndPrefixedMethodHaveDistinctHandles() throws Exception {
        var noLine = Optional.<Integer>empty();
        var arg = new Ir.Param("x", Ir.Type.I, false, false);
        var ret = new Ir.Ret(Ir.Type.I, false, false);
        var x = new Ir.Load(new Ir.LocalPlace("x"));
        var r = new Ir.Load(new Ir.LocalPlace("r"));
        var resultLocal = List.of(new Ir.Local("r", Ir.Type.I));
        var target = new Ir.Lifted("rv.M#t(I)I", Ir.Compiler.kotlinc, List.of(arg), ret, List.of(),
                List.of(new Ir.Return(new Ir.Binop(Ir.BinOp.iadd, x, new Ir.Const(Ir.Type.I, "1")), noLine)));
        var marker = new Ir.Param("marker", new Ir.ClassType("java.lang.Object"), false, false, true);
        var helper = new Ir.Lifted("rv.M#h$default(ILjava/lang/Object;)I", Ir.Compiler.kotlinc,
                List.of(arg, marker), ret, resultLocal, List.of(
                        new Ir.AssignCall("r", new Ir.Call(target.id(), List.of(x)), noLine),
                        new Ir.Return(new Ir.Binop(Ir.BinOp.iadd, r, new Ir.Const(Ir.Type.I, "1")), noLine)));
        var caller = new Ir.Lifted("rv.M#use(I)I", Ir.Compiler.kotlinc, List.of(arg), ret, resultLocal,
                List.of(new Ir.AssignCall("r", new Ir.Call(helper.id(), List.of(x)), noLine),
                        new Ir.Return(r, noLine)));
        var prefixed = new Ir.Lifted("callee:rv.M#t(I)I", Ir.Compiler.kotlinc, List.of(arg), ret, List.of(),
                List.of(new Ir.Return(new Ir.Binop(Ir.BinOp.iadd, x, new Ir.Const(Ir.Type.I, "2")), noLine)));
        var doc = new Ir.Document(List.of(prefixed, helper, target, caller));
        String tv = LeanEmitter.emit(doc).files().get("Tv.lean");

        assertEquals(3, tv.lines().filter(line -> line.equals("-- tv-covered: yes")).count(), tv);
        assertEquals(3, tv.lines().filter(line -> line.startsWith("theorem ")).count(), tv);
        var handles = tv.lines().filter(line -> line.startsWith("achates_tv_active_leaf ")
                        || line.startsWith("achates_tv_active_join "))
                .map(line -> line.split(" ", 3)[1]).toList();
        assertEquals(handles.size(), handles.stream().distinct().count(), handles::toString);
        assertTrue(handles.contains(LeanNames.literal("active:" + prefixed.id() + ":0")), tv);
        assertTrue(handles.contains(LeanNames.literal("active:#callee:" + target.id() + ":0")), tv);
    }

    @Test
    @Tag("fast")
    void helperCommandsFollowCalleeOrderAndExcludeIneligibleHelpers() throws Exception {
        var base = markerDocument();
        var inner = (Ir.Lifted) base.methods().getFirst();
        var outer = new Ir.Lifted("p.A#aa$default(ILjava/lang/Object;)I", Ir.Compiler.assembler,
                inner.params(), inner.ret(), List.of(new Ir.Local("r", Ir.Type.I)), List.of(
                        new Ir.AssignCall("r", new Ir.Call(inner.id(), List.of(new Ir.Load(new Ir.LocalPlace("x")))), Optional.empty()),
                        new Ir.Return(new Ir.Load(new Ir.LocalPlace("r")), Optional.empty())));
        var methods = new java.util.ArrayList<Ir.Method>(base.methods());
        methods.add(outer);
        methods.sort(java.util.Comparator.comparing(Ir.Method::id));
        var doc = new Ir.Document(methods);
        var checked = achates.own.OwnChecker.check(doc);
        String tv = TvEmitter.module(doc, checked);
        String innerLine = "achates_tv_helper _root_.Ir.doc " + LeanNames.literal(inner.id());
        String outerLine = "achates_tv_helper _root_.Ir.doc " + LeanNames.literal(outer.id());
        assertEquals(2, tv.lines().filter(line -> line.startsWith("achates_tv_helper ")).count(), tv);
        assertTrue(tv.indexOf(innerLine) < tv.indexOf(outerLine), tv);
        assertEquals(3, tv.lines().filter(line -> line.startsWith("achates_tv_callee_read_scope ")).count(), tv);
        for (Ir.Lifted helper : List.of(inner, outer)) {
            String id = LeanNames.literal(helper.id());
            assertTrue(tv.contains("achates_tv_callee_read_entry " + irReference("doc") + " " + id), tv);
            assertFalse(tv.contains("achates_tv_activation_root _root_.Ir.doc " + id), tv);
            assertFalse(tv.contains("achates_tv_words _root_.Ir.doc " + id), tv);
        }
        String previousStage = TvEmitter.module(doc, checked, stageThreeTable());
        assertFalse(previousStage.contains("achates_tv_helper"), previousStage);
        String stageZero = TvEmitter.module(doc, checked, "");
        assertTrue(stageZero.contains("stage 0"), stageZero);
        assertFalse(stageZero.contains("achates_tv_helper"), stageZero);
        var leaf = new Ir.Lifted("p.A#leaf$default(ILjava/lang/Object;)I", Ir.Compiler.assembler,
                inner.params(), inner.ret(), List.of(),
                List.of(new Ir.Return(new Ir.Load(new Ir.LocalPlace("x")), Optional.empty())));
        var helpersOnly = new Ir.Document(List.of(leaf));
        String noEntries = TvEmitter.module(helpersOnly, achates.own.OwnChecker.check(helpersOnly));
        assertTrue(noEntries.contains("stage 0"), noEntries);
        assertFalse(noEntries.contains("achates_tv_helper"), noEntries);
    }

    @Test
    @Tag("fast")
    void helperTablesUseLiteralIdsAndOnlyCallableMarkerRowsInDocumentOrder() throws Exception {
        for (var doc : List.of(markerDocument(), markerDocument("\uD801\uDC00"))) {
            var checked = achates.own.OwnChecker.check(doc);
            String ir = LeanEmitter.emit(doc).files().get("Ir.lean");
            String table = TvEmitter.helpers(doc, checked);
            assertEquals(1, table.lines().filter(l -> l.startsWith("  , [(")).count(), table);
            var helper = doc.methods().stream().map(m -> (Ir.Lifted) m).filter(m -> m.marker().isPresent()).findFirst().orElseThrow();
            assertTrue(table.contains(LeanNames.literal(helper.id()) + ", [], [.clinitOk, .noStackOverflow, .noOom]"), table);
            assertTrue(ir.indexOf("def helpers") > ir.indexOf("def entries"), ir);
            assertTrue(ir.contains(table), ir);
        }
        assertFalse(LeanEmitter.emit(unaryDocument()).files().get("Ir.lean").contains("def helpers"));
        var array = Ir.Type.valueOf("[I");
        var rejected = new Ir.Lifted("p.A#alias$default([ILjava/lang/Object;)[I", Ir.Compiler.assembler,
                List.of(new Ir.Param("a", array, false, false),
                        new Ir.Param("marker", new Ir.ClassType("java.lang.Object"), false, false, true)),
                new Ir.Ret(array, false, false), List.of(),
                List.of(new Ir.Return(new Ir.Load(new Ir.LocalPlace("a")), Optional.empty())));
        var rejectedDoc = new Ir.Document(List.of(rejected));
        var rejectedCheck = achates.own.OwnChecker.check(rejectedDoc);
        assertFalse(rejectedCheck.callable().containsKey(rejected.id()));
        assertEquals("", TvEmitter.helpers(rejectedDoc, rejectedCheck));
        assertFalse(LeanEmitter.emit(rejectedDoc).files().get("Ir.lean").contains("def helpers"));
        var methods = new java.util.ArrayList<Ir.Method>();
        for (String resource : List.of("/m6-default.json", "/m6-marker-write.json")) {
            try (var in = getClass().getResourceAsStream(resource)) {
                methods.addAll(achates.ir.IrReader.read(in.readAllBytes()).methods());
            }
        }
        methods.sort(java.util.Comparator.comparing(Ir.Method::id));
        var doc = new Ir.Document(methods);
        String table = TvEmitter.helpers(doc, achates.own.OwnChecker.check(doc));
        assertEquals(2, table.lines().filter(l -> l.startsWith("  , [(")).count(), table);
        assertTrue(table.indexOf("#d$default") < table.indexOf("#fill$default"), table);
        assertTrue(table.contains("[0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom]"), table);
    }

    @Test
    @Tag("gate")
    void markerCallersHaveCheckedTheoremsWithoutHelperTheorems() throws Exception {
        for (var doc : List.of(markerDocument(), markerDocument("\uD801\uDC00"))) {
            try (var packageBuild = LeanScratch.build(LeanEmitter.emit(doc))) {
                var result = packageBuild.buildModule("Tv");
                assertEquals(0, result.exit(), result.out() + result.err());
                assertFalse((result.out() + result.err()).contains("warning:"), result.out() + result.err());
            }
        }
        var model = LeanEmitter.emit(markerDocument());
        var files = new java.util.LinkedHashMap<>(model.files());
        String original = files.get("Funs.lean");
        String changed = original.replace("_root_.p.A.neg x", "(fun x => _root_.JResult.ok x) x");
        assertNotEquals(original, changed);
        files.put("Funs.lean", changed);
        try (var packageBuild = LeanScratch.build(new Emitted(files, model.methods(), model.notEmitted()))) {
            var result = packageBuild.buildModule("Tv");
            assertNotEquals(0, result.exit(), result.out() + result.err());
            assertTrue((result.out() + result.err()).contains(
                    "achates_tv: p.A#useDefault(I)I: stuck at statement /body/0 (assign), forward\n"
                    + "model has no call binding\nin callee p.A#neg$default(ILjava/lang/Object;)I"), result.out() + result.err());
        }
    }

}
