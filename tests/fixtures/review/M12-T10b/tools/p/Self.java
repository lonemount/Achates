package p;

/**
 * M12-T1 round 6 (O8): Self(int) allocates its own class and stores a field of array type, so the instruction-only rule of L33
 * finds a putfield of p/Self.a and an invokespecial of p/Self.<init> in one constructor, whatever the receivers: both constructors
 * get CTOR_EARLY_STORE:p.Self#<init>(I)V, and len by the closure (UNKNOWN_EXTERNAL). javac 21 writes no store before this(...).
 */
public final class Self {
    int[] a;

    Self(int n, int k) {
        a = new int[n + k];
    }

    Self(int n) {
        new Self(n, 1);
        a = new int[n];
    }

    static int len(int n) {
        return new Self(n, 0).a.length;
    }
}
