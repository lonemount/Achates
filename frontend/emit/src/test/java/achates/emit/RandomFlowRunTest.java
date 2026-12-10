package achates.emit;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.value.Value;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardOpenOption;
import java.util.ArrayList;
import java.util.List;
import java.util.TreeMap;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * Random documents with control flow ({@link RandomFlow}) emitted, built against {@code lean/} in one package and run on
 * edge and sampled inputs; each line is compared with the interpreter of section 4 of the spec. Every program ends on every
 * input, so a difference is a model that does something else than the IR says.
 *
 * <p>The gate's test builds the form that ships ({@code partial_fixpoint}, decision "D2 sealed"); the deep test builds both,
 * because fuel is the named fallback and keeps a test at scale. Each build's wall time, CPU time and the load of the host
 * are printed and written to {@code build/reports/random-flow-run.tsv} ({@code docs/notes/d2-scale.md} keeps a run's).
 */
class RandomFlowRunTest {
    @Test
    void randomProgramsWithControlFlowRunAsTheIrSays() throws Exception {
        run(0xF10, 6, 9, 150, LeanEmitter.Recursion.FIXPOINT);
    }

    @Test
    @Tag("deep")
    void manyRandomProgramsWithControlFlow() throws Exception {
        run(0xF11, 60, 9, 300, LeanEmitter.Recursion.FIXPOINT);
    }

    @Test
    @Tag("deep")
    void manyRandomProgramsWithControlFlowInFuel() throws Exception {
        run(0xF11, 60, 9, 300, LeanEmitter.Recursion.FUEL);
    }

    private void run(long seed, int docs, int perDoc, int cap, LeanEmitter.Recursion mode) throws Exception {
        TreeMap<String, Ir.Method> all = new TreeMap<>(Samples.UTF8);
        RandomFlow gen = new RandomFlow(seed);
        for (int d = 0; d < docs; d++) {
            Ir.Document doc = gen.document(perDoc, d % 2 == 0);
            for (Ir.Method m : doc.methods()) {
                // Documents are merged: a call is to a method of its own document, so the ids of one never meet another's.
                if (all.containsKey(m.id())) {
                    continue;
                }
                all.put(m.id(), m);
            }
        }
        // Keep the methods whose callees are all kept (a duplicate id may have dropped one).
        Ir.Document doc = Samples.document(new ArrayList<>(all.values()));
        Emitted emitted = LeanEmitter.emit(doc, new LeanEmitter.Options(false, mode));
        List<String> ids = doc.methods().stream().map(Ir.Method::id).toList();
        assertEquals(ids, emitted.methods().stream().map(Emitted.Method::id).toList());
        Clock clock = Clock.start();
        try (LeanScratch scratch = LeanScratch.build(emitted)) {
            report(seed, mode, doc.methods().size(), clock.stop());
            int rows = 0;
            int[] threw = new int[1];
            for (Ir.Method im : doc.methods()) {
                Ir.Lifted m = (Ir.Lifted) im;
                List<List<Value>> r = Samples.rows(Harness.paramTypes(m), cap, seed ^ m.id().hashCode());
                rows += Harness.compare(scratch, doc, m, null, r, threw);
            }
            assertTrue(rows > 200, "rows run: " + rows);
        }
    }

    /** What a stretch of the test cost: wall seconds, the CPU seconds of the processes it waited for, and the load of the host. */
    private record Cost(double wall, double cpu, String load) {}

    /**
     * Wall time from the clock, and the CPU time of the child processes ({@code lake}, {@code lean}, the C compiler) from
     * {@code cutime} and {@code cstime} in {@code /proc/self/stat}: the tests of one JVM run one after the other, so the
     * difference of two readings is the children of the stretch between them. Where /proc is absent the CPU is -1.
     */
    private record Clock(long nanos, double childCpu, long hz) {
        static Clock start() throws Exception {
            long hz = Files.isReadable(STAT)
                    ? Long.parseLong(LeanScratch.run(List.of("getconf", "CLK_TCK"), Path.of("."), "", 10).out().trim())
                    : 1;
            return new Clock(System.nanoTime(), childCpuSeconds(hz), hz);
        }

        Cost stop() throws Exception {
            double wall = (System.nanoTime() - nanos) / 1e9;
            double cpu = childCpu < 0 ? -1 : childCpuSeconds(hz) - childCpu;
            return new Cost(wall, cpu, load());
        }
    }

    private static final Path STAT = Path.of("/proc/self/stat");

    private static double childCpuSeconds(long hz) throws Exception {
        if (!Files.isReadable(STAT)) {
            return -1;
        }
        // "pid (comm) state ppid ...": comm may hold spaces and parentheses, so count from the last ')'. Fields 16 and 17
        // (cutime, cstime) are the 14th and 15th after it.
        String line = Files.readString(STAT);
        String[] f = line.substring(line.lastIndexOf(')') + 2).split(" ");
        return (double) (Long.parseLong(f[13]) + Long.parseLong(f[14])) / hz;
    }

    private static String load() throws Exception {
        Path p = Path.of("/proc/loadavg");
        return Files.isReadable(p) ? String.join(" ", List.of(Files.readString(p).split(" ")).subList(0, 3)) : "?";
    }

    private static void report(long seed, LeanEmitter.Recursion mode, int methods, Cost c) throws Exception {
        String line = String.format("random-flow-run: seed 0x%X, %s, %d methods: lake build %.1f s wall, %.1f s CPU, load %s",
                seed, mode, methods, c.wall(), c.cpu(), c.load());
        System.out.println(line);
        Path out = Path.of("build/reports/random-flow-run.tsv");
        Files.createDirectories(out.getParent());
        String row = String.format("0x%X\t%s\t%d\t%.1f\t%.1f\t%s%n", seed, mode, methods, c.wall(), c.cpu(), c.load());
        if (!Files.exists(out)) {
            Files.writeString(out, "seed\tmode\tmethods\twall seconds\tCPU seconds\tload (1, 5, 15 min)\n");
        }
        Files.writeString(out, row, StandardOpenOption.APPEND);
    }
}
