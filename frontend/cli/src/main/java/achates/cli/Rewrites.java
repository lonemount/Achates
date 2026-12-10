package achates.cli;

import achates.ir.Ir;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Map;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * The planted bugs of the structurer and the emitter that the mutation harness plants in their output (M2-T11; PLAN §9.5). An
 * {@code ir-rewrite} is applied to each IR document between the lifter (and the structurer) and the emitter, a {@code lean-rewrite}
 * to the modules the emitter wrote, before they are built. What each does is in {@code docs/notes/mutation.md}. A plan with no name
 * changes nothing. The counts say whether a rewrite matched at all: an entry that matched nothing is "not applicable", never "caught".
 */
final class Rewrites {
    private final String ir;
    private final String lean;
    private final AtomicInteger places = new AtomicInteger();
    private final AtomicInteger methods = new AtomicInteger();
    private final AtomicInteger skipped = new AtomicInteger();
    private final AtomicInteger documents = new AtomicInteger();

    static final Rewrites NONE = new Rewrites(null, null);

    /** {@code ir} and {@code lean} are rewrite names or {@code null}; an unknown name is an {@link IllegalArgumentException}. */
    Rewrites(String ir, String lean) {
        if (ir != null && !IrRewrites.NAMES.contains(ir)) {
            throw new IllegalArgumentException("--ir-rewrite: no rewrite " + ir + " (" + String.join(", ", IrRewrites.NAMES) + ")");
        }
        if (lean != null && !LeanRewrites.NAMES.contains(lean)) {
            throw new IllegalArgumentException("--lean-rewrite: no rewrite " + lean + " (" + String.join(", ", LeanRewrites.NAMES) + ")");
        }
        this.ir = ir;
        this.lean = lean;
    }

    boolean active() {
        return ir != null || lean != null;
    }

    Ir.Document ir(Ir.Document doc) {
        if (ir == null) {
            return doc;
        }
        IrRewrites.Applied a = IrRewrites.apply(doc, ir);
        add(a.places(), a.methods(), a.skipped());
        return a.document();
    }

    Map<String, String> lean(Map<String, String> files) {
        if (lean == null) {
            return files;
        }
        LeanRewrites.Applied a = LeanRewrites.apply(files, lean);
        add(a.places(), a.filesChanged(), 0);
        return a.files();
    }

    /** The Lean rewrite again, for text whose places were counted already (a pack that is the emission of documents that were rewritten). */
    Map<String, String> leanUncounted(Map<String, String> files) {
        return lean == null ? files : LeanRewrites.apply(files, lean).files();
    }

    private void add(int p, int m, int s) {
        places.addAndGet(p);
        methods.addAndGet(m);
        skipped.addAndGet(s);
        if (p > 0) {
            documents.incrementAndGet();
        }
    }

    /**
     * One line, the format {@code mutation/RunCatalog.java} reads: {@code rewrite=<kind>:<name> places=<n> units=<n> changed=<n> skipped=<n>}.
     * {@code places} is the matches applied, {@code units} the methods (IR) or modules (Lean) changed, {@code changed} the documents or
     * packages that had one, {@code skipped} the IR places left out because the document would not be valid.
     */
    String report() {
        return "rewrite=" + (ir != null ? "ir-rewrite:" + ir : lean != null ? "lean-rewrite:" + lean : "none") + " places=" + places.get() + " units=" + methods.get()
                + " changed=" + documents.get() + " skipped=" + skipped.get();
    }

    /** Writes the report to {@code file} when there is one and a rewrite is planned. */
    void write(Path file) throws IOException {
        if (file == null || !active()) {
            return;
        }
        Files.writeString(file, report() + "\n", StandardCharsets.UTF_8);
    }
}
