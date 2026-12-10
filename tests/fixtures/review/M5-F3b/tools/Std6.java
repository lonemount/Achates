package review;

// The M6-T3b reviewer step's probe (not a fixture; no header), compiled by run.sh with the install's pinned Kotlin standard library on
// javac's class path and run in the group d4std of tools/runs.txt, whose class path ends with that jar (7.1: the standard library is on
// the class path of every kotlinc fixture). The entry lift-const-d4-loader-defines-classpath: "the loader of the extraction defines any
// class of the class path when the verifier asks for it, not D alone". BStd is a D whose method makes the verifier load a class of the
// library (`athrow` of a kotlin.NotImplementedError: the type checker loads the operand's class to check it against Throwable); with D
// alone, or D and its companion, in the loader the class is not found (L38.4: CLINIT_SIDE_EFFECT); under the entry's bug it is defined
// from the class path, links, and T is extracted. BStdOk throws a platform exception (the parent's) and is extracted either way.

final class BStd {
    static final int[] T = {1, 2, 3};

    static int at(int i) { return T[i]; }

    static void boom() { throw new kotlin.NotImplementedError(); }
}

final class BStdOk {
    static final int[] T = {1, 2, 3};

    static int at(int i) { return T[i]; }

    static void boom() { throw new IllegalStateException(); }
}
