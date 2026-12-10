package achates.emit;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * D2 at scale ({@code plan/M2-tasks.md}, M2-T3b): how long Lean takes to build the models of random structured documents
 * and whether it builds them, with {@code partial_fixpoint} and with fuel, and the time of an iteration. The numbers are
 * written to {@code build/reports/scale-flow.tsv} and printed; {@code docs/notes/emitter-m2.md} keeps the M2 run's and
 * {@code docs/notes/d2-scale.md} the M3 run's.
 *
 * <p>What is asserted: every document builds, in both forms and with both groups of constants (small, and the whole
 * range); and a loop runs a million iterations in the time D2 measured. This is the regression test of decision "D2
 * sealed": M2 counted five of the twelve full-range documents that {@code partial_fixpoint} did not build (Lean's kernel,
 * {@code docs/notes/emitter-m2.md}) and the runtime's sealed operations are what removed them. A row that does not build
 * with {@code partial_fixpoint} and does with fuel is the event of item 5 of that decision: the package is kept in
 * {@code build/reports/scale-flow-failed/} and the case goes to "Findings" in {@code STATUS.md}; it is not exempted here.
 * The shapes that made Lean take hours or gigabytes (a join point that holds a recursive call, a {@code match} inside a
 * recursion) are not written.
 */
@Tag("deep")
class ScaleFlowTest {
    /** The packages that Lean did not build, kept for the finding; {@code lake} and the lakefile are the driver's, as in {@code D2SpikeDump}. */
    private static final Path FAILED = Path.of("build/reports/scale-flow-failed");

    private record Row(String group, int doc, String mode, int methods, boolean built, boolean kernel, boolean timeout, double seconds) {}

    @Test
    void documentsOfRandomStructuredMethodsAtScale() throws Exception {
        List<Row> rows = new ArrayList<>();
        for (boolean wide : new boolean[] {false, true}) {
            int docs = wide ? 12 : 24;
            for (int d = 0; d < docs; d++) {
                Ir.Document doc = new RandomFlow(0x5700 + d, wide).document(9, d % 2 == 0);
                for (LeanEmitter.Recursion mode : LeanEmitter.Recursion.values()) {
                    Emitted e = LeanEmitter.emit(doc, new LeanEmitter.Options(false, mode));
                    LeanScratch.Attempt a = LeanScratch.attempt(e, 150);
                    if (!a.built()) {
                        e.writeTo(FAILED.resolve((wide ? "wide" : "small") + "-" + d + "-" + mode.name().toLowerCase()));
                    }
                    rows.add(new Row(wide ? "wide" : "small", d, mode.name(), doc.methods().size(), a.built(), a.kernel(), a.timeout(), a.seconds()));
                }
            }
        }
        StringBuilder tsv = new StringBuilder("constants\tdocument\tmode\tmethods\tbuilt\tkernel gave up\ttimeout\tseconds\n");
        for (Row r : rows) {
            tsv.append(r.group()).append('\t').append(r.doc()).append('\t').append(r.mode()).append('\t').append(r.methods()).append('\t')
                    .append(r.built()).append('\t').append(r.kernel()).append('\t').append(r.timeout()).append('\t')
                    .append(String.format("%.1f", r.seconds())).append('\n');
        }
        Path out = Path.of("build/reports/scale-flow.tsv");
        Files.createDirectories(out.getParent());
        Files.writeString(out, tsv.toString());
        System.out.println(tsv);
        for (String group : List.of("small", "wide")) {
            for (LeanEmitter.Recursion mode : LeanEmitter.Recursion.values()) {
                List<Row> sel = rows.stream().filter(r -> r.group().equals(group) && r.mode().equals(mode.name())).toList();
                long built = sel.stream().filter(Row::built).count();
                double max = sel.stream().mapToDouble(Row::seconds).max().orElse(0);
                double sum = sel.stream().mapToDouble(Row::seconds).sum();
                System.out.printf("scale-flow: %s constants, %s: %d of %d documents built, longest %.1f s, together %.1f s%n", group, mode, built, sel.size(), max, sum);
            }
        }
        assertEquals(24 * 2 + 12 * 2, rows.size());
        for (Row r : rows) {
            assertTrue(r.built(), r + ": Lean did not build it; its package is in "
                    + FAILED.resolve(r.group() + "-" + r.doc() + "-" + r.mode().toLowerCase())
                    + ". If fuel builds it and partial_fixpoint does not, it is the event of decision \"D2 sealed\", item 5:"
                    + " a finding for the architect, not an exemption");
        }
    }

    /** The time of an iteration: a loop of three million, in both modes, as D2 measured for a counting loop (about 370 ns). */
    @Test
    void aLoopRunsAtTheSpeedOfD2() throws Exception {
        Ir.Lifted m = Cf.method("p.A#sum(I)I", Cf.params("n", "I"), Ir.Type.I, List.of(Cf.local("s", Ir.Type.I), Cf.local("k", Ir.Type.I)),
                Cf.set("s", Cf.i(0)), Cf.set("k", Cf.i(0)),
                Cf.loop(0, Cf.when(Cf.cmp(Ir.CmpOp.icmpge, Cf.v("k"), Cf.v("n")), Cf.code(Cf.brk(0))),
                        Cf.set("s", Cf.add(Cf.v("s"), Cf.v("k"))), Cf.set("k", Cf.add(Cf.v("k"), Cf.i(1)))),
                Cf.ret(Cf.v("s")));
        for (LeanEmitter.Recursion mode : LeanEmitter.Recursion.values()) {
            try (LeanScratch scratch = LeanScratch.build(LeanEmitter.emit(Cf.doc(m), new LeanEmitter.Options(false, mode)))) {
                long start = System.nanoTime();
                LeanScratch.Proc p = scratch.serve("p.A#sum(I)I", List.of("{\"v\":\"achates-value/0.1\",\"args\":[3000000]}"));
                double ns = (System.nanoTime() - start) / 3e6;
                assertEquals(0, p.exit(), p.err());
                System.out.printf("scale-flow: a counting loop, %s: %.0f ns an iteration (with the start of the process)%n", mode, ns);
                assertTrue(ns < 3000, mode + ": " + ns + " ns an iteration");
            }
        }
    }
}
