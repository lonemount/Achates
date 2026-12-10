package achates.cli;

import achates.verify.MemoCache;
import achates.gen.GenRun;
import achates.gen.Generator;
import java.io.PrintWriter;
import java.lang.reflect.Method;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;

/** Scratch scan driver (C2-T1zm, not product code): the generator step's units, emitted and written, with no Lean build. */
public final class ShapeScan {
    public static void main(String[] a) throws Exception {
        Path repo = Path.of(a[0]).toAbsolutePath().normalize();   // scratch root: build/gen/... is written below it
        long seed = Long.parseLong(a[1]);
        int count = Integer.parseInt(a[2]);
        int chunk = Integer.parseInt(a[3]);
        String compiler = a[4];                                     // "gen" (sources only) or one compiler
        MemoCache store = CommandStore.create(Path.of(a[5]).toAbsolutePath().normalize(), null, repo);
        Path dir = repo.resolve("build/gen").resolve("s" + seed + "-n" + count);
        PrintWriter err = new PrintWriter(System.err, true);
        if (compiler.equals("gen")) {
            GenRun.run(new Generator.Options(seed, count, "both", DiffUnits.SEED_SET_FEATURES, false), dir, store, -1);
            return;
        }
        DiffUnits du = new DiffUnits(repo, 12, repo.resolve("build/fixtures"), List.of(), seed, count, chunk, store);
        GeneratedEntries entries = GeneratedEntries.read(dir.resolve(Generator.MANIFEST));
        Method m = DiffUnits.class.getDeclaredMethod("generated", List.class, PrintWriter.class, Path.class, String.class, GeneratedEntries.class);
        m.setAccessible(true);
        List<Object> units = new ArrayList<>();
        long t0 = System.nanoTime();
        Object code = m.invoke(du, units, err, dir, compiler, entries);
        System.out.println("scan: " + compiler + " exit " + code + ", units " + units.size() + ", s " + (System.nanoTime() - t0) / 1_000_000_000L);
    }
}
