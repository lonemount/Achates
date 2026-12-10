// achates-fixture
// source: jvm-spec
// feature: StaticTableRead
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics

package spec;

// A `static final int[]` filled in `<clinit>` by constants only (docs/ir-spec.md L38.3: `newarray`, `dup`, `iconst`, `iastore`,
// `putstatic`, `return`), read by `getstatic` in the same class (L38.1: the reference names the declaring class, the field is
// package-private and so is the reader). The table has four elements, so a loop whose count runs past them throws
// `ArrayIndexOutOfBoundsException` at index 4 on the JVM and in the model alike; `n` needs no `bound`. Each method is accepted.
public final class StaticTableRead {
    static final int[] TABLE = {3, 1, 4, 1};

    static int sum(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            s += TABLE[i];
        }
        return s;
    }

    static int at(int i) {
        return TABLE[i];
    }

    static int size() {
        return TABLE.length;
    }

    static int last() {
        return TABLE[TABLE.length - 1];
    }
}
