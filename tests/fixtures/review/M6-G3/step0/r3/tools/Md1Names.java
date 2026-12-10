package review;

import java.io.ByteArrayOutputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * M6-G3 step 0, round 3, Q17 (reviewer): unit directories whose file names stand at the edge of MD1 and of ClassPath.classes' test,
 * each with a good p/Entry.class beside it. The class under the edge name breaks CF2 (a field twice) unless the name says "legal" or
 * "descriptor". Usage: Md1Names <out>; prints one directory per line.
 */
public final class Md1Names {
    static byte[] dup(String name) {
        Raw2 r = new Raw2();
        int n = r.utf("x"), d = r.utf("I");
        r.fields.add(new Raw2.Member(0x09, n, d, List.of()));
        r.fields.add(new Raw2.Member(0x09, n, d, List.of()));
        return r.build(52, 0, 0x21, name, "java/lang/Object");
    }

    static byte[] legal(String name, int major) {
        return new Raw2().build(major, 0, 0x21, name, "java/lang/Object");
    }

    static byte[] descriptor() {
        Raw2 r = new Raw2();
        ByteArrayOutputStream m = new ByteArrayOutputStream();
        int mod = r.module("m");
        Raw2.u2(m, mod); Raw2.u2(m, 0); Raw2.u2(m, 0);
        Raw2.u2(m, 0); Raw2.u2(m, 0); Raw2.u2(m, 0); Raw2.u2(m, 0); Raw2.u2(m, 0);
        r.attributes.add(r.attr("Module", m.toByteArray()));
        int self = r.cls("module-info");
        return r.buildSelf(53, 0, 0x8000, self, null);
    }

    static byte[] entry() {
        Raw2 r = new Raw2();
        r.methods.add(new Raw2.Member(0x09, r.utf("f"), r.utf("()I"), List.of(r.attr("Code", Raw2.code(1, 0, Raw2.bytes(0x04, 0xac), List.of())))));
        return r.build(52, 0, 0x21, "p/Entry", "java/lang/Object");
    }

    public static void main(String[] args) throws Exception {
        Path out = Path.of(args[0]);
        Map<String, Map<String, byte[]>> dirs = new LinkedHashMap<>();
        dirs.put("n-module-info", Map.of("module-info.class", dup("module-info")));
        dirs.put("n-p-module-info", Map.of("p/module-info.class", dup("p/module-info")));
        dirs.put("n-p-x.module-info-alone", Map.of("p/x.module-info.class", dup("p/x.module-info")));
        dirs.put("n-p-x.module-info-with-p-x-module-info-legal", Map.of("p/x.module-info.class", dup("p/x.module-info"), "p/x/module-info.class", legal("p/x/module-info", 52)));
        dirs.put("n-top-x.module-info", Map.of("x.module-info.class", dup("x.module-info")));
        dirs.put("n-top-a.b.module-info", Map.of("a.b.module-info.class", dup("a.b.module-info")));
        dirs.put("n-top-dot-module-info", Map.of(".module-info.class", dup(".module-info")));
        dirs.put("n-p-dot-module-info", Map.of("p/.module-info.class", dup("p/.module-info")));
        dirs.put("n-Module-info-case", Map.of("Module-info.class", dup("Module-info")));
        dirs.put("n-module-info-dollar", Map.of("module-info$1.class", dup("module-info$1")));
        dirs.put("n-module_info", Map.of("module_info.class", dup("module_info")));
        dirs.put("n-module-info.class.class", Map.of("module-info.class.class", dup("module-info.class")));
        dirs.put("n-xmodule-info", Map.of("xmodule-info.class", dup("xmodule-info")));
        dirs.put("n-module-info-dir", Map.of("p/module-info/A.class", dup("p/module-info/A")));
        dirs.put("n-module-info.class-dir", Map.of("module-info.class/A.class", dup("module-info.class/A")));
        dirs.put("n-module-info-hyphen-u2010", Map.of("module‐info.class", dup("module‐info")));
        dirs.put("n-module-info-space", Map.of("module-info .class", dup("module-info ")));
        dirs.put("n-module-info-upper-suffix", Map.of("module-info.CLASS", dup("module-info")));
        dirs.put("n-module-info-legal-52", Map.of("module-info.class", legal("module-info", 52)));
        dirs.put("n-module-info-descriptor", Map.of("module-info.class", descriptor()));
        dirs.put("n-meta-inf-versions-module-info", Map.of("META-INF/versions/9/module-info.class", descriptor()));
        for (var d : dirs.entrySet()) {
            Path dir = out.resolve(d.getKey());
            Files.createDirectories(dir.resolve("p"));
            Files.write(dir.resolve("p/Entry.class"), entry());
            for (var f : d.getValue().entrySet()) {
                Path p = dir.resolve(f.getKey());
                Files.createDirectories(p.getParent());
                Files.write(p, f.getValue());
            }
            System.out.println(dir);
        }
        // a link named module-info.class to a broken class elsewhere in the directory
        Path link = out.resolve("n-p-module-info-symlink");
        Files.createDirectories(link.resolve("p"));
        Files.createDirectories(link.resolve("q"));
        Files.write(link.resolve("p/Entry.class"), entry());
        Files.write(link.resolve("q/A.class"), dup("q/A"));
        Files.createSymbolicLink(link.resolve("p/module-info.class"), Path.of("../q/A.class"));
        System.out.println(link);
    }
}
