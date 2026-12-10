package achates.emit;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.ClassTrees;
import achates.ir.Ir;
import achates.ir.IrReader;
import achates.own.Checked;
import achates.own.Manifest;
import achates.own.OwnChecker;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/**
 * M12-T4c: {@code Types} declares each class through the library's {@code achates_class} and {@code achates_node}
 * ({@code lean/AchatesExec/Sem/Abs.lean}; naming, "The IR semantics"), which give the structure or inductive and its
 * {@code Sem.Abs} instance from one binder list. The binders are the records (name, type, flags, order); the declarations
 * are those the bare text declared; a binder whose flag differs from its record is caught by {@code Sem.sigOk}.
 */
class ClassDeclarationsTest {
    private static final String T = "_root_.Bool.true", F = "_root_.Bool.false";

    private static Ir.FieldRecord field(String name, String type, boolean nullable, boolean unsigned) {
        return new Ir.FieldRecord(name, type, false, nullable, unsigned);
    }

    private static Checked owned(String... classes) {
        TreeMap<String, Checked.ClassKind> kinds = new TreeMap<>();
        for (String c : classes) kinds.put(c, Checked.ClassKind.OWNED);
        return new Checked(new Manifest("0".repeat(64), List.of()), new TreeMap<>(), kinds);
    }

    @Test
    @Tag("fast")
    void bindersAreTheRecordsInOrderWithBothFlagsExactlyWhereOneIsTrue() throws Exception {
        // Both flags true is no valid document (V-FLAG-1); the writer still writes what the record says.
        Ir.Document d = new Ir.Document(List.of(), List.of(
                new Ir.ClassRecord("p.A", Ir.ClassKind.FINAL, "java.lang.Object", List.of(
                        field("n", "I", false, false), field("u", "I", false, true), field("w", "[I", true, false),
                        field("both", "J", true, true), field("k", "Lp/E;", true, false), field("e", "Lp/E;", false, false),
                        field("unsafeV", "I", false, false), field("g", "[[Z", false, false))),
                new Ir.ClassRecord("p.E", Ir.ClassKind.FINAL, "java.lang.Object", List.of())));
        String lean = new ObjectTypes(d, owned("p.A", "p.E")).structures("H\n", "empty");
        assertEquals("""
                H

                -- p.E
                achates_class "p.E" p.E.«#T»

                def p.E.«#zero» : _root_.p.E.«#T» :=
                  {}

                -- p.A
                achates_class "p.A" p.A.«#T»
                  ("n" : _root_.JInt)
                  ("u" : _root_.JInt, %2$s, %1$s)
                  ("w" : _root_.JArrayRef _root_.JInt, %1$s, %2$s)
                  ("both" : _root_.JLong, %1$s, %1$s)
                  ("k" : _root_.Option _root_.p.E.«#T», %1$s, %2$s)
                  ("e" : _root_.Option _root_.p.E.«#T»)
                  ("\\x75nsafeV" : _root_.JInt)
                  ("g" : _root_.JArrayRef (_root_.JArrayRef _root_.Bool))

                def p.A.«#zero» : _root_.p.A.«#T» :=
                  { «#n» := 0#32, «#u» := 0#32, «#w» := _root_.Option.none, «#both» := 0#64, «#k» := _root_.Option.none, «#e» := _root_.Option.none, «#un_safeV» := 0#32, «#g» := _root_.Option.none }
                """.formatted(T, F), lean);
        assertEquals(List.of(), readBack(d, lean));
    }

    @Test
    @Tag("fast")
    void aNodeNamesEachVariantOfTheFlattenedTraversalWithItsType() throws Exception {
        List<Ir.ClassRecord> records = List.of(
                new Ir.ClassRecord("r.R", Ir.ClassKind.ABSTRACT, "java.lang.Object", List.of(), true, List.of("r.Z", "r.M")),
                new Ir.ClassRecord("r.M", Ir.ClassKind.ABSTRACT, "r.R", List.of(), true, List.of("r.Y", "r.X")),
                new Ir.ClassRecord("r.X", Ir.ClassKind.FINAL, "r.M", List.of(field("x", "I", false, false))),
                new Ir.ClassRecord("r.Y", Ir.ClassKind.FINAL, "r.M", List.of()),
                new Ir.ClassRecord("r.Z", Ir.ClassKind.FINAL, "r.R", List.of(field("z", "[J", true, false))));
        Ir.Document d = new Ir.Document(List.of(), records);
        String lean = new ObjectTypes(d, owned("r.R", "r.M", "r.X", "r.Y", "r.Z")).structures("", "empty");
        assertEquals(List.of("r.Z", "r.Y", "r.X"), new ClassTrees(records).variants("r.R"));
        assertTrue(lean.contains("""

                -- r.R
                achates_node "r.R" r.R.«#T»
                  ("r.Z" _root_.r.Z.«#T»)
                  ("r.Y" _root_.r.Y.«#T»)
                  ("r.X" _root_.r.X.«#T»)
                """), lean);
        assertTrue(lean.contains("achates_class \"r.Z\" r.Z.«#T»\n  (\"z\" : _root_.JArrayRef _root_.JLong, " + T + ", " + F + ")\n"), lean);
        assertFalse(lean.contains("structure") || lean.contains("inductive") || lean.contains("instance"), lean);
        assertEquals(List.of(), readBack(d, lean));
    }

    @Test
    @Tag("fast")
    void theReadBackCatchesABinderThatDiffersFromItsRecord() throws Exception {
        Ir.Document d = new Ir.Document(List.of(), List.of(new Ir.ClassRecord("p.A", Ir.ClassKind.FINAL, "java.lang.Object", List.of(
                field("u", "I", false, true), field("w", "[I", true, false), field("n", "I", false, false)))));
        String lean = new ObjectTypes(d, owned("p.A")).structures("", "empty");
        assertEquals(List.of(), readBack(d, lean));
        String unsigned = "(\"u\" : _root_.JInt, " + F + ", " + T + ")", nullable = "(\"w\" : _root_.JArrayRef _root_.JInt, " + T + ", " + F + ")";
        assertEquals(List.of("p.A.u: flags false,false, the record false,true"), readBack(d, lean.replace(unsigned, "(\"u\" : _root_.JInt)")));
        assertEquals(List.of("p.A.w: flags false,true, the record true,false"),
                readBack(d, lean.replace(nullable, "(\"w\" : _root_.JArrayRef _root_.JInt, " + F + ", " + T + ")")));
        assertEquals(List.of("p.A.n: both flags written false: the short binder is the form"),
                readBack(d, lean.replace("(\"n\" : _root_.JInt)", "(\"n\" : _root_.JInt, " + F + ", " + F + ")")));
        assertEquals(List.of("p.A: binder 0 is w, the record's u", "p.A: binder 1 is u, the record's w"),
                readBack(d, lean.replace(unsigned + "\n  " + nullable, nullable + "\n  " + unsigned)));
        assertEquals(List.of("p.A: 2 binders, the record has 3 fields"), readBack(d, lean.replace("\n  (\"n\" : _root_.JInt)", "")));
    }

    // ---- the goldens ---------------------------------------------------------------------------------------------------

    /** A golden package: its IR document and its {@code Types.lean}. */
    record Golden(String name, Ir.Document doc, String types) {}

    private static Path root() {
        return Path.of(System.getProperty("achates.spec")).getParent().getParent();
    }

    private static List<Golden> goldens;

    /** Every golden package whose {@code Types.lean} declares a class, with its document. */
    static synchronized List<Golden> goldens() throws Exception {
        if (goldens != null) return goldens;
        Path expected = root().resolve("tests/fixtures/expected");
        List<Golden> out = new ArrayList<>();
        List<Path> irs;
        try (var walk = Files.walk(expected.resolve("ir"))) {
            irs = walk.filter(p -> p.toString().endsWith(".ir.json")).sorted().toList();
        }
        for (Path ir : irs) {
            String rel = expected.resolve("ir").relativize(ir).toString();
            Path types = expected.resolve("lean").resolve(rel.substring(0, rel.length() - ".ir.json".length())).resolve("Types.lean");
            if (!Files.exists(types)) continue;
            String text = Files.readString(types, StandardCharsets.UTF_8);
            if (!text.contains("\nachates_class ") && !text.contains("\nachates_node ")) continue;
            out.add(new Golden(rel, IrReader.read(Files.readAllBytes(ir)), text));
        }
        return goldens = out;
    }

    @Test
    @Tag("gate")
    void everyGoldenDeclarationReadsBackAsItsRecords() throws Exception {
        int classes = 0, nodes = 0, binders = 0, flagged = 0;
        for (Golden g : goldens()) {
            assertEquals(List.of(), readBack(g.doc(), g.types()), g.name());
            assertFalse(Pattern.compile("^(structure|inductive|instance) ", Pattern.MULTILINE).matcher(g.types()).find(), g.name());
            classes += count(g.types(), "\nachates_class ");
            nodes += count(g.types(), "\nachates_node ");
            binders += count(g.types(), "\n  (\"");
            flagged += count(g.types(), ", " + T + ", ") + count(g.types(), ", " + F + ", ");
        }
        // The census of the change (docs/notes/m12-t4c.md): every kind of binder occurs.
        assertTrue(goldens().size() >= 500 && nodes > 0 && flagged > 0 && binders > classes, goldens().size() + " " + classes + " " + nodes + " " + binders + " " + flagged);
    }

    private static int count(String s, String what) {
        int n = 0;
        for (int i = s.indexOf(what); i >= 0; i = s.indexOf(what, i + 1)) n++;
        return n;
    }

    /**
     * The library spells a field {@code Sem.leanField} of the binder's string; generated functions name it {@link ObjectTypes#field}.
     * The two agree on every field record of the goldens and on names that hold the four words in any capitalization.
     */
    @Test
    @Tag("gate")
    void leanFieldIsTheWritersSpellingOfEveryGoldenField(@TempDir Path temp) throws Exception {
        Set<String> names = new TreeSet<>();
        for (Golden g : goldens()) {
            for (Ir.ClassRecord c : g.doc().classes()) {
                for (Ir.FieldRecord f : c.fields()) names.add(f.name());
            }
        }
        int golden = names.size();
        names.addAll(List.of("sorry", "SoRrY", "xsorryy", "unsafeaxiom", "axiomsorry", "implemented_by", "Implemented_byte", "sosorry",
                "unununsafe", "a$b", "$x", "x_", "_x", "x1", "ä", "ünsafe", "été", "un_safe", "AXIOMS", "sorr", "unsaf"));
        List<String> list = new ArrayList<>(names);
        StringBuilder text = new StringBuilder("import AchatesExec\n\ndef names : List String := ").append(LeanNames.literal(String.join("\n", list)))
                .append(".splitOn \"\\n\"\n\n#eval for n in names do IO.println (Sem.leanField n)\n");
        Path file = temp.resolve("Fields.lean");
        Files.writeString(file, text, StandardCharsets.UTF_8);
        Path lean = LeanScratch.leanDir().toRealPath();
        LeanScratch.Proc p = LeanScratch.run(LeanScratch.lake(lean, "env", "lean", file.toString()), lean, "", 300);
        assertEquals(0, p.exit(), p.out() + p.err());
        List<String> spelled = List.of(p.out().split("\n"));
        assertEquals(list.size(), spelled.size(), p.out());
        for (int i = 0; i < list.size(); i++) {
            String writer = ObjectTypes.field(list.get(i));
            assertTrue(writer.startsWith("«") && writer.endsWith("»"), writer);
            assertEquals(writer.substring(1, writer.length() - 1), spelled.get(i), list.get(i));
        }
        assertTrue(golden >= 50, "field names of the goldens: " + golden);
        assertThrows(EmitException.class, () -> ObjectTypes.field("ſorry")); // a letter that folds to ASCII is not written at all
    }

    /** Two goldens hold every form: a nullable field, arrays, class fields and closed trees (Round4e), and unsigned fields (KtUnsignedTypes). */
    private static final List<String> FORMS = List.of("kotlinc/review/M6-T4e/Round4e.ir.json", "kotlinc/kotlin/spec/KtUnsignedTypes.ir.json");

    private static Ir.Document golden(String rel) throws Exception {
        return IrReader.read(Files.readAllBytes(root().resolve("tests/fixtures/expected/ir").resolve(rel)));
    }

    /**
     * The text the writer wrote before M12-T4c ({@code ObjectTypes.structures} on {@code main} at {@code d5cd12bb8}): a bare
     * {@code structure} or {@code inductive}, then the zero object, which this change does not touch (taken from the new text).
     */
    static String bareText(Ir.Document doc, String newText) throws Exception {
        ObjectTypes types = new ObjectTypes(doc, OwnChecker.check(doc));
        StringBuilder out = new StringBuilder("import AchatesExec\n");
        for (Ir.ClassRecord c : types.ordered) {
            String cls = ObjectTypes.name(c.name());
            if (c.isSealed()) {
                out.append("\ninductive ").append(cls).append(".«#T» where\n");
                List<String> variants = types.trees.variants(c.name());
                for (int i = 0; i < variants.size(); i++) {
                    out.append("  | «#v").append(i).append("» (value : _root_.").append(ObjectTypes.name(variants.get(i))).append(".«#T»)\n");
                }
                continue;
            }
            out.append("\nstructure ").append(cls).append(".«#T» where\n");
            for (Ir.FieldRecord f : c.fields()) {
                out.append("  ").append(ObjectTypes.field(f.name())).append(" : ").append(LeanEmitter.leanType(Ir.Type.valueOf(f.type()))).append('\n');
            }
            Matcher zero = Pattern.compile("\ndef " + Pattern.quote(cls) + "\\.«#zero» :[^\n]*\n[^\n]*\n").matcher(newText);
            assertTrue(zero.find(), cls);
            out.append(zero.group());
        }
        return out.toString();
    }

    /** Prints each structure and inductive of the file (fields in order with their types, constructors with their payloads) and each zero object. */
    private static final String PRINTER = """

            open Lean in
            def sigOf : Expr → String
              | .forallE n t b bi => s!"({n.eraseMacroScopes}{if n.hasMacroScopes then "✝" else ""} : {t} {repr bi}) → {sigOf b}"
              | e => toString e

            open Lean in
            #eval show Elab.Command.CommandElabM Unit from do
              let env ← getEnv
              let names := env.constants.map₂.toList.map (·.1) |>.filter fun
                | .str _ "#T" | .str _ "#zero" => true
                | _ => false
              for n in names.toArray.qsort (fun a b => a.toString < b.toString) do
                match env.find? n with
                | some (.inductInfo i) =>
                  IO.println s!"type {n} : {i.type} params {i.numParams} indices {i.numIndices} rec {i.isRec} unsafe {i.isUnsafe} levels {i.levelParams}"
                  match getStructureInfo? env n with
                  | some s =>
                    IO.println s!"  structure {s.fieldNames}"
                    for f in s.fieldNames do
                      IO.println s!"  field {f} : {(env.find? (n ++ f)).map (·.type)}"
                  | none => IO.println "  inductive"
                  for c in i.ctors do
                    IO.println s!"  ctor {c} : {(env.find? c).map (sigOf ·.type)}"
                | some (.defnInfo d) => IO.println s!"def {n} : {d.type} := {d.value}"
                | _ => IO.println s!"other {n}"
            """;

    private static String declarations(Path temp, String name, String types) throws Exception {
        assertTrue(types.startsWith("import AchatesExec\n"), types);
        Path file = temp.resolve(name + ".lean");
        Files.writeString(file, "import AchatesExec\nimport Lean\n" + types.substring("import AchatesExec\n".length()) + PRINTER, StandardCharsets.UTF_8);
        Path lean = LeanScratch.leanDir().toRealPath();
        LeanScratch.Proc p = LeanScratch.run(LeanScratch.lake(lean, "env", "lean", file.toString()), lean, "", 300);
        assertEquals(0, p.exit(), p.out() + p.err());
        assertEquals("", p.err());
        return p.out();
    }

    @Test
    @Tag("gate")
    void theMacrosDeclareWhatTheBareTextDeclared(@TempDir Path temp) throws Exception {
        for (String rel : FORMS) {
            Ir.Document doc = golden(rel);
            String types = LeanEmitter.emit(doc).files().get("Types.lean");
            String bare = bareText(doc, types);
            String before = declarations(temp, "Bare", bare), after = declarations(temp, "Macro", types);
            // One difference only: the macro's payload binder is hygienic (`value✝`), the bare text's `value`. Binder names
            // are no part of a type, and no generated text names the payload (constructors are applied and matched by position).
            List<String> b = List.of(before.split("\n")), a = List.of(after.split("\n"));
            assertEquals(b.size(), a.size(), rel);
            int hygienic = 0;
            for (int i = 0; i < b.size(); i++) {
                if (b.get(i).equals(a.get(i))) continue;
                assertTrue(b.get(i).matches("  ctor \\S+\\.«#v\\d+» : \\(some \\(value : .*") && a.get(i).equals(b.get(i).replace("(value : ", "(value✝ : ")),
                        rel + ": " + b.get(i) + " / " + a.get(i));
                hygienic++;
            }
            // Exactly the constructors of the nodes: one line for each variant binder.
            assertEquals(Pattern.compile("^" + VARIANT.pattern() + "$", Pattern.MULTILINE).matcher(types).results().count(), hygienic, rel);
            int declared = count(types, "\nachates_class ") + count(types, "\nachates_node ");
            assertEquals(declared, count(after, "\ntype ") + (after.startsWith("type ") ? 1 : 0), after);
            assertTrue(after.contains("  structure #[") && !after.contains("other "), after);
        }
        // The forms each golden contributes: a nullable class field, arrays, nodes; unsigned fields.
        String round4e = LeanEmitter.emit(golden(FORMS.get(0))).files().get("Types.lean"), unsigned = LeanEmitter.emit(golden(FORMS.get(1))).files().get("Types.lean");
        assertTrue(round4e.contains("achates_node ") && round4e.contains("_root_.JArrayRef") && round4e.contains(", " + T + ", " + F + ")"), round4e);
        assertTrue(unsigned.contains(", " + F + ", " + T + ")"), unsigned);
    }

    /** The class records reached from a method's boundary: its parameters, result and constructed class, then fields and variants. */
    private static Set<String> reached(Ir.Document doc, Ir.Lifted m) {
        Map<String, Ir.ClassRecord> records = new LinkedHashMap<>();
        doc.classes().forEach(c -> records.put(c.name(), c));
        ClassTrees trees = new ClassTrees(doc.classes());
        ArrayDeque<String> pending = new ArrayDeque<>();
        m.params().forEach(p -> classOf(p.type()).ifPresent(pending::push));
        classOf(m.ret().type()).ifPresent(pending::push);
        if (ObjectTypes.constructor(m)) pending.push(LeanNames.split(m.id()).cls());
        Set<String> seen = new LinkedHashSet<>();
        while (!pending.isEmpty()) {
            String c = pending.pop();
            if (!seen.add(c) || !records.containsKey(c)) continue;
            for (Ir.FieldRecord f : records.get(c).fields()) Ir.Type.of(f.type()).flatMap(ClassDeclarationsTest::classOf).ifPresent(pending::push);
            trees.variants(c).forEach(pending::push);
        }
        return seen;
    }

    private static Optional<String> classOf(Ir.Type t) {
        while (t instanceof Ir.ArrayType a) t = a.element();
        return t instanceof Ir.ClassType c ? Optional.of(c.name()) : Optional.empty();
    }

    /** {@code Sem.sigOk} with the method's written positions and words (the first conjunct of {@code Sem.tv}), for every method: id to verdict. */
    private static Map<String, Boolean> signatureChecks(LeanScratch model, Emitted emitted) throws Exception {
        StringBuilder check = new StringBuilder("""
                import Types
                import Ir
                import Funs

                def chk (id : String) (F : Type) [Sem.Fn F] : Bool :=
                  match Ir.entries.find? (·.1 == id) with
                  | some (_, ws, words) => Sem.sigOk Ir.doc id ws words (Sem.sigOfFn F)
                  | none => false

                """);
        for (Emitted.Method m : emitted.methods()) {
            check.append("#eval IO.println (toString (chk ").append(LeanNames.literal(m.id())).append(" (type_of% _root_.").append(m.leanName())
                    .append(")) ++ \" \" ++ ").append(LeanNames.literal(m.id())).append(")\n");
        }
        Files.writeString(model.dir().resolve("Check.lean"), check, StandardCharsets.UTF_8);
        LeanScratch.Proc p = LeanScratch.run(LeanScratch.lake(model.dir(), "env", "lean", "Check.lean"), model.dir(), "", 300);
        assertEquals(0, p.exit(), p.out() + p.err());
        Map<String, Boolean> out = new TreeMap<>();
        for (String line : p.out().split("\n")) {
            int cut = line.indexOf(' ');
            out.put(line.substring(cut + 1), Boolean.parseBoolean(line.substring(0, cut)));
        }
        assertEquals(emitted.methods().size(), out.size(), p.out());
        return out;
    }

    /**
     * Every method's signature check passes on the generated package (with the bare text, no {@code Sem.Fn} instance of a
     * class-typed function was found: M12-T5c's finding), and a flag set wrong in one binder fails it for exactly the
     * methods whose boundary reaches that class. Each package builds and serves its methods as before.
     */
    @Test
    @Tag("gate")
    void aFlagSetWrongFailsTheSignatureCheckOfEveryMethodThatReachesIt() throws Exception {
        record Wrong(String rel, String cls, String right, String wrong) {}
        for (Wrong w : List.of(
                new Wrong(FORMS.get(1), "spec.UBox", "(\"u\" : _root_.JInt, " + F + ", " + T + ")", "(\"u\" : _root_.JInt)"),
                new Wrong(FORMS.get(0), "review4er.HN", "(\"s\" : _root_.Option _root_.review4er.S.«#T», " + T + ", " + F + ")",
                        "(\"s\" : _root_.Option _root_.review4er.S.«#T»)"))) {
            Ir.Document doc = golden(w.rel());
            Emitted emitted = LeanEmitter.emit(doc);
            String types = emitted.files().get("Types.lean");
            assertEquals(1, count(types, w.right()), types);
            Map<String, Boolean> right, wrong;
            try (LeanScratch model = LeanScratch.build(emitted)) {
                right = signatureChecks(model, emitted);
                assertEquals(emitted.methods().stream().map(Emitted.Method::id).toList(), model.list(), "every model is served");
            }
            Map<String, String> files = new LinkedHashMap<>(emitted.files());
            files.put("Types.lean", types.replace(w.right(), w.wrong()));
            Emitted mutated = new Emitted(files, emitted.methods(), emitted.notEmitted());
            assertFalse(readBack(doc, mutated.files().get("Types.lean")).isEmpty());
            try (LeanScratch model = LeanScratch.build(mutated)) {
                wrong = signatureChecks(model, mutated);
            }
            int reaching = 0;
            for (Ir.Method m : doc.methods()) {
                if (!(m instanceof Ir.Lifted l) || !right.containsKey(l.id())) continue;
                assertTrue(right.get(l.id()), l.id());
                boolean reaches = reached(doc, l).contains(w.cls());
                reaching += reaches ? 1 : 0;
                assertEquals(!reaches, wrong.get(l.id()), l.id() + " reaches " + reached(doc, l));
            }
            assertEquals(emitted.methods().size(), right.size());
            assertTrue(reaching > 0, w.rel());
        }
    }

    // ---- the read-back: the text's binders against the records, independently of the writer's loop ------------------------

    private static final String LIT = "\"((?:[^\"\\\\]|\\\\.)*)\"";
    private static final Pattern CLASS = Pattern.compile("\n-- [^\n]*\nachates_class " + LIT + " (\\S+)\n((?:  \\([^\n]*\\)\n)*)");
    private static final Pattern NODE = Pattern.compile("\n-- [^\n]*\nachates_node " + LIT + " (\\S+)\n((?:  \\([^\n]*\\)\n)*)");
    private static final Pattern BINDER = Pattern.compile("  \\(" + LIT + " : (.*?)(?:, (_root_\\.Bool\\.(?:true|false)), (_root_\\.Bool\\.(?:true|false)))?\\)");
    private static final Pattern VARIANT = Pattern.compile("  \\(" + LIT + " (\\S+)\\)");

    /** The mismatches between the declarations of {@code types} and the records of {@code doc}; empty when each binder is its record. */
    static List<String> readBack(Ir.Document doc, String types) throws Exception {
        Map<String, Ir.ClassRecord> records = new LinkedHashMap<>();
        doc.classes().forEach(c -> records.put(c.name(), c));
        ClassTrees trees = new ClassTrees(doc.classes());
        List<String> out = new ArrayList<>();
        int declared = 0;
        Matcher m = CLASS.matcher(types);
        while (m.find()) {
            declared++;
            String cls = unescape(m.group(1));
            Ir.ClassRecord c = records.get(cls);
            if (c == null || c.isSealed()) {
                out.add(cls + ": no unmarked record");
                continue;
            }
            if (!m.group(2).equals(ObjectTypes.name(cls) + ".«#T»")) out.add(cls + ": declares " + m.group(2));
            List<String> lines = m.group(3).isEmpty() ? List.of() : List.of(m.group(3).split("\n"));
            if (lines.size() != c.fields().size()) {
                out.add(cls + ": " + lines.size() + " binders, the record has " + c.fields().size() + " fields");
                continue;
            }
            for (int i = 0; i < lines.size(); i++) {
                Matcher b = BINDER.matcher(lines.get(i));
                Ir.FieldRecord f = c.fields().get(i);
                if (!b.matches()) {
                    out.add(cls + ": binder " + i + " is not a binder: " + lines.get(i));
                    continue;
                }
                String name = unescape(b.group(1));
                if (!name.equals(f.name())) {
                    out.add(cls + ": binder " + i + " is " + name + ", the record's " + f.name());
                    continue;
                }
                String type = LeanEmitter.leanType(Ir.Type.valueOf(f.type()));
                if (!b.group(2).equals(type)) out.add(cls + "." + name + ": type " + b.group(2) + ", the record's " + type);
                if (b.group(3) == null) {
                    if (f.nullable() || f.unsigned()) out.add(cls + "." + name + ": flags false,false, the record " + f.nullable() + "," + f.unsigned());
                } else {
                    boolean nullable = b.group(3).equals(T), unsigned = b.group(4).equals(T);
                    if (!nullable && !unsigned) out.add(cls + "." + name + ": both flags written false: the short binder is the form");
                    else if (nullable != f.nullable() || unsigned != f.unsigned()) {
                        out.add(cls + "." + name + ": flags " + nullable + "," + unsigned + ", the record " + f.nullable() + "," + f.unsigned());
                    }
                }
            }
        }
        m = NODE.matcher(types);
        while (m.find()) {
            declared++;
            String cls = unescape(m.group(1));
            Ir.ClassRecord c = records.get(cls);
            if (c == null || !c.isSealed()) {
                out.add(cls + ": no marked record");
                continue;
            }
            if (!m.group(2).equals(ObjectTypes.name(cls) + ".«#T»")) out.add(cls + ": declares " + m.group(2));
            List<String> lines = m.group(3).isEmpty() ? List.of() : List.of(m.group(3).split("\n"));
            List<String> variants = trees.variants(cls);
            List<String> written = new ArrayList<>();
            for (String line : lines) {
                Matcher v = VARIANT.matcher(line);
                if (!v.matches()) {
                    out.add(cls + ": not a variant: " + line);
                    continue;
                }
                String name = unescape(v.group(1));
                written.add(name);
                if (!v.group(2).equals("_root_." + ObjectTypes.name(name) + ".«#T»")) out.add(cls + ": variant " + name + " has the type " + v.group(2));
            }
            if (!written.equals(variants)) out.add(cls + ": variants " + written + ", the traversal " + variants);
        }
        if (declared != count(types, "\nachates_class ") + count(types, "\nachates_node ")) out.add("a declaration the read-back does not parse");
        return out;
    }

    /** The string of a Lean literal as {@link LeanNames#literal} writes it. */
    private static String unescape(String s) {
        StringBuilder out = new StringBuilder();
        for (int i = 0; i < s.length(); i++) {
            char ch = s.charAt(i);
            if (ch != '\\') {
                out.append(ch);
            } else if (s.charAt(i + 1) == 'x') {
                out.append((char) Integer.parseInt(s.substring(i + 2, i + 4), 16));
                i += 3;
            } else if (s.charAt(i + 1) == '\\' || s.charAt(i + 1) == '"') {
                out.append(s.charAt(++i));
            } else {
                throw new IllegalArgumentException("an escape the writer does not write: " + s);
            }
        }
        return out.toString();
    }
}
