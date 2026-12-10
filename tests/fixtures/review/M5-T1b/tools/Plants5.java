package review;

import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import javax.tools.JavaCompiler;
import javax.tools.ToolProvider;

/**
 * The power of the set (run.sh --deep): each plant is one fault put into a copy of one product source file (frontend/ir, frontend/own),
 * compiled against the install's lib and put before it on the class path of a child JVM that runs Review5 without the CLI part
 * (--plant). A plant is caught when that run prints a FAIL line that the run with no plant does not print. A plant whose text is no
 * longer in the source (the code moved) is a FAIL of its own, so that a plant never passes by not being applied.
 * Usage: {@code Plants5 <repo root> <tools classes> <scratch dir>}.
 */
public final class Plants5 {
    private Plants5() {}

    record Plant(String name, String file, List<String[]> edits) {}

    static final String IR = "frontend/ir/src/main/java/achates/ir/";
    static final String OWN = "frontend/own/src/main/java/achates/own/";

    static Plant p(String name, String file, String... oldNew) {
        List<String[]> e = new ArrayList<>();
        for (int i = 0; i < oldNew.length; i += 2) {
            e.add(new String[] {oldNew[i], oldNew[i + 1]});
        }
        return new Plant(name, file, e);
    }

    static final List<Plant> PLANTS = List.of(
            p("V-CST-1 order of UTF-16 units, not UTF-8 bytes", IR + "ConstantValidation.java",
                    "int c = IrValidator.compareUtf8(a.className(), b.className());", "int c = a.className().compareTo(b.className());"),
            p("V-CST-1 no check that every record is read", IR + "ConstantValidation.java",
                    "if (!reads.contains(e.getKey())) {", "if (false) {"),
            p("V-CST-2 the range of C is S's", IR + "ConstantValidation.java", "case C -> Character.MAX_VALUE;", "case C -> Short.MAX_VALUE;"),
            p("V-CST-3 no postorder check (uniqueness kept)", IR + "ConstantValidation.java", "if (seen[id] || id != expected--) {", "if (seen[id] || expected-- < 0) {"),
            p("V-CST-4 counted per field, not per declaring class", IR + "ConstantValidation.java",
                    "counts.merge(key.className(), count, BigInteger::add);", "counts.merge(key.className() + \"#\" + key.name() + \":\" + key.type().descriptor(), count, BigInteger::add);"),
            p("V-CST-4 rows not counted", IR + "ConstantValidation.java",
                    "count = count.add(BigInteger.valueOf(elements.items().size()));", "if (!(t instanceof Ir.ArrayType at0 && at0.element().isArray())) { count = count.add(BigInteger.valueOf(elements.items().size())); }"),
            p("V-STATIC-1 a static read anywhere", IR + "IrValidator.java", "if (!read) { err(\"V-STATIC-1\"", "if (false) { err(\"V-STATIC-1\""),
            p("3.1 a narrow static's access type is its own", IR + "Ir.java",
                    "return type instanceof Prim ? (type == Type.J ? Type.J : Type.I) : type;", "return type;"),
            // M6-T1e reviewer step: since KN4's write rule a store through S(F) reports in the one function write(q) (the call keeps its own line)
            p("statics: no STATIC_ARRAY_WRITE for a store through S(F)", OWN + "MethodAnalysis.java",
                    "        if (slot.argument().root().frozen()) rep(\"STATIC_ARRAY_WRITE\", line);\n", ""),
            // M6-T1e reviewer step: since KN4's write rule the call's write(q) of a static-rooted argument reports too, so the plant takes both
            p("statics: no STATIC_ARRAY_WRITE at a call that writes a static-rooted argument", OWN + "MethodAnalysis.java",
                    "if (summary.writes(arg.getKey())) { rep(\"STATIC_ARRAY_WRITE\", line); }", "",
                    "                out = write(out, effect, line);\n", "                out = effect.argument().root().frozen() ? out.invalidate(effect::covers) : write(out, effect, line);\n"),
            p("statics: no ALIAS_ARGS for a callee closure that reads a reference static", OWN + "MethodAnalysis.java",
                    "if (summary.staticReads().stream().anyMatch(key -> key.type().isArray())) { rep(\"ALIAS_ARGS\", line); }", ""),
            p("statics: ALIAS_ARGS for a scalar static read too", OWN + "MethodAnalysis.java",
                    "anyMatch(key -> key.type().isArray())", "anyMatch(key -> true)"),
            p("statics: a static-rooted result is no ALIAS_RETURN", OWN + "MethodAnalysis.java",
                    "(b.path().root().parameter() || b.path().root().frozen())", "b.path().root().parameter()"),
            p("statics: a table stored into a row is a fresh move (M4's test)", OWN + "MethodAnalysis.java",   // M6-T1e reviewer step: the branch's text of the test
                    "        if (!p.root().allocation() || !p.parts().isEmpty()) {", "        if (p.root().parameter() || !p.parts().isEmpty()) {"),
            p("statics: a table stored into a field is a fresh move (M4's test)", OWN + "MethodAnalysis.java",   // M6-T1e reviewer step: the branch's text of the test
                    // M12-S3a: from the line's start: untypedStore (f76607823) has the same test eight columns deeper, and the plant is the typed store's
                    "\n        } else if (p.root().allocation() && p.parts().isEmpty()) {", "\n        } else if (!p.root().parameter() && p.parts().isEmpty()) {"),
            p("statics: a table read binds an allocation root A(0)", OWN + "MethodAnalysis.java",
                    "Binding.ref(new Path(Root.frozen(s.key()), List.of()))", "Binding.ref(new Path(new Root(false, 0), List.of()))"),
            p("extracted_constants: callees' reads not propagated", OWN + "CallGraph.java",
                    "changed |= out.get(id).addAll(out.getOrDefault(callee, Set.of()));", "changed |= false;"),
            p("extracted_constants: the method's own reads only", OWN + "OwnChecker.java",
                    // the line since M5-T2c (8617a7ff): the entry is built as `base` and the externals are added after; one paren fewer
                    "closedWorld.contains(l.id()), !staticReads.get(l.id()).isEmpty());", "closedWorld.contains(l.id()), !scans.get(l.id()).staticReads.isEmpty());"),
            p("extracted_constants: no read is scanned", OWN + "Scan.java", "staticReads.add(s.key());", ""),
            // round 2: the repair of F1, undone, and overdone
            p("F1 undone: V-USE-2 reads a static place's name as a local", IR + "IrValidator.java",
                    "} else if (o.members().get(\"place\") instanceof Obj pl && pl.members().get(\"k\") instanceof Str pk && pk.value().equals(\"local\")) {",
                    "} else if (o.members().get(\"place\") instanceof Obj pl) {"),
            p("F1 overdone: V-USE-2 sees no load whose place is a local", IR + "IrValidator.java",
                    "} else if (o.members().get(\"place\") instanceof Obj pl && pl.members().get(\"k\") instanceof Str pk && pk.value().equals(\"local\")) {",
                    "} else if (o.members().get(\"place\") instanceof Obj pl && pl.members().get(\"k\") instanceof Str pk && pk.value().equals(\"no kind\")) {"));

    public static void main(String[] args) throws Exception {
        Path root = Path.of(args[0]).toAbsolutePath(), cls = Path.of(args[1]).toAbsolutePath(), tmp = Path.of(args[2]).toAbsolutePath();
        String lib = root.resolve("frontend/cli/build/install/achates/lib").toString() + "/*";
        Set<String> base = new LinkedHashSet<>(fails(run(cls.toString() + ":" + lib, root, tmp.resolve("base"))));
        System.out.println("     the run with no plant prints " + base.size() + " FAIL line(s)");
        JavaCompiler javac = ToolProvider.getSystemJavaCompiler();
        // the compiler API does not expand a class path wildcard (the launcher does): the jars one by one
        String jars;
        try (var s = Files.list(root.resolve("frontend/cli/build/install/achates/lib"))) {
            jars = String.join(java.io.File.pathSeparator, s.filter(f -> f.toString().endsWith(".jar")).sorted().map(Path::toString).toList());
        }
        int caught = 0, n = 0;
        for (Plant pl : PLANTS) {
            Path dir = tmp.resolve("plant" + n++);
            String text = Files.readString(root.resolve(pl.file()), StandardCharsets.UTF_8);
            String stale = null;
            for (String[] e : pl.edits()) {
                int at = text.indexOf(e[0]);
                if (at < 0 || text.indexOf(e[0], at + 1) >= 0) {
                    stale = e[0];
                    break;
                }
                text = text.replace(e[0], e[1]);
            }
            if (stale != null) {
                System.out.println("FAIL plant " + pl.name() + ": its text is not once in " + pl.file() + " (the code moved; bring the plant to it): " + stale);
                continue;
            }
            Path src = dir.resolve("src").resolve(pl.file().substring(pl.file().indexOf("achates/")));
            Files.createDirectories(src.getParent());
            Files.writeString(src, text, StandardCharsets.UTF_8);
            Files.createDirectories(dir.resolve("cls"));
            int rc = javac.run(null, null, System.err, "-nowarn", "-proc:none", "-cp", jars, "-d", dir.resolve("cls").toString(), src.toString());
            if (rc != 0) {
                System.out.println("FAIL plant " + pl.name() + ": the planted copy does not compile");
                continue;
            }
            List<String> got = fails(run(dir.resolve("cls") + ":" + cls + ":" + lib, root, dir));
            List<String> fresh = got.stream().filter(x -> !base.contains(x)).toList();
            if (fresh.isEmpty()) {
                System.out.println("FAIL plant " + pl.name() + ": not caught (the run prints no new FAIL line)");
            } else {
                caught++;
                System.out.println("     plant " + pl.name() + ": caught, " + fresh.size() + " new FAIL line(s), first: " + cut(fresh.get(0)));
            }
        }
        System.out.println((caught == PLANTS.size() ? "ok   " : "FAIL ") + caught + " of " + PLANTS.size() + " plants caught");
    }

    static String cut(String s) {
        return s.length() > 160 ? s.substring(0, 160) + "..." : s;
    }

    static List<String> fails(String out) {
        return out.lines().filter(l -> l.startsWith("FAIL ")).toList();
    }

    static String run(String cp, Path root, Path dir) throws Exception {
        Files.createDirectories(dir);
        ProcessBuilder pb = new ProcessBuilder("java", "-XX:ActiveProcessorCount=1", "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC", "-XX:-UsePerfData", "-Xmx1000m",
                "-cp", cp, "review.Review5", root.toString(), dir.resolve("cli").toString(), "--plant");
        pb.redirectErrorStream(true);
        pb.environment().remove("JAVA_TOOL_OPTIONS");
        Process p = pb.start();
        p.getOutputStream().close();
        String out = new String(p.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        p.waitFor();
        return out;
    }
}
