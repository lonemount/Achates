// achates-fixture
// source: tricky-source
// feature: LoopForeverBeside
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:loop-forever-beside
// method: answer()I
// method: sumSquares()I
// method: bigConstant()J

package tricky;

// Methods with no parameter, three that answer and two that never do, in one class. A method with no parameter is a constant
// to a functional language: a Lean definition with no argument is evaluated when the program starts, so a model of `spinEmpty`
// that was a plain constant would run forever before the first call of `answer`. The model of a method that loops forever
// must wait for its call. So these parts check that the executable starts and answers the methods beside the loops.
// `spinEmpty` and `spinCount` are not selected: their outcome is `diverges`, which no run confirms (docs/promise/soundness.md
// section 3.4: the tests see only a timeout, and a timeout is never a pass). They are in the file so that they are part of
// the class that is lifted, modeled and built beside the three that are judged.
public final class LoopForeverBeside {
    static int answer() {
        return 42;
    }
    static int sumSquares() {
        int s = 0;
        for (int i = 1; i <= 10; i++) s += i * i;
        return s;
    }
    static long bigConstant() {
        long k = 1L << 40;
        return k + 7L;
    }
    // `for (;;) {}`: a block that jumps to itself.
    static void spinEmpty() {
        for (;;) {
        }
    }
    // A loop that changes a local and has no exit; the method has no `return`.
    static int spinCount() {
        int i = 0;
        while (true) {
            i += 3;
        }
    }
}
