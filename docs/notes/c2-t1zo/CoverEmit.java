package achates.cli;

import achates.fixture.Compilers;
import achates.ir.IrWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/**
 * Scratch driver (C2-T1zo, docs/notes/c2-t1zo.md; not product code): emits covering documents by the tool's own route for a
 * list of entries, with no Lean build. For each document line of docs/notes/c2-t1zo/cover.py's --docs file (index, programs
 * as unit:gen.Gdddd, entries) it lifts the programs' class files with the entries and their closure (GoldenIr.generated with
 * closure, as DiffUnits.generatedChunk does for a stock unit) and writes the package and its three artifact files as
 * DiffUnits.writeGeneratedArtifact names them. Args: root compiler docs.tsv out-dir index...
 * root is the scan's root (build/gen/s20261116-n9999/classes/<compiler> below it, and its lean/ directory).
 */
public final class CoverEmit {
    public static void main(String[] a) throws Exception {
        Path root = Path.of(a[0]).toAbsolutePath().normalize();
        String compiler = a[1];
        List<String> lines = Files.readAllLines(Path.of(a[2]));
        Path out = Path.of(a[3]).toAbsolutePath().normalize();
        List<String> wanted = Arrays.asList(a).subList(4, a.length);
        Path run = root.resolve("build/gen/s20261116-n9999");
        var paths = new GoldenIr.GeneratedClassPaths(Compilers.classPath(compiler, run.resolve("classes/" + compiler)));
        for (String line : lines) {
            String[] f = line.split("\t");
            if (!wanted.contains(f[0])) continue;
            List<String> programs = new ArrayList<>();
            for (String p : f[1].split(" ")) programs.add(p.substring(p.indexOf(':') + 1));
            List<String> entries = List.of(f[2].split(" "));
            long t0 = System.nanoTime();
            var made = GoldenIr.generated(null, Rewrites.NONE, compiler, paths.chunk(programs), null, entries, true);
            Path pkg = out.resolve(compiler).resolve(String.format("d%04d", Integer.parseInt(f[0])));
            LeanPackage.write(pkg, made.files(), root.resolve("lean"));
            Files.write(pkg.resolve(DiffUnits.GENERATED_IR_FILE), IrWriter.write(made.document()));
            Files.writeString(pkg.resolve(DiffUnits.GENERATED_MANIFEST_FILE), made.manifest());
            Files.writeString(pkg.resolve(DiffUnits.GENERATED_UNIT_FILE), "unit\tcover/" + compiler + "/d" + f[0] + "\n");
            System.out.println("emitted d" + f[0] + ": programs " + programs.size() + ", entries " + entries.size()
                    + ", method records " + made.document().methods().size() + ", s " + (System.nanoTime() - t0) / 1_000_000_000L);
        }
    }
}
