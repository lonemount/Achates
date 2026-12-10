package review;

import java.io.ByteArrayOutputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.function.Consumer;

/**
 * M6-G3 step 0 (reviewer): class-file sets for the note's probes Q1 and Q4 and for the attacks, written byte by byte with
 * review/M5-T1-f2's Raw. Each case is a directory <out>/<case>/ with cp/ (the class path) and case.txt (entries, the header's
 * class and rule, what kind of fixture it would be).
 */
public final class G3Gen {
    static final int[] F_I = {0x04, 0xac};          // iconst_1; ireturn
    static final int[] RET = {0xb1};                // return

    record Case(String name, Map<String, byte[]> files, List<String> entries, String cls, String rule, String kind) {}

    static final List<Case> CASES = new ArrayList<>();

    static void add(String name, String kind, String cls, String rule, List<String> entries, Map<String, byte[]> files) {
        CASES.add(new Case(name, files, entries, cls, rule, kind));
    }

    /** p/Entry: public class with static int f() { return 1; }. */
    static byte[] entry(int major, int minor) {
        Raw r = new Raw();
        addF(r);
        return r.build(major, minor, 0x21, "p/Entry", "java/lang/Object");
    }

    static void addF(Raw r) {
        r.methods.add(new Raw.Member(0x09, r.utf("f"), r.utf("()I"), List.of(r.attr("Code", Raw.code(1, 0, Raw.bytes(F_I), List.of())))));
    }

    static void addM(Raw r, List<Raw.Attr> codeAttrs) {
        r.methods.add(new Raw.Member(0x09, r.utf("m"), r.utf("()V"), List.of(r.attr("Code", Raw.code(0, 0, Raw.bytes(RET), codeAttrs)))));
    }

    static byte[] bad(int major, int minor, boolean withF, Consumer<Raw> body) {
        Raw r = new Raw();
        if (withF) addF(r);
        body.accept(r);
        return r.build(major, minor, 0x21, "p/Bad", "java/lang/Object");
    }

    static Map<String, byte[]> files(Object... kv) {
        Map<String, byte[]> m = new LinkedHashMap<>();
        for (int i = 0; i < kv.length; i += 2) m.put((String) kv[i], (byte[]) kv[i + 1]);
        return m;
    }

    static final List<String> E = List.of("p.Entry#f()I");
    static final List<String> B = List.of("p.Bad#f()I");

    static byte[] u1(int v) { return new byte[] {(byte) v}; }

    static byte[] cat(byte[]... parts) {
        ByteArrayOutputStream b = new ByteArrayOutputStream();
        for (byte[] p : parts) b.writeBytes(p);
        return b.toByteArray();
    }

    /** One CF4 row: an attribute below its first version, at its natural location, in an unrelated class and in the entry's class. */
    record Row(String attr, int major, int minor, String where) {}

    static Raw.Attr payloadOf(Raw r, String a) {
        return switch (a) {
            case "ConstantValue" -> r.attr(a, Raw.u2s(r.integer(7)));
            case "Exceptions", "LineNumberTable", "LocalVariableTable", "InnerClasses", "LocalVariableTypeTable", "RuntimeVisibleAnnotations",
                    "RuntimeInvisibleAnnotations", "StackMapTable", "BootstrapMethods", "RuntimeVisibleTypeAnnotations",
                    "RuntimeInvisibleTypeAnnotations", "ModulePackages", "NestMembers", "Record", "PermittedSubclasses" -> r.attr(a, Raw.u2s(0));
            case "SourceFile" -> r.attr(a, Raw.u2s(r.utf("Bad.java")));
            case "Synthetic", "Deprecated" -> r.attr(a, new byte[0]);
            case "EnclosingMethod" -> r.attr(a, Raw.u2s(r.cls("p/Outer"), 0));
            case "Signature" -> r.attr(a, Raw.u2s(r.utf("I")));
            case "SourceDebugExtension" -> r.attr(a, Raw.bytes('x'));
            case "RuntimeVisibleParameterAnnotations", "RuntimeInvisibleParameterAnnotations", "MethodParameters" -> r.attr(a, u1(0));
            case "AnnotationDefault" -> r.attr(a, cat(u1('I'), Raw.u2s(r.integer(3))));
            case "Module" -> r.attr(a, Raw.u2s(r.module("m"), 0, 0, 0, 0, 0, 0, 0));
            case "ModuleMainClass" -> r.attr(a, Raw.u2s(r.cls("p/Entry")));
            case "NestHost" -> r.attr(a, Raw.u2s(r.cls("p/Host")));
            default -> throw new IllegalArgumentException(a);
        };
    }

    /** Places the attribute at its natural location of the class being written. */
    static void place(Raw r, String a, String where, boolean withF) {
        switch (where) {
            case "class" -> r.attributes.add(payloadOf(r, a));
            case "field" -> r.fields.add(new Raw.Member(0x19, r.utf("K"), r.utf("I"), List.of(payloadOf(r, a))));
            case "method" -> r.methods.add(new Raw.Member(0x0109, r.utf("n"), r.utf("()I"), List.of(payloadOf(r, a))));
            case "code" -> addM(r, a.equals("Code") ? List.of() : List.of(payloadOf(r, a)));
            default -> throw new IllegalArgumentException(where);
        }
    }

    static final List<Row> ROWS = List.of(
            new Row("ConstantValue", 45, 2, "field"), new Row("Code", 45, 2, "code"), new Row("Exceptions", 45, 2, "method"),
            new Row("SourceFile", 45, 2, "class"), new Row("LineNumberTable", 45, 2, "method"), new Row("LocalVariableTable", 45, 2, "method"),
            new Row("InnerClasses", 45, 2, "class"), new Row("Synthetic", 45, 2, "class"), new Row("Deprecated", 45, 2, "class"),
            new Row("EnclosingMethod", 48, 0, "class"), new Row("Signature", 48, 0, "field"), new Row("SourceDebugExtension", 48, 0, "class"),
            new Row("LocalVariableTypeTable", 48, 0, "code"), new Row("RuntimeVisibleAnnotations", 48, 0, "class"),
            new Row("RuntimeInvisibleAnnotations", 48, 0, "field"), new Row("RuntimeVisibleParameterAnnotations", 48, 0, "method"),
            new Row("RuntimeInvisibleParameterAnnotations", 48, 0, "method"), new Row("AnnotationDefault", 48, 0, "method"),
            new Row("StackMapTable", 49, 0, "code"), new Row("BootstrapMethods", 50, 0, "class"),
            new Row("RuntimeVisibleTypeAnnotations", 51, 0, "code"), new Row("RuntimeInvisibleTypeAnnotations", 51, 0, "class"),
            new Row("MethodParameters", 51, 0, "method"), new Row("Module", 52, 0, "class"), new Row("ModulePackages", 52, 0, "class"),
            new Row("ModuleMainClass", 52, 0, "class"), new Row("NestHost", 54, 0, "class"), new Row("NestMembers", 54, 0, "class"),
            new Row("Record", 59, 0, "class"), new Row("PermittedSubclasses", 60, 0, "class"));

    public static void main(String[] args) throws Exception {
        Path out = Path.of(args[0]);
        byte[] ovlA = Raw.bytes(0xc1, 0x81);             // 'A' in two bytes: overlong

        // ---- Q1 and Q4 ----
        add("q1a-dupfield-unrelated", "stop", "p.Bad", "CF2", E, files("p/Entry", entry(52, 0),
                "p/Bad", bad(52, 0, false, r -> { int n = r.utf("x"), d = r.utf("I"); r.fields.add(new Raw.Member(0x09, n, d, List.of())); r.fields.add(new Raw.Member(0x09, n, d, List.of())); })));
        add("q1b-overlong-unused-47", "stop", "p.Bad", "CF1", E, files("p/Entry", entry(47, 0), "p/Bad", bad(47, 0, false, r -> r.rawUtf(ovlA))));
        add("q1b-overlong-unused-52", "stop", "p.Bad", "CF1", E, files("p/Entry", entry(52, 0), "p/Bad", bad(52, 0, false, r -> r.rawUtf(ovlA))));
        add("q1c-smt49-in-code", "stop", "p.Bad", "CF4", E, files("p/Entry", entry(52, 0), "p/Bad", bad(49, 0, false, r -> addM(r, List.of(r.attr("StackMapTable", Raw.u2s(0)))))));
        add("q1d-dupfield-entry-class", "stop", "p.Bad", "CF2", B, files("p/Bad", bad(52, 0, true, r -> { int n = r.utf("x"), d = r.utf("I"); r.fields.add(new Raw.Member(0x09, n, d, List.of())); r.fields.add(new Raw.Member(0x09, n, d, List.of())); })));
        add("q4-wrong-entry", "stop", "p.Bad", "CF2", List.of("p.Entry#g()I"), files("p/Entry", entry(52, 0),
                "p/Bad", bad(52, 0, false, r -> { int n = r.utf("x"), d = r.utf("I"); r.fields.add(new Raw.Member(0x09, n, d, List.of())); r.fields.add(new Raw.Member(0x09, n, d, List.of())); })));
        add("q4-wrong-entry-in-bad-class", "stop", "p.Bad", "CF2", List.of("p.Bad#nosuch()I"), files(
                "p/Bad", bad(52, 0, true, r -> { int n = r.utf("x"), d = r.utf("I"); r.fields.add(new Raw.Member(0x09, n, d, List.of())); r.fields.add(new Raw.Member(0x09, n, d, List.of())); })));

        // ---- CF1: the plan's forms, unused, in an unrelated class at 52 ----
        Map<String, byte[]> cf1 = new LinkedHashMap<>();
        cf1.put("nul-one-byte", Raw.bytes(0x41, 0x00, 0x41));
        cf1.put("ascii-two-bytes", Raw.bytes(0xc1, 0x81));
        cf1.put("ascii-three-bytes", Raw.bytes(0xe0, 0x81, 0x81));
        cf1.put("two-byte-char-three-bytes", Raw.bytes(0xe0, 0x82, 0x80));          // U+0080 in three bytes
        cf1.put("supplementary-four-bytes-end", Raw.bytes(0x41, 0xf0, 0x9f, 0x98, 0x80));   // U+1F600 as standard UTF-8, last in the entry
        cf1.put("supplementary-four-bytes-alone", Raw.bytes(0xf0, 0x9f, 0x98, 0x80));
        cf1.put("supplementary-four-bytes-mid", Raw.bytes(0xf0, 0x9f, 0x98, 0x80, 0x41, 0x41));
        cf1.put("lone-continuation-end", Raw.bytes(0x41, 0x80));
        cf1.put("two-byte-lead-end", Raw.bytes(0x41, 0xc3));
        cf1.put("three-byte-lead-end", Raw.bytes(0x41, 0xe2, 0x82));
        cf1.put("f8-lead-mid", Raw.bytes(0xf8, 0x81, 0x81, 0x41));
        for (var e : cf1.entrySet()) {
            byte[] bytes = e.getValue();
            add("cf1-" + e.getKey(), "stop", "p.Bad", "CF1", E, files("p/Entry", entry(52, 0), "p/Bad", bad(52, 0, false, r -> r.rawUtf(bytes))));
        }
        // a field name ending in a four-byte sequence (a place the rule names)
        add("cf1-fieldname-four-bytes-end", "stop", "p.Bad", "CF1", E, files("p/Entry", entry(52, 0),
                "p/Bad", bad(52, 0, false, r -> r.fields.add(new Raw.Member(0x09, r.rawUtf(Raw.bytes(0x78, 0xf0, 0x9f, 0x98, 0x80)), r.utf("I"), List.of())))));

        // ---- CF1 in the entry's class (for the two CF1 patches) ----
        add("e1-overlong-unused-entry-52", "stop", "p.Bad", "CF1", B, files("p/Bad", bad(52, 0, true, r -> r.rawUtf(ovlA))));
        add("e1-overlong-unused-entry-47", "stop", "p.Bad", "CF1", B, files("p/Bad", bad(47, 0, true, r -> r.rawUtf(ovlA))));
        add("e1-overlong-attrname-entry-52", "stop", "p.Bad", "CF1", B, files("p/Bad", bad(52, 0, true,
                r -> r.attributes.add(new Raw.Attr(r.rawUtf(Raw.bytes(0x46, 0xc1, 0xaf, 0x6f)), new byte[0])))));  // "Foo" with an overlong 'o'
        add("e1-overlong-methodname-entry-52", "stop", "p.Bad", "CF1", B, files("p/Bad", bad(52, 0, true,
                r -> r.methods.add(new Raw.Member(0x09, r.rawUtf(Raw.bytes(0x67, 0xc1, 0xa8)), r.utf("()I"), List.of(r.attr("Code", Raw.code(1, 0, Raw.bytes(F_I), List.of()))))))));
        add("e1-overlong-methodname-entry-47", "stop", "p.Bad", "CF1", B, files("p/Bad", bad(47, 0, true,
                r -> r.methods.add(new Raw.Member(0x09, r.rawUtf(Raw.bytes(0x67, 0xc1, 0xa8)), r.utf("()I"), List.of(r.attr("Code", Raw.code(1, 0, Raw.bytes(F_I), List.of()))))))));

        // ---- CF2 ----
        add("cf2-method-twice-unrelated", "stop", "p.Bad", "CF2", E, files("p/Entry", entry(52, 0), "p/Bad", bad(52, 0, false, r -> { addM(r, List.of()); addM(r, List.of()); })));
        add("cf2-clinit-twice-unrelated", "stop", "p.Bad", "CF2", E, files("p/Entry", entry(52, 0), "p/Bad", bad(52, 0, false, r -> {
            for (int i = 0; i < 2; i++) r.methods.add(new Raw.Member(0x08, r.utf("<clinit>"), r.utf("()V"), List.of(r.attr("Code", Raw.code(0, 0, Raw.bytes(RET), List.of())))));
        })));
        add("cf2-static-and-instance-field", "stop", "p.Bad", "CF2", E, files("p/Entry", entry(52, 0), "p/Bad", bad(52, 0, false, r -> {
            r.fields.add(new Raw.Member(0x09, r.utf("x"), r.utf("I"), List.of())); r.fields.add(new Raw.Member(0x01, r.utf("x"), r.utf("I"), List.of()));
        })));
        add("cf2-entry-method-twice", "stop", "p.Bad", "CF2", B, files("p/Bad", bad(52, 0, true, r -> addF(r))));
        add("cf2-other-method-twice-entry-class", "stop", "p.Bad", "CF2", B, files("p/Bad", bad(52, 0, true, r -> { addM(r, List.of()); addM(r, List.of()); })));
        add("cf2-fieldname-newline", "stop", "p.Bad", "CF2", E, files("p/Entry", entry(52, 0), "p/Bad", bad(52, 0, false, r -> {
            int n = r.utf("a\nb"), d = r.utf("I"); r.fields.add(new Raw.Member(0x09, n, d, List.of())); r.fields.add(new Raw.Member(0x09, n, d, List.of()));
        })));
        add("cf2-fieldname-u2028", "stop", "p.Bad", "CF2", E, files("p/Entry", entry(52, 0), "p/Bad", bad(52, 0, false, r -> {
            int n = r.utf("a b"), d = r.utf("I"); r.fields.add(new Raw.Member(0x09, n, d, List.of())); r.fields.add(new Raw.Member(0x09, n, d, List.of()));
        })));
        add("v-cf2-two-descriptors", "verdict", "-", "-", E, files("p/Entry", entry(52, 0), "p/Bad", bad(52, 0, false, r -> {
            r.fields.add(new Raw.Member(0x09, r.utf("x"), r.utf("I"), List.of())); r.fields.add(new Raw.Member(0x09, r.utf("x"), r.utf("J"), List.of()));
        })));

        // ---- CF4: every row just below its first version, unrelated and as the entry's class ----
        for (Row row : ROWS) {
            add("cf4-" + row.attr() + "-" + row.major() + "." + row.minor() + "-unrelated", "stop", "p.Bad", "CF4", E,
                    files("p/Entry", entry(52, 0), "p/Bad", bad(row.major(), row.minor(), false, r -> place(r, row.attr(), row.where(), false))));
            add("cf4-" + row.attr() + "-" + row.major() + "." + row.minor() + "-entry", "stop", "p.Bad", "CF4", B,
                    files("p/Bad", bad(row.major(), row.minor(), !row.attr().equals("Code") || true, r -> place(r, row.attr(), row.where(), true))));
        }
        // the record component: PermittedSubclasses (61) in a Record component at 60
        add("cf4-component-permitted-60-unrelated", "stop", "p.Bad", "CF4", E, files("p/Entry", entry(52, 0), "p/Bad", bad(60, 0, false, r -> {
            Raw.Attr ps = r.attr("PermittedSubclasses", Raw.u2s(0));
            ByteArrayOutputStream b = new ByteArrayOutputStream();
            Raw.u2(b, 1); Raw.u2(b, r.utf("c")); Raw.u2(b, r.utf("I")); Raw.attributes(b, List.of(ps));
            r.attributes.add(r.attr("Record", b.toByteArray()));
        })));
        // NestHost / NestMembers at their first version (55): verdict fixtures, for lift-cf4-nesthost-threshold-56
        add("v-nesthost-55-unrelated", "verdict", "-", "-", E, files("p/Entry", entry(52, 0), "p/Bad", bad(55, 0, false, r -> place(r, "NestHost", "class", false))));
        add("v-nestmembers-55-entry", "verdict", "-", "-", B, files("p/Bad", bad(55, 0, true, r -> place(r, "NestMembers", "class", true))));
        add("v-nesthost-55-entry", "verdict", "-", "-", B, files("p/Bad", bad(55, 0, true, r -> place(r, "NestHost", "class", true))));
        // a class at 45.3 with Code (the row's first version): a verdict fixture
        add("v-code-45.3-entry", "verdict", "-", "-", B, files("p/Bad", bad(45, 3, true, r -> {})));
        // an internal failure in the run: a StackMapTable that ASM cannot expand (cut short), as an unrelated class
        add("x-internal-smt-cut", "stop", "p.Bad", "CF4", E, files("p/Entry", entry(52, 0), "p/Bad", bad(52, 0, false,
                r -> addM(r, List.of(r.attr("StackMapTable", Raw.u2s(1, 0xff00)))))));

        for (Case c : CASES) {
            Path d = out.resolve(c.name());
            Files.createDirectories(d.resolve("cp"));
            for (var f : c.files().entrySet()) {
                Path p = d.resolve("cp").resolve(f.getKey() + ".class");
                Files.createDirectories(p.getParent());
                Files.write(p, f.getValue());
            }
            Files.writeString(d.resolve("case.txt"), "kind=" + c.kind() + "\ncls=" + c.cls() + "\nrule=" + c.rule() + "\nentries=" + String.join(",", c.entries()) + "\n");
        }
        System.out.println("cases: " + CASES.size());
    }
}
