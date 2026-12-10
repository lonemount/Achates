// achates-fixture
// source: jvm-spec
// feature: FieldNarrowTogether
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// The four narrow field types in one object, written with the value 65535 and read back (JVMS 6.5 `putfield`, `getfield`;
// docs/ir-spec.md L32 and section 1: a `putfield` narrows the value to the field's type, and a `getfield` of a `byte` or `short`
// field sign-extends, of a `char` zero-extends, of a `boolean` gives 0 or 1). 65535 is -1 as a `byte` and as a `short`, 65535 as a
// `char`, and `true` as a `boolean`. `store65535` writes the constant through the four casts, `storeAny` any `int` through the same
// casts, `load` reads the four together into one `int` that tells them apart, and `roundTrip` does all three in one method, so a field
// that is stored or loaded with the wrong width shows in the result. `store65535` and `roundTrip` fix 65535 whatever `v` is.
public final class FieldNarrowTogether {
    static void store65535(Narrow n) {
        n.b = (byte) 65535;
        n.s = (short) 65535;
        n.c = (char) 65535;
        n.z = 65535 != 0;
    }

    static void storeAny(Narrow n, int v) {
        n.b = (byte) v;
        n.s = (short) v;
        n.c = (char) v;
        n.z = (v & 1) != 0;
    }

    static int load(Narrow n) {
        return (((n.b * 31 + n.s) * 31 + n.c) * 31) + (n.z ? 1 : 0);
    }

    static int roundTrip(Narrow n, int v) {
        store65535(n);
        int a = load(n);
        storeAny(n, v);
        return a * 7 + load(n);
    }
}

final class Narrow {
    byte b;
    short s;
    char c;
    boolean z;
}
