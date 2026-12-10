package achates.ir;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.Optional;
import java.util.Set;
import java.util.TreeSet;
import java.util.stream.Collectors;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * The objects of M4-T1b ({@code docs/ir-spec.md} sections 1, 2.6, 3.1 to 3.3 and 10c): the class type and the class records, the
 * records of the new nodes through the writer and the reader, and the rules of 10c that the patches of the table do not reach
 * (a rule is judged by the documents here, the table's patches by {@code InvalidDocumentsTest}).
 */
@Tag("fast")
class ObjectsTest {
    // ---- the types and records ----

    @Test
    void aClassTypeIsEqualByNameAndSpelledWithSlashes() {
        Ir.ClassType t = new Ir.ClassType("p.Outer$Inner");
        assertEquals("Lp/Outer$Inner;", t.descriptor());
        assertEquals("Lp/Outer$Inner;", t.toString());
        assertEquals(t, Ir.Type.valueOf("Lp/Outer$Inner;"));
        assertEquals(new Ir.ClassType("A"), Ir.Type.valueOf("LA;"));
        assertTrue(t.isReference());
        assertTrue(Ir.Type.valueOf("[I").isReference());
        assertFalse(Ir.Type.I.isReference());
        assertFalse(Ir.Type.valueOf("Lp/A;").equals(Ir.Type.valueOf("Lp/B;")));
        for (String bad : List.of("", "p..A", ".p", "p.", "p A", "p;A", "p/A", "p[A", "p#A", "p(A)", "p<A>", "p\"A")) {
            assertThrows(IllegalArgumentException.class, () -> new Ir.ClassType(bad), bad);
        }
    }

    @Test
    void theAccessTypeOfAFieldIsThePlaceTypeOfSection3_1() {
        record Case(String type, String access) {}
        for (Case c : List.of(new Case("Z", "I"), new Case("B", "I"), new Case("S", "I"), new Case("C", "I"), new Case("I", "I"), new Case("J", "J"),
                new Case("[I", "[I"), new Case("[[Z", "[[Z"), new Case("Lp/B;", "Lp/B;"), new Case("Ljava/lang/String;", "Ljava/lang/String;"))) {
            assertEquals(Optional.of(Ir.Type.valueOf(c.access())), new Ir.FieldRecord("f", c.type(), false, false, false).accessType(), c.type());
        }
        for (String none : List.of("F", "D", "[F", "[D", "[Lp/B;", "[[Ljava/lang/Object;", "V")) {
            assertEquals(Optional.empty(), new Ir.FieldRecord("f", none, false, false, false).accessType(), none);
        }
    }

    @Test
    void aStoreHasAnElemOrAFieldPlace() {
        assertThrows(IllegalArgumentException.class, () -> new Ir.Store(new Ir.LocalPlace("a"), new Ir.Const(Ir.Type.I, "0"), Optional.empty()));
        new Ir.Store(new Ir.FieldPlace(new Ir.LocalPlace("this"), "p.A", "x"), new Ir.Const(Ir.Type.I, "0"), Optional.empty());
    }

    @Test
    void aDocumentWithNoClassesIsAsItWasBeforeM4() {
        Ir.Document d = new Ir.Document(List.of());
        assertEquals(List.of(), d.classes());
        assertEquals(Optional.empty(), d.classNamed("p.A"));
    }

    // ---- records through the writer and the reader ----

    private static Optional<Integer> line(int n) {
        return Optional.of(n);
    }

    private static Ir.Expr load(String n) {
        return new Ir.Load(new Ir.LocalPlace(n));
    }

    private static Ir.Expr i(int v) {
        return new Ir.Const(Ir.Type.I, Integer.toString(v));
    }

    private static final Ir.Type A = Ir.Type.valueOf("Lp/A;");

    @Test
    void everyRecordOfM4IsWrittenAndReadBack() throws Exception {
        Ir.FieldPlace x = new Ir.FieldPlace(new Ir.LocalPlace("this"), "p.A", "x");
        Ir.Lifted init = new Ir.Lifted("p.A#<init>(I)V", Ir.Compiler.javac,
                List.of(new Ir.Param("this", A, false, false), new Ir.Param("v", Ir.Type.I, false, false)), new Ir.Ret(Ir.Type.V, false, false), List.of(),
                List.of(new Ir.CheckNonNull(new Ir.LocalPlace("this"), line(3)), new Ir.Store(x, load("v"), line(3)), new Ir.ReturnVoid(line(4))));
        Ir.Lifted get = new Ir.Lifted("p.A#get()I", Ir.Compiler.javac, List.of(new Ir.Param("this", A, false, false)), new Ir.Ret(Ir.Type.I, false, false),
                List.of(new Ir.Local("t1", Ir.Type.I)),
                List.of(new Ir.CheckNonNull(new Ir.LocalPlace("this"), line(6)), new Ir.Assign("t1", new Ir.Load(x), line(6)), new Ir.Return(load("t1"), line(6))));
        Ir.Lifted make = new Ir.Lifted("p.A#make(I)Lp/A;", Ir.Compiler.javac, List.of(new Ir.Param("k", Ir.Type.I, false, false)), new Ir.Ret(A, false, false),
                List.of(new Ir.Local("t1", A), new Ir.Local("t2", Ir.Type.I)),
                List.of(new Ir.Assign("t1", new Ir.New("p.A"), line(9)),
                        new Ir.CallStmt(new Ir.Call("p.A#<init>(I)V", List.of(load("t1"), load("k")), Optional.of(Ir.Dispatch.exact)), line(9)),
                        new Ir.CheckNonNull(new Ir.LocalPlace("t1"), line(10)),
                        new Ir.AssignCall("t2", new Ir.Call("p.A#get()I", List.of(load("t1")), Optional.of(Ir.Dispatch.cha)), line(10)),
                        new Ir.If(new Ir.NullCmp(Ir.NullOp.isnull, load("t1")), List.of(new Ir.Throw("java.lang.IllegalStateException", line(11))), List.of(), Optional.empty()),
                        new Ir.Return(load("t1"), line(12))));
        Ir.ClassRecord a = new Ir.ClassRecord("p.A", Ir.ClassKind.FINAL, "java.lang.Object", List.of(new Ir.FieldRecord("x", "I", false, false, false)));
        Ir.Document doc = new Ir.Document(List.of(init, get, make), List.of(a));
        byte[] bytes = IrWriter.write(doc);
        assertEquals(List.of(), IrValidator.validate(bytes), new String(bytes, StandardCharsets.UTF_8));
        assertEquals(doc, IrReader.read(bytes));
        assertEquals(new String(bytes, StandardCharsets.UTF_8), IrWriter.text(IrReader.read(bytes)));
        String text = new String(bytes, StandardCharsets.UTF_8);
        assertTrue(text.contains("{\"k\":\"call\",\"target\":\"p.A#<init>(I)V\",\"args\":[{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"t1\"}},"
                + "{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"k\"}}],\"dispatch\":\"exact\",\"line\":9}"), "dispatch before line, in the layout of section 9");
        assertTrue(text.contains("  \"classes\": [\n    {\n      \"name\": \"p.A\",\n      \"kind\": \"final\",\n      \"super\": \"java.lang.Object\",\n      \"fields\": [\n"
                + "        {\"name\":\"x\",\"type\":\"I\",\"final\":false,\"nullable\":false,\"unsigned\":false}\n      ]\n    }\n  ]\n}\n"), "the layout of classes (section 9, rule 5)");
    }

    @Test
    void aClassWithNoFieldsHasAnEmptyFieldsArrayAndNoneIsWrittenTwice() throws Exception {
        Ir.Lifted check = new Ir.Lifted("p.A$E#f()V", Ir.Compiler.javac, List.of(), new Ir.Ret(Ir.Type.V, false, false), List.of(), List.of(new Ir.Throw("p.A$E", Optional.empty())));
        Ir.Document doc = new Ir.Document(List.of(check), List.of(new Ir.ClassRecord("p.A$E", Ir.ClassKind.CLASS, "java.lang.RuntimeException", List.of())));
        String text = IrWriter.text(doc);
        assertTrue(text.contains("      \"fields\": []\n"), text);
        assertEquals(List.of(), IrValidator.validate(text.getBytes(StandardCharsets.UTF_8)), text);
        assertEquals(doc, IrReader.read(text.getBytes(StandardCharsets.UTF_8)));
    }

    @Test
    void theWriterRefusesAnUnpairedSurrogateInAClassOrAFieldName() {
        Ir.Document doc = new Ir.Document(List.of(), List.of(new Ir.ClassRecord("p.\ud800", Ir.ClassKind.CLASS, "java.lang.Object", List.of())));
        assertThrows(IllegalArgumentException.class, () -> IrWriter.text(doc));
    }

    // ---- documents as text: the rules of 10c that the patches do not reach ----

    private static String param(String n, String t) {
        return "{\"name\":\"" + n + "\",\"type\":\"" + t + "\",\"nullable\":false,\"unsigned\":false}";
    }

    private static String local(String n, String t) {
        return "{\"name\":\"" + n + "\",\"type\":\"" + t + "\"}";
    }

    private static String method(String id, String params, String ret, String locals, String body) {
        return "{\"id\":\"" + id + "\",\"compiler\":\"javac\",\"params\":[" + params + "],\"ret\":{\"type\":\"" + ret + "\",\"nullable\":false,\"unsigned\":false},\"locals\":["
                + locals + "],\"body\":[" + body + "]}";
    }

    private static String clazz(String name, String kind, String sup, String... fields) {
        return "{\"name\":\"" + name + "\",\"kind\":\"" + kind + "\",\"super\":\"" + sup + "\",\"fields\":[" + String.join(",", fields) + "]}";
    }

    private static String field(String name, String type) {
        return "{\"name\":\"" + name + "\",\"type\":\"" + type + "\",\"final\":false,\"nullable\":false,\"unsigned\":false}";
    }

    private static String doc(String methods, String classes) {
        return "{\"schema\":\"achates-ir/0.1\",\"methods\":[" + methods + "]" + (classes == null ? "" : ",\"classes\":[" + classes + "]") + "}\n";
    }

    private static Set<String> rules(String doc) {
        return IrValidator.validate(doc.getBytes(StandardCharsets.UTF_8)).stream().map(IrError::rule).collect(Collectors.toCollection(TreeSet::new));
    }

    private static final String THIS = "{\"k\":\"local\",\"name\":\"this\"}";
    private static final String NN_THIS = "{\"k\":\"check.nonnull\",\"place\":" + THIS + "}";
    private static final String READ_X = "{\"k\":\"assign\",\"local\":\"t1\",\"value\":{\"k\":\"load\",\"place\":{\"k\":\"field\",\"base\":" + THIS + ",\"class\":\"p.A\",\"name\":\"x\"}}}";
    private static final String RET_T1 = "{\"k\":\"return\",\"value\":{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"t1\"}}}";
    private static final String CONST_0 = "{\"k\":\"const\",\"type\":\"I\",\"value\":\"0\"}";
    private static final String RET_0 = "{\"k\":\"return\",\"value\":" + CONST_0 + "}";
    private static final String CLASS_A = clazz("p.A", "final", "java.lang.Object", field("x", "I"));
    private static final String GET = method("p.A#get()I", param("this", "Lp/A;"), "I", local("t1", "I"), String.join(",", NN_THIS, READ_X, RET_T1));

    @Test
    void theBaseDocumentIsValid() {
        assertEquals(Set.of(), rules(doc(GET, CLASS_A)));
    }

    @Test
    void aFieldIsReadOnlyAfterACheckOfItsBaseThatNothingBreaks() {
        assertEquals(Set.of("V-NN-1"), rules(doc(method("p.A#get()I", param("this", "Lp/A;"), "I", local("t1", "I"), String.join(",", READ_X, RET_T1)), CLASS_A)));
        String reassigned = "{\"k\":\"assign\",\"local\":\"this\",\"value\":{\"k\":\"const\",\"type\":\"Lp/A;\",\"value\":\"null\"}}";
        assertEquals(Set.of("V-NN-1"), rules(doc(method("p.A#get()I", param("this", "Lp/A;"), "I", local("t1", "I"), String.join(",", NN_THIS, reassigned, READ_X, RET_T1)), CLASS_A)));
        String reassignedBefore = "{\"k\":\"assign\",\"local\":\"this\",\"value\":{\"k\":\"const\",\"type\":\"Lp/A;\",\"value\":\"null\"}}";
        assertEquals(Set.of(), rules(doc(method("p.A#get()I", param("this", "Lp/A;"), "I", local("t1", "I"), String.join(",", reassignedBefore, NN_THIS, READ_X, RET_T1)), CLASS_A)));
    }

    @Test
    void aFieldOfASuperclassIsNamedWithTheClassThatDeclaresIt() {
        String read = "{\"k\":\"assign\",\"local\":\"t1\",\"value\":{\"k\":\"load\",\"place\":{\"k\":\"field\",\"base\":" + THIS + ",\"class\":\"p.Base\",\"name\":\"x\"}}}";
        String classes = String.join(",", clazz("p.A", "final", "p.Base"), clazz("p.Base", "class", "java.lang.Object", field("x", "I")));
        String m = method("p.A#get()I", param("this", "Lp/A;"), "I", local("t1", "I"), String.join(",", NN_THIS, read, RET_T1));
        assertEquals(Set.of(), rules(doc(m, classes)), "the field is declared by the superclass");
        // named with the class of the base, which does not declare it
        assertEquals(Set.of("V-FIELD-1"), rules(doc(method("p.A#get()I", param("this", "Lp/A;"), "I", local("t1", "I"), String.join(",", NN_THIS, READ_X, RET_T1)), classes)));
        // a class that is not a superclass of the base's, though it declares the field
        String other = String.join(",", clazz("p.A", "final", "java.lang.Object"), clazz("p.Base", "class", "java.lang.Object", field("x", "I")));
        assertTrue(rules(doc(m, other)).contains("V-FIELD-1"), "p.Base is not a superclass of p.A here");
    }

    @Test
    void aFieldOfATypeNoPlaceHasIsNamedByNoPlace() {
        for (String type : List.of("F", "D", "[F", "[Lp/A;", "Ljava/lang/String;")) {
            String classes = clazz("p.A", "final", "java.lang.Object", field("x", type));
            assertTrue(rules(doc(GET, classes)).contains("V-FIELD-1"), type);
        }
        // a class type that has a record is a type of a field place; its record is reached by the type of the field
        String classes = String.join(",", clazz("p.A", "final", "java.lang.Object", field("x", "Lp/B;")), clazz("p.B", "class", "java.lang.Object"));
        String read = "{\"k\":\"assign\",\"local\":\"t1\",\"value\":{\"k\":\"load\",\"place\":{\"k\":\"field\",\"base\":" + THIS + ",\"class\":\"p.A\",\"name\":\"x\"}}}";
        String m = method("p.A#get()Lp/B;", param("this", "Lp/A;"), "Lp/B;", local("t1", "Lp/B;"), String.join(",", NN_THIS, read, RET_T1));
        assertEquals(Set.of(), rules(doc(m, classes)));
    }

    @Test
    void everyRecordIsReachedFromAClassThatAMethodNames() {
        String z = clazz("p.Z", "final", "java.lang.Object");
        assertEquals(Set.of("V-CLS-2"), rules(doc(GET, String.join(",", CLASS_A, z))), "a record that nothing reaches");
        // reached by the superclass of a record, and by the type of a field of one
        String viaSuper = String.join(",", clazz("p.A", "final", "p.Z", field("x", "I")), z);
        assertEquals(Set.of(), rules(doc(GET, viaSuper)));
        String viaField = String.join(",", clazz("p.A", "final", "java.lang.Object", field("x", "I"), field("z", "Lp/Z;")), z);
        assertEquals(Set.of(), rules(doc(GET, viaField)));
        // an array of a class is no class type: it reaches nothing (2.6, the class set, item 3)
        String viaArray = String.join(",", clazz("p.A", "final", "java.lang.Object", field("x", "I"), field("zs", "[Lp/Z;")), z);
        assertEquals(Set.of("V-CLS-2"), rules(doc(GET, viaArray)));
        // a class that no record covers
        assertTrue(rules(doc(GET, null)).contains("V-CLS-2"));
    }

    // ---- rule 4 of the class set (2.6, M4-T16b): the subclasses, and what V-CLS-2 admits of them ----

    private static final String OPEN_A = clazz("p.A", "class", "java.lang.Object", field("x", "I"));

    @Test
    void aRecordWhoseSuperIsAReachedRecordOfKindClassIsReachedToo() {
        String sub = clazz("p.B", "final", "p.A");
        assertEquals(Set.of(), rules(doc(GET, String.join(",", OPEN_A, sub))), "a subclass that no method names");
        assertEquals(Set.of(), rules(doc(GET, String.join(",", OPEN_A, clazz("p.B", "class", "p.A"), clazz("p.C", "final", "p.B")))), "and one below it: a member of kind class has its subclasses in turn");
        assertEquals(Set.of(), rules(doc(GET, String.join(",", OPEN_A, clazz("p.B", "abstract", "p.A")))), "a subclass of any kind is reached");
        // the subclass is a member: its own field types and its own superclass are reached through it
        String withZ = String.join(",", OPEN_A, clazz("p.B", "final", "p.A", field("z", "Lp/Z;")), clazz("p.Z", "final", "java.lang.Object"));
        assertEquals(Set.of(), rules(doc(GET, withZ)), "the field type of a subclass that rule 4 added");
        // a record named by a method is no less reached: a method may name the subclass too
        String names = method("p.A#use(Lp/B;)I", param("b", "Lp/B;"), "I", "", RET_0);
        assertEquals(Set.of(), rules(doc(String.join(",", GET, names), String.join(",", OPEN_A, sub))));
    }

    @Test
    void aSubclassIsReachedOnlyFromAMemberOfKindClassThatIsReached() {
        String sub = clazz("p.B", "final", "p.A");
        for (String kind : List.of("final", "abstract", "interface")) {
            Set<String> r = rules(doc(GET, String.join(",", clazz("p.A", kind, "java.lang.Object", field("x", "I")), sub)));
            assertEquals(Set.of("V-CLS-2"), r, "a record whose super is a record of kind " + kind + " is reached from nothing: " + r);
        }
        // below a record that rule 4 reached, of a kind other than class: nothing follows
        for (String kind : List.of("final", "abstract", "interface")) {
            assertEquals(Set.of("V-CLS-2"), rules(doc(GET, String.join(",", OPEN_A, clazz("p.B", kind, "p.A"), clazz("p.C", "final", "p.B")))), "a record below a record of kind " + kind);
        }
        // neither of two records that no method names, one extending the other
        assertEquals(Set.of("V-CLS-2"), rules(doc(GET, String.join(",", CLASS_A, clazz("p.X", "class", "java.lang.Object"), clazz("p.Y", "final", "p.X")))), "rule 4 starts from a reached member");
    }

    @Test
    void ruleFourTakesNoSubclassOfAnExceptionClass() {
        String thrown = "{\"k\":\"throw\",\"class\":\"p.E\"}";
        String m = method("p.A#f()V", "", "V", "", thrown);
        String exn = clazz("p.E", "class", "java.lang.RuntimeException");
        assertEquals(Set.of(), rules(doc(m, exn)));
        assertEquals(Set.of("V-CLS-2"), rules(doc(m, String.join(",", exn, clazz("p.F", "class", "p.E")))), "an exception class is no object class: its subclass is not reached by rule 4");
        // through a chain of two records that ends at a predefined class too
        assertEquals(Set.of("V-CLS-2"), rules(doc(m, String.join(",", clazz("p.E", "class", "p.E0"), clazz("p.E0", "class", "java.lang.Exception"), clazz("p.F", "final", "p.E")))));
        // a class whose chain ends at something else than a predefined class is an object class: an unknown superclass, and the cycle
        assertEquals(Set.of(), rules(doc(GET, String.join(",", clazz("p.A", "class", "p.Outside", field("x", "I")), clazz("p.B", "final", "p.A")))), "a superclass that no record has and that is no predefined class");
        assertEquals(Set.of(), rules(doc(GET, String.join(",", clazz("p.A", "class", "p.B", field("x", "I")), clazz("p.B", "class", "p.A")))), "a cycle of records ends: no hang, no V-CLS-2");
    }

    @Test
    void theExampleOfRuleFourHasTheSubclassOfBaseAndNoneOfLone() throws Exception {
        byte[] bytes = SpecDoc.examples().get("m4-leaf");
        Ir.Document d = IrReader.read(bytes);
        assertEquals(List.of("p.A$Base", "p.A$Lone", "p.A$Sub"), d.classes().stream().map(Ir.ClassRecord::name).toList());
        assertEquals(List.of("p.A$Sub"), d.classes().stream().filter(c -> c.superName().equals("p.A$Base")).map(Ir.ClassRecord::name).toList(), "one record names Base as its super");
        assertEquals(List.of(), d.classes().stream().filter(c -> c.superName().equals("p.A$Lone")).toList(), "none names Lone");
        // the subclass is in the document because of rule 4 alone: no method names it
        String text = new String(bytes, StandardCharsets.UTF_8);
        assertFalse(text.substring(0, text.indexOf("\"classes\"")).contains("p.A$Sub"));
        // the unpatched document is valid, and each of the two patches of its row breaks V-CLS-2
        assertEquals(Set.of(), rules(text));
        assertTrue(rules(text.replace("\"super\": \"p.A$Base\"", "\"super\": \"java.lang.Object\"")).contains("V-CLS-2"));
        assertTrue(rules(text.replaceFirst("\"kind\": \"class\"", "\"kind\": \"final\"")).contains("V-CLS-2"));
    }

    @Test
    void theClassesMemberIsNotEmptyAndNamesUniqueSortedRecords() {
        Set<String> empty = rules(doc(GET, CLASS_A).replace(",\"classes\":[" + CLASS_A + "]", ",\"classes\":[]"));
        assertTrue(empty.contains("V-CLS-1") && empty.contains("V-CLS-2"), "an empty member, and no record for p.A: " + empty);
        String two = String.join(",", clazz("p.B", "final", "java.lang.Object"), CLASS_A);
        assertTrue(rules(doc(GET, two)).contains("V-CLS-1"), "p.B before p.A");
        assertTrue(rules(doc(GET, clazz("p.A", "final", "bad name"))).contains("V-CLS-1"));
        assertTrue(rules(doc(GET, clazz("p. A", "final", "java.lang.Object"))).contains("V-CLS-1"));
        assertTrue(rules(doc(GET, clazz("p.A", "final", "java.lang.Object", field("a b", "I")))).contains("V-CLS-1"));
        assertTrue(rules(doc(GET, clazz("p.A", "final", "java.lang.Object", field("x", "[")))).contains("V-CLS-1"));
        assertTrue(rules(doc(GET, clazz("p.A", "final", "java.lang.Object", field("x", "V")))).contains("V-CLS-1"));
        assertEquals(Set.of(), rules(doc(GET, clazz("p.A", "interface", "java.lang.Object", field("x", "I")))), "an interface record is a record");
    }

    @Test
    void theReceiverIsTheOneParameterNamedThisAndTheFirstOfAnInstanceMethod() {
        String body = RET_0;
        assertEquals(Set.of("V-SIG-1"), rules(doc(method("p.A#get()I", param("self", "Lp/A;"), "I", "", body), CLASS_A)), "the receiver is named this");
        assertTrue(rules(doc(method("p.A#get()I", param("this", "Lp/B;"), "I", "", body), CLASS_A + "," + clazz("p.B", "final", "java.lang.Object"))).contains("V-SIG-1"), "of the class of the id");
        assertTrue(rules(doc(method("p.A#get(I)I", param("this", "Lp/A;") + "," + param("this", "I"), "I", "", body), CLASS_A)).contains("V-NAME-1"), "names are unique");
        // a static method has no receiver, and its parameter may be named this (M1 to M3 documents have such methods): the count decides
        assertEquals(Set.of(), rules(doc(method("p.A#s(I)I", param("this", "I"), "I", "", body), null)), "a static method with a parameter named this");
        assertEquals(Set.of("V-CLS-2"), rules(doc(method("p.A#s(I)I", param("n", "I"), "I", "", body), CLASS_A)), "static: fine, and p.A is named by nothing");
        // so a call of it is a call of a static method: no dispatch (V-CALL-3), whatever the name of its first parameter
        String callS = "{\"k\":\"call\",\"target\":\"p.A#s(I)I\",\"args\":[" + CONST_0 + "]}";
        String user = method("p.A#u()I", "", "I", "", callS + "," + RET_0);
        assertEquals(Set.of(), rules(doc(String.join(",", method("p.A#s(I)I", param("this", "I"), "I", "", body), user), null)));
        assertTrue(rules(doc(String.join(",", method("p.A#s(I)I", param("this", "I"), "I", "", body), user.replace("\"args\"", "\"dispatch\":\"exact\",\"args\"")), null)).contains("V-CALL-3"));
    }

    @Test
    void aClassTypeNeedsARecord() {
        assertTrue(rules(doc(method("p.A#s(Ljava/lang/String;)I", param("s", "Ljava/lang/String;"), "I", "", RET_0), null)).contains("V-TYP-1"));
        assertTrue(rules(doc(method("p.A#s(Lp/A;)I", param("a", "Lp/A;"), "I", "", RET_0), null)).containsAll(Set.of("V-TYP-1", "V-CLS-2")));
        // a predefined exception class has no record, and is no type either: only a throw may name one (3.3), so V-CLS-2 reads as for any class
        Set<String> r = rules(doc(method("p.A#s(Ljava/lang/IllegalStateException;)I", param("e", "Ljava/lang/IllegalStateException;"), "I", "", RET_0), null));
        assertTrue(r.containsAll(Set.of("V-TYP-1", "V-CLS-2")), r.toString());
        // a type is no array of classes
        assertTrue(rules(doc(method("p.A#s([Lp/A;)I", param("a", "[Lp/A;"), "I", "", RET_0), CLASS_A)).contains("V-TYP-1"));
    }

    @Test
    void aConstOfAClassTypeNeedsARecordAndAPredefinedClassHasNone() {
        // a null const of an object class, as the arg of a nullcmp, is a type with a record
        String test = "{\"k\":\"if\",\"cond\":{\"k\":\"nullcmp\",\"op\":\"isnull\",\"arg\":{\"k\":\"const\",\"type\":\"Lp/A;\",\"value\":\"null\"}},\"then\":[" + RET_0 + "],\"else\":[]}";
        assertEquals(Set.of(), rules(doc(method("p.A#f()I", "", "I", "", String.join(",", test, RET_0)), CLASS_A)));
        // a class that has no record is V-CLS-2, and so is a predefined class: a throw alone may name one (3.3), a predefined class is no object class
        List<String> platform = new java.util.ArrayList<>(IrValidator.PREDEFINED.stream().sorted().toList());
        platform.addAll(List.of("java.lang.String", "java.lang.Object", "p.Z"));
        for (String c : platform) {
            String type = "L" + c.replace('.', '/') + ";";
            String nullcmp = "{\"k\":\"if\",\"cond\":{\"k\":\"nullcmp\",\"op\":\"isnull\",\"arg\":{\"k\":\"const\",\"type\":\"" + type + "\",\"value\":\"null\"}},\"then\":[" + RET_0 + "],\"else\":[]}";
            assertTrue(rules(doc(method("p.A#f()I", "", "I", "", String.join(",", nullcmp, RET_0)), null)).contains("V-CLS-2"), "a nullcmp on a const of " + c);
            String assign = "{\"k\":\"assign\",\"local\":\"t\",\"value\":{\"k\":\"const\",\"type\":\"" + type + "\",\"value\":\"null\"}}";
            assertTrue(rules(doc(method("p.A#f()I", "", "I", local("t", "Lp/A;"), String.join(",", assign, RET_0)), CLASS_A)).contains("V-CLS-2"), "an assign of a const of " + c);
            String arg = "{\"k\":\"call\",\"target\":\"p.A#s(Lp/A;)I\",\"args\":[{\"k\":\"const\",\"type\":\"" + type + "\",\"value\":\"null\"}]}";
            assertTrue(rules(doc(String.join(",", method("p.A#s(Lp/A;)I", param("a", "Lp/A;"), "I", "", RET_0), method("p.A#t()I", "", "I", "", arg + "," + RET_0)), CLASS_A)).contains("V-CLS-2"), "an argument that is a const of " + c);
            String ret = "{\"k\":\"return\",\"value\":{\"k\":\"const\",\"type\":\"" + type + "\",\"value\":\"null\"}}";
            assertTrue(rules(doc(method("p.A#mk()Lp/A;", "", "Lp/A;", "", ret), CLASS_A)).contains("V-CLS-2"), "a return of a const of " + c);
        }
        // a new and a field place name a class with a record, never a predefined class
        for (String c : IrValidator.PREDEFINED) {
            String make = method("p.A#make()Lp/A;", "", "Lp/A;", local("t1", "Lp/A;"), "{\"k\":\"assign\",\"local\":\"t1\",\"value\":{\"k\":\"new\",\"class\":\"" + c + "\"}}," + RET_T1);
            Set<String> r = rules(doc(make, CLASS_A));
            assertTrue(r.containsAll(Set.of("V-NEW-2", "V-CLS-2")), c + " " + r);
            String read = "{\"k\":\"assign\",\"local\":\"t1\",\"value\":{\"k\":\"load\",\"place\":{\"k\":\"field\",\"base\":" + THIS + ",\"class\":\"" + c + "\",\"name\":\"x\"}}}";
            r = rules(doc(method("p.A#get()I", param("this", "Lp/A;"), "I", local("t1", "I"), String.join(",", NN_THIS, read, RET_T1)), CLASS_A));
            assertTrue(r.containsAll(Set.of("V-FIELD-1", "V-CLS-2")), c + " " + r);
        }
        // and a throw still names one with no record
        assertEquals(Set.of(), rules(doc(method("p.A#f()V", "", "V", "", "{\"k\":\"throw\",\"class\":\"java.lang.Throwable\"}"), null)));
    }

    @Test
    void aClassTypeJoinsAnyClassTypeAndNothingElse() {
        String classes = String.join(",", CLASS_A, clazz("p.B", "final", "java.lang.Object"));
        String assignB = "{\"k\":\"assign\",\"local\":\"b\",\"value\":{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"a\"}}}";
        String m = method("p.A#s(Lp/A;)Lp/B;", param("a", "Lp/A;"), "Lp/B;", local("b", "Lp/B;"), String.join(",", assignB, "{\"k\":\"return\",\"value\":{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"b\"}}}"));
        assertEquals(Set.of(), rules(doc(m, classes)), "the IR does not compare classes (section 1)");
        String toArray = "{\"k\":\"assign\",\"local\":\"b\",\"value\":{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"a\"}}}";
        assertTrue(rules(doc(method("p.A#s(Lp/A;)I", param("a", "Lp/A;"), "I", local("b", "[I"), String.join(",", toArray, RET_0)), classes)).contains("V-ASG-1"));
        // a null test takes an array or a class type, never an int
        String test = "{\"k\":\"if\",\"cond\":{\"k\":\"nullcmp\",\"op\":\"isnull\",\"arg\":{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"a\"}}},\"then\":[" + RET_0 + "],\"else\":[]}";
        assertEquals(Set.of(), rules(doc(method("p.A#s(Lp/A;)I", param("a", "Lp/A;"), "I", "", String.join(",", test, RET_0)), CLASS_A)));
    }

    @Test
    void aThrowEndsTheBodyAndNamesAModeledExceptionClass() {
        String thrown = "{\"k\":\"throw\",\"class\":\"java.lang.IllegalStateException\"}";
        assertEquals(Set.of(), rules(doc(method("p.A#f()V", "", "V", "", thrown), null)));
        assertEquals(Set.of("V-BODY-1"), rules(doc(method("p.A#f()V", "", "V", "", thrown + ",{\"k\":\"return\"}"), null)), "nothing follows a throw");
        assertEquals(Set.of("V-BODY-1"), rules(doc(method("p.A#f()V", "", "V", "", "{\"k\":\"return\"}," + thrown), null)), "nothing follows a return either");
        // a local that only the arm that does not throw assigns is assigned where the arm that throws goes no further
        String cond = "{\"k\":\"cmp\",\"op\":\"icmpeq\",\"left\":{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"a\"}},\"right\":" + CONST_0 + "}";
        String assignT = "{\"k\":\"assign\",\"local\":\"t\",\"value\":" + CONST_0 + "}";
        String ret = "{\"k\":\"return\",\"value\":{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"t\"}}}";
        String ok = "{\"k\":\"if\",\"cond\":" + cond + ",\"then\":[" + thrown + "],\"else\":[" + assignT + "]}," + ret;
        assertEquals(Set.of(), rules(doc(method("p.A#f(I)I", param("a", "I"), "I", local("t", "I"), ok), null)));
        String after = "{\"k\":\"if\",\"cond\":" + cond + ",\"then\":[" + thrown + "],\"else\":[]}," + assignT + "," + ret;
        assertEquals(Set.of(), rules(doc(method("p.A#f(I)I", param("a", "I"), "I", local("t", "I"), after), null)));
        String unassigned = "{\"k\":\"if\",\"cond\":" + cond + ",\"then\":[" + assignT + "],\"else\":[]}," + ret;
        assertEquals(Set.of("V-USE-2"), rules(doc(method("p.A#f(I)I", param("a", "I"), "I", local("t", "I"), unassigned), null)));
    }

    @Test
    void theClassOfAThrowIsPredefinedOrHasAChainOfRecordsThatEndsAtAPredefinedClass() {
        String thrown = "{\"k\":\"throw\",\"class\":\"p.E1\"}";
        String m = method("p.A#f()V", "", "V", "", thrown);
        assertEquals(Set.of(), rules(doc(m, String.join(",", clazz("p.E1", "class", "p.E2"), clazz("p.E2", "class", "java.lang.RuntimeException")))), "two records, then a predefined class");
        assertEquals(Set.of("V-THROW-1"), rules(doc(m, String.join(",", clazz("p.E1", "class", "p.E2"), clazz("p.E2", "class", "java.lang.Error")))), "java.lang.Error is not predefined");
        assertEquals(Set.of("V-THROW-1"), rules(doc(m, String.join(",", clazz("p.E1", "class", "p.E2"), clazz("p.E2", "class", "p.E1")))), "a cycle");
        assertEquals(Set.of("V-THROW-1"), rules(doc(m, clazz("p.E1", "class", "java.lang.Object"))), "an application class that is no exception");
        assertTrue(rules(doc(method("p.A#f()V", "", "V", "", "{\"k\":\"throw\",\"class\":\"java.lang.Error\"}"), null)).contains("V-THROW-1"));
        assertTrue(rules(doc(method("p.A#f()V", "", "V", "", "{\"k\":\"throw\",\"class\":\"java.io.IOException\"}"), null)).contains("V-THROW-1"));
        for (String predefined : IrValidator.PREDEFINED) {
            assertEquals(Set.of(), rules(doc(method("p.A#f()V", "", "V", "", "{\"k\":\"throw\",\"class\":\"" + predefined + "\"}"), null)), predefined);
        }
        assertEquals(12, IrValidator.PREDEFINED.size());
    }

    private static final String NEW_A = "{\"k\":\"assign\",\"local\":\"t1\",\"value\":{\"k\":\"new\",\"class\":\"p.A\"}}";
    private static final String CALL_INIT = "{\"k\":\"call\",\"target\":\"p.A#<init>()V\",\"args\":[{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"t1\"}}],\"dispatch\":\"exact\"}";
    private static final String INIT = method("p.A#<init>()V", param("this", "Lp/A;"), "V", "", "{\"k\":\"return\"}");

    @Test
    void aNewIsFollowedByItsConstructorWhichNeedsNoCheckButAnotherMethodDoes() {
        String make = method("p.A#make()Lp/A;", "", "Lp/A;", local("t1", "Lp/A;"), String.join(",", NEW_A, CALL_INIT, RET_T1));
        assertEquals(Set.of(), rules(doc(String.join(",", INIT, make), CLASS_A)));
        // without the dispatch of a call of an instance method, and with one on a static callee
        String noDispatch = CALL_INIT.replace(",\"dispatch\":\"exact\"", "");
        assertEquals(Set.of("V-CALL-3"), rules(doc(String.join(",", INIT, method("p.A#make()Lp/A;", "", "Lp/A;", local("t1", "Lp/A;"), String.join(",", NEW_A, noDispatch, RET_T1))), CLASS_A)));
        String maybe = CALL_INIT.replace("exact", "maybe");
        assertTrue(rules(doc(String.join(",", INIT, method("p.A#make()Lp/A;", "", "Lp/A;", local("t1", "Lp/A;"), String.join(",", NEW_A, maybe, RET_T1))), CLASS_A)).contains("V-CALL-3"));
        String viaCha = CALL_INIT.replace("exact", "cha");
        assertEquals(Set.of(), rules(doc(String.join(",", INIT, method("p.A#make()Lp/A;", "", "Lp/A;", local("t1", "Lp/A;"), String.join(",", NEW_A, viaCha, RET_T1))), CLASS_A)));
        // a method that is not a constructor: its receiver is checked
        String get = method("p.A#get()I", param("this", "Lp/A;"), "I", "", RET_0);
        String call = "{\"k\":\"call\",\"target\":\"p.A#get()I\",\"args\":[{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"t1\"}}],\"dispatch\":\"exact\"}";
        String unchecked = method("p.A#use()I", "", "I", local("t1", "Lp/A;"), String.join(",", NEW_A, CALL_INIT, call, RET_0));
        assertEquals(Set.of("V-NN-1"), rules(doc(String.join(",", INIT, get, unchecked), CLASS_A)));
        String checked = method("p.A#use()I", "", "I", local("t1", "Lp/A;"), String.join(",", NEW_A, CALL_INIT, "{\"k\":\"check.nonnull\",\"place\":{\"k\":\"local\",\"name\":\"t1\"}}", call, RET_0));
        assertEquals(Set.of(), rules(doc(String.join(",", INIT, get, checked), CLASS_A)));
        // a call of an instance method whose receiver is not a load of a local
        String constReceiver = "{\"k\":\"call\",\"target\":\"p.A#get()I\",\"args\":[{\"k\":\"const\",\"type\":\"Lp/A;\",\"value\":\"null\"}],\"dispatch\":\"exact\"}";
        assertTrue(rules(doc(String.join(",", INIT, get, method("p.A#use()I", "", "I", "", constReceiver + "," + RET_0)), CLASS_A)).contains("V-CALL-3"));
        // a call of a static method has no dispatch
        String staticCall = "{\"k\":\"call\",\"target\":\"p.A#s()I\",\"args\":[],\"dispatch\":\"exact\"}";
        assertTrue(rules(doc(String.join(",", method("p.A#s()I", "", "I", "", RET_0), method("p.A#use()I", "", "I", "", staticCall + "," + RET_0)), null)).contains("V-CALL-3"));
    }

    @Test
    void aNewIsOfAnObjectClassOfKindFinalOrClassAndStandsOnlyAsTheValueOfAnAssign() {
        for (String kind : List.of("abstract", "interface")) {
            String make = method("p.A#make()Lp/A;", "", "Lp/A;", local("t1", "Lp/A;"), String.join(",", NEW_A, RET_T1));
            assertTrue(rules(doc(make, clazz("p.A", kind, "java.lang.Object"))).contains("V-NEW-2"), kind);
        }
        for (String kind : List.of("final", "class")) {
            String make = method("p.A#make()Lp/A;", "", "Lp/A;", local("t1", "Lp/A;"), String.join(",", NEW_A, RET_T1));
            assertEquals(Set.of(), rules(doc(make, clazz("p.A", kind, "java.lang.Object"))), kind);
        }
        String inCall = "{\"k\":\"call\",\"target\":\"p.A#s(Lp/A;)I\",\"args\":[{\"k\":\"new\",\"class\":\"p.A\"}]}";
        assertTrue(rules(doc(String.join(",", method("p.A#s(Lp/A;)I", param("a", "Lp/A;"), "I", "", RET_0), method("p.A#t()I", "", "I", "", inCall + "," + RET_0)), CLASS_A)).contains("V-HEAP-1"));
        String inRet = "{\"k\":\"return\",\"value\":{\"k\":\"new\",\"class\":\"p.A\"}}";
        assertTrue(rules(doc(method("p.A#t()Lp/A;", "", "Lp/A;", "", inRet), CLASS_A)).contains("V-HEAP-1"));
    }

    @Test
    void aStoreToAFieldNarrowsAsTheTypeDoesAndNeedsACheckedBase() {
        String store = "{\"k\":\"store\",\"place\":{\"k\":\"field\",\"base\":" + THIS + ",\"class\":\"p.A\",\"name\":\"x\"},\"value\":{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"v\"}}}";
        String set = method("p.A#set(I)V", param("this", "Lp/A;") + "," + param("v", "I"), "V", "", String.join(",", NN_THIS, store, "{\"k\":\"return\"}"));
        assertEquals(Set.of(), rules(doc(set, CLASS_A)));
        assertEquals(Set.of("V-NN-1"), rules(doc(method("p.A#set(I)V", param("this", "Lp/A;") + "," + param("v", "I"), "V", "", String.join(",", store, "{\"k\":\"return\"}")), CLASS_A)));
        String wide = store.replace("\"value\":{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"v\"}}", "\"value\":{\"k\":\"const\",\"type\":\"J\",\"value\":\"0\"}");
        assertEquals(Set.of("V-STORE-1"), rules(doc(method("p.A#set(I)V", param("this", "Lp/A;") + "," + param("v", "I"), "V", "", String.join(",", NN_THIS, wide, "{\"k\":\"return\"}")), CLASS_A)));
        String toStatic = store.replace("\"k\":\"field\"", "\"k\":\"static\"");
        assertTrue(rules(doc(method("p.A#set(I)V", param("this", "Lp/A;") + "," + param("v", "I"), "V", "", String.join(",", NN_THIS, toStatic, "{\"k\":\"return\"}")), CLASS_A)).contains("V-STATIC-1"));
    }

    @Test
    void aCallPassesEveryTypeAndAValueCallHasAResult() {
        String fill = method("p.A#fill([II)V", param("a", "[I") + "," + param("v", "I"), "V", "", "{\"k\":\"return\"}");
        String load = "{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"a\"}}";
        String callFill = "{\"k\":\"call\",\"target\":\"p.A#fill([II)V\",\"args\":[" + load + "," + CONST_0 + "]}";
        assertEquals(Set.of(), rules(doc(String.join(",", fill, method("p.A#use([I)I", param("a", "[I"), "I", "", callFill + "," + RET_0)), null)));
        String asValue = "{\"k\":\"assign\",\"local\":\"t\",\"value\":" + callFill + "}";
        assertTrue(rules(doc(String.join(",", fill, method("p.A#use([I)I", param("a", "[I"), "I", local("t", "I"), asValue + "," + RET_0)), null)).contains("V-CALL-1"), "a call of a method that returns V as a value");
        String wrongArg = "{\"k\":\"call\",\"target\":\"p.A#fill([II)V\",\"args\":[{\"k\":\"const\",\"type\":\"J\",\"value\":\"0\"}," + CONST_0 + "]}";
        assertTrue(rules(doc(String.join(",", fill, method("p.A#use([I)I", param("a", "[I"), "I", "", wrongArg + "," + RET_0)), null)).contains("V-CALL-1"));
        String narrow = method("p.A#flag(Z)I", param("f", "Z"), "I", local("f_1", "I"),
                "{\"k\":\"assign\",\"local\":\"f_1\",\"value\":{\"k\":\"conv\",\"op\":\"ofBool\",\"arg\":{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"f\"}}}}," + RET_0);
        String callFlag = "{\"k\":\"call\",\"target\":\"p.A#flag(Z)I\",\"args\":[" + CONST_0 + "]}";
        assertEquals(Set.of(), rules(doc(String.join(",", narrow, method("p.A#use()I", "", "I", "", callFlag + "," + RET_0)), null)), "an I for a Z parameter: whether it is in range is the lifter's (L19)");
    }

    @Test
    void theFourCodesOfM4AreReasonsThatNeedAnAtAndNoDetail() {
        for (String code : List.of("IDENTITY", "MUTABLE_STATIC", "STATIC_ARRAY_WRITE", "UNRESOLVED_DISPATCH")) {
            String ok = "{\"id\":\"p.A#f()V\",\"compiler\":\"javac\",\"refused\":[{\"code\":\"" + code + "\",\"at\":3,\"line\":5}]}";
            assertEquals(Set.of(), rules(doc(ok, null)), code);
            String noAt = "{\"id\":\"p.A#f()V\",\"compiler\":\"javac\",\"refused\":[{\"code\":\"" + code + "\"}]}";
            assertEquals(Set.of("V-RSN-4"), rules(doc(noAt, null)), code + " without an at");
            String withDetail = "{\"id\":\"p.A#f()V\",\"compiler\":\"javac\",\"refused\":[{\"code\":\"" + code + "\",\"detail\":\"x\",\"at\":3}]}";
            assertEquals(Set.of("V-RSN-3"), rules(doc(withDetail, null)), code + " with a detail");
        }
        String unknown = "{\"id\":\"p.A#f()V\",\"compiler\":\"javac\",\"refused\":[{\"code\":\"NO_SUCH_CODE\",\"at\":3}]}";
        assertEquals(Set.of("V-RSN-3"), rules(doc(unknown, null)));
    }

    @Test
    void aStaticReadNeedsAConstantAndAnUnknownPlaceIsReportedAsUnknown() {
        String read = "{\"k\":\"assign\",\"local\":\"t1\",\"value\":{\"k\":\"load\",\"place\":{\"k\":\"static\",\"class\":\"p.A\",\"name\":\"x\",\"type\":\"I\"}}}";
        List<IrError> errors = IrValidator.validate(doc(method("p.A#get()I", "", "I", local("t1", "I"), read + "," + RET_T1), null).getBytes(StandardCharsets.UTF_8));
        assertTrue(errors.stream().anyMatch(e -> e.rule().equals("V-STATIC-1")), errors.toString());
        errors = IrValidator.validate(doc(method("p.A#get()I", "", "I", local("t1", "I"), read.replace("static", "global") + "," + RET_T1), null).getBytes(StandardCharsets.UTF_8));
        assertTrue(errors.stream().anyMatch(e -> e.rule().equals("V-KIND-1") && !e.toString().contains("reserved")), errors.toString());
    }

    // ---- what M4 added to a document, for the consumers that do not handle it yet ----

    @Test
    void theExamplesOfM1ToM3HaveNoConstructOfM4AndTheFourWithBodiesOfM4Do() throws Exception {
        for (java.nio.file.Path f : SpecExamplesTest.validFiles()) {
            String name = f.getFileName().toString().replace(".json", "");
            Ir.Document d = IrReader.read(f);
            Optional<M4Nodes.Found> found = M4Nodes.first(d);
            if (name.equals("m4-refused") || !name.startsWith("m4-")) {
                assertEquals(Optional.empty(), found, name);
            } else {
                assertTrue(found.isPresent(), name);
                // the calls of m4-args are calls; the others are objects
                assertEquals(name.equals("m4-args"), found.get().call(), name + ": " + found.get());
            }
        }
    }

    @Test
    void theFirstConstructIsFoundAtEveryPlaceItCanStand() {
        Ir.Type a = A;
        Ir.Ret v = new Ir.Ret(Ir.Type.V, false, false);
        List<Ir.Param> noParams = List.of();
        Optional<Integer> none = Optional.empty();
        // each of these has one construct, in a method of M3 otherwise
        record Case(String what, Ir.Lifted m) {}
        List<Case> cases = List.of(
                new Case("the class type Lp/A; as the parameter a", new Ir.Lifted("p.A#f(Lp/A;)V", Ir.Compiler.javac, List.of(new Ir.Param("a", a, false, false)), v, List.of(), List.of(new Ir.ReturnVoid(none)))),
                new Case("the class type Lp/A; as the return type", new Ir.Lifted("p.A#f()Lp/A;", Ir.Compiler.javac, noParams, new Ir.Ret(a, false, false), List.of(), List.of(new Ir.Return(new Ir.Const(a, "null"), none)))),
                new Case("the class type Lp/A; as the local x", new Ir.Lifted("p.A#f()V", Ir.Compiler.javac, noParams, v, List.of(new Ir.Local("x", a)), List.of(new Ir.ReturnVoid(none)))),
                new Case("the statement throw of java.lang.IllegalStateException", new Ir.Lifted("p.A#f()V", Ir.Compiler.javac, noParams, v, List.of(), List.of(new Ir.Throw("java.lang.IllegalStateException", none)))),
                new Case("the expression new p.A", new Ir.Lifted("p.A#f()V", Ir.Compiler.javac, noParams, v, List.of(), List.of(new Ir.If(new Ir.Cmp(Ir.CmpOp.icmpeq, i(0), i(0)),
                        List.of(new Ir.Assign("x", new Ir.New("p.A"), none)), List.of(), none), new Ir.ReturnVoid(none)))),
                new Case("the place field p.A.f", new Ir.Lifted("p.A#f()V", Ir.Compiler.javac, noParams, v, List.of(), List.of(new Ir.Switch(i(0), List.of(new Ir.Case(List.of(1),
                        List.of(new Ir.Store(new Ir.FieldPlace(new Ir.LocalPlace("x"), "p.A", "f"), i(0), none)))), List.of(), none), new Ir.ReturnVoid(none)))));
        for (Case c : cases) {
            Optional<M4Nodes.Found> found = M4Nodes.first(c.m());
            assertTrue(found.isPresent(), c.what());
            assertFalse(found.get().call(), c.what());
            assertEquals(c.what() + " in " + c.m().id(), found.get().what());
            NodeNotHandled e = assertThrows(NodeNotHandled.class, () -> M4Nodes.requireNone(c.m(), "the checker", "M4-TOBJ", "M4-TCALL"));
            assertEquals("M4-TOBJ", e.task());
            assertEquals("the checker", e.consumer());
            assertEquals(found.get().what(), e.construct());
            assertTrue(e.getMessage().contains("the checker") && e.getMessage().contains("M4-TOBJ") && e.getMessage().contains("M4-plan"), e.getMessage());
        }
        // a call with a dispatch, and a call whose descriptor has an array, a narrow type or V, are calls
        Ir.Lifted dispatch = new Ir.Lifted("p.A#f()V", Ir.Compiler.javac, noParams, v, List.of(),
                List.of(new Ir.CallStmt(new Ir.Call("p.A#g()I", List.of(), Optional.of(Ir.Dispatch.cha)), Optional.empty()), new Ir.ReturnVoid(Optional.empty())));
        Ir.Lifted array = new Ir.Lifted("p.A#f()V", Ir.Compiler.javac, noParams, v, List.of(),
                List.of(new Ir.CallStmt(new Ir.Call("p.A#g([I)I", List.of(new Ir.Const(Ir.Type.valueOf("[I"), "null"))), Optional.empty()), new Ir.ReturnVoid(Optional.empty())));
        Ir.Lifted voidCallee = new Ir.Lifted("p.A#f()V", Ir.Compiler.javac, noParams, v, List.of(),
                List.of(new Ir.CallStmt(new Ir.Call("p.A#g()V", List.of()), Optional.empty()), new Ir.ReturnVoid(Optional.empty())));
        Ir.Lifted narrow = new Ir.Lifted("p.A#f()V", Ir.Compiler.javac, noParams, v, List.of(),
                List.of(new Ir.CallStmt(new Ir.Call("p.A#g(Z)I", List.of(i(0))), Optional.empty()), new Ir.ReturnVoid(Optional.empty())));
        for (Ir.Lifted m : List.of(dispatch, array, voidCallee, narrow)) {
            NodeNotHandled e = assertThrows(NodeNotHandled.class, () -> M4Nodes.requireNone(m, "the checker", "M4-TOBJ", "M4-TCALL"));
            assertEquals("M4-TCALL", e.task(), e.getMessage());
        }
        // what M3 had: a call of a static method with int and long parameters and an int, long or boolean result
        Ir.Lifted before = new Ir.Lifted("p.A#f()V", Ir.Compiler.javac, noParams, v, List.of(),
                List.of(new Ir.CallStmt(new Ir.Call("p.A#g(IJ)Z", List.of(i(0), new Ir.Const(Ir.Type.J, "1"))), Optional.empty()), new Ir.ReturnVoid(Optional.empty())));
        assertEquals(Optional.empty(), M4Nodes.first(before));
        M4Nodes.requireNone(before, "the checker", "M4-TOBJ", "M4-TCALL");
        // a refused method has no node, whatever its reasons
        Ir.Refused refused = new Ir.Refused("p.A#f()V", Ir.Compiler.javac, List.of(new Ir.Reason("IDENTITY", Optional.empty(), Optional.of(3), Optional.empty())));
        assertEquals(Optional.empty(), M4Nodes.first(refused));
        // a document that has a classes member has the construct, whatever its methods
        Ir.Document withClasses = new Ir.Document(List.of(), List.of(new Ir.ClassRecord("p.A", Ir.ClassKind.FINAL, "java.lang.Object", List.of())));
        assertTrue(M4Nodes.first(withClasses).isPresent());
    }

    @Test
    void aMethodHasAReceiverWhenParamsHasOneEntryMoreThanTheDescriptorWhateverTheNames() {
        Ir.Ret v = new Ir.Ret(Ir.Type.V, false, false);
        Ir.Param a = new Ir.Param("this", A, false, false);
        Ir.Param x = new Ir.Param("x", Ir.Type.I, false, false);
        // an instance method: the descriptor has one parameter, params has two
        assertTrue(new Ir.Lifted("p.A#f(I)V", Ir.Compiler.javac, List.of(a, x), v, List.of(), List.of(new Ir.ReturnVoid(Optional.empty()))).hasReceiver());
        assertTrue(new Ir.Lifted("p.A#<init>()V", Ir.Compiler.javac, List.of(a), v, List.of(), List.of(new Ir.ReturnVoid(Optional.empty()))).hasReceiver());
        // a static method whose parameter is named this has none, and neither has one with no parameter
        assertFalse(new Ir.Lifted("p.A#f(Lp/A;)V", Ir.Compiler.javac, List.of(a), v, List.of(), List.of(new Ir.ReturnVoid(Optional.empty()))).hasReceiver());
        assertFalse(new Ir.Lifted("p.A#f()V", Ir.Compiler.javac, List.of(), v, List.of(), List.of(new Ir.ReturnVoid(Optional.empty()))).hasReceiver());
        // an id that does not fit 2.2 has none (the validator refuses the document)
        assertFalse(new Ir.Lifted("no id", Ir.Compiler.javac, List.of(a), v, List.of(), List.of(new Ir.ReturnVoid(Optional.empty()))).hasReceiver());
    }

    // ---- the calls alone, for a consumer that handles the objects and not yet the calls (M4-T1d: the checker) ----

    @Test
    void theCallsAloneAreFoundAndTheObjectsAreLeftAlone() {
        Ir.Type a = A;
        Ir.Ret v = new Ir.Ret(Ir.Type.V, false, false);
        Optional<Integer> none = Optional.empty();
        // objects of every kind, and no call: nothing is found, and the consumer goes on
        Ir.Lifted objects = new Ir.Lifted("p.A#f(Lp/A;)V", Ir.Compiler.javac, List.of(new Ir.Param("a", a, false, false)), v, List.of(new Ir.Local("x", a)),
                List.of(new Ir.Assign("x", new Ir.New("p.A"), none), new Ir.Store(new Ir.FieldPlace(new Ir.LocalPlace("a"), "p.A", "f"), i(0), none), new Ir.Throw("java.lang.IllegalStateException", none)));
        Ir.Document objectsOnly = new Ir.Document(List.of(objects), List.of(new Ir.ClassRecord("p.A", Ir.ClassKind.FINAL, "java.lang.Object", List.of())));
        assertEquals(Optional.empty(), M4Nodes.firstCall(objectsOnly));
        M4Nodes.requireNoCalls(objectsOnly, "the checker", "M4-TCALL");
        assertTrue(M4Nodes.first(objectsOnly).isPresent(), "the objects are still there for requireNone");
        // a call of M4 after objects: the call is the first call found, whatever stands before it
        Ir.Lifted both = new Ir.Lifted("p.A#g(Lp/A;)V", Ir.Compiler.javac, List.of(new Ir.Param("a", a, false, false)), v, List.of(new Ir.Local("x", a)),
                List.of(new Ir.Assign("x", new Ir.New("p.A"), none), new Ir.CallStmt(new Ir.Call("p.A#<init>()V", List.of(new Ir.Load(new Ir.LocalPlace("x"))), Optional.empty()), none),
                        new Ir.ReturnVoid(none)));
        Ir.Document withCall = new Ir.Document(List.of(both), List.of(new Ir.ClassRecord("p.A", Ir.ClassKind.FINAL, "java.lang.Object", List.of())));
        Optional<M4Nodes.Found> found = M4Nodes.firstCall(withCall);
        assertTrue(found.isPresent() && found.get().call(), String.valueOf(found));
        assertEquals("a call of p.A#<init>()V, whose descriptor has an array, a narrow type or V in p.A#g(Lp/A;)V", found.get().what());
        NodeNotHandled e = assertThrows(NodeNotHandled.class, () -> M4Nodes.requireNoCalls(withCall, "the checker", "M4-TCALL"));
        assertEquals("M4-TCALL", e.task());
        assertEquals("the checker", e.consumer());
        // a refused method has no call, and a document of M3 has none of M4
        assertEquals(Optional.empty(), M4Nodes.firstCall(new Ir.Document(List.of(new Ir.Refused("p.A#f()V", Ir.Compiler.javac,
                List.of(new Ir.Reason("MONITOR", Optional.empty(), Optional.of(3), Optional.empty())))))));
    }

    @Test
    void callStopSaysWhyOneCallIsACallOfM4() {
        Ir.Expr zero = i(0);
        assertEquals(Optional.empty(), M4Nodes.callStop(new Ir.Call("p.A#g(IJ)Z", List.of(zero, new Ir.Const(Ir.Type.J, "1")), Optional.empty())));
        assertEquals(Optional.empty(), M4Nodes.callStop(new Ir.Call("p.A#g()I", List.of(), Optional.empty())));
        assertEquals(Optional.of("a call of p.A#g()I with the dispatch cha"), M4Nodes.callStop(new Ir.Call("p.A#g()I", List.of(), Optional.of(Ir.Dispatch.cha))));
        assertEquals(Optional.of("a call of p.A#g()I with the dispatch exact"), M4Nodes.callStop(new Ir.Call("p.A#g()I", List.of(), Optional.of(Ir.Dispatch.exact))));
        for (String target : List.of("p.A#g([I)I", "p.A#g(Z)I", "p.A#g()V", "p.A#g(Lp/A;)I", "p.A#g(I)Lp/A;", "p.A#g(I)[I", "p.A#g(I)B")) {
            assertEquals(Optional.of("a call of " + target + ", whose descriptor has an array, a narrow type or V"),
                    M4Nodes.callStop(new Ir.Call(target, List.of(), Optional.empty())), target);
        }
    }
}
