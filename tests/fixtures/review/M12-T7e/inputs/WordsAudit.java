// The subject of the words-audit review set (no fixture: the source of inputs/words.ir.json, judged by nothing here).
// `first` owes words about its parameter (nonnull(p0), unshared(p0)) and the three global words; `zero` owes the global
// words alone. The plants of run.sh change the manifest and the package of this file's document, never this file.
//   javac -d <dir> WordsAudit.java
//   bin/achates extract --classpath <dir> --compiler javac --entry 'review.WordsAudit#first([I)I' \
//     --entry 'review.WordsAudit#zero()I' --out words.ir.json

package review;

public class WordsAudit {
    public static int first(int[] a) { return a[0]; }
    public static int zero() { return 0; }
}
