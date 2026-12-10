package achates.emit;

import achates.ir.Ir;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.TreeMap;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * The documents of the D2 spike ({@code docs/notes/d2-spike.md}) written as Lean packages, so that a driver can build
 * each against more than one runtime in {@code lean/} without Gradle in the loop. It writes nothing, and passes, unless the
 * environment variable {@code D2SPIKE_OUT} names a directory. The documents are the ones of {@code ScaleFlowTest} (24 with
 * small constants, 12 with the whole range, nine methods each, seeds {@code 0x5700 + d}) and the 54-method document of
 * {@code RandomFlowRunTest} (seed {@code 0xF10}, six documents of nine methods merged), each in both modes of
 * {@link LeanEmitter.Recursion}. The package of a case is {@code <out>/<group>-<doc>-<mode>/}, and {@code <out>/cases.tsv}
 * lists them. The lakefile is not written: the driver adds it, with the path of the runtime it builds against.
 */
@Tag("deep")
class D2SpikeDump {
    @Test
    void writeThePackages() throws Exception {
        String out = System.getenv("D2SPIKE_OUT");
        if (out == null || out.isEmpty()) {
            return;
        }
        Path root = Path.of(out);
        StringBuilder tsv = new StringBuilder("case\tgroup\tdocument\tmode\tmethods\n");
        for (boolean wide : new boolean[] {false, true}) {
            int docs = wide ? 12 : 24;
            for (int d = 0; d < docs; d++) {
                Ir.Document doc = new RandomFlow(0x5700 + d, wide).document(9, d % 2 == 0);
                write(root, tsv, wide ? "wide" : "small", d, doc);
            }
        }
        write(root, tsv, "run54", 0, mergedDocument(0xF10, 6, 9));
        write(root, tsv, "loop", 0, countingLoop());
        Files.writeString(root.resolve("cases.tsv"), tsv.toString());
    }

    private static void write(Path root, StringBuilder tsv, String group, int d, Ir.Document doc) throws Exception {
        for (LeanEmitter.Recursion mode : LeanEmitter.Recursion.values()) {
            Emitted e = LeanEmitter.emit(doc, new LeanEmitter.Options(false, mode));
            String name = group + "-" + d + "-" + mode.name().toLowerCase();
            e.writeTo(root.resolve(name));
            tsv.append(name).append('\t').append(group).append('\t').append(d).append('\t').append(mode.name()).append('\t')
                    .append(doc.methods().size()).append('\n');
        }
    }

    /** The counting loop of {@code ScaleFlowTest.aLoopRunsAtTheSpeedOfD2}: {@code s += k} for {@code k < n}, entry {@code p.A#sum(I)I}. */
    private static Ir.Document countingLoop() {
        Ir.Lifted m = Cf.method("p.A#sum(I)I", Cf.params("n", "I"), Ir.Type.I, List.of(Cf.local("s", Ir.Type.I), Cf.local("k", Ir.Type.I)),
                Cf.set("s", Cf.i(0)), Cf.set("k", Cf.i(0)),
                Cf.loop(0, Cf.when(Cf.cmp(Ir.CmpOp.icmpge, Cf.v("k"), Cf.v("n")), Cf.code(Cf.brk(0))),
                        Cf.set("s", Cf.add(Cf.v("s"), Cf.v("k"))), Cf.set("k", Cf.add(Cf.v("k"), Cf.i(1)))),
                Cf.ret(Cf.v("s")));
        return Cf.doc(m);
    }

    /** The document that {@code RandomFlowRunTest} builds: its documents merged, a duplicate id kept once. */
    private static Ir.Document mergedDocument(long seed, int docs, int perDoc) {
        TreeMap<String, Ir.Method> all = new TreeMap<>(Samples.UTF8);
        RandomFlow gen = new RandomFlow(seed);
        for (int d = 0; d < docs; d++) {
            Ir.Document doc = gen.document(perDoc, d % 2 == 0);
            for (Ir.Method m : doc.methods()) {
                if (!all.containsKey(m.id())) {
                    all.put(m.id(), m);
                }
            }
        }
        return Samples.document(new ArrayList<>(all.values()));
    }
}
