package achates.lift;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Stream;

final class Show {
    /** Show <source.java class> | Show kotlin <source.kt> <kotlin lib dir> */
    public static void main(String[] a) throws Exception {
        if (a[0].equals("kotlin")) {
            Path out = Files.createTempDirectory("m3kt");
            String lib = a[2];
            String cp = lib + "/kotlin-stdlib-2.4.20.jar";
            StringBuilder all = new StringBuilder();
            try (Stream<Path> s = Files.list(Path.of(lib))) {
                for (Path p : s.toList()) {
                    all.append(p).append(':');
                }
            }
            Process pr = new ProcessBuilder("java", "-cp", all.toString(), "org.jetbrains.kotlin.cli.jvm.K2JVMCompiler", "-no-stdlib", "-cp", cp,
                    "-d", out.toString(), a[1]).inheritIO().start();
            if (pr.waitFor() != 0) {
                throw new IllegalStateException("kotlinc failed");
            }
            List<String> classes = new ArrayList<>();
            try (Stream<Path> w = Files.walk(out)) {
                for (Path p : w.filter(x -> x.toString().endsWith(".class")).toList()) {
                    String rel = out.relativize(p).toString();
                    classes.add(rel.substring(0, rel.length() - 6).replace('/', '.'));
                }
            }
            java.util.Collections.sort(classes);
            Proto.Run run = Proto.pipeline(out, classes, "kotlinc", null);
            System.out.print(Json.write(run.doc));
            return;
        }
        String src = Files.readString(Path.of(a[0]));
        String cls = a[1];
        Path dir = Proto.compile(cls, src);
        Proto.Run run = Proto.pipeline(dir, List.of(cls), "javac", null);
        System.out.print(Json.write(run.doc));
    }
}
