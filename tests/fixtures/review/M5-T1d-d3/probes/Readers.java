// review probe of tests/fixtures/review/M5-T1d-d3: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M5-T1d-d3
// feature: Readers
// compilers: javac, ecj
// milestone: M5
// verdict: REJECT
// reason: MUTABLE_STATIC
// evidence: static-read
// method: Readers#inc()I
// method: Readers#same()I
// method: Readers#read()I
// method: Readers#two()I
// method: Readers#readCallee()I
// method: Readers#bumpThenRead()I
// method: Readers#arr()I
// reason: MUTABLE_STATIC, STATIC_ARRAY_WRITE
// evidence: static-read, static-write
// witness: ReadersDriver#run
// method: Readers#viaFinal()I
// method: Readers#own()I
// method: Readers#ctorRead()I
// method: Readers#asserts(I)I
// method: Readers#enumRead()I
// method: Readers#enumSwitch(Lreview/Color;)I
// method: Readers#nestRead()I
// method: Holder#<init>()V
// method: Readers$In#peek()I

// Probe of M5-T1d-d3, from step 0: Java readers and writers of mutable statics, under javac and ECJ.
package review;

public class Readers {
    static int counter;
    static int other = 3;
    static int[] cache = new int[2];
    static final int[] TABLE = {1, 2};
    private static int secret = 7;

    static int inc() { counter++; return counter; }                 // a writer that also reads: SR2
    static int same() { counter = counter; return 0; }              // a write of the value it read: SR2 (static-write shows nothing)
    static int read() { return counter; }                           // a reader: SR1 (a)
    static int two() { return other + counter; }                    // two readers: the detail names the first
    static int readCallee() { return read(); }                      // the read happens only in a callee
    static int bumpThenRead() { bump(); return counter; }           // a reader whose callee writes
    static void bump() { counter = counter + 1; }
    static int arr() { cache[0] = 1; return cache[1]; }             // a reader with STATIC_ARRAY_WRITE beside it (both kinds, one witness)
    static int viaFinal() { return TABLE[0]; }                      // a final field written only in <clinit>
    int own() { return counter + 1; }                               // an instance method that reads
    static int ctorRead() { return new Holder().v; }
    static int asserts(int x) { assert x > 0; return x; }           // $assertionsDisabled: static final, set by a call
    static int enumRead() { return Color.count; }                   // an enum's non-final static
    static int enumSwitch(Color c) { switch (c) { case RED: return 1; default: return 2; } }
    static int nestRead() { return In.peek(); }

    static class In {
        static int peek() { return secret; }                        // a private nestmate read (L38.1 does not link it)
    }
}

class Holder {
    int v;
    Holder() { v = Readers.counter; }                               // a constructor that reads
}

enum Color {
    RED, GREEN;
    static int count;
}

final class ReadersDriver {
    static void run() { Readers.arr(); }                            // the static-write witness of arr (step 2)
}
