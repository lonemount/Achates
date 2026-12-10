package review;

import static review.Probes.A;
import static review.Probes.I;
import static review.Probes.ONE;
import static review.Probes.RET_0;
import static review.Probes.RET_A;
import static review.Probes.RET_VOID;
import static review.Probes.ZERO;
import static review.Probes.alen;
import static review.Probes.assign;
import static review.Probes.bin;
import static review.Probes.brk;
import static review.Probes.call;
import static review.Probes.chkDiv;
import static review.Probes.chkIdx;
import static review.Probes.chkNN;
import static review.Probes.cmp;
import static review.Probes.conv;
import static review.Probes.cst;
import static review.Probes.elem;
import static review.Probes.f;
import static review.Probes.iff;
import static review.Probes.lifted;
import static review.Probes.load;
import static review.Probes.loadElem;
import static review.Probes.local;
import static review.Probes.loop;
import static review.Probes.nested;
import static review.Probes.nullcmp;
import static review.Probes.param;
import static review.Probes.refusedM;
import static review.Probes.ret;
import static review.Probes.store;
import static review.Probes.un;
import static review.Probes.utf8;

import java.util.ArrayList;
import java.util.List;

/**
 * The probes of the M4-T1a review: hand-written documents with the verdict that docs/ir-spec.md (sections 1, 2.1, 2.3, 2.6,
 * 3.1 to 3.4, 7, 9, 10 to 10c as M4-T1a wrote them) gives each, in the form of the M3-R2 set (Probes.java, whose vocabulary
 * this file reuses): VALID (no error, and the writer's bytes are section 9's and read back equal), a rule id (that rule is
 * among the errors), ONLY <rule> (exactly one error) or REFUSED (any error). Review4.java runs them through Review.probe.
 *
 * <p>The documents are built from a small vocabulary of class records, instance methods, field places, {@code new},
 * {@code throw} and calls with a {@code dispatch}; the verdicts are the reviewer's reading of the text, not the validator's.
 */
public final class Probes4 {
    private Probes4() {}

    static final List<Probes.Probe> ALL = new ArrayList<>();

    static void valid(String name, String text) {
        ALL.add(new Probes.Probe(name, utf8(text), Probes.Kind.VALID, null, null));
    }

    static void rule(String name, String rule, String text) {
        ALL.add(new Probes.Probe(name, utf8(text), Probes.Kind.RULE, rule, null));
    }

    static void only(String name, String rule, String text) {
        ALL.add(new Probes.Probe(name, utf8(text), Probes.Kind.ONLY, rule, null));
    }

    static void refused(String name, String text) {
        ALL.add(new Probes.Probe(name, utf8(text), Probes.Kind.REFUSED, null, null));
    }

    // ---- the vocabulary of M4 (2.6, 3.1 to 3.3) ----

    static String fld(String name, String type, boolean fin) {
        return "{\"name\":\"" + name + "\",\"type\":\"" + type + "\",\"final\":" + fin + ",\"nullable\":false,\"unsigned\":false}";
    }

    static String cls(String name, String kind, String sup, String... fields) {
        return "{\"name\":\"" + name + "\",\"kind\":\"" + kind + "\",\"super\":\"" + sup + "\",\"fields\":[" + String.join(",", fields) + "]}";
    }

    /** A document with a {@code classes} member ({@code classes} null: none). */
    static String docC(String classes, String... methods) {
        return "{\"schema\":\"achates-ir/0.1\",\"methods\":[" + String.join(",", methods) + "]" + (classes == null ? "" : ",\"classes\":[" + classes + "]") + "}";
    }

    /** An instance method of the class of its id: the receiver first, then {@code params}. */
    static String inst(String id, String params, String ret, String locals, String body) {
        String cls = id.substring(0, id.indexOf('#'));
        return lifted(id, Probes.param("this", "L" + cls.replace('.', '/') + ";") + (params.isEmpty() ? "" : "," + params), ret, locals, body, null);
    }

    static String fp(String base, String cls, String name) {
        return "{\"k\":\"field\",\"base\":" + local(base) + ",\"class\":\"" + cls + "\",\"name\":\"" + name + "\"}";
    }

    static String loadF(String base, String cls, String name) {
        return "{\"k\":\"load\",\"place\":" + fp(base, cls, name) + "}";
    }

    static String storeF(String base, String cls, String name, String value) {
        return "{\"k\":\"store\",\"place\":" + fp(base, cls, name) + ",\"value\":" + value + "}";
    }

    static String newO(String cls) {
        return "{\"k\":\"new\",\"class\":\"" + cls + "\"}";
    }

    static String thr(String cls) {
        return "{\"k\":\"throw\",\"class\":\"" + cls + "\"}";
    }

    static String callD(String target, String dispatch, String... args) {
        return "{\"k\":\"call\",\"target\":\"" + target + "\",\"args\":[" + String.join(",", args) + "],\"dispatch\":\"" + dispatch + "\"}";
    }

    static String nul(String cls) {
        return cst("L" + cls.replace('.', '/') + ";", "null");
    }

    static final String THIS = load("this");
    static final String T = load("t");
    static final String A_REC = cls("p.A", "final", "java.lang.Object", fld("x", "I", false), fld("w", "[I", false), fld("f", "Z", false), fld("b", "B", false), fld("j", "J", true), fld("s", "Ljava/lang/String;", false), fld("d", "D", false));
    /** {@code p.A#get()I}: this.x after a check of this. */
    static final String GET = inst("p.A#get()I", "", "I", local("t", "I"), chkNN("this") + "," + assign("t", loadF("this", "p.A", "x")) + "," + ret(T));
    /** {@code p.A#set(I)V}: this.x := v after a check. */
    static final String SET = inst("p.A#set(I)V", Probes.param("v", "I"), "V", "", chkNN("this") + "," + storeF("this", "p.A", "x", load("v")) + "," + RET_VOID);
    /** {@code p.A#<init>()V}: this.x := 0, no check needed for the receiver of a constructor but one for the field store. */
    static final String INIT = inst("p.A#<init>()V", "", "V", "", chkNN("this") + "," + storeF("this", "p.A", "x", ZERO) + "," + RET_VOID);
    /** {@code p.A#make()Lp/A;}: new A, then its constructor, then returns it. */
    static final String MAKE = lifted("p.A#make()Lp/A;", "", "Lp/A;", local("t", "Lp/A;"), assign("t", newO("p.A")) + "," + callD("p.A#<init>()V", "exact", T) + "," + ret(T), null);
    static final String DOC_A = docC(A_REC, INIT, GET, MAKE, SET);

    /** The twelve predefined classes (2.6). */
    static final List<String> PREDEFINED = List.of("java.lang.Throwable", "java.lang.Exception", "java.lang.RuntimeException", "java.lang.NullPointerException",
            "java.lang.ArithmeticException", "java.lang.IndexOutOfBoundsException", "java.lang.ArrayIndexOutOfBoundsException", "java.lang.NegativeArraySizeException",
            "java.lang.ArrayStoreException", "java.lang.IllegalArgumentException", "java.lang.IllegalStateException", "java.lang.UnsupportedOperationException");

    static {
        classes();
        reached();
        fields();
        news();
        throwsOf();
        calls();
        signatures();
        types();
        reasons();
        layout();
        findings();
        round2();
    }

    // ---- V-CLS-1: the class records (2.6) ----

    static void classes() {
        valid("the base: a final class with fields, a constructor, a getter, a setter and a factory", DOC_A);
        valid("a class with no fields and a method that names it", docC(cls("p.A", "class", "java.lang.Object"), inst("p.A#id()I", "", "I", "", RET_0)));
        rule("classes present and empty", "V-CLS-1", docC("", f("", RET_A)));
        rule("two records of one name", "V-CLS-1", docC(A_REC + "," + A_REC, GET));
        rule("records out of order", "V-CLS-1", docC(cls("p.B", "final", "java.lang.Object") + "," + A_REC, GET, lifted("p.B#id()I", Probes.param("b", "Lp/B;"), "I", "", RET_0, null)));
        valid("records in the order of UTF-8 bytes: p.B before p.a", docC(cls("p.B", "final", "java.lang.Object") + "," + cls("p.a", "final", "java.lang.Object"), lifted("p.B#id(Lp/B;Lp/a;)I", Probes.param("b", "Lp/B;") + "," + Probes.param("c", "Lp/a;"), "I", "", RET_0, null)));
        rule("records in the order of a case-folded sort: p.a before p.B", "V-CLS-1", docC(cls("p.a", "final", "java.lang.Object") + "," + cls("p.B", "final", "java.lang.Object"), lifted("p.B#id(Lp/B;Lp/a;)I", Probes.param("b", "Lp/B;") + "," + Probes.param("c", "Lp/a;"), "I", "", RET_0, null)));
        rule("a kind that is not one of the four", "V-CLS-1", docC(cls("p.A", "open", "java.lang.Object"), inst("p.A#id()I", "", "I", "", RET_0)));
        rule("a kind in another case", "V-CLS-1", docC(cls("p.A", "Final", "java.lang.Object"), inst("p.A#id()I", "", "I", "", RET_0)));
        rule("a name with a slash", "V-CLS-1", docC(cls("p/A", "final", "java.lang.Object"), f("", RET_A)));
        rule("an empty name", "V-CLS-1", docC(cls("", "final", "java.lang.Object"), f("", RET_A)));
        rule("a name with an empty part", "V-CLS-1", docC(cls("p..A", "final", "java.lang.Object"), f("", RET_A)));
        rule("a name with a space", "V-CLS-1", docC(cls("p.A B", "final", "java.lang.Object"), f("", RET_A)));
        rule("a super with a slash", "V-CLS-1", docC(cls("p.A", "final", "java/lang/Object"), inst("p.A#id()I", "", "I", "", RET_0)));
        rule("a super that is empty", "V-CLS-1", docC(cls("p.A", "final", ""), inst("p.A#id()I", "", "I", "", RET_0)));
        valid("a super that names no record (a platform class other than Object)", docC(cls("p.A", "final", "java.util.AbstractList"), inst("p.A#id()I", "", "I", "", RET_0)));
        rule("a field declared twice", "V-CLS-1", docC(cls("p.A", "final", "java.lang.Object", fld("x", "I", false), fld("x", "J", false)), inst("p.A#id()I", "", "I", "", RET_0)));
        rule("a field named <init>", "V-CLS-1", docC(cls("p.A", "final", "java.lang.Object", fld("<init>", "I", false)), inst("p.A#id()I", "", "I", "", RET_0)));
        rule("a field name with a dot", "V-CLS-1", docC(cls("p.A", "final", "java.lang.Object", fld("a.b", "I", false)), inst("p.A#id()I", "", "I", "", RET_0)));
        rule("an empty field name", "V-CLS-1", docC(cls("p.A", "final", "java.lang.Object", fld("", "I", false)), inst("p.A#id()I", "", "I", "", RET_0)));
        rule("a field of type V", "V-CLS-1", docC(cls("p.A", "final", "java.lang.Object", fld("x", "V", false)), inst("p.A#id()I", "", "I", "", RET_0)));
        rule("a field whose class type has a dot", "V-CLS-1", docC(cls("p.A", "final", "java.lang.Object", fld("x", "Lp.A;", false)), inst("p.A#id()I", "", "I", "", RET_0)));
        rule("a field whose class type has no semicolon", "V-CLS-1", docC(cls("p.A", "final", "java.lang.Object", fld("x", "Lp/A", false)), inst("p.A#id()I", "", "I", "", RET_0)));
        rule("a field of 256 dimensions", "V-CLS-1", docC(cls("p.A", "final", "java.lang.Object", fld("x", "[".repeat(256) + "I", false)), inst("p.A#id()I", "", "I", "", RET_0)));
        valid("a field of 255 dimensions, one of type F, D, a String, an array of classes and a Kotlin class: any field descriptor", docC(cls("p.A", "final", "java.lang.Object", fld("x", "[".repeat(255) + "I", false), fld("y", "F", true), fld("z", "D", false), fld("s", "Ljava/lang/String;", false), fld("as", "[Lp/A;", false), fld("k", "Lkotlin/Unit;", false)), inst("p.A#id()I", "", "I", "", RET_0)));
        rule("a field with nullable true", "V-FLAG-1", docC(cls("p.A", "final", "java.lang.Object", "{\"name\":\"x\",\"type\":\"I\",\"final\":false,\"nullable\":true,\"unsigned\":false}"), inst("p.A#id()I", "", "I", "", RET_0)));
        rule("a field with unsigned true", "V-FLAG-1", docC(cls("p.A", "final", "java.lang.Object", "{\"name\":\"x\",\"type\":\"I\",\"final\":false,\"nullable\":false,\"unsigned\":true}"), inst("p.A#id()I", "", "I", "", RET_0)));
        refused("a field whose final is a string (V-CLS-1 says a boolean, V-SYN-2 the JSON type)", docC(cls("p.A", "final", "java.lang.Object", "{\"name\":\"x\",\"type\":\"I\",\"final\":\"yes\",\"nullable\":false,\"unsigned\":false}"), inst("p.A#id()I", "", "I", "", RET_0)));
        rule("a field with a member too many", "V-SYN-2", docC(cls("p.A", "final", "java.lang.Object", "{\"name\":\"x\",\"type\":\"I\",\"final\":false,\"nullable\":false,\"unsigned\":false,\"static\":false}"), inst("p.A#id()I", "", "I", "", RET_0)));
        rule("a field without its type", "V-SYN-2", docC(cls("p.A", "final", "java.lang.Object", "{\"name\":\"x\",\"final\":false,\"nullable\":false,\"unsigned\":false}"), inst("p.A#id()I", "", "I", "", RET_0)));
        rule("a record without its super", "V-SYN-2", docC("{\"name\":\"p.A\",\"kind\":\"final\",\"fields\":[]}", inst("p.A#id()I", "", "I", "", RET_0)));
        rule("a record with a member too many (interfaces)", "V-SYN-2", docC("{\"name\":\"p.A\",\"kind\":\"final\",\"super\":\"java.lang.Object\",\"interfaces\":[],\"fields\":[]}", inst("p.A#id()I", "", "I", "", RET_0)));
        rule("a record whose fields is an object", "V-SYN-2", docC("{\"name\":\"p.A\",\"kind\":\"final\",\"super\":\"java.lang.Object\",\"fields\":{}}", inst("p.A#id()I", "", "I", "", RET_0)));
        rule("classes that is an object", "V-SYN-2", "{\"schema\":\"achates-ir/0.1\",\"methods\":[" + f("", RET_A) + "],\"classes\":{}}");
        rule("a record that is a string", "V-SYN-2", docC("\"p.A\"", f("", RET_A)));
        valid("members of a record and of a field in another order", "{\"classes\":[{\"fields\":[{\"unsigned\":false,\"nullable\":false,\"final\":true,\"type\":\"I\",\"name\":\"x\"}],\"super\":\"java.lang.Object\",\"kind\":\"final\",\"name\":\"p.A\"}],\"methods\":[" + GET + "],\"schema\":\"achates-ir/0.1\"}");
    }

    // ---- V-CLS-2: what names a class, and what reaches a record (2.6, the class set) ----

    static void reached() {
        rule("a local of a class type and no classes member", "V-CLS-2", docC(null, f(local("t", "Lp/A;"), assign("t", nul("p.A")) + "," + RET_A)));
        rule("a local of a class type and no classes member: the type is not a type (V-TYP-1 too)", "V-TYP-1", docC(null, f(local("t", "Lp/A;"), assign("t", nul("p.A")) + "," + RET_A)));
        rule("a parameter of a class that has no record beside one that has", "V-CLS-2", docC(A_REC, lifted("p.A#two(Lp/A;Lp/B;)I", Probes.param("a", "Lp/A;") + "," + Probes.param("b", "Lp/B;"), "I", "", RET_0, null)));
        rule("a return type of a class that has no record", "V-CLS-2", docC(A_REC, inst("p.A#mk()Lp/B;", "", "Lp/B;", "", ret(nul("p.B")))));
        rule("a const of a class that has no record", "V-CLS-2", docC(A_REC, inst("p.A#mk()Lp/A;", "", "Lp/A;", "", ret(nul("p.B")))));
        rule("a field place whose class has no record", "V-CLS-2", docC(A_REC, inst("p.A#get()I", "", "I", local("t", "I"), chkNN("this") + "," + assign("t", loadF("this", "p.B", "x")) + "," + ret(T))));
        rule("a new of a class that has no record", "V-CLS-2", docC(A_REC, inst("p.A#mk()Lp/A;", "", "Lp/A;", local("t", "Lp/A;"), assign("t", newO("p.B")) + "," + ret(T))));
        rule("a throw of a class that has no record and is not predefined", "V-CLS-2", docC(null, f("", thr("p.E"))));
        rule("a record that no method names", "V-CLS-2", docC(A_REC, f("", RET_A)));
        rule("a second record, unrelated to the one that is named", "V-CLS-2", docC(A_REC + "," + cls("p.Z", "final", "java.lang.Object"), GET));
        valid("a second record reached as the super of the named one", docC(cls("p.A", "class", "p.B") + "," + cls("p.B", "class", "java.lang.Object"), inst("p.A#id()I", "", "I", "", RET_0)));
        valid("a second record reached as the type of a field of the named one", docC(cls("p.A", "final", "java.lang.Object", fld("o", "Lp/B;", false)) + "," + cls("p.B", "final", "java.lang.Object"), inst("p.A#id()I", "", "I", "", RET_0)));
        valid("a third record reached through the second: super of the field's class", docC(cls("p.A", "final", "java.lang.Object", fld("o", "Lp/B;", false)) + "," + cls("p.B", "final", "p.C") + "," + cls("p.C", "abstract", "java.lang.Object"), inst("p.A#id()I", "", "I", "", RET_0)));
        rule("a record reached only through an array of classes in a field's type: an array of classes is no IR type (2.6, item 3)", "V-CLS-2", docC(cls("p.A", "final", "java.lang.Object", fld("as", "[Lp/B;", false)) + "," + cls("p.B", "final", "java.lang.Object"), inst("p.A#id()I", "", "I", "", RET_0)));
        rule("two records that reach each other but nothing names", "V-CLS-2", docC(A_REC + "," + cls("p.B", "final", "p.C") + "," + cls("p.C", "final", "p.B"), GET));
        valid("a record reached from a throw's record", docC(cls("p.E", "class", "p.F") + "," + cls("p.F", "class", "java.lang.RuntimeException"), f("", thr("p.E"))));
        valid("a predefined class named by a throw needs no record", docC(null, f("", thr("java.lang.ArithmeticException"))));
        valid("a predefined class named by a throw beside a record it does not reach, named by a local", docC(A_REC, f(local("t", "Lp/A;"), assign("t", nul("p.A")) + "," + thr("java.lang.NullPointerException"))));
        rule("a record of the class of a refused method's id is reached from nothing", "V-CLS-2", docC(A_REC, refusedM("p.A#f()V", "{\"code\":\"MONITOR\"}")));
    }

    // ---- V-FIELD-1, V-NN-1, V-HEAP-1, V-STORE-1, V-ASG-1 on fields (3.1) ----

    static void fields() {
        rule("the base of a field is an elem place", "V-FIELD-1", docC(A_REC, GET, lifted("p.A#h([II)I", Probes.param("a", "[I") + "," + Probes.param("i", "I"), "I", local("t", "I"), chkNN("a") + "," + chkIdx("a", I) + "," + assign("t", "{\"k\":\"load\",\"place\":{\"k\":\"field\",\"base\":" + elem("a", I) + ",\"class\":\"p.A\",\"name\":\"x\"}}") + "," + ret(T), null)));
        rule("the base of a field is a field place", "V-FIELD-1", docC(A_REC, inst("p.A#get()I", "", "I", local("t", "I"), chkNN("this") + "," + assign("t", "{\"k\":\"load\",\"place\":{\"k\":\"field\",\"base\":" + fp("this", "p.A", "x") + ",\"class\":\"p.A\",\"name\":\"x\"}}") + "," + ret(T))));
        rule("the base of a field is a local of an array type", "V-FIELD-1", docC(A_REC, inst("p.A#get([I)I", Probes.param("a", "[I"), "I", local("t", "I"), chkNN("a") + "," + assign("t", loadF("a", "p.A", "x")) + "," + ret(T))));
        rule("the base of a field is a local of type I", "V-FIELD-1", docC(A_REC, inst("p.A#get(I)I", Probes.param("a", "I"), "I", local("t", "I"), assign("t", loadF("a", "p.A", "x")) + "," + ret(T))));
        rule("the base of a field is an undeclared local", "V-USE-1", docC(A_REC, inst("p.A#get()I", "", "I", local("t", "I"), chkNN("this") + "," + assign("t", loadF("zz", "p.A", "x")) + "," + ret(T))));
        rule("the base of a field is a local assigned on one path only", "V-USE-2", docC(A_REC, inst("p.A#get(I)I", Probes.param("a", "I"), "I", local("o", "Lp/A;") + "," + local("t", "I"), iff(cmp("icmpeq", load("a"), ZERO), assign("o", THIS), "") + "," + chkNN("o") + "," + assign("t", loadF("o", "p.A", "x")) + "," + ret(T))));
        rule("the class of a field place is a subclass of the base's class", "V-FIELD-1", docC(cls("p.A", "class", "java.lang.Object", fld("x", "I", false)) + "," + cls("p.B", "final", "p.A", fld("y", "I", false)), inst("p.A#get()I", "", "I", local("t", "I"), chkNN("this") + "," + assign("t", loadF("this", "p.B", "y")) + "," + ret(T))));
        valid("the class of a field place is the superclass of the base's class, through two records", docC(cls("p.A", "class", "java.lang.Object", fld("x", "I", false)) + "," + cls("p.B", "class", "p.A") + "," + cls("p.C", "final", "p.B"), inst("p.C#get()I", "", "I", local("t", "I"), chkNN("this") + "," + assign("t", loadF("this", "p.A", "x")) + "," + ret(T))));
        rule("the class of a field place is a superclass beyond a class that has no record", "V-FIELD-1", docC(cls("p.A", "class", "java.lang.Object", fld("x", "I", false)) + "," + cls("p.C", "final", "p.B"), inst("p.C#get()I", "", "I", local("t", "I"), chkNN("this") + "," + assign("t", loadF("this", "p.A", "x")) + "," + ret(T))));
        rule("the class of a field place is unrelated to the base's class", "V-FIELD-1", docC(cls("p.A", "final", "java.lang.Object", fld("x", "I", false)) + "," + cls("p.B", "final", "java.lang.Object", fld("x", "I", false)), inst("p.A#get(Lp/B;)I", Probes.param("b", "Lp/B;"), "I", local("t", "I"), chkNN("b") + "," + assign("t", loadF("b", "p.A", "x")) + "," + ret(T))));
        rule("the record of the class lists no field of the name", "V-FIELD-1", docC(A_REC, inst("p.A#get()I", "", "I", local("t", "I"), chkNN("this") + "," + assign("t", loadF("this", "p.A", "y")) + "," + ret(T))));
        rule("the field is declared by the superclass and the place names the subclass", "V-FIELD-1", docC(cls("p.A", "class", "java.lang.Object", fld("x", "I", false)) + "," + cls("p.B", "final", "p.A"), inst("p.B#get()I", "", "I", local("t", "I"), chkNN("this") + "," + assign("t", loadF("this", "p.B", "x")) + "," + ret(T))));
        rule("a field of type D is named by no place", "V-FIELD-1", docC(A_REC, inst("p.A#get()I", "", "I", local("t", "I"), chkNN("this") + "," + assign("t", loadF("this", "p.A", "d")) + "," + ret(T))));
        rule("a field of type String is named by no place", "V-FIELD-1", docC(A_REC, inst("p.A#get()I", "", "I", local("t", "Lp/A;"), chkNN("this") + "," + assign("t", loadF("this", "p.A", "s")) + "," + RET_0)));
        rule("a field of an array of classes is named by no place", "V-FIELD-1", docC(cls("p.A", "final", "java.lang.Object", fld("as", "[Lp/A;", false)), inst("p.A#get()I", "", "I", local("t", "Lp/A;"), chkNN("this") + "," + assign("t", loadF("this", "p.A", "as")) + "," + RET_0)));
        rule("a field of type [F is named by no place", "V-FIELD-1", docC(cls("p.A", "final", "java.lang.Object", fld("fs", "[F", false)), inst("p.A#get()I", "", "I", local("t", "[I"), chkNN("this") + "," + assign("t", loadF("this", "p.A", "fs")) + "," + RET_0)));
        rule("a field of a class that has no record is named by no place", "V-FIELD-1", docC(cls("p.A", "final", "java.lang.Object", fld("o", "Lp/B;", false)), inst("p.A#get()I", "", "I", local("t", "Lp/A;"), chkNN("this") + "," + assign("t", loadF("this", "p.A", "o")) + "," + RET_0)));
        valid("a field of a class that has a record, read into a local of another class type", docC(cls("p.A", "final", "java.lang.Object", fld("o", "Lp/B;", false)) + "," + cls("p.B", "final", "java.lang.Object"), inst("p.A#get()I", "", "I", local("t", "Lp/A;"), chkNN("this") + "," + assign("t", loadF("this", "p.A", "o")) + "," + RET_0)));
        valid("a field of type Z, B and J read into locals of the access type", docC(A_REC, inst("p.A#get()I", "", "I", local("t", "I") + "," + local("u", "I") + "," + local("v", "J"), chkNN("this") + "," + assign("t", loadF("this", "p.A", "f")) + "," + chkNN("this") + "," + assign("u", loadF("this", "p.A", "b")) + "," + chkNN("this") + "," + assign("v", loadF("this", "p.A", "j")) + "," + ret(bin("iadd", T, load("u"))))));
        rule("a field of type Z read into a local of type J", "V-ASG-1", docC(A_REC, inst("p.A#get()I", "", "I", local("t", "J"), chkNN("this") + "," + assign("t", loadF("this", "p.A", "f")) + "," + RET_0)));
        rule("a field of type [I read into a local of type [J", "V-ASG-1", docC(A_REC, inst("p.A#get()I", "", "I", local("t", "[J"), chkNN("this") + "," + assign("t", loadF("this", "p.A", "w")) + "," + RET_0)));
        valid("a field of type [I read into a local of type [I, then its element", docC(A_REC, inst("p.A#get()I", "", "I", local("t", "[I") + "," + local("u", "I"), chkNN("this") + "," + assign("t", loadF("this", "p.A", "w")) + "," + chkNN("t") + "," + chkIdx("t", ZERO) + "," + assign("u", loadElem("t", ZERO)) + "," + ret(load("u")))));
        rule("a store of a J into a field of type Z", "V-STORE-1", docC(A_REC, inst("p.A#set()V", "", "V", "", chkNN("this") + "," + storeF("this", "p.A", "f", cst("J", "1")) + "," + RET_VOID)));
        rule("a store of an I into a field of type J", "V-STORE-1", docC(A_REC, inst("p.A#set()V", "", "V", "", chkNN("this") + "," + storeF("this", "p.A", "j", ONE) + "," + RET_VOID)));
        rule("a store of a [J null into a field of type [I", "V-STORE-1", docC(A_REC, inst("p.A#set()V", "", "V", "", chkNN("this") + "," + storeF("this", "p.A", "w", cst("[J", "null")) + "," + RET_VOID)));
        valid("a store of an I into fields of type Z, B and I, and of a J into J, and of a class into a class", docC(cls("p.A", "final", "java.lang.Object", fld("x", "I", false), fld("f", "Z", false), fld("b", "B", false), fld("j", "J", false), fld("o", "Lp/A;", false)), inst("p.A#set(I)V", Probes.param("v", "I"), "V", "", chkNN("this") + "," + storeF("this", "p.A", "f", load("v")) + "," + chkNN("this") + "," + storeF("this", "p.A", "b", load("v")) + "," + chkNN("this") + "," + storeF("this", "p.A", "x", load("v")) + "," + chkNN("this") + "," + storeF("this", "p.A", "j", conv("i2l", load("v"))) + "," + chkNN("this") + "," + storeF("this", "p.A", "o", THIS) + "," + RET_VOID)));
        rule("a store into a field of a String", "V-FIELD-1", docC(A_REC, inst("p.A#set()V", "", "V", "", chkNN("this") + "," + storeF("this", "p.A", "s", nul("p.A")) + "," + RET_VOID)));
        rule("a heap read of a field as the value of a store", "V-HEAP-1", docC(A_REC, inst("p.A#set()V", "", "V", "", chkNN("this") + "," + storeF("this", "p.A", "x", loadF("this", "p.A", "x")) + "," + RET_VOID)));
        rule("a heap read of a field as an argument", "V-HEAP-1", docC(A_REC, SET, inst("p.A#go()V", "", "V", "", chkNN("this") + "," + callD("p.A#set(I)V", "exact", THIS, loadF("this", "p.A", "x")) + "," + RET_VOID)));
        rule("a heap read of a field as a divisor", "V-HEAP-1", docC(A_REC, inst("p.A#get()I", "", "I", "", chkNN("this") + "," + chkDiv(loadF("this", "p.A", "x")) + "," + RET_0)));
        rule("a heap read of a field inside a binop", "V-HEAP-1", docC(A_REC, inst("p.A#get()I", "", "I", local("t", "I"), chkNN("this") + "," + assign("t", bin("iadd", loadF("this", "p.A", "x"), ONE)) + "," + ret(T))));
        rule("a heap read of a field as the value of a return", "V-HEAP-1", docC(A_REC, inst("p.A#get()I", "", "I", "", chkNN("this") + "," + ret(loadF("this", "p.A", "x")))));
        rule("a heap read of a field as the arg of a nullcmp", "V-HEAP-1", docC(cls("p.A", "final", "java.lang.Object", fld("o", "Lp/A;", false)), inst("p.A#get()I", "", "I", "", chkNN("this") + "," + iff(nullcmp("isnull", loadF("this", "p.A", "o")), RET_0, "") + "," + ret(ONE))));
        rule("a field read with no check of its base", "V-NN-1", docC(A_REC, inst("p.A#get()I", "", "I", local("t", "I"), assign("t", loadF("this", "p.A", "x")) + "," + ret(T))));
        rule("a field store with no check of its base", "V-NN-1", docC(A_REC, inst("p.A#set()V", "", "V", "", storeF("this", "p.A", "x", ZERO) + "," + RET_VOID)));
        rule("a field read whose base is assigned between the check and the read", "V-NN-1", docC(A_REC, inst("p.A#get()I", "", "I", local("t", "I"), chkNN("this") + "," + assign("this", nul("p.A")) + "," + assign("t", loadF("this", "p.A", "x")) + "," + ret(T))));
        rule("a field read whose check is in the enclosing array", "V-NN-1", docC(A_REC, inst("p.A#get(I)I", Probes.param("a", "I"), "I", local("t", "I"), chkNN("this") + "," + iff(cmp("icmpeq", load("a"), ZERO), assign("t", loadF("this", "p.A", "x")), assign("t", ONE)) + "," + ret(T))));
        valid("a field read after a check, a store to another field and a call in between (no local is written)", docC(A_REC, inst("p.A#get()I", "", "I", local("t", "I"), chkNN("this") + "," + storeF("this", "p.A", "b", ONE) + "," + callD("p.A#set(I)V", "exact", THIS, ZERO) + "," + assign("t", loadF("this", "p.A", "x")) + "," + ret(T)), SET));
        valid("a field read whose check is in an outline's array with it", docC(A_REC, lifted("p.A#get()I", Probes.param("this", "Lp/A;"), "I", local("t", "I"), "{\"k\":\"outlined\",\"outline\":0}", "{\"id\":0,\"body\":[" + chkNN("this") + "," + assign("t", loadF("this", "p.A", "x")) + "," + ret(T) + "]}")));
        rule("a field read whose check is before the outlined statement, not in the outline's array", "V-NN-1", docC(A_REC, lifted("p.A#get()I", Probes.param("this", "Lp/A;"), "I", local("t", "I"), chkNN("this") + ",{\"k\":\"outlined\",\"outline\":0}", "{\"id\":0,\"body\":[" + assign("t", loadF("this", "p.A", "x")) + "," + ret(T) + "]}")));
        rule("a field place with a member too many", "V-SYN-2", docC(A_REC, inst("p.A#get()I", "", "I", local("t", "I"), chkNN("this") + "," + assign("t", "{\"k\":\"load\",\"place\":{\"k\":\"field\",\"base\":" + local("this") + ",\"class\":\"p.A\",\"name\":\"x\",\"index\":" + ZERO + "}}") + "," + ret(T))));
        rule("a field place without its base", "V-SYN-2", docC(A_REC, inst("p.A#get()I", "", "I", local("t", "I"), chkNN("this") + "," + assign("t", "{\"k\":\"load\",\"place\":{\"k\":\"field\",\"class\":\"p.A\",\"name\":\"x\"}}") + "," + ret(T))));
        rule("a field place whose class is not a class name", "V-FIELD-1", docC(A_REC, inst("p.A#get()I", "", "I", local("t", "I"), chkNN("this") + "," + assign("t", loadF("this", "p/A", "x")) + "," + ret(T))));
        rule("a check.nonnull of a field place", "V-ELEM-1", docC(A_REC, inst("p.A#get()I", "", "I", "", "{\"k\":\"check.nonnull\",\"place\":" + fp("this", "p.A", "x") + "}," + RET_0)));
        rule("a check.index on a local of a class type", "V-ELEM-1", docC(A_REC, inst("p.A#get()I", "", "I", "", chkNN("this") + "," + chkIdx("this", ZERO) + "," + RET_0)));
        rule("an alen of a local of a class type", "V-ELEM-1", docC(A_REC, inst("p.A#get()I", "", "I", "", chkNN("this") + "," + ret(alen("this")))));
        rule("an elem whose array is a local of a class type", "V-ELEM-1", docC(A_REC, inst("p.A#get()I", "", "I", local("t", "I"), chkNN("this") + "," + chkIdx("this", ZERO) + "," + assign("t", loadElem("this", ZERO)) + "," + ret(T))));
        valid("a check.nonnull of a local of a class type, and a nullcmp on it and on a null const of the class", docC(A_REC, inst("p.A#get()I", "", "I", "", chkNN("this") + "," + iff(nullcmp("isnull", THIS), RET_0, "") + "," + iff(nullcmp("notnull", nul("p.A")), ret(ONE), "") + "," + ret(cst("I", "2")))));
        // depth (3.4): a load of a field is one level, a store to a field has the depth of its value
        valid("a store to a field whose value is 64 deep", docC(A_REC, inst("p.A#set(I)V", Probes.param("v", "I"), "V", "", chkNN("this") + "," + storeF("this", "p.A", "x", nested(63, "{\"k\":\"unop\",\"op\":\"ineg\",\"arg\":", "}", load("v"))) + "," + RET_VOID)));
        rule("a store to a field whose value is 65 deep", "V-SYN-4", docC(A_REC, inst("p.A#set(I)V", Probes.param("v", "I"), "V", "", chkNN("this") + "," + storeF("this", "p.A", "x", nested(64, "{\"k\":\"unop\",\"op\":\"ineg\",\"arg\":", "}", load("v"))) + "," + RET_VOID)));
        valid("a call of an instance method whose argument is 63 deep (the call is the 64th level)", docC(A_REC, inst("p.A#go(I)V", Probes.param("v", "I"), "V", "", chkNN("this") + "," + callD("p.A#set(I)V", "exact", THIS, nested(62, "{\"k\":\"unop\",\"op\":\"ineg\",\"arg\":", "}", load("v"))) + "," + RET_VOID), SET));
        rule("a call of an instance method whose argument is 64 deep", "V-SYN-4", docC(A_REC, inst("p.A#go(I)V", Probes.param("v", "I"), "V", "", chkNN("this") + "," + callD("p.A#set(I)V", "exact", THIS, nested(63, "{\"k\":\"unop\",\"op\":\"ineg\",\"arg\":", "}", load("v"))) + "," + RET_VOID), SET));
    }

    // ---- V-NEW-2 (3.2) ----

    static void news() {
        valid("a new of a class of kind class, with its constructor called on it", docC(cls("p.A", "class", "java.lang.Object", fld("x", "I", false)), INIT, MAKE));
        valid("a new whose constructor is not called: the IR does not ask for it (L31, L33 are the lifter's)", docC(A_REC, lifted("p.A#make()Lp/A;", "", "Lp/A;", local("t", "Lp/A;"), assign("t", newO("p.A")) + "," + ret(T), null)));
        valid("a new assigned to a local of another class type: a class type is any class type (V-ASG-1)", docC(A_REC + "," + cls("p.B", "final", "java.lang.Object"), lifted("p.A#make(Lp/B;)Lp/A;", Probes.param("b", "Lp/B;"), "Lp/A;", local("t", "Lp/B;"), assign("t", newO("p.A")) + "," + ret(T), null)));
        rule("a new of an abstract class", "V-NEW-2", docC(cls("p.A", "abstract", "java.lang.Object"), lifted("p.A#make()Lp/A;", "", "Lp/A;", local("t", "Lp/A;"), assign("t", newO("p.A")) + "," + ret(T), null)));
        rule("a new of an interface", "V-NEW-2", docC(cls("p.A", "interface", "java.lang.Object"), lifted("p.A#make()Lp/A;", "", "Lp/A;", local("t", "Lp/A;"), assign("t", newO("p.A")) + "," + ret(T), null)));
        rule("a new of a class that has no record", "V-NEW-2", docC(A_REC, lifted("p.A#make()Lp/A;", "", "Lp/A;", local("t", "Lp/A;"), assign("t", newO("p.B")) + "," + ret(T), null)));
        rule("a new of a predefined class", "V-NEW-2", docC(A_REC, lifted("p.A#make()Lp/A;", "", "Lp/A;", local("t", "Lp/A;"), assign("t", newO("java.lang.RuntimeException")) + "," + ret(T), null)));
        rule("a new whose class is not a class name", "V-NEW-2", docC(A_REC, lifted("p.A#make()Lp/A;", "", "Lp/A;", local("t", "Lp/A;"), assign("t", newO("p/A")) + "," + ret(T), null)));
        rule("a new assigned to a local of an array type", "V-ASG-1", docC(A_REC, lifted("p.A#make()Lp/A;", "", "Lp/A;", local("t", "[I") + "," + local("u", "Lp/A;"), assign("t", newO("p.A")) + "," + assign("u", nul("p.A")) + "," + ret(load("u")), null)));
        rule("a new as an argument", "V-HEAP-1", docC(A_REC, INIT, lifted("p.A#make()V", "", "V", "", callD("p.A#<init>()V", "exact", newO("p.A")) + "," + RET_VOID, null)));
        rule("a new as the value of a store", "V-HEAP-1", docC(cls("p.A", "final", "java.lang.Object", fld("o", "Lp/A;", false)), inst("p.A#set()V", "", "V", "", chkNN("this") + "," + storeF("this", "p.A", "o", newO("p.A")) + "," + RET_VOID)));
        rule("a new as the value of a return", "V-HEAP-1", docC(A_REC, lifted("p.A#make()Lp/A;", "", "Lp/A;", "", ret(newO("p.A")), null)));
        rule("a new as the arg of a nullcmp", "V-HEAP-1", docC(A_REC, lifted("p.A#make()I", "", "I", "", iff(nullcmp("isnull", newO("p.A")), RET_0, "") + "," + ret(ONE), null)));
        rule("a new with a member too many", "V-SYN-2", docC(A_REC, lifted("p.A#make()Lp/A;", "", "Lp/A;", local("t", "Lp/A;"), assign("t", "{\"k\":\"new\",\"class\":\"p.A\",\"args\":[]}") + "," + ret(T), null)));
        rule("a new without its class", "V-SYN-2", docC(A_REC, lifted("p.A#make()Lp/A;", "", "Lp/A;", local("t", "Lp/A;"), assign("t", "{\"k\":\"new\"}") + "," + ret(T), null)));
    }

    // ---- V-THROW-1 (3.3, 2.6) ----

    static void throwsOf() {
        for (String c : List.of("java.lang.Throwable", "java.lang.Exception", "java.lang.RuntimeException", "java.lang.NullPointerException", "java.lang.ArithmeticException", "java.lang.IndexOutOfBoundsException", "java.lang.ArrayIndexOutOfBoundsException", "java.lang.NegativeArraySizeException", "java.lang.ArrayStoreException", "java.lang.IllegalArgumentException", "java.lang.IllegalStateException", "java.lang.UnsupportedOperationException")) {
            valid("a throw of the predefined class " + c, docC(null, f("", thr(c))));
        }
        for (String c : List.of("java.lang.Error", "java.lang.AssertionError", "java.lang.StackOverflowError", "java.io.IOException", "java.lang.Object", "java.lang.ClassCastException", "kotlin.KotlinNullPointerException")) {
            rule("a throw of " + c + ", which is not predefined and has no record", "V-THROW-1", docC(null, f("", thr(c))));
        }
        valid("a throw of a class whose record's super is predefined", docC(cls("p.E", "class", "java.lang.IllegalArgumentException"), f("", thr("p.E"))));
        valid("a throw of a class whose chain of records ends at Throwable", docC(cls("p.E", "final", "p.F") + "," + cls("p.F", "class", "java.lang.Throwable"), f("", thr("p.E"))));
        valid("a throw of an exception class with fields, whose record lists them", docC(cls("p.E", "class", "java.lang.RuntimeException", fld("code", "I", true), fld("msg", "Ljava/lang/String;", true)), f("", thr("p.E"))));
        rule("a throw of a class whose chain ends at Object", "V-THROW-1", docC(cls("p.E", "class", "java.lang.Object"), f("", thr("p.E"))));
        rule("a throw of a class whose chain ends at Error", "V-THROW-1", docC(cls("p.E", "class", "java.lang.Error"), f("", thr("p.E"))));
        rule("a throw of a class whose chain passes Error on its way to Throwable (no record of Error: the chain ends there)", "V-THROW-1", docC(cls("p.E", "class", "p.F") + "," + cls("p.F", "class", "java.lang.Error"), f("", thr("p.E"))));
        rule("a throw of a class whose chain ends at a class without a record that is not predefined", "V-THROW-1", docC(cls("p.E", "class", "p.G"), f("", thr("p.E"))));
        rule("a throw of a class whose chain is a cycle", "V-THROW-1", docC(cls("p.E", "class", "p.F") + "," + cls("p.F", "class", "p.E"), f("", thr("p.E"))));
        rule("a throw of a class whose record is its own super", "V-THROW-1", docC(cls("p.E", "class", "p.E"), f("", thr("p.E"))));
        rule("a throw whose class is not a class name", "V-THROW-1", docC(null, f("", thr("java/lang/RuntimeException"))));
        rule("a throw whose class is empty", "V-THROW-1", docC(null, f("", thr(""))));
        rule("a throw with a value", "V-SYN-2", docC(null, f("", "{\"k\":\"throw\",\"class\":\"java.lang.RuntimeException\",\"value\":" + A + "}")));
        rule("a throw without its class", "V-SYN-2", docC(null, f("", "{\"k\":\"throw\"}")));
        rule("a throw whose line is 0", "V-SYN-3", docC(null, f("", "{\"k\":\"throw\",\"class\":\"java.lang.RuntimeException\",\"line\":0}")));
        valid("a throw with a line", docC(null, f("", "{\"k\":\"throw\",\"class\":\"java.lang.RuntimeException\",\"line\":65535}")));
        // the flow: a throw ends the array like a return (section 4, V-BODY-1, V-USE-2)
        rule("a statement after a throw", "V-BODY-1", docC(null, f("", thr("java.lang.RuntimeException") + "," + RET_A)));
        rule("a statement after an if whose two arms throw", "V-BODY-1", docC(null, f("", iff(cmp("icmpeq", A, ZERO), thr("java.lang.RuntimeException"), thr("java.lang.IllegalStateException")) + "," + RET_A)));
        valid("a body that ends with a throw, in a method that returns a value", docC(null, f("", iff(cmp("icmpeq", A, ZERO), RET_A, "") + "," + thr("java.lang.RuntimeException"))));
        valid("a body that ends with a throw, in a method that returns V", docC(null, lifted("p.A#v()V", "", "V", "", thr("java.lang.RuntimeException"), null)));
        valid("a loop that no break leaves, with a throw inside", docC(null, f("", loop(0, iff(cmp("icmpeq", A, ZERO), thr("java.lang.RuntimeException"), "")))));
        valid("a local assigned in one arm while the other throws is assigned after the if", docC(null, f(local("t", "I"), iff(cmp("icmpeq", A, ZERO), thr("java.lang.RuntimeException"), assign("t", ONE)) + "," + ret(T))));
        rule("a local assigned in one arm while the other returns to the loop head: a throw guards nothing on the other path", "V-USE-2", docC(null, f(local("t", "I"), iff(cmp("icmpeq", A, ZERO), assign("t", ONE), "") + "," + ret(T))));
        valid("a throw inside a block that a break leaves on the other arm", docC(null, f("", "{\"k\":\"block\",\"id\":0,\"body\":[" + iff(cmp("icmpeq", A, ZERO), brk(0), thr("java.lang.RuntimeException")) + "]}," + RET_A)));
        valid("a throw as the last statement of a switch case, and of the default", docC(null, f("", "{\"k\":\"switch\",\"selector\":" + A + ",\"cases\":[{\"keys\":[\"1\"],\"body\":[" + thr("java.lang.IllegalArgumentException") + "]}],\"default\":[" + thr("java.lang.IllegalStateException") + "]}")));
        valid("a check.divisor and a division after an if that throws on zero (the check stays, rule 3 of section 5)", docC(null, f("", iff(cmp("icmpeq", A, ZERO), thr("java.lang.ArithmeticException"), "") + "," + chkDiv(A) + "," + ret(bin("idiv", ONE, A)))));
    }

    // ---- V-CALL-1 to V-CALL-3, V-NN-1 on the receiver (3.3) ----

    static void calls() {
        rule("a call of an instance method without a dispatch", "V-CALL-3", docC(A_REC, GET, inst("p.A#go()I", "", "I", local("t", "I"), chkNN("this") + "," + assign("t", call("p.A#get()I", THIS)) + "," + ret(T))));
        rule("a call of a constructor without a dispatch", "V-CALL-3", docC(A_REC, INIT, lifted("p.A#make()Lp/A;", "", "Lp/A;", local("t", "Lp/A;"), assign("t", newO("p.A")) + "," + call("p.A#<init>()V", T) + "," + ret(T), null)));
        rule("a call of a static method with a dispatch", "V-CALL-3", docC(null, f("", assign("a", callD("p.A#g(I)I", "exact", A)) + "," + RET_A), lifted("p.A#g(I)I", Probes.param("a", "I"), "I", "", RET_A, null)));
        rule("a dispatch that is virtual", "V-CALL-3", docC(A_REC, GET, inst("p.A#go()I", "", "I", local("t", "I"), chkNN("this") + "," + assign("t", callD("p.A#get()I", "virtual", THIS)) + "," + ret(T))));
        rule("a dispatch in another case", "V-CALL-3", docC(A_REC, GET, inst("p.A#go()I", "", "I", local("t", "I"), chkNN("this") + "," + assign("t", callD("p.A#get()I", "Exact", THIS)) + "," + ret(T))));
        rule("a dispatch that is not a string", "V-SYN-2", docC(A_REC, GET, inst("p.A#go()I", "", "I", local("t", "I"), chkNN("this") + "," + assign("t", "{\"k\":\"call\",\"target\":\"p.A#get()I\",\"args\":[" + THIS + "],\"dispatch\":1}") + "," + ret(T))));
        valid("a dispatch cha on a call statement and on a call value", docC(A_REC, GET, inst("p.A#go()I", "", "I", local("t", "I"), chkNN("this") + "," + callD("p.A#set(I)V", "cha", THIS, ONE) + "," + chkNN("this") + "," + assign("t", callD("p.A#get()I", "cha", THIS)) + "," + ret(T)), SET));
        valid("an instance method that calls itself", docC(A_REC, inst("p.A#rec(I)I", Probes.param("n", "I"), "I", local("t", "I"), iff(cmp("icmpeq", load("n"), ZERO), RET_0, "") + "," + chkNN("this") + "," + assign("t", callD("p.A#rec(I)I", "exact", THIS, bin("isub", load("n"), ONE))) + "," + ret(T))));
        rule("the receiver is a null const", "V-CALL-3", docC(A_REC, GET, inst("p.A#go()I", "", "I", local("t", "I"), assign("t", callD("p.A#get()I", "exact", nul("p.A"))) + "," + ret(T))));
        rule("the receiver of a constructor is a null const", "V-CALL-3", docC(A_REC, INIT, lifted("p.A#make()V", "", "V", "", callD("p.A#<init>()V", "exact", nul("p.A")) + "," + RET_VOID, null)));
        rule("the receiver is a load of an elem", "V-CALL-3", docC(A_REC, GET, inst("p.A#go([I)I", Probes.param("a", "[I"), "I", local("t", "I"), chkNN("a") + "," + chkIdx("a", ZERO) + "," + assign("t", callD("p.A#get()I", "exact", loadElem("a", ZERO))) + "," + ret(T))));
        rule("the receiver is a load of a field", "V-CALL-3", docC(cls("p.A", "final", "java.lang.Object", fld("x", "I", false), fld("o", "Lp/A;", false)), GET, inst("p.A#go()I", "", "I", local("t", "I"), chkNN("this") + "," + assign("t", callD("p.A#get()I", "exact", loadF("this", "p.A", "o"))) + "," + ret(T))));
        rule("the receiver is missing: the args are those of the descriptor alone", "V-CALL-1", docC(A_REC, SET, inst("p.A#go()V", "", "V", "", chkNN("this") + "," + callD("p.A#set(I)V", "exact", ONE) + "," + RET_VOID)));
        rule("the receiver is a load of a local of an array type", "V-CALL-1", docC(A_REC, GET, inst("p.A#go([I)I", Probes.param("a", "[I"), "I", local("t", "I"), chkNN("a") + "," + assign("t", callD("p.A#get()I", "exact", load("a"))) + "," + ret(T))));
        rule("the receiver is a load of a local of type I", "V-CALL-1", docC(A_REC, GET, inst("p.A#go(I)I", Probes.param("a", "I"), "I", local("t", "I"), assign("t", callD("p.A#get()I", "exact", load("a"))) + "," + ret(T))));
        valid("the receiver is a local of another class type (a class type is any class type)", docC(A_REC + "," + cls("p.B", "final", "java.lang.Object"), GET, lifted("p.A#go(Lp/B;)I", Probes.param("b", "Lp/B;"), "I", local("t", "I"), chkNN("b") + "," + assign("t", callD("p.A#get()I", "exact", load("b"))) + "," + ret(T), null)));
        rule("the receiver of a call of an instance method with no check of it", "V-NN-1", docC(A_REC, GET, inst("p.A#go()I", "", "I", local("t", "I"), assign("t", callD("p.A#get()I", "exact", THIS)) + "," + ret(T))));
        rule("the receiver of a call statement with no check of it", "V-NN-1", docC(A_REC, SET, inst("p.A#go()V", "", "V", "", callD("p.A#set(I)V", "exact", THIS, ONE) + "," + RET_VOID)));
        rule("the receiver assigned between its check and the call", "V-NN-1", docC(A_REC, GET, inst("p.A#go()I", "", "I", local("t", "I"), chkNN("this") + "," + assign("this", nul("p.A")) + "," + assign("t", callD("p.A#get()I", "exact", THIS)) + "," + ret(T))));
        valid("the receiver of a constructor needs no check: a new object, and this", docC(A_REC, INIT, inst("p.A#<init>(I)V", Probes.param("v", "I"), "V", "", callD("p.A#<init>()V", "exact", THIS) + "," + RET_VOID), MAKE));
        rule("a call of a constructor as the value of an assign", "V-CALL-1", docC(A_REC, INIT, lifted("p.A#make()Lp/A;", "", "Lp/A;", local("t", "Lp/A;") + "," + local("u", "Lp/A;"), assign("t", newO("p.A")) + "," + assign("u", callD("p.A#<init>()V", "exact", T)) + "," + ret(T), null)));
        rule("a call of a void static method as the value of an assign", "V-CALL-1", docC(null, f(local("t", "I"), assign("t", call("p.A#v(I)V", A)) + "," + ret(T)), lifted("p.A#v(I)V", Probes.param("a", "I"), "V", "", RET_VOID, null)));
        valid("a call statement of a static method that returns I, J, [I and a class", docC(A_REC, INIT, f("", call("p.A#f(II)I", A, A) + "," + call("p.A#make()Lp/A;") + "," + call("p.A#mk()[I") + "," + call("p.A#lng()J") + "," + RET_A), lifted("p.A#lng()J", "", "J", "", ret(cst("J", "0")), null), MAKE, lifted("p.A#mk()[I", "", "[I", "", ret(cst("[I", "null")), null)));
        rule("a J argument for a Z parameter", "V-CALL-1", docC(null, f("", assign("a", call("p.A#z(Z)I", conv("i2l", A))) + "," + RET_A), lifted("p.A#z(Z)I", Probes.param("p", "Z"), "I", local("t", "I"), assign("t", conv("ofBool", load("p"))) + "," + ret(T), null)));
        valid("an I argument for parameters of type Z, B, S and C (in range or not: the validator does not ask, 3.2.3 is the lifter's)", docC(null, f("", assign("a", call("p.A#n(ZBSC)I", A, bin("iadd", A, A), cst("I", "70000"), cst("I", "-1"))) + "," + RET_A), lifted("p.A#n(ZBSC)I", Probes.param("p", "Z") + "," + Probes.param("q", "B") + "," + Probes.param("r", "S") + "," + Probes.param("s", "C"), "I", local("p1", "I") + "," + local("q1", "I") + "," + local("r1", "I") + "," + local("s1", "I"), assign("p1", conv("ofBool", load("p"))) + "," + assign("q1", conv("ofByte", load("q"))) + "," + assign("r1", conv("ofShort", load("r"))) + "," + assign("s1", conv("ofChar", load("s"))) + "," + ret(load("p1")), null)));
        rule("a [J null for a [I parameter", "V-CALL-1", docC(null, f("", assign("a", call("p.A#g([II)I", cst("[J", "null"), A)) + "," + RET_A), Probes.g("", RET_0)));
        rule("a class for an array parameter", "V-CALL-1", docC(A_REC, Probes.g("", RET_0), inst("p.A#go()I", "", "I", local("t", "I"), chkNN("this") + "," + assign("t", call("p.A#g([II)I", THIS, ONE)) + "," + ret(T))));
        rule("an array for a class parameter", "V-CALL-1", docC(A_REC, lifted("p.A#go([I)I", Probes.param("a", "[I"), "I", local("t", "I"), assign("t", call("p.A#use(Lp/A;)I", load("a"))) + "," + ret(T), null), lifted("p.A#use(Lp/A;)I", Probes.param("a", "Lp/A;"), "I", "", RET_0, null)));
        valid("a class parameter takes a load of another class type and a null const of a third", docC(A_REC + "," + cls("p.B", "final", "java.lang.Object") + "," + cls("p.C", "final", "java.lang.Object"), lifted("p.A#go(Lp/B;)I", Probes.param("b", "Lp/B;"), "I", local("t", "I"), assign("t", call("p.A#use(Lp/A;)I", load("b"))) + "," + assign("t", call("p.A#use(Lp/A;)I", nul("p.C"))) + "," + ret(T), null), lifted("p.A#use(Lp/A;)I", Probes.param("a", "Lp/A;"), "I", "", RET_0, null)));
        rule("a callee that returns B assigned to a J", "V-ASG-1", docC(null, lifted("p.A#b(I)B", Probes.param("a", "I"), "B", "", ret(conv("toByte", A)), null), f(local("t", "J"), assign("t", call("p.A#b(I)B", A)) + "," + RET_A)));
        valid("a callee that returns B, S, C and Z assigned to an I each", docC(null, lifted("p.A#b(I)B", Probes.param("a", "I"), "B", "", ret(conv("toByte", A)), null), lifted("p.A#c(I)C", Probes.param("a", "I"), "C", "", ret(conv("toChar", A)), null), f(local("t", "I"), assign("t", call("p.A#b(I)B", A)) + "," + assign("t", call("p.A#c(I)C", A)) + "," + assign("t", call("p.A#s(I)S", A)) + "," + assign("t", call("p.A#z(I)Z", A)) + "," + ret(T)), lifted("p.A#s(I)S", Probes.param("a", "I"), "S", "", ret(conv("toShort", A)), null), lifted("p.A#z(I)Z", Probes.param("a", "I"), "Z", "", ret(conv("toBool", A)), null)));
        rule("a callee that returns [I assigned to a [J", "V-ASG-1", docC(null, lifted("p.A#mk()[I", "", "[I", "", ret(cst("[I", "null")), null), f(local("t", "[J"), assign("t", call("p.A#mk()[I")) + "," + RET_A)));
        valid("a callee that returns a class assigned to a local of another class", docC(A_REC + "," + cls("p.B", "final", "java.lang.Object"), INIT, MAKE, lifted("p.B#go()I", "", "I", local("t", "Lp/B;"), assign("t", call("p.A#make()Lp/A;")) + "," + RET_0, null)));
        rule("a dispatch on a call whose target is a refused method", "V-CALL-2", docC(A_REC, inst("p.A#go()I", "", "I", local("t", "I"), chkNN("this") + "," + assign("t", callD("p.A#get()I", "exact", THIS)) + "," + ret(T)), refusedM("p.A#get()I", "{\"code\":\"MONITOR\"}")));
        rule("a call whose target is an instance method of the document under a static id (no receiver in params)", "V-CALL-1", docC(A_REC, lifted("p.A#get()I", "", "I", "", RET_0, null), inst("p.A#go()I", "", "I", local("t", "I"), chkNN("this") + "," + assign("t", callD("p.A#get()I", "exact", THIS)) + "," + ret(T))));
        rule("a call of an instance method with no argument at all", "V-CALL-3", docC(A_REC, GET, inst("p.A#go()I", "", "I", local("t", "I"), chkNN("this") + "," + assign("t", callD("p.A#get()I", "exact")) + "," + ret(T))));
        rule("a call of an instance method inside an outline whose receiver's check is in the body", "V-NN-1", docC(A_REC, GET, lifted("p.A#go()I", Probes.param("this", "Lp/A;"), "I", local("t", "I"), chkNN("this") + ",{\"k\":\"outlined\",\"outline\":0}", "{\"id\":0,\"body\":[" + assign("t", callD("p.A#get()I", "exact", THIS)) + "," + ret(T) + "]}")));
        rule("a call of an instance method with the receiver twice", "V-CALL-1", docC(A_REC, GET, inst("p.A#go()I", "", "I", local("t", "I"), chkNN("this") + "," + assign("t", callD("p.A#get()I", "exact", THIS, THIS)) + "," + ret(T))));
    }

    // ---- V-SIG-1 with the receiver (2.3) ----

    static void signatures() {
        rule("the first parameter of an instance method is named self", "V-SIG-1", docC(A_REC, lifted("p.A#get()I", Probes.param("self", "Lp/A;"), "I", "", RET_0, null)));
        rule("the receiver has the type of another class", "V-SIG-1", docC(A_REC + "," + cls("p.B", "final", "java.lang.Object"), lifted("p.A#get()I", Probes.param("this", "Lp/B;"), "I", "", RET_0, null)));
        rule("the receiver has an array type", "V-SIG-1", docC(A_REC, lifted("p.A#get()I", Probes.param("this", "[I"), "I", "", RET_0, null)));
        rule("the receiver has type I", "V-SIG-1", docC(A_REC, lifted("p.A#get()I", Probes.param("this", "I"), "I", "", RET_0, null)));
        rule("the receiver is the second parameter", "V-SIG-1", docC(A_REC, lifted("p.A#get(I)I", Probes.param("a", "I") + "," + Probes.param("this", "Lp/A;"), "I", "", RET_0, null)));
        rule("two entries more than the descriptor", "V-SIG-1", docC(A_REC, lifted("p.A#get()I", Probes.param("this", "Lp/A;") + "," + Probes.param("that", "Lp/A;"), "I", "", RET_0, null)));
        valid("a static method whose parameter is named this and has type I: the receiver is found by the count, not the name", docC(null, lifted("p.A#st(I)I", Probes.param("this", "I"), "I", "", ret(THIS), null)));
        valid("a static method whose parameter is named this and has the class type of its own class", docC(A_REC, lifted("p.A#st(Lp/A;)I", Probes.param("this", "Lp/A;"), "I", "", RET_0, null)));
        valid("a static method whose parameter named this is assigned (an I is a local that may be assigned)", docC(null, lifted("p.A#st(I)I", Probes.param("this", "I"), "I", "", assign("this", ONE) + "," + ret(THIS), null)));
        valid("an instance method whose receiver is assigned null, then tested", docC(A_REC, inst("p.A#go()I", "", "I", "", assign("this", nul("p.A")) + "," + iff(nullcmp("isnull", THIS), RET_0, "") + "," + ret(ONE))));
        valid("the receiver of a nested class, with a dollar in its name", docC(cls("p.A$Sq", "final", "java.lang.Object", fld("s", "I", true)), inst("p.A$Sq#area()I", "", "I", local("t", "I"), chkNN("this") + "," + assign("t", loadF("this", "p.A$Sq", "s")) + "," + ret(T))));
        valid("a constructor of a class whose record is of kind class, and of kind abstract (super(...) of a subclass runs it)", docC(cls("p.A", "abstract", "java.lang.Object", fld("x", "I", false)) + "," + cls("p.B", "class", "p.A"), INIT, inst("p.B#<init>()V", "", "V", "", callD("p.A#<init>()V", "exact", THIS) + "," + RET_VOID)));
    }

    // ---- V-TYP-1, V-CONST-1, V-RET-1, V-NULL-1 with class types (section 1) ----

    static void types() {
        rule("a parameter of type Object", "V-TYP-1", docC(null, lifted("p.A#o(Ljava/lang/Object;)I", Probes.param("o", "Ljava/lang/Object;"), "I", "", RET_0, null)));
        rule("a parameter of a predefined class's type (no record: not a type, though a throw may name the class)", "V-TYP-1", docC(null, lifted("p.A#o(Ljava/lang/Exception;)I", Probes.param("o", "Ljava/lang/Exception;"), "I", "", RET_0, null)));
        rule("a parameter of a predefined class's type: V-TYP-1 (and V-SIG-1 beside it, the refused type having no type in the rest of the walk; no V-CLS-2)", "V-TYP-1", docC(null, lifted("p.A#o(Ljava/lang/Exception;)I", Probes.param("o", "Ljava/lang/Exception;"), "I", "", RET_0, null)));
        rule("a local of type Z stays refused", "V-TYP-1", docC(A_REC, inst("p.A#get()I", "", "I", local("t", "Z"), assign("t", ZERO) + "," + RET_0)));
        rule("a local of an array of classes", "V-TYP-1", docC(A_REC, inst("p.A#get()I", "", "I", local("t", "[Lp/A;"), assign("t", cst("[Lp/A;", "null")) + "," + RET_0)));
        rule("a return of an array of classes", "V-TYP-1", docC(A_REC, inst("p.A#get()[Lp/A;", "", "[Lp/A;", "", ret(cst("[Lp/A;", "null")))));
        rule("a parameter type L; (an empty name)", "V-TYP-1", docC(null, lifted("p.A#o(L;)I", Probes.param("o", "L;"), "I", "", RET_0, null)));
        rule("a parameter type with a dot in the descriptor", "V-TYP-1", docC(A_REC, lifted("p.A#o(Lp.A;)I", Probes.param("o", "Lp.A;"), "I", "", RET_0, null)));
        rule("a const of a class type with the value 0", "V-CONST-1", docC(A_REC, inst("p.A#get()I", "", "I", local("t", "Lp/A;"), assign("t", cst("Lp/A;", "0")) + "," + RET_0)));
        rule("a const of a class type with the value NULL", "V-CONST-1", docC(A_REC, inst("p.A#get()I", "", "I", local("t", "Lp/A;"), assign("t", cst("Lp/A;", "NULL")) + "," + RET_0)));
        rule("a const of an array of classes", "V-CONST-1", docC(A_REC, inst("p.A#get()I", "", "I", local("t", "Lp/A;"), assign("t", cst("[Lp/A;", "null")) + "," + RET_0)));
        rule("a null const of a class assigned to an array local", "V-ASG-1", docC(A_REC, inst("p.A#get()I", "", "I", local("t", "[I"), assign("t", nul("p.A")) + "," + RET_0)));
        rule("a null const of an array assigned to a class local", "V-ASG-1", docC(A_REC, inst("p.A#get()I", "", "I", local("t", "Lp/A;"), assign("t", cst("[I", "null")) + "," + RET_0)));
        valid("a return of a load of another class type in a method that returns a class", docC(A_REC + "," + cls("p.B", "final", "java.lang.Object"), lifted("p.A#id(Lp/B;)Lp/A;", Probes.param("b", "Lp/B;"), "Lp/A;", "", ret(load("b")), null)));
        rule("a return of an array in a method that returns a class", "V-RET-1", docC(A_REC, lifted("p.A#id([I)Lp/A;", Probes.param("b", "[I"), "Lp/A;", "", ret(load("b")), null)));
        rule("a return of a class in a method that returns an array", "V-RET-1", docC(A_REC, lifted("p.A#id(Lp/A;)[I", Probes.param("b", "Lp/A;"), "[I", "", ret(load("b")), null)));
        rule("a return of a class in a method that returns I", "V-RET-1", docC(A_REC, lifted("p.A#id(Lp/A;)I", Probes.param("b", "Lp/A;"), "I", "", ret(load("b")), null)));
        rule("a nullcmp on an I", "V-NULL-1", docC(null, f("", iff(nullcmp("isnull", A), RET_0, "") + "," + RET_A)));
        rule("a cmp on two class types", "V-COND-1", docC(A_REC, inst("p.A#get()I", "", "I", "", iff(cmp("icmpeq", THIS, THIS), RET_0, "") + "," + ret(ONE))));
        rule("a binop on a class type", "V-TYPE-1", docC(A_REC, inst("p.A#get()I", "", "I", "", ret(bin("iadd", THIS, ONE)))));
        rule("an ineg of a class type", "V-TYPE-1", docC(A_REC, inst("p.A#get()I", "", "I", "", ret(un("ineg", THIS)))));
        rule("a conv of a class type", "V-TYPE-1", docC(A_REC, inst("p.A#get()J", "", "J", "", ret(conv("i2l", THIS)))));
        rule("a switch on a class type", "V-TYPE-2", docC(A_REC, inst("p.A#get()I", "", "I", "", "{\"k\":\"switch\",\"selector\":" + THIS + ",\"cases\":[],\"default\":[" + RET_0 + "]}")));
        rule("a check.divisor of a class type", "V-CHK-1", docC(A_REC, inst("p.A#get()I", "", "I", "", chkDiv(THIS) + "," + RET_0)));
        rule("a check.newsize of a class type", "V-CHK-1", docC(A_REC, inst("p.A#get()I", "", "I", "", "{\"k\":\"check.newsize\",\"length\":" + THIS + "}," + RET_0)));
        rule("a store to an elem of a class-typed value into an [I", "V-STORE-1", docC(A_REC, inst("p.A#get([I)I", Probes.param("a", "[I"), "I", "", chkNN("a") + "," + chkIdx("a", ZERO) + "," + store("a", ZERO, THIS) + "," + RET_0)));
        // M5-T1b reviewer step: static is a place kind since M5 (2.7, 3.1, 9a), so the two probes that pinned it as reserved keep their place with an
        // unknown kind (global, 10c's patch since M5-T1b) and get a static place with all its members beside them, judged by the text of M5
        rule("a class type where an unknown place (global) stands, in a store", "V-KIND-1", docC(A_REC, inst("p.A#set()V", "", "V", "", "{\"k\":\"store\",\"place\":{\"k\":\"global\",\"class\":\"p.A\",\"name\":\"x\"},\"value\":" + ZERO + "}," + RET_VOID)));
        rule("an unknown place (global) as the base of a field", "V-KIND-1", docC(A_REC, inst("p.A#get()I", "", "I", local("t", "I"), assign("t", "{\"k\":\"load\",\"place\":{\"k\":\"field\",\"base\":{\"k\":\"global\",\"class\":\"p.A\",\"name\":\"o\"},\"class\":\"p.A\",\"name\":\"x\"}}") + "," + ret(T))));
        rule("a store to a static place with all its members (9a: no store static)", "V-STATIC-1", docC(A_REC, inst("p.A#set()V", "", "V", "", "{\"k\":\"store\",\"place\":{\"k\":\"static\",\"class\":\"p.A\",\"name\":\"x\",\"type\":\"I\"},\"value\":" + ZERO + "}," + RET_VOID)));
        rule("a static place with all its members as the base of a field (3.1: the base is a local)", "V-FIELD-1", docC(A_REC, inst("p.A#get()I", "", "I", local("t", "I"), assign("t", "{\"k\":\"load\",\"place\":{\"k\":\"field\",\"base\":{\"k\":\"static\",\"class\":\"p.A\",\"name\":\"o\",\"type\":\"[I\"},\"class\":\"p.A\",\"name\":\"x\"}}") + "," + ret(T))));
    }

    // ---- V-RSN-3, V-RSN-4: the thirteen codes (section 7) ----

    static void reasons() {
        for (String c : List.of("IDENTITY", "MUTABLE_STATIC", "STATIC_ARRAY_WRITE", "UNRESOLVED_DISPATCH")) {
            valid(c + " with an at", docC(null, refusedM("p.A#f()V", "{\"code\":\"" + c + "\",\"at\":3}")));
            valid(c + " with an at and a line", docC(null, refusedM("p.A#f()V", "{\"code\":\"" + c + "\",\"at\":3,\"line\":7}")));
            rule(c + " without an at", "V-RSN-4", docC(null, refusedM("p.A#f()V", "{\"code\":\"" + c + "\"}")));
            rule(c + " with a detail", "V-RSN-3", docC(null, refusedM("p.A#f()V", "{\"code\":\"" + c + "\",\"detail\":\"x\",\"at\":3}")));
        }
        rule("IDENTITY after MUTABLE_STATIC at one offset: the order is by code", "V-RSN-2", docC(null, refusedM("p.A#f()V", "{\"code\":\"MUTABLE_STATIC\",\"at\":3},{\"code\":\"IDENTITY\",\"at\":3}")));
        valid("the four codes beside the nine, in order", docC(null, refusedM("p.A#f()V", "{\"code\":\"MONITOR\"},{\"code\":\"UNSUPPORTED_INSN\",\"detail\":\"getstatic\",\"at\":0},{\"code\":\"IDENTITY\",\"at\":1},{\"code\":\"MUTABLE_STATIC\",\"at\":5},{\"code\":\"STATIC_ARRAY_WRITE\",\"at\":9},{\"code\":\"UNKNOWN_EXTERNAL\",\"detail\":\"p.A#g()V\",\"at\":12},{\"code\":\"UNRESOLVED_DISPATCH\",\"at\":12}")));
        rule("UNSUPPORTED_TYPE of a class type still needs a detail", "V-RSN-3", docC(null, refusedM("p.A#f()V", "{\"code\":\"UNSUPPORTED_TYPE\"}")));
        rule("a code of the checker (ALIAS_STORE) is not one of the lifter's thirteen", "V-RSN-3", docC(null, refusedM("p.A#f()V", "{\"code\":\"ALIAS_STORE\",\"at\":3}")));
        rule("NULLABLE_FIELD is the checker's, not a lifter code", "V-RSN-3", docC(null, refusedM("p.A#f()V", "{\"code\":\"NULLABLE_FIELD\",\"at\":3}")));
    }

    // ---- section 9: the layout of the new nodes and of classes, through the writer (VALID probes compare with Canon2) ----

    static void layout() {
        valid("a call statement with a dispatch and a line, members reversed", docC(A_REC, inst("p.A#go()V", "", "V", "", chkNN("this") + ",{\"line\":4,\"dispatch\":\"exact\",\"args\":[" + THIS + "," + ONE + "],\"target\":\"p.A#set(I)V\",\"k\":\"call\"}," + RET_VOID), SET));
        valid("a throw with its members reversed", docC(null, f("", "{\"line\":9,\"class\":\"java.lang.RuntimeException\",\"k\":\"throw\"}")));
        valid("a field place and a new with their members reversed", docC(A_REC, inst("p.A#get()I", "", "I", local("t", "I") + "," + local("u", "Lp/A;"), chkNN("this") + "," + assign("t", "{\"place\":{\"name\":\"x\",\"class\":\"p.A\",\"base\":" + local("this") + ",\"k\":\"field\"},\"k\":\"load\"}") + "," + assign("u", "{\"class\":\"p.A\",\"k\":\"new\"}") + "," + ret(T))));
        valid("a class record with an empty fields array and one with four, in the expanded layout", docC(cls("p.A", "final", "p.B", fld("a", "I", false), fld("b", "J", true), fld("c", "[Z", false), fld("d", "Lp/B;", true)) + "," + cls("p.B", "class", "java.lang.Object"), inst("p.A#id()I", "", "I", "", RET_0)));
        valid("a document whose classes member comes first in the text", "{\"classes\":[" + A_REC + "],\"schema\":\"achates-ir/0.1\",\"methods\":[" + GET + "]}");
    }

    // ---- the findings of round 1 (fixed in round 2; each stays a pin: a FAIL line again would be a regression) ----

    static void findings() {
        // Section 1: `L<class>;` is a type only for an object class, and `Ljava/lang/String;` is not a type; V-CONST-1: a const has
        // type I, J, an array type or a class type; V-TYP-1 (amended): a class type is a name with a record. A predefined class
        // has no record and is not an object class (2.6), so a const of its type is no const of the IR: the validator accepts it.
        refused("FINDING 1: a const of a predefined class's type (no record) as the value of an assign", docC(A_REC, inst("p.A#get()I", "", "I", local("t", "Lp/A;"), assign("t", cst("Ljava/lang/NullPointerException;", "null")) + "," + RET_0)));
        refused("FINDING 1: a const of a predefined class's type as the arg of a nullcmp", docC(null, f("", iff(nullcmp("isnull", cst("Ljava/lang/RuntimeException;", "null")), RET_0, "") + "," + RET_A)));
        refused("FINDING 1: a const of a predefined class's type as the argument of a class parameter", docC(A_REC, f(local("t", "I"), assign("t", call("p.A#use(Lp/A;)I", cst("Ljava/lang/Throwable;", "null"))) + "," + ret(T)), lifted("p.A#use(Lp/A;)I", Probes.param("a", "Lp/A;"), "I", "", RET_0, null)));
        refused("FINDING 1: a const of a predefined class's type as the value of a return of a class type", docC(A_REC, lifted("p.A#mk()Lp/A;", "", "Lp/A;", "", ret(cst("Ljava/lang/Exception;", "null")), null)));
    }

    // ---- round 2 (2026-10-06): the two fixes at their edges (V-CLS-2 as amended, 10c; 2.6; 3.3) ----

    static void round2() {
        // a predefined class is named by a throw alone (V-CLS-2's clause, 3.3): a const of its type has no record and that rule refuses it,
        // for each of the twelve; the throw of each stays valid with no classes member
        for (String c : PREDEFINED) {
            rule("round 2: a const of " + c + "'s type as the arg of a nullcmp", "V-CLS-2", docC(null, f("", iff(nullcmp("isnull", nul(c)), RET_0, "") + "," + RET_A)));
            valid("round 2: a throw of " + c + " with no classes member", docC(null, f("", thr(c))));
        }
        rule("round 2: a const of Ljava/lang/Object; as the arg of a nullcmp", "V-CLS-2", docC(null, f("", iff(nullcmp("isnull", nul("java.lang.Object")), RET_0, "") + "," + RET_A)));
        rule("round 2: a const of Ljava/lang/String; as the arg of a nullcmp", "V-CLS-2", docC(null, f("", iff(nullcmp("isnull", nul("java.lang.String")), RET_0, "") + "," + RET_A)));
        // the three other places of finding 1, by the rule
        rule("round 2: a const of a predefined class's type as the value of an assign", "V-CLS-2", docC(A_REC, inst("p.A#get()I", "", "I", local("t", "Lp/A;"), assign("t", nul("java.lang.NullPointerException")) + "," + RET_0)));
        rule("round 2: a const of a predefined class's type as the argument of a class parameter", "V-CLS-2", docC(A_REC, f(local("t", "I"), assign("t", call("p.A#use(Lp/A;)I", nul("java.lang.Throwable"))) + "," + ret(T)), lifted("p.A#use(Lp/A;)I", Probes.param("a", "Lp/A;"), "I", "", RET_0, null)));
        rule("round 2: a const of a predefined class's type as the value of a return of a class type", "V-CLS-2", docC(A_REC, lifted("p.A#mk()Lp/A;", "", "Lp/A;", "", ret(nul("java.lang.Exception")), null)));
        // the throw's exemption is the throw's alone: a const of the same class in the same method, before or after it, is refused
        rule("round 2: a throw of RuntimeException, then a const of its type", "V-CLS-2", docC(null, f("", iff(nullcmp("isnull", cst("[I", "null")), thr("java.lang.RuntimeException"), "") + "," + iff(nullcmp("isnull", nul("java.lang.RuntimeException")), RET_0, "") + "," + RET_A)));
        rule("round 2: a const of RuntimeException's type, then a throw of it", "V-CLS-2", docC(null, f("", iff(nullcmp("isnull", nul("java.lang.RuntimeException")), thr("java.lang.RuntimeException"), "") + "," + RET_A)));
        rule("round 2: a throw of a recorded class whose super is RuntimeException, and a const of RuntimeException's type", "V-CLS-2", docC(cls("p.E", "final", "java.lang.RuntimeException"), f("", iff(nullcmp("isnull", nul("java.lang.RuntimeException")), thr("p.E"), "") + "," + RET_A)));
        valid("round 2: the same throw of p.E without the const", docC(cls("p.E", "final", "java.lang.RuntimeException"), f("", iff(nullcmp("isnull", cst("[I", "null")), thr("p.E"), "") + "," + RET_A)));
        // a throw of a predefined class reaches no record
        rule("round 2: a throw of a predefined class and a record that nothing names", "V-CLS-2", docC(A_REC, f("", thr("java.lang.RuntimeException"))));
        // a predefined class at the other sites: V-CLS-2 beside the site's own rule
        String newP = docC(A_REC, inst("p.A#get()I", "", "I", local("t", "Lp/A;"), assign("t", newO("java.lang.RuntimeException")) + "," + RET_0));
        rule("round 2: a new of a predefined class is V-CLS-2", "V-CLS-2", newP);
        rule("round 2: a new of a predefined class is V-NEW-2", "V-NEW-2", newP);
        String fieldP = docC(A_REC, inst("p.A#get()I", "", "I", local("t", "I"), chkNN("this") + "," + assign("t", loadF("this", "java.lang.RuntimeException", "x")) + "," + ret(T)));
        rule("round 2: a field place of a predefined class is V-CLS-2", "V-CLS-2", fieldP);
        rule("round 2: a field place of a predefined class is V-FIELD-1", "V-FIELD-1", fieldP);
        String paramP = docC(A_REC, GET, lifted("p.A#use(Ljava/lang/RuntimeException;)I", Probes.param("e", "Ljava/lang/RuntimeException;"), "I", "", RET_0, null));
        rule("round 2: a parameter of a predefined class's type is V-TYP-1", "V-TYP-1", paramP);
        rule("round 2: a parameter of a predefined class's type is V-CLS-2", "V-CLS-2", paramP);
    }
}
