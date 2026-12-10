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
 * M6-G3 step 0, round 3 (reviewer): the class paths for Q18 and Q19 that rounds 1 and 2 do not write, byte by byte with round 2's Raw2.
 * Same layout as G3Gen and G3Gen2: <out>/<case>/cp and <out>/<case>/case.txt (kind, cls, rule, entries).
 * Groups:
 *   m-* (Q18): ModulePackages with package_count 0, and ModuleMainClass naming a CONSTANT_Class, in an ordinary class (no ACC_MODULE),
 *       at 52.0 and 53.0, in an unrelated class, in the entry's class and in a class the entry calls;
 *   e-* (Q19): SF1's entry rule for a .rawclass entry method: abstract or native with a Code, no Code, two Codes, code_length 0 and
 *       65,536 (refused), code_length 1 and 65,535 (admitted), and a CF2 method twice of which one copy has no Code.
 */
public final class G3Gen3 {
    static final int[] F_I = {0x04, 0xac};          // iconst_1; ireturn

    record Case(String name, Map<String, byte[]> files, List<String> entries, String cls, String rule, String kind) {}

    static final List<Case> CASES = new ArrayList<>();

    static void add(String name, String kind, String cls, String rule, List<String> entries, Map<String, byte[]> files) {
        CASES.add(new Case(name, files, entries, cls, rule, kind));
    }

    static Raw2.Attr code(Raw2 r, int[] code) {
        return r.attr("Code", Raw2.code(1, 0, Raw2.bytes(code), List.of()));
    }

    static void addF(Raw2 r) {
        r.methods.add(new Raw2.Member(0x09, r.utf("f"), r.utf("()I"), List.of(code(r, F_I))));
    }

    static void addG(Raw2 r) {
        r.methods.add(new Raw2.Member(0x09, r.utf("g"), r.utf("()I"), List.of(code(r, F_I))));
    }

    static byte[] entry(int major) {
        Raw2 r = new Raw2();
        addF(r);
        return r.build(major, 0, 0x21, "p/Entry", "java/lang/Object");
    }

    /** p/Entry#f()I calls p/Bad.g()I. */
    static byte[] caller(int major) {
        Raw2 r = new Raw2();
        int mr = r.methodRef("p/Bad", "g", "()I");
        r.methods.add(new Raw2.Member(0x09, r.utf("f"), r.utf("()I"), List.of(r.attr("Code", Raw2.code(1, 0, Raw2.bytes(0xb8, mr >> 8, mr & 0xff, 0xac), List.of())))));
        return r.build(major, 0, 0x21, "p/Entry", "java/lang/Object");
    }

    static byte[] cls(String name, int major, int minor, Consumer<Raw2> body) {
        Raw2 r = new Raw2();
        body.accept(r);
        return r.build(major, minor, 0x21, name, "java/lang/Object");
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

    public static void main(String[] args) throws Exception {
        Path out = Path.of(args[0]);

        // ---- m-*: Q18, the 53.0 row's two attributes that name no CONSTANT_Module or CONSTANT_Package, in an ordinary class ----
        Map<String, Consumer<Raw2>> attrs = new LinkedHashMap<>();
        attrs.put("ModulePackages0", r -> r.attributes.add(r.attr("ModulePackages", Raw2.u2s(0))));
        attrs.put("ModuleMainClass", r -> r.attributes.add(r.attr("ModuleMainClass", Raw2.u2s(r.cls("p/Entry")))));
        attrs.put("ModuleMainClassSelf", r -> r.attributes.add(r.attr("ModuleMainClass", Raw2.u2s(r.cls("p/Bad")))));
        for (var a : attrs.entrySet()) {
            for (int major : new int[] {52, 53}) {
                String kind = major < 53 ? "stop" : "verdict";
                String rule = major < 53 ? "CF4" : "-";
                String cls = major < 53 ? "p.Bad" : "-";
                Consumer<Raw2> body = a.getValue();
                add("m-" + a.getKey() + "-" + major + "-unrelated", kind, cls, rule, E,
                        files("p/Entry", entry(52), "p/Bad", cls("p/Bad", major, 0, body)));
                add("m-" + a.getKey() + "-" + major + "-entry", kind, cls, rule, B,
                        files("p/Bad", cls("p/Bad", major, 0, r -> { addF(r); body.accept(r); })));
                add("m-" + a.getKey() + "-" + major + "-callee", kind, cls, rule, E,
                        files("p/Entry", caller(52), "p/Bad", cls("p/Bad", major, 0, r -> { addG(r); body.accept(r); })));
            }
        }

        // ---- e-*: Q19, SF1's entry rule on a .rawclass entry method (the entry's class breaks CF2 by a field twice) ----
        add("e-abstract-code", "stop", "p.Bad", "CF2", B, files("p/Bad", cls("p/Bad", 52, 0, r -> { dupField(r);
                r.methods.add(new Raw2.Member(0x0401, r.utf("f"), r.utf("()I"), List.of(code(r, F_I)))); })));
        add("e-native-code", "stop", "p.Bad", "CF2", B, files("p/Bad", cls("p/Bad", 52, 0, r -> { dupField(r);
                r.methods.add(new Raw2.Member(0x0109, r.utf("f"), r.utf("()I"), List.of(code(r, F_I)))); })));
        add("e-no-code", "stop", "p.Bad", "CF2", B, files("p/Bad", cls("p/Bad", 52, 0, r -> { dupField(r);
                r.methods.add(new Raw2.Member(0x0009, r.utf("f"), r.utf("()I"), List.of())); })));
        add("e-two-code", "stop", "p.Bad", "CF2", B, files("p/Bad", cls("p/Bad", 52, 0, r -> { dupField(r);
                r.methods.add(new Raw2.Member(0x0009, r.utf("f"), r.utf("()I"), List.of(code(r, F_I), code(r, F_I)))); })));
        add("e-code-length-0", "stop", "p.Bad", "CF2", B, files("p/Bad", cls("p/Bad", 52, 0, r -> { dupField(r);
                r.methods.add(new Raw2.Member(0x0009, r.utf("f"), r.utf("()I"), List.of(code(r, new int[0])))); })));
        int[] big = new int[65536];
        java.util.Arrays.fill(big, 0x00);
        big[65534] = 0x04; big[65535] = 0xac;
        add("e-code-length-65536", "stop", "p.Bad", "CF2", B, files("p/Bad", cls("p/Bad", 52, 0, r -> { dupField(r);
                r.methods.add(new Raw2.Member(0x0009, r.utf("f"), r.utf("()I"), List.of(code(r, big)))); })));
        int[] max = java.util.Arrays.copyOfRange(big, 1, 65536);
        add("e-code-length-65535", "stop", "p.Bad", "CF2", B, files("p/Bad", cls("p/Bad", 52, 0, r -> { dupField(r);
                r.methods.add(new Raw2.Member(0x0009, r.utf("f"), r.utf("()I"), List.of(code(r, max)))); })));
        add("e-code-length-1", "stop", "p.Bad", "CF2", List.of("p.Bad#v()V"), files("p/Bad", cls("p/Bad", 52, 0, r -> { dupField(r);
                r.methods.add(new Raw2.Member(0x0009, r.utf("v"), r.utf("()V"), List.of(code(r, new int[] {0xb1})))); })));
        // CF2 on the entry method itself: f()I twice, the first copy abstract with no Code, the second with code (the plan's
        // "a method twice, also with flags that differ ... abstract"), and the reverse order
        add("e-dup-entry-abstract-first", "stop", "p.Bad", "CF2", B, files("p/Bad", cls("p/Bad", 52, 0, r -> {
                r.methods.add(new Raw2.Member(0x0401, r.utf("f"), r.utf("()I"), List.of()));
                r.methods.add(new Raw2.Member(0x0009, r.utf("f"), r.utf("()I"), List.of(code(r, F_I)))); })));
        add("e-dup-entry-abstract-last", "stop", "p.Bad", "CF2", B, files("p/Bad", cls("p/Bad", 52, 0, r -> {
                r.methods.add(new Raw2.Member(0x0009, r.utf("f"), r.utf("()I"), List.of(code(r, F_I))));
                r.methods.add(new Raw2.Member(0x0401, r.utf("f"), r.utf("()I"), List.of())); })));
        // CF1 on the entry method's own Code attribute name: an overlong "Code" (C0 80 never appears in "Code"; use an overlong 'C')
        add("e-code-name-overlong", "stop", "p.Bad", "CF1", B, files("p/Bad", cls("p/Bad", 52, 0, r -> {
                int n = r.rawUtf(Raw2.bytes(0xc1, 0x83, 0x6f, 0x64, 0x65));
                r.methods.add(new Raw2.Member(0x0009, r.utf("f"), r.utf("()I"), List.of(new Raw2.Attr(n, Raw2.code(1, 0, Raw2.bytes(F_I), List.of()))))); })));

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
