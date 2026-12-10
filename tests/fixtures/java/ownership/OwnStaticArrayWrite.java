// achates-fixture
// source: ownership-rule
// feature: OwnStaticArrayWrite
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: STATIC_ARRAY_WRITE
// evidence: static-write
// witness: OwnStaticArrayWriteDriver#run
// covers: rule:statics
// method: write
// method: bump

package ownership;

// `TABLE[i] = x` writes an element of an array that a static holds: `STATIC_ARRAY_WRITE` at the `iastore`. The `getstatic` that
// reads the table passes L38 (a static final `int[]` of the class itself, a plain `<clinit>`), so it adds no code. The array is hidden
// state that no parameter names. The witness writes a value that the table does not hold.
public final class OwnStaticArrayWrite {
    static final int[] TABLE = new int[4];

    static void write(int i, int x) { TABLE[i] = x; }

    static void bump(int i) { TABLE[i] = TABLE[i] + 1; }
}

final class OwnStaticArrayWriteDriver {
    static void run() {
        OwnStaticArrayWrite.write(1, 5);
        OwnStaticArrayWrite.bump(2);
    }
}
