import achates.emit.Emitted;
import achates.emit.LeanEmitter;
import achates.ir.Ir;
import achates.ir.IrWriter;
import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Map;

/**
 * M3-T4a: the product emitter against the second emitter (Reemit2, the M2-T6a reviewer's, from docs/naming.md) on the random
 * control-flow documents of the emitter's own tests (frontend/emit's RandomFlow: if, switch, block, loop, break, continue,
 * return from any depth, calls, recursion, outlined blocks). For each seed and each of the two name pools it writes the document
 * with the product's IR writer, emits it with the product, emits the same document with Reemit2, and compares the five modules.
 * A difference is saved under the output directory (ir.json, Funs.product.lean, Funs.second.lean).
 *
 * usage: Differ <from seed> <to seed (exclusive)> <methods in a document> <lean-reserved.txt> <output dir>
 */
public final class Differ {
    public static void main(String[] a) throws Exception {
        long from = Long.parseLong(a[0]), to = Long.parseLong(a[1]);
        int methods = Integer.parseInt(a[2]);
        Path out = Path.of(a[4]);
        Reemit2 second = new Reemit2(Path.of(a[3]));
        Class<?> rf = Class.forName("achates.emit.RandomFlow");   // package-private test class: reached by reflection
        Constructor<?> c = rf.getDeclaredConstructor(long.class);
        c.setAccessible(true);
        Method doc = rf.getDeclaredMethod("document", int.class, boolean.class);
        doc.setAccessible(true);
        int same = 0, differ = 0, refused = 0;
        for (long seed = from; seed < to; seed++) {
            for (boolean tricky : new boolean[] {false, true}) {
                Ir.Document d = (Ir.Document) doc.invoke(c.newInstance(seed), methods, tricky);
                String json = new String(IrWriter.write(d), StandardCharsets.UTF_8);
                Emitted e;
                try {
                    e = LeanEmitter.emit(d);
                } catch (Exception x) {
                    refused++;
                    System.out.println("the product refuses seed " + seed + " tricky=" + tricky + ": " + x.getMessage());
                    continue;
                }
                Map<String, String> other;
                try {
                    other = second.emit(Spec2.m(Spec2.Json.parse(json)));
                } catch (RuntimeException x) {
                    System.out.println("Reemit2 fails on seed " + seed + " tricky=" + tricky + ": " + x);
                    differ++;
                    save(out, seed, tricky, json, e.files(), null);
                    continue;
                }
                boolean ok = true;
                for (var f : other.entrySet()) {
                    if (!f.getValue().equals(e.files().get(f.getKey() + ".lean"))) {
                        ok = false;
                    }
                }
                if (ok) {
                    same++;
                } else {
                    differ++;
                    System.out.println("DIFFER seed " + seed + " tricky=" + tricky);
                    save(out, seed, tricky, json, e.files(), other);
                }
            }
        }
        System.out.println("same " + same + ", differ " + differ + ", product refused " + refused);
    }

    static void save(Path out, long seed, boolean tricky, String json, Map<String, String> product, Map<String, String> second) throws Exception {
        Path d = out.resolve(seed + (tricky ? "t" : "p"));
        Files.createDirectories(d);
        Files.writeString(d.resolve("ir.json"), json);
        Files.writeString(d.resolve("Funs.product.lean"), product.get("Funs.lean"));
        if (second != null) {
            Files.writeString(d.resolve("Funs.second.lean"), second.get("Funs"));
        }
    }
}
