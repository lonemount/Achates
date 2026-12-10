package achates.lift;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.stream.Stream;

/**
 * SCRATCH, M3-T1a: runs every example of docs/ir-spec.md marked {@code example-m3} through the pipeline: the document that the kit
 * writes for the printed source must be the printed document, byte for byte; it must be valid (sections 10, 10a, 10b); and the
 * interpreter of section 4 must agree with the JVM on every lifted method. {@code SpecCheck3 <spec> [<kotlin lib dir>]}: the lib
 * dir is the lib/ of an installed CLI (kotlin-compiler-embeddable, kotlin-stdlib), needed for {@code m3-kotlin}.
 */
final class SpecCheck3 {
    static Path compileKotlin(Path source, String lib, List<String> classes) throws Exception {
        Path out = Files.createTempDirectory("m3kt");
        StringBuilder cp = new StringBuilder();
        try (Stream<Path> s = Files.list(Path.of(lib))) {
            for (Path p : s.toList()) {
                cp.append(p).append(':');
            }
        }
        Process pr = new ProcessBuilder("java", "-cp", cp.toString(), "org.jetbrains.kotlin.cli.jvm.K2JVMCompiler", "-no-stdlib", "-cp", lib + "/kotlin-stdlib-2.4.20.jar",
                "-d", out.toString(), source.toString()).inheritIO().start();
        if (pr.waitFor() != 0) {
            throw new IllegalStateException("kotlinc failed");
        }
        try (Stream<Path> w = Files.walk(out)) {
            for (Path p : w.filter(x -> x.toString().endsWith(".class")).toList()) {
                String rel = out.relativize(p).toString();
                classes.add(rel.substring(0, rel.length() - 6).replace('/', '.'));
            }
        }
        java.util.Collections.sort(classes);
        return out;
    }

    public static void main(String[] args) throws Exception {
        List<String> lines = Files.readAllLines(Path.of(args[0]));
        Map<String, String> sources = SpecCheck.blocks(lines, "<!-- source-m3: ", "java");
        Map<String, String> examples = SpecCheck.blocks(lines, "<!-- example-m3: valid/", "json");
        String lib = args.length > 1 ? args[1] : System.getenv("KOTLIN_LIB");
        int bad = 0;
        for (var e : examples.entrySet()) {
            String name = e.getKey();
            String src = sources.get(name);
            if (src == null) {
                System.out.println("NO SOURCE " + name);
                bad++;
                continue;
            }
            Path dir;
            List<String> classes = new ArrayList<>();
            String compiler;
            if (name.equals("m3-kotlin")) {
                if (lib == null) {
                    System.out.println("skipped  " + name + " (no Kotlin lib dir given)");
                    continue;
                }
                Path kt = Files.createTempDirectory("m3ktsrc").resolve("A.kt");
                Files.writeString(kt, src);
                dir = compileKotlin(kt, lib, classes);
                compiler = "kotlinc";
            } else {
                dir = Proto.compile("p.A", src);
                classes.add("p.A");
                compiler = "javac";
            }
            Proto.Run run = Proto.pipeline(dir, classes, compiler, null);
            String got = Json.write(run.doc);
            List<String> errs = Proto.check(run.doc, false);
            Harness.Result c = Harness.compare(dir, classes, run.doc, run.lifted, 11, 300);
            boolean same = got.equals(e.getValue());
            System.out.println((same ? "same     " : "DIFFERS  ") + name + "  valid=" + errs.isEmpty() + " lifted=" + run.lifted.size() + " nesting=" + Json.nesting(run.doc) + " " + c.summary());
            errs.stream().limit(3).forEach(x -> System.out.println("   " + x));
            c.problems.forEach(x -> System.out.println("   " + x));
            if (!same) {
                Files.writeString(Path.of("/tmp/m3-got-" + name + ".json"), got);
                Files.writeString(Path.of("/tmp/m3-want-" + name + ".json"), e.getValue());
            }
            if (!same || !errs.isEmpty() || c.mismatches > 0) {
                bad++;
            }
        }
        System.out.println(bad == 0 ? "ALL OK" : bad + " not ok");
    }
}
