package review;

import static review.Probes.RET_VOID;
import static review.Probes.lifted;
import static review.Probes.param;
import static review.Probes.refusedM;
import static review.Probes.utf8;
import static review.Probes4.cls;
import static review.Probes4.docC;
import static review.Probes4.fld;
import static review.Probes4.thr;

import java.util.ArrayList;
import java.util.List;

/**
 * The hand-written probes of the M4-T16b review: documents with the verdict that docs/ir-spec.md gives each after M4-T16b
 * (2.6 rule 4 of the class set and "A class that cannot be written"; section 7, the reasons; 10c, V-CLS-2 and V-RSN-1 to 3),
 * in the form of the M3-R2 set (Probes.java) with the vocabulary of the M4-T1a set (Probes4.java). The verdicts are the
 * reviewer's reading of the text, not the validator's. Review16.java runs them through Review.probe of M3-R2 (the validator;
 * for a valid document the reader, the writer against Canon2 and the round trip).
 */
public final class Probes16 {
    private Probes16() {}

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

    static void refused(String name, byte[] bytes) {
        ALL.add(new Probes.Probe(name, bytes, Probes.Kind.REFUSED, null, null));
    }

    // ---- vocabulary ----

    /** A static method of {@code p.M} with one parameter of the class type {@code c}: the method names {@code c} (rule 1). */
    static String use(String c) {
        String d = "L" + c.replace('.', '/') + ";";
        return lifted("p.M#use" + c.substring(c.lastIndexOf('.') + 1) + "(" + d + ")V", param("x", d), "V", "", RET_VOID, null);
    }

    /** A static method of {@code p.M} that throws {@code e}: the method names {@code e} (rule 1). */
    static String throwing(String e) {
        return lifted("p.M#throw" + e.substring(e.lastIndexOf('.') + 1) + "()V", "", "V", "", thr(e), null);
    }

    static String rec(String name, String kind, String sup, String... fields) {
        return cls(name, kind, sup, fields);
    }

    static final String FV = fld("v", "I", false);
    static final String OBJ = "java.lang.Object";
    static final String RTE = "java.lang.RuntimeException";
    static final String BASE = rec("p.Base", "class", OBJ, FV);
    static final String USE_BASE = use("p.Base");

    static String rsn(String code, String detail, Integer at, Integer line) {
        return "{\"code\":\"" + code + "\"" + (detail == null ? "" : ",\"detail\":\"" + detail + "\"") + (at == null ? "" : ",\"at\":" + at)
                + (line == null ? "" : ",\"line\":" + line) + "}";
    }

    static {
        ruleFour();
        exceptions();
        edges();
        reasons();
    }

    // ---- rule 4 of the class set: what V-CLS-2 reaches (10c) ----

    static void ruleFour() {
        valid("a member of kind class with no subclass record: the leaf shape", docC(BASE, USE_BASE));
        valid("a subclass record reached by rule 4 alone (m4-leaf's shape)", docC(BASE + "," + rec("p.Sub", "final", "p.Base"), USE_BASE));
        valid("a subclass of kind class, and its own subclass below it: rule 4 closes under itself",
                docC(BASE + "," + rec("p.Mid", "class", "p.Base") + "," + rec("p.Sub", "final", "p.Mid"), USE_BASE));
        valid("a chain of five records of kind class, the last final, from one root",
                docC(BASE + "," + rec("p.C1", "class", "p.Base") + "," + rec("p.C2", "class", "p.C1") + "," + rec("p.C3", "class", "p.C2") + "," + rec("p.C4", "final", "p.C3"), USE_BASE));
        valid("two subclasses of one member", docC(BASE + "," + rec("p.S1", "final", "p.Base") + "," + rec("p.S2", "class", "p.Base"), USE_BASE));
        valid("a subclass of kind abstract and one of kind class are reached; nothing below the abstract one is asked",
                docC(rec("p.Abs", "abstract", "p.Base") + "," + BASE + "," + rec("p.Sub", "class", "p.Base"), USE_BASE));
        valid("the subclass's own field type is reached through it (rule 3 on a rule 4 member)",
                docC(BASE + "," + rec("p.Sub", "final", "p.Base", fld("z", "Lp/Z;", false)) + "," + rec("p.Z", "final", OBJ), USE_BASE));
        valid("rule 4 from a member that rule 3 reached: root -> field type (kind class) -> its subclass",
                docC(BASE + "," + rec("p.Holder", "final", OBJ, fld("b", "Lp/Base;", false)) + "," + rec("p.Sub", "final", "p.Base"), use("p.Holder")));
        valid("rule 4 from a member that rule 2 reached: root (final) -> its super (kind class) -> another subclass of that super",
                docC(BASE + "," + rec("p.Other", "final", "p.Base") + "," + rec("p.Root", "final", "p.Base"), use("p.Root")));
        valid("rule 4 from a member reached by rule 4: root -> sub (class) -> sub's field type (class) -> that class's subclass",
                docC(BASE + "," + rec("p.H", "class", OBJ) + "," + rec("p.HSub", "final", "p.H") + "," + rec("p.Sub", "class", "p.Base", fld("h", "Lp/H;", false)), USE_BASE));
        valid("the subclass's super chain passes a record that no method names, above the root: root (class) -> super (class) -> super's other subclass",
                docC(rec("p.Low", "class", "p.Top") + "," + rec("p.Side", "final", "p.Top") + "," + rec("p.Top", "class", OBJ), use("p.Low")));
        valid("a subclass of a member whose super is an unknown name (not a record, not predefined): an object class's chain",
                docC(rec("p.Base", "class", "p.Outside", FV) + "," + rec("p.Sub", "final", "p.Base"), USE_BASE));
        valid("a subclass of a member whose super is a platform class that is no predefined exception (java.util.AbstractList)",
                docC(rec("p.Base", "class", "java.util.AbstractList", FV) + "," + rec("p.Sub", "final", "p.Base"), USE_BASE));
        valid("a subclass of a member whose record chain is a cycle: a cycle ends at nothing, so the member is no exception class",
                docC(rec("p.A", "class", "p.B", FV) + "," + rec("p.B", "class", "p.A") + "," + rec("p.C", "final", "p.A"), use("p.A")));
        valid("a record whose super is itself, named by a method, with a subclass: no hang, reached",
                docC(rec("p.A", "class", "p.A", FV) + "," + rec("p.C", "final", "p.A"), use("p.A")));
        valid("a subclass of a member of kind class whose super is java.lang.Record", docC(rec("p.Base", "class", "java.lang.Record") + "," + rec("p.Sub", "final", "p.Base"), USE_BASE));
        valid("a record that rule 4 reaches and that a method names too", docC(BASE + "," + rec("p.Sub", "final", "p.Base"), USE_BASE, use("p.Sub")));
        valid("two roots, two trees, a subclass under each", docC(rec("p.A", "class", OBJ) + "," + rec("p.AS", "final", "p.A") + "," + rec("p.B", "class", OBJ) + "," + rec("p.BS", "final", "p.B"), use("p.A"), use("p.B")));

        rule("a subclass record below a member of kind final is reached from nothing", "V-CLS-2", docC(rec("p.Base", "final", OBJ, FV) + "," + rec("p.Sub", "final", "p.Base"), USE_BASE));
        rule("a subclass record below a member of kind abstract is reached from nothing", "V-CLS-2", docC(rec("p.Base", "abstract", OBJ, FV) + "," + rec("p.Sub", "final", "p.Base"), USE_BASE));
        rule("a subclass record below a member of kind interface is reached from nothing", "V-CLS-2", docC(rec("p.Base", "interface", OBJ) + "," + rec("p.Sub", "final", "p.Base"), USE_BASE));
        rule("below a rule 4 member of kind abstract, nothing follows", "V-CLS-2", docC(BASE + "," + rec("p.Abs", "abstract", "p.Base") + "," + rec("p.Low", "final", "p.Abs"), USE_BASE));
        rule("below a rule 4 member of kind final, nothing follows (the JVM links no such class; the validator asks reachability only)", "V-CLS-2",
                docC(BASE + "," + rec("p.Fin", "final", "p.Base") + "," + rec("p.Low", "final", "p.Fin"), USE_BASE));
        rule("a record of kind class that no method names and that extends nothing of the set, with its subclass: rule 4 starts from a member", "V-CLS-2",
                docC(BASE + "," + rec("p.X", "class", OBJ) + "," + rec("p.Y", "final", "p.X"), USE_BASE));
        rule("a record whose super is the name of a root with another spelling (p.base) is reached from nothing", "V-CLS-2", docC(BASE + "," + rec("p.Sub", "final", "p.base"), USE_BASE));
        rule("a chain of three where the middle record's super is changed: the two below are reached from nothing", "V-CLS-2",
                docC(BASE + "," + rec("p.Mid", "class", OBJ) + "," + rec("p.Sub", "final", "p.Mid"), USE_BASE));
        rule("the subclass record of a member whose record a *field* names, but the field's class is not a record (no root for the chain)", "V-CLS-2",
                docC(rec("p.Holder", "final", OBJ, fld("b", "Lp/Nope;", false)) + "," + BASE + "," + rec("p.Sub", "final", "p.Base"), use("p.Holder")));
        rule("no method names a class, but classes holds a member of kind class and its subclass: classes is present only when some method names a class", "V-CLS-2",
                docC(BASE + "," + rec("p.Sub", "final", "p.Base"), lifted("p.M#f()V", "", "V", "", RET_VOID, null)));
    }

    // ---- an exception class has no subclass by rule 4 (an object class is no throwable class) ----

    static void exceptions() {
        String e = rec("p.E", "class", RTE);
        valid("a modeled exception class named by a throw", docC(e, throwing("p.E")));
        valid("its subclass, named by a throw too: both records are reached from the throws (rule 1), not by rule 4",
                docC(e + "," + rec("p.F", "class", "p.E"), throwing("p.E"), throwing("p.F")));
        valid("a subclass named by a throw whose super no method names: the super is reached by rule 2",
                docC(e + "," + rec("p.F", "final", "p.E"), throwing("p.F")));
        valid("an exception chain of three, the lowest thrown", docC(rec("p.E0", "class", "java.lang.Exception") + "," + rec("p.E1", "class", "p.E0") + "," + rec("p.E2", "class", "p.E1"), throwing("p.E2")));
        rule("an exception class's subclass that no throw names is reached from nothing (the plain form of the brief would accept it)", "V-CLS-2",
                docC(e + "," + rec("p.F", "class", "p.E"), throwing("p.E")));
        rule("the same through a chain of two records that ends at a predefined class", "V-CLS-2",
                docC(rec("p.E", "class", "p.E0") + "," + rec("p.E0", "class", "java.lang.Exception") + "," + rec("p.F", "final", "p.E"), throwing("p.E")));
        rule("the same with the subclass of kind final, below a thrown class of kind class whose super is java.lang.Throwable", "V-CLS-2",
                docC(rec("p.E", "class", "java.lang.Throwable") + "," + rec("p.F", "final", "p.E"), throwing("p.E")));
        rule("an exception class's subclass's subclass: the one thrown is the middle, the lowest is reached from nothing", "V-CLS-2",
                docC(rec("p.E0", "class", RTE) + "," + rec("p.E1", "class", "p.E0") + "," + rec("p.E2", "class", "p.E1"), throwing("p.E1")));
        // a record of kind class whose chain ends at an unknown non-predefined name is read as an object class's, so its subclass is reached;
        // the lifter writes no such record for a throwable class (java.io.IOException is not predefined, so no class below it is modeled, and no
        // type names a throwable class), and the validator has no hierarchy to tell java.io.IOException from p.Outside: the text's reading.
        valid("a record of kind class whose super is java.io.IOException, named by a type, with a subclass: an unknown name ends no exception chain",
                docC(rec("p.Base", "class", "java.io.IOException", FV) + "," + rec("p.Sub", "final", "p.Base"), USE_BASE));
        valid("a record of kind class whose super is java.lang.Error, named by a type, with a subclass: the same", docC(rec("p.Base", "class", "java.lang.Error", FV) + "," + rec("p.Sub", "final", "p.Base"), USE_BASE));
        // a record under a predefined name (the lifter never writes one: where a class was read from decides it), with the chain read through records first
        valid("a record named java.lang.RuntimeException of kind class above p.E: the chain passes it and ends at java.lang.Object, so p.E's subclass is reached",
                docC(rec("java.lang.RuntimeException", "class", OBJ) + "," + rec("p.E", "class", RTE, FV) + "," + rec("p.F", "final", "p.E"), use("p.E")));
    }

    // ---- edges of the records that rule 4 touches ----

    static void edges() {
        rule("a subclass record whose super names a class that cannot be written (a space): V-CLS-1 on the super, as on a name", "V-CLS-1",
                docC(BASE + "," + rec("p.Sub", "final", "p.Ba se"), USE_BASE));
        rule("a subclass record whose own name holds a hash", "V-CLS-1", docC(BASE + "," + rec("p.Su#b", "final", "p.Base"), USE_BASE));
        rule("a subclass record whose own name holds U+0085 (allowed in a name by 2.2) is in order after p.Base and reached", "V-CLS-1",
                docC(BASE + "," + rec("p.Sub\u0085", "final", "p.Base", fld("na me", "I", false)), USE_BASE));
        valid("a subclass record whose own name holds U+0085 (allowed in a name by 2.2) is in order after p.Base and reached",
                docC(BASE + "," + rec("p.Sub\u0085", "final", "p.Base"), USE_BASE));
        valid("a subclass record whose name holds U+FFFD: a name, not a replacement (2.2 allows it)", docC(BASE + "," + rec("p.Sub�", "final", "p.Base"), USE_BASE));
        rule("a subclass record with a field whose descriptor holds a space", "V-CLS-1", docC(BASE + "," + rec("p.Sub", "final", "p.Base", fld("w", "Lp/Z Z;", false)), USE_BASE));
        rule("a subclass record with a field named with a control character", "V-CLS-1", docC(BASE + "," + rec("p.Sub", "final", "p.Base", fld("w\\u0001", "I", false)), USE_BASE));
        rule("subclass records out of order (p.Sub before p.Base's other subclass p.Q is right; p.Z before p.Q is not)", "V-CLS-1",
                docC(BASE + "," + rec("p.Z", "final", "p.Base") + "," + rec("p.Q", "final", "p.Base"), USE_BASE));
        valid("a subclass with the fields of its own (the superclass's fields are not repeated)",
                docC(BASE + "," + rec("p.Sub", "final", "p.Base", fld("w", "I", false), fld("v", "J", true)), USE_BASE));
    }

    // ---- section 7: the reasons that the new words add, and a detail with a replaced character ----

    static void reasons() {
        for (String m : List.of("invokevirtual", "invokeinterface", "invokespecial", "new", "getfield", "putfield", "checkcast", "athrow", "aload")) {
            valid("a refused method with UNSUPPORTED_INSN:" + m + " at an instruction", docC(null, refusedM("p.M#f()V", rsn("UNSUPPORTED_INSN", m, 3, 7))));
        }
        valid("UNRESOLVED_DISPATCH has no detail", docC(null, refusedM("p.M#f()V", rsn("UNRESOLVED_DISPATCH", null, 3, 7))));
        rule("UNRESOLVED_DISPATCH with a detail", "V-RSN-3", docC(null, refusedM("p.M#f()V", rsn("UNRESOLVED_DISPATCH", "p.Base", 3, 7))));
        rule("UNRESOLVED_DISPATCH without at", "V-RSN-4", docC(null, refusedM("p.M#f()V", rsn("UNRESOLVED_DISPATCH", null, null, null))));
        valid("UNSUPPORTED_TYPE of a class that cannot be written: a space in the descriptor (no control character, nothing replaced)",
                docC(null, refusedM("p.M#f(I)V", rsn("UNSUPPORTED_TYPE", "Lp/A B;", null, null))));
        valid("UNSUPPORTED_TYPE of a class that cannot be written: a hash, a dot and a bracket in the descriptor", docC(null, refusedM("p.M#f(I)V", rsn("UNSUPPORTED_TYPE", "Lp/A#b.c[;", null, null))));
        valid("UNSUPPORTED_TYPE of a class that cannot be written: a quote and a backslash in the descriptor, escaped as section 9 says",
                docC(null, refusedM("p.M#f(I)V", rsn("UNSUPPORTED_TYPE", "Lp/A\\\"b\\\\c;", null, null))));
        valid("UNSUPPORTED_TYPE of a class that cannot be written: a control character replaced by U+FFFD", docC(null, refusedM("p.M#f(I)V", rsn("UNSUPPORTED_TYPE", "Lp/A�b;", null, null))));
        valid("UNSUPPORTED_TYPE of a getfield whose descriptor names a class that cannot be written (a control character in its name, replaced): the field rows are the ones that can name such a class, since an id that holds the name is no entry (2.2)",
                docC(null, refusedM("p.M#f()V", rsn("UNSUPPORTED_TYPE", "Lp/A�b;", 4, 9))));
        valid("UNSUPPORTED_TYPE for this of a throwable class whose name holds U+0085 (2.2 allows it: the id keeps it, the detail replaces it)",
                docC(null, refusedM("p.E\u0085#f()V", rsn("UNSUPPORTED_TYPE", "Lp/E�;", null, null))));
        valid("UNSUPPORTED_TYPE for this of a class that cannot be written for a field or a class below it (its name fits 2.2, so it is an entry)",
                docC(null, refusedM("p.Base#f()V", rsn("UNSUPPORTED_TYPE", "Lp/Base;", null, null))));
        rule("a detail that holds a control character of the first kind (U+0001), not replaced", "V-RSN-1", docC(null, refusedM("p.M#f(I)V", rsn("UNSUPPORTED_TYPE", "Lp/A\\u0001b;", null, null))));
        rule("a detail that holds U+007F, not replaced", "V-RSN-1", docC(null, refusedM("p.M#f(I)V", rsn("UNSUPPORTED_TYPE", "Lp/A\u007Fb;", null, null))));
        rule("a detail that holds U+0085 (a name that 2.2 allows; a control character of the second kind), not replaced", "V-RSN-1",
                docC(null, refusedM("p.M#f(I)V", rsn("UNSUPPORTED_TYPE", "Lp/A\u0085b;", null, null))));
        rule("UNKNOWN_EXTERNAL whose callee id holds U+0085 in the class, not replaced", "V-RSN-1", docC(null, refusedM("p.M#f()V", rsn("UNKNOWN_EXTERNAL", "p.A\u0085#m()V", 3, 7))));
        valid("UNKNOWN_EXTERNAL whose callee id holds U+0085 in the class, replaced: the id still fits 2.2 (V-RSN-4)", docC(null, refusedM("p.M#f()V", rsn("UNKNOWN_EXTERNAL", "p.A�#m()V", 3, 7))));
        rule("UNKNOWN_EXTERNAL whose callee id holds a space (a class that cannot be written; the new row gives UNSUPPORTED_INSN:invokevirtual instead)", "V-RSN-4",
                docC(null, refusedM("p.M#f()V", rsn("UNKNOWN_EXTERNAL", "p.A B#m()V", 3, 7))));
        rule("two reasons that agree in code, detail and at after the replacement are one reason", "V-RSN-2",
                docC(null, refusedM("p.M#f()V", rsn("UNSUPPORTED_TYPE", "Lp/A�b;", 3, 7) + "," + rsn("UNSUPPORTED_TYPE", "Lp/A�b;", 3, 7))));
        valid("two reasons at one instruction whose details differ after the replacement (two replaced characters, two originals): two reasons, in order of detail",
                docC(null, refusedM("p.M#f()V", rsn("UNSUPPORTED_TYPE", "Lp/A�b;", 3, 7) + "," + rsn("UNSUPPORTED_TYPE", "Lp/A��b;", 3, 7))));
        valid("the reasons of a method whose parameter is a throwable class with U+0085 in its name (the id keeps it, the detail replaces it), in section 7's order: no at first, then by at, UNRESOLVED_DISPATCH before UNSUPPORTED_INSN at one at by code",
                docC(null, refusedM("p.M#f(Lp/Q\u0085;)V", rsn("UNSUPPORTED_TYPE", "Lp/Q�;", null, null) + "," + rsn("UNRESOLVED_DISPATCH", null, 0, 5) + "," + rsn("UNSUPPORTED_INSN", "new", 0, 5) + "," + rsn("UNSUPPORTED_INSN", "getfield", 4, 6))));
        // a detail with an unpaired surrogate, as a class file's modified UTF-8 could give it, is not UTF-8: the bytes ED A0 80 of a lone U+D800
        byte[] head = utf8(docC(null, refusedM("p.M#f(I)V", rsn("UNSUPPORTED_TYPE", "Lp/A", null, null))));
        String tail = docC(null, refusedM("p.M#f(I)V", rsn("UNSUPPORTED_TYPE", "Lp/A@b;", null, null)));
        byte[] t = utf8(tail.substring(tail.indexOf("@") + 1));
        byte[] h = utf8(tail.substring(0, tail.indexOf("@")));
        byte[] bytes = new byte[h.length + 3 + t.length];
        System.arraycopy(h, 0, bytes, 0, h.length);
        bytes[h.length] = (byte) 0xED;
        bytes[h.length + 1] = (byte) 0xA0;
        bytes[h.length + 2] = (byte) 0x80;
        System.arraycopy(t, 0, bytes, h.length + 3, t.length);
        refused("a detail with an unpaired surrogate written as the bytes ED A0 80 is not a document (section 9: UTF-8)", bytes);
        if (head.length == 0) {
            throw new IllegalStateException();
        }
    }
}
