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
 * M6-G3 step 0, round 2 (reviewer): the class paths for Q9 to Q13 that round 1's G3Gen and G3Callee do not write, byte by byte with
 * Raw2 (a copy of review/M5-T1-f2's Raw). Same layout: <out>/<case>/cp and <out>/<case>/case.txt (kind, cls, rule, entries).
 * Groups: u-* (UD1: entries whose last character runs past the entry's end), i-* (forms inside the entry), s-* (standard entries),
 * w-* (UD1's cut in each place CF1 names), l-* (classes that do not link: SF0), p-* (placements of the broken class), x-* (names).
 */
public final class G3Gen2 {
    static final int[] F_I = {0x04, 0xac};          // iconst_1; ireturn

    record Case(String name, Map<String, byte[]> files, List<String> entries, String cls, String rule, String kind) {}

    static final List<Case> CASES = new ArrayList<>();

    static void add(String name, String kind, String cls, String rule, List<String> entries, Map<String, byte[]> files) {
        CASES.add(new Case(name, files, entries, cls, rule, kind));
    }

    static void addF(Raw2 r) {
        r.methods.add(new Raw2.Member(0x09, r.utf("f"), r.utf("()I"), List.of(r.attr("Code", Raw2.code(1, 0, Raw2.bytes(F_I), List.of())))));
    }

    static byte[] entry(int major) {
        Raw2 r = new Raw2();
        addF(r);
        return r.build(major, 0, 0x21, "p/Entry", "java/lang/Object");
    }

    static byte[] cls(String name, int major, String sup, boolean withF, Consumer<Raw2> body, String... itfs) {
        Raw2 r = new Raw2();
        if (withF) addF(r);
        body.accept(r);
        return r.build(major, 0, 0x21, name, sup, itfs);
    }

    static Map<String, byte[]> files(Object... kv) {
        Map<String, byte[]> m = new LinkedHashMap<>();
        for (int i = 0; i < kv.length; i += 2) m.put((String) kv[i], (byte[]) kv[i + 1]);
        return m;
    }

    static final List<String> E = List.of("p.Entry#f()I");
    static final List<String> B = List.of("p.Bad#f()I");

    static void dupField(Raw2 r) {
        int n = r.utf("x"), d = r.utf("I");
        r.fields.add(new Raw2.Member(0x09, n, d, List.of()));
        r.fields.add(new Raw2.Member(0x09, n, d, List.of()));
    }

    /** p/Entry#f()I calls p/Bad.g()I. */
    static byte[] caller() {
        Raw2 r = new Raw2();
        int mr = r.methodRef("p/Bad", "g", "()I");
        r.methods.add(new Raw2.Member(0x09, r.utf("f"), r.utf("()I"), List.of(r.attr("Code", Raw2.code(1, 0, Raw2.bytes(0xb8, mr >> 8, mr & 0xff, 0xac), List.of())))));
        return r.build(52, 0, 0x21, "p/Entry", "java/lang/Object");
    }

    static void addG(Raw2 r, int[] code) {
        r.methods.add(new Raw2.Member(0x09, r.utf("g"), r.utf("()I"), List.of(r.attr("Code", Raw2.code(1, 0, Raw2.bytes(code), List.of())))));
    }

    static byte[] badItf() {
        Raw2 r = new Raw2();
        dupField(r);
        return r.build(52, 0, 0x601, "p/BadI", "java/lang/Object");
    }

    public static void main(String[] args) throws Exception {
        Path out = Path.of(args[0]);

        // ---- UD1: the last character's bytes, by ASM's rule, run past the entry's end (unused, unrelated class at 52) ----
        Map<String, byte[]> cut = new LinkedHashMap<>();
        cut.put("c3-last", Raw2.bytes(0x41, 0xc3));
        cut.put("c0-alone", Raw2.bytes(0xc0));
        cut.put("e2-alone-last", Raw2.bytes(0x41, 0xe2));
        cut.put("e2-82-last", Raw2.bytes(0x41, 0xe2, 0x82));
        cut.put("e0-80-alone", Raw2.bytes(0xe0, 0x80));
        cut.put("80-last", Raw2.bytes(0x41, 0x80));
        cut.put("80-80-last", Raw2.bytes(0x41, 0x80, 0x80));
        cut.put("bf-alone", Raw2.bytes(0xbf));
        cut.put("f0-alone", Raw2.bytes(0xf0));
        cut.put("f0-9f-last", Raw2.bytes(0x41, 0xf0, 0x9f));
        cut.put("four-last", Raw2.bytes(0x41, 0xf0, 0x9f, 0x98, 0x80));
        cut.put("four-alone", Raw2.bytes(0xf0, 0x9f, 0x98, 0x80));
        cut.put("ff-last", Raw2.bytes(0x41, 0xff));
        cut.put("f8-81-last", Raw2.bytes(0x41, 0xf8, 0x81));
        cut.put("std-then-c3", Raw2.bytes(0xc3, 0xa9, 0xe2, 0x82, 0xac, 0xc3));    // é € then a cut lead
        cut.put("nul-then-e2", Raw2.bytes(0x00, 0xe2));                            // a NUL in one byte (non-standard) and a cut
        for (var e : cut.entrySet()) {
            byte[] b = e.getValue();
            add("u-" + e.getKey() + "-52", "stop", "p.Bad", "CF1", E, files("p/Entry", entry(52), "p/Bad", cls("p/Bad", 52, "java/lang/Object", false, r -> r.rawUtf(b))));
        }
        add("u-c3-last-47", "stop", "p.Bad", "CF1", E, files("p/Entry", entry(47), "p/Bad", cls("p/Bad", 47, "java/lang/Object", false, r -> r.rawUtf(Raw2.bytes(0x41, 0xc3)))));
        add("u-four-last-entry-52", "stop", "p.Bad", "CF1", B, files("p/Bad", cls("p/Bad", 52, "java/lang/Object", true, r -> r.rawUtf(Raw2.bytes(0x41, 0xf0, 0x9f, 0x98, 0x80)))));
        add("u-c3-last-entry-47", "stop", "p.Bad", "CF1", B, files("p/Bad", cls("p/Bad", 47, "java/lang/Object", true, r -> r.rawUtf(Raw2.bytes(0x41, 0xc3)))));
        add("u-c3-last-callee-52", "stop", "p.Bad", "CF1", E, files("p/Entry", caller(), "p/Bad", cls("p/Bad", 52, "java/lang/Object", false, r -> { addG(r, F_I); r.rawUtf(Raw2.bytes(0x41, 0xc3)); })));

        // ---- forms inside the entry (CF1 by today's comparison) and standard entries (no stop) ----
        add("i-four-then-two", "stop", "p.Bad", "CF1", E, files("p/Entry", entry(52), "p/Bad", cls("p/Bad", 52, "java/lang/Object", false, r -> r.rawUtf(Raw2.bytes(0xf0, 0x9f, 0x98, 0x80, 0x41, 0x41)))));
        add("i-f8-inside", "stop", "p.Bad", "CF1", E, files("p/Entry", entry(52), "p/Bad", cls("p/Bad", 52, "java/lang/Object", false, r -> r.rawUtf(Raw2.bytes(0xf8, 0x81, 0x81, 0x41)))));
        add("i-overlong-a", "stop", "p.Bad", "CF1", E, files("p/Entry", entry(52), "p/Bad", cls("p/Bad", 52, "java/lang/Object", false, r -> r.rawUtf(Raw2.bytes(0xc1, 0x81)))));
        add("i-nul-one-byte", "stop", "p.Bad", "CF1", E, files("p/Entry", entry(52), "p/Bad", cls("p/Bad", 52, "java/lang/Object", false, r -> r.rawUtf(Raw2.bytes(0x41, 0x00, 0x41)))));
        add("s-standard-mixed", "verdict", "-", "-", E, files("p/Entry", entry(52), "p/Bad", cls("p/Bad", 52, "java/lang/Object", false,
                r -> r.rawUtf(Raw2.bytes(0x41, 0xc0, 0x80, 0xc3, 0xa9, 0xe2, 0x82, 0xac, 0xed, 0xa0, 0xbd, 0xed, 0xb8, 0x80)))));   // A, U+0000, é, €, U+1F600 as surrogates
        add("s-empty", "verdict", "-", "-", E, files("p/Entry", entry(52), "p/Bad", cls("p/Bad", 52, "java/lang/Object", false, r -> r.rawUtf(new byte[0]))));

        // ---- UD1's cut in each place CF1 names (unrelated class at 52) ----
        byte[] cutX = Raw2.bytes(0x78, 0xc3);
        add("w-fieldname", "stop", "p.Bad", "CF1", E, files("p/Entry", entry(52), "p/Bad", cls("p/Bad", 52, "java/lang/Object", false,
                r -> r.fields.add(new Raw2.Member(0x09, r.rawUtf(cutX), r.utf("I"), List.of())))));
        add("w-methodname", "stop", "p.Bad", "CF1", E, files("p/Entry", entry(52), "p/Bad", cls("p/Bad", 52, "java/lang/Object", false,
                r -> r.methods.add(new Raw2.Member(0x09, r.rawUtf(cutX), r.utf("()I"), List.of(r.attr("Code", Raw2.code(1, 0, Raw2.bytes(F_I), List.of()))))))));
        add("w-descriptor", "stop", "p.Bad", "CF1", E, files("p/Entry", entry(52), "p/Bad", cls("p/Bad", 52, "java/lang/Object", false,
                r -> r.fields.add(new Raw2.Member(0x09, r.utf("x"), r.rawUtf(Raw2.bytes(0x49, 0xe2, 0x82)), List.of())))));
        add("w-attrname", "stop", "p.Bad", "CF1", E, files("p/Entry", entry(52), "p/Bad", cls("p/Bad", 52, "java/lang/Object", false,
                r -> r.attributes.add(new Raw2.Attr(r.rawUtf(Raw2.bytes(0x46, 0x6f, 0x6f, 0xf0, 0x9f, 0x98, 0x80)), new byte[0])))));
        add("w-string", "stop", "p.Bad", "CF1", E, files("p/Entry", entry(52), "p/Bad", cls("p/Bad", 52, "java/lang/Object", false,
                r -> r.string(r.rawUtf(cutX)))));
        add("w-signature", "stop", "p.Bad", "CF1", E, files("p/Entry", entry(52), "p/Bad", cls("p/Bad", 52, "java/lang/Object", false,
                r -> r.attributes.add(new Raw2.Attr(r.utf("Signature"), Raw2.u2s(r.rawUtf(Raw2.bytes(0x4c, 0x80))))))));
        {
            Raw2 r = new Raw2();
            int self = r.rawCls(Raw2.bytes(0x70, 0x2f, 0x42, 0x61, 0x64, 0xc3));     // "p/Bad" then a cut lead
            byte[] bad = r.buildSelf(52, 0, 0x21, self, "java/lang/Object");
            add("w-thisname", "stop", "p.Bad", "CF1", E, files("p/Entry", entry(52), "p/Bad", bad));
        }

        // ---- l-*: classes the JVM does not link, met by an accepted method (SF0); judged as a stop fixture of CF2 they mismatch ----
        add("l-verify-49", "stop", "p.Bad", "CF2", B, files("p/Bad", cls("p/Bad", 49, "java/lang/Object", true, r -> addG(r, new int[] {0x04, 0xb0}))));  // g: iconst_1; areturn
        add("l-verify-52", "stop", "p.Bad", "CF2", B, files("p/Bad", cls("p/Bad", 52, "java/lang/Object", true, r -> addG(r, new int[] {0x04, 0xb0}))));
        add("l-missing-super", "stop", "p.Bad", "CF2", B, files("p/Bad", cls("p/Bad", 52, "p/Missing", true, r -> {})));
        add("l-missing-itf", "stop", "p.Bad", "CF2", B, files("p/Bad", cls("p/Bad", 52, "java/lang/Object", true, r -> {}, "p/MissingI")));
        add("l-final-super", "stop", "p.Bad", "CF2", B, files("p/Bad", cls("p/Bad", 52, "p/Fin", true, r -> {}),
                "p/Fin", new Raw2().build(52, 0, 0x31, "p/Fin", "java/lang/Object")));
        add("l-itf-as-super", "stop", "p.Bad", "CF2", B, files("p/Bad", cls("p/Bad", 52, "p/I", true, r -> {}),
                "p/I", new Raw2().build(52, 0, 0x601, "p/I", "java/lang/Object")));
        add("l-circular", "stop", "p.Bad", "CF2", B, files("p/Bad", cls("p/Bad", 52, "p/Bad2", true, r -> {}), "p/Bad2", cls("p/Bad2", 52, "p/Bad", false, r -> {})));
        add("l-callee-verify", "stop", "p.Bad", "CF2", E, files("p/Entry", caller(), "p/Bad", cls("p/Bad", 49, "java/lang/Object", false, r -> { addG(r, F_I);
                r.methods.add(new Raw2.Member(0x09, r.utf("h"), r.utf("()I"), List.of(r.attr("Code", Raw2.code(1, 0, Raw2.bytes(0x04, 0xb0), List.of()))))); })));
        add("l-verify-49-verdict", "verdict", "-", "-", B, files("p/Bad", cls("p/Bad", 49, "java/lang/Object", true, r -> addG(r, new int[] {0x04, 0xb0}))));

        // ---- p-*: placements of the broken class (control: the stop) ----
        add("p-super-cf2", "stop", "p.Bad", "CF2", E, files("p/Entry", cls("p/Entry", 52, "p/Bad", true, r -> {}), "p/Bad", cls("p/Bad", 52, "java/lang/Object", false, G3Gen2::dupField)));
        add("p-itf-cf2", "stop", "p.BadI", "CF2", E, files("p/Entry", cls("p/Entry", 52, "java/lang/Object", true, r -> {}, "p/BadI"),
                "p/BadI", badItf()));
        add("p-callee-cf2", "stop", "p.Bad", "CF2", E, files("p/Entry", caller(), "p/Bad", cls("p/Bad", 52, "java/lang/Object", false, r -> { addG(r, F_I); dupField(r); })));

        // ---- x-*: names a .rawclass block may take by RW3 (a binary name in internal form) ----
        add("x-module-info-cf2", "stop", "module-info", "CF2", E, files("p/Entry", entry(52), "module-info", cls("module-info", 52, "java/lang/Object", false, G3Gen2::dupField)));
        add("x-p-module-info-cf2", "stop", "p.module-info", "CF2", E, files("p/Entry", entry(52), "p/module-info", cls("p/module-info", 52, "java/lang/Object", false, G3Gen2::dupField)));
        {
            Raw2 r = new Raw2();
            ByteArrayOutputStream m = new ByteArrayOutputStream();
            int mod = r.module("m");
            Raw2.u2(m, mod); Raw2.u2(m, 0); Raw2.u2(m, 0);                       // module_name_index, flags, version
            Raw2.u2(m, 0); Raw2.u2(m, 0); Raw2.u2(m, 0); Raw2.u2(m, 0); Raw2.u2(m, 0);   // requires, exports, opens, uses, provides
            r.attributes.add(r.attr("Module", m.toByteArray()));
            r.attributes.add(r.attr("NestHost", Raw2.u2s(r.cls("p/Entry"))));
            int self = r.cls("module-info");
            add("x-module-descriptor-53-cf4", "stop", "module-info", "CF4", E, files("p/Entry", entry(52), "module-info", r.buildSelf(53, 0, 0x8000, self, null)));
        }
        add("x-jdk-name-cf2", "stop", "javax.swing.JButton", "CF2", E, files("p/Entry", entry(52), "javax/swing/JButton", cls("javax/swing/JButton", 52, "java/lang/Object", false, G3Gen2::dupField)));
        add("x-java-prefix-cf2", "stop", "java.lang.Bad", "CF2", E, files("p/Entry", entry(52), "java/lang/Bad", cls("java/lang/Bad", 52, "java/lang/Object", false, G3Gen2::dupField)));
        add("x-meta-inf-cf2", "stop", "META-INF.versions.9.p.Bad", "CF2", E, files("p/Entry", entry(52), "META-INF/versions/9/p/Bad",
                cls("META-INF/versions/9/p/Bad", 52, "java/lang/Object", false, G3Gen2::dupField)));
        add("x-dollar-cf2", "stop", "p.Bad$In", "CF2", List.of("p.Bad$In#f()I"), files("p/Bad$In", cls("p/Bad$In", 52, "java/lang/Object", true, G3Gen2::dupField)));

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
