package achates.emit;

import achates.ir.Ir;
import achates.ir.IrWriter;
import achates.value.Value;
import achates.value.ValueCodec;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.HexFormat;
import java.util.List;
import java.util.TreeMap;

/**
 * The M3-T11 review's driver (tests/fixtures/review/M3-T11/run.sh). It is compiled into the test package of frontend/emit,
 * against the compiled test classes, so that it reaches the package-private generator, sampler and test classes exactly as the
 * tests do; it never re-implements them.
 *
 * <pre>
 *   Review pins                 the documents and rows the tests run, by content (a TSV; run.sh diffs it with expected/documents.tsv)
 *   Review gate-test            the gate's test method of RandomFlowRunTest, in this process (achates.lean.dir decides the runtime)
 *   Review scale-test           ScaleFlowTest.documentsOfRandomStructuredMethodsAtScale, in this process
 * </pre>
 *
 * The two test modes print {@code M3-T11 Review: PASS} or {@code M3-T11 Review: FAIL <exception class>: <message>} and exit 0
 * or 3 (a fail of the test, which a power check wants) or 4 (another throwable: a test error, not a verdict).
 */
public final class Review {
    public static void main(String[] args) throws Exception {
        switch (args[0]) {
            case "pins" -> pins();
            case "gate-test" -> runTest(() -> new RandomFlowRunTest().randomProgramsWithControlFlowRunAsTheIrSays());
            case "scale-test" -> runTest(() -> new ScaleFlowTest().documentsOfRandomStructuredMethodsAtScale());
            default -> throw new IllegalArgumentException(args[0]);
        }
    }

    private interface Body {
        void run() throws Exception;
    }

    /**
     * M12-S4 round 1 (reviewer). Checks 5 and 6 run the tests against the plain runtime, where Lean's kernel runs away and the
     * build ended at the container's memory limit (the tests pass no -M). What the kernel's OOM killer then took was the host's
     * choice. It took the runaway `lean` alone in every run before that round; in that round, `--deep` alone, it took this JVM
     * too (exit 137 of the driver in check 6, no row read), and, with this JVM out of its reach, the first process of the next
     * row's build (wide-6-fuel "not built", a row the check wants built): a second kill before the first victim's memory is back.
     *
     * So the limit is the review's and not the host's. A watcher reads, every 50 ms, each descendant of this JVM
     * (scripts/lake.sh, lake, lean) and ends, with the kernel's own signal, one whose resident and swapped memory is over
     * {@link #LIMIT}: 6 GiB, or three eighths of the container's limit where that is less. A row that builds stays below it
     * (check 6 wants every small-constant row and every fuel row built, and check 4 the gate's test passing, under this same
     * watcher); a runaway is ended once, alone, long before the container's limit, with every byte back before the next row
     * starts. The tests read it as they read the kernel's kill (Lean exits by SIGKILL:
     * `Lean exited with code 137`, LeanScratch.attempt). As a second line each descendant is given oom_score_adj 1000 (a child
     * inherits it; raising one's own child's value needs no privilege; this JVM keeps 0), so a kill of the kernel's, should the
     * watcher ever be late, falls on a build's process and not on the judge. Both counts are printed with the verdict.
     */
    private static final java.util.concurrent.atomic.AtomicInteger RAISED = new java.util.concurrent.atomic.AtomicInteger();
    private static final java.util.concurrent.atomic.AtomicInteger ENDED = new java.util.concurrent.atomic.AtomicInteger();
    private static final long LIMIT = limit();

    private static long limit() {
        long want = 6L << 30;
        try {
            String max = java.nio.file.Files.readString(java.nio.file.Path.of("/sys/fs/cgroup/memory.max")).trim();
            if (!max.equals("max")) want = Math.min(want, Long.parseLong(max) / 8 * 3);
        } catch (java.io.IOException | RuntimeException e) {
            // no cgroup v2 file: the fixed limit
        }
        return want;
    }

    /** VmRSS + VmSwap of a process, in bytes; 0 when it is gone. */
    private static long held(long pid) {
        long kb = 0;
        try {
            for (String line : java.nio.file.Files.readAllLines(java.nio.file.Path.of("/proc/" + pid + "/status"))) {
                if (line.startsWith("VmRSS:") || line.startsWith("VmSwap:")) kb += Long.parseLong(line.replaceAll("[^0-9]", ""));
            }
        } catch (java.io.IOException | RuntimeException e) {
            return 0;
        }
        return kb << 10;
    }

    private static void childrenAreTheVictims() {
        java.util.Set<Long> seen = java.util.concurrent.ConcurrentHashMap.newKeySet();
        java.util.Set<Long> ended = java.util.concurrent.ConcurrentHashMap.newKeySet();
        Thread t = new Thread(() -> {
            while (true) {
                ProcessHandle.current().descendants().forEach(p -> {
                    try {
                        java.nio.file.Files.writeString(java.nio.file.Path.of("/proc/" + p.pid() + "/oom_score_adj"), "1000");
                        if (seen.add(p.pid())) RAISED.incrementAndGet();
                    } catch (java.io.IOException | RuntimeException e) {
                        // the process ended between the listing and the write
                    }
                    if (held(p.pid()) > LIMIT && p.destroyForcibly() && ended.add(p.pid())) ENDED.incrementAndGet();
                });
                try {
                    Thread.sleep(50);
                } catch (InterruptedException e) {
                    return;
                }
            }
        }, "review-memory-limit");
        t.setDaemon(true);
        t.start();
    }

    private static String limitLine() {
        return "M3-T11 Review: memory limit " + (LIMIT >> 20) + " MiB: ended " + ENDED.get() + " process(es) over it; oom_score_adj 1000 given to "
                + RAISED.get() + " process(es) of the builds";
    }

    private static void runTest(Body body) {
        childrenAreTheVictims();
        try {
            body.run();
            System.out.println("M3-T11 Review: PASS");
            System.out.println(limitLine());
            System.exit(0);
        } catch (AssertionError e) {
            // JUnit's failures (org.opentest4j.AssertionFailedError) and LeanScratch's own are AssertionErrors
            System.out.println("M3-T11 Review: FAIL " + e.getClass().getName() + ": " + e.getMessage());
            System.out.println(limitLine());
            System.exit(3);
        } catch (Throwable e) {
            System.out.println("M3-T11 Review: ERROR " + e);
            e.printStackTrace(System.out);
            System.exit(4);
        }
    }

    /** The merged document of RandomFlowRunTest.run: the same statements, so a drift of RandomFlow or Samples shows here too. */
    static Ir.Document merged(long seed, int docs, int perDoc) {
        TreeMap<String, Ir.Method> all = new TreeMap<>(Samples.UTF8);
        RandomFlow gen = new RandomFlow(seed);
        for (int d = 0; d < docs; d++) {
            Ir.Document doc = gen.document(perDoc, d % 2 == 0);
            for (Ir.Method m : doc.methods()) {
                if (all.containsKey(m.id())) {
                    continue;
                }
                all.put(m.id(), m);
            }
        }
        return Samples.document(new ArrayList<>(all.values()));
    }

    private static void pins() throws Exception {
        StringBuilder out = new StringBuilder("test\tgroup\tdocument\tmethods\tir sha256\trows\trows sha256\tfixpoint functions\tfuel text\n");
        // RandomFlowRunTest: the gate's document and the deep test's, each with the rows of its cap
        pinRun(out, "RandomFlowRunTest", "gate 0xF10", 0xF10, 6, 9, 150);
        pinRun(out, "RandomFlowRunTest", "deep 0xF11", 0xF11, 60, 9, 300);
        // ScaleFlowTest: the 36 documents (the rows are the builds: two forms each)
        for (boolean wide : new boolean[] {false, true}) {
            int docs = wide ? 12 : 24;
            for (int d = 0; d < docs; d++) {
                Ir.Document doc = new RandomFlow(0x5700 + d, wide).document(9, d % 2 == 0);
                out.append("ScaleFlowTest\t").append(wide ? "wide" : "small").append('\t').append(d).append('\t')
                        .append(doc.methods().size()).append('\t').append(sha(IrWriter.text(doc))).append("\t-\t-\t")
                        .append(fixpointFunctions(doc)).append('\t').append(fuelText(doc)).append('\n');
            }
        }
        System.out.print(out);
    }

    private static void pinRun(StringBuilder out, String test, String group, long seed, int docs, int perDoc, int cap) throws Exception {
        Ir.Document doc = merged(seed, docs, perDoc);
        StringBuilder rowsText = new StringBuilder();
        int rows = 0;
        for (Ir.Method im : doc.methods()) {
            Ir.Lifted m = (Ir.Lifted) im;
            List<List<Value>> r = Samples.rows(Harness.paramTypes(m), cap, seed ^ m.id().hashCode());
            rows += r.size();
            rowsText.append(m.id()).append('\n');
            for (List<Value> row : r) {
                rowsText.append(ValueCodec.encodeInput(row)).append('\n');
            }
        }
        out.append(test).append('\t').append(group).append('\t').append(docs).append('\t').append(doc.methods().size()).append('\t')
                .append(sha(IrWriter.text(doc))).append('\t').append(rows).append('\t').append(sha(rowsText.toString())).append('\t')
                .append(fixpointFunctions(doc)).append('\t').append(fuelText(doc)).append('\n');
    }

    /** The count of `partial_fixpoint` lines in the Funs module of the default form, which must hold no fuel token. */
    private static String fixpointFunctions(Ir.Document doc) throws Exception {
        String funs = LeanEmitter.emit(doc, new LeanEmitter.Options(false, LeanEmitter.Recursion.FIXPOINT)).files().get("Funs.lean");
        long n = funs.lines().filter(l -> l.equals("partial_fixpoint")).count();
        return n + (funs.contains("fuel") ? " +fuel-token" : "");
    }

    /** Whether the fuel form's Funs module holds the fuel constant and no `partial_fixpoint`. */
    private static String fuelText(Ir.Document doc) throws Exception {
        String funs = LeanEmitter.emit(doc, new LeanEmitter.Options(false, LeanEmitter.Recursion.FUEL)).files().get("Funs.lean");
        boolean fuel = funs.contains("«#fuel»") || !funs.contains("fuel");
        return (fuel ? "fuel" : "no-fuel-constant") + (funs.contains("partial_fixpoint") ? " +partial_fixpoint" : "");
    }

    private static String sha(String s) throws Exception {
        return HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(s.getBytes(StandardCharsets.UTF_8)));
    }
}
