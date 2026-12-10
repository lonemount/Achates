import java.util.*;

/** Reviewer step 2 (M5-mutdeep-f2, step2.sh, section hits): the hit rule's independent reader (mutation/KReads.java) on planted record
 *  streams. Compiled beside the checkout's KReads and KRows; prints one line per case: its name, read count, results, errors. */
public final class Hits2 {
    static final String A = "a".repeat(64), B = "b".repeat(64), C = "c".repeat(64);
    static String read(long bracket, boolean open, String path, String layer, String sha) { return String.join("\t", "mutation-read", "" + bracket, "" + open, path, layer, sha); }
    static String hit(String id, long bracket, String sub, String name, boolean flag, String sha) { return String.join("\t", "mutation-hit", id, "" + bracket, sub, name, "" + flag, sha); }
    static String unit(String suite, String name, String status, String refs) { return String.join("\t", "mutation-unit", suite, name, status, refs); }
    static void run(String label, String suite, long units, String... lines) throws Exception {
        var j = KReads.read(String.join("\n", lines) + "\n", suite, units);
        System.out.println(label + "\tread=" + j.readCount() + "\tresults=" + j.results().size() + "\tallRead=" + j.allRead() + "\terrors=" + j.errors());
    }
    public static void main(String[] args) throws Exception {
        String key = "conformance/" + A.substring(0, 2) + "/" + A;
        // F26's shape: the operation computed (flag false); its bracket read only the JVM side (ground truth) from below
        run("f26-computed-ground-truth", "conformance", 1, read(1, true, key, "below", C), hit("r1", 1, "conformance", "iadd", false, A), unit("conformance", "iadd", "pass", "r1"));
        // the same operation read: flag set and its own bytes served from below in its bracket
        run("read", "conformance", 1, read(1, true, key, "below", A), hit("r1", 1, "conformance", "iadd", true, A), unit("conformance", "iadd", "pass", "r1"));
        // flag set, bytes equal, but served from above (computed into the upper, then read back)
        run("served-above", "conformance", 1, read(1, true, key, "above", A), hit("r1", 1, "conformance", "iadd", true, A), unit("conformance", "iadd", "pass", "r1"));
        // the read in another bracket than the result's
        run("other-bracket", "conformance", 1, read(2, true, key, "below", A), hit("r1", 1, "conformance", "iadd", true, A), unit("conformance", "iadd", "pass", "r1"));
        // the read after its bracket closed
        run("closed-bracket", "conformance", 1, read(1, false, key, "below", A), hit("r1", 1, "conformance", "iadd", true, A), unit("conformance", "iadd", "pass", "r1"));
        // a below read of a result sub-store outside every bracket
        run("outside-bracket", "conformance", 1, read(0, false, key, "below", A), read(1, true, key, "below", A), hit("r1", 1, "conformance", "iadd", true, A), unit("conformance", "iadd", "pass", "r1"));
        // N66: two results of equal bytes in one bracket, one read: one shown
        run("n66-two-equal-one-read", "diff", 2, read(1, true, "diff/aa/" + A, "below", B), hit("r1", 1, "diff", "u|m1", true, B), hit("r2", 1, "diff", "u|m2", true, B),
            unit("diff", "u|m1", "pass", "r1"), unit("diff", "u|m2", "pass", "r2"));
        // a unit naming a result with no record; a unit record dropped (count short)
        run("unit-missing-result", "diff", 1, read(1, true, "diff/aa/" + A, "below", B), hit("r1", 1, "diff", "u|m1", true, B), unit("diff", "u|m1", "pass", "r1,r9"));
        run("unit-dropped", "diff", 2, read(1, true, "diff/aa/" + A, "below", B), hit("r1", 1, "diff", "u|m1", true, B), unit("diff", "u|m1", "pass", "r1"));
        // evidence: no flag; shown read only by its bytes served below in its bracket
        run("evidence-read", "evidence", 1, read(3, true, "evidence/aa/" + A, "below", C), hit("r1", 3, "evidence", "W#run|SHARED", false, C), unit("evidence", "X#m()V", "pass", "r1"));
        run("evidence-computed", "evidence", 1, read(3, true, "extract/aa/" + A, "below", C), hit("r1", 3, "evidence", "W#run|SHARED", false, C), unit("evidence", "X#m()V", "pass", "r1"));
        // a result in diff/ matched against a read in conformance/ of the same bytes (another sub-store)
        run("other-substore", "diff", 1, read(1, true, key, "below", B), hit("r1", 1, "diff", "u|m1", true, B), unit("diff", "u|m1", "pass", "r1"));
    }
}
