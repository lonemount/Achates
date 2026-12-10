// achates-fixture
// source: jvm-spec
// feature: FieldDefaults
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: defInt
// method: defLong
// method: defByte
// method: defShort
// method: defChar
// method: defBool
// method: allZero
// method: afterWrite
// method: Defaults#<init>()V
// method: NullArray#<init>()V
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none
// method: NullObject#<init>()V
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none
// method: nullArrayRead
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:spec.NullArray#<init>()V
// evidence: none
// method: nullObjectRead
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:spec.NullObject#<init>()V
// evidence: none

package spec;

// A new object has every field zero: 0 for the numeric types, `false` for a boolean, `null` for an array or a class type
// (JVMS 6.5 `new`, 2.3 and 2.4; docs/ir-spec.md section 1). The first eight methods read a field of a freshly constructed
// `Defaults` with no write in between, one field type at a time and then all together; `afterWrite` writes one field and
// reads the others, which are still at their defaults.
// `null` is the default of a field of an array or class type, and the model has no `null` for it (docs/ownership.md,
// `field-nonnull`): a constructor that leaves such a field unassigned is rejected, `NULLABLE_FIELD` (rule 3, a
// return while the field is not definitely assigned), and a method that builds the object with it has no model of the
// callee, `UNKNOWN_EXTERNAL` with the constructor's id (`callee-models`, example 20's `readBack`).
public final class FieldDefaults {
    static int defInt() { return new Defaults().i; }
    static long defLong() { return new Defaults().l; }
    static byte defByte() { return new Defaults().b; }
    static short defShort() { return new Defaults().s; }
    static char defChar() { return new Defaults().c; }
    static boolean defBool() { return new Defaults().z; }
    static long allZero() {
        Defaults d = new Defaults();
        return d.i + d.l + d.b + d.s + d.c + (d.z ? 1 : 0);
    }
    static long afterWrite(int x) {
        Defaults d = new Defaults();
        d.s = (short) x;
        return d.i + d.l + d.b + d.s + d.c + (d.z ? 1 : 0);
    }
    static int nullArrayRead() { NullArray a = new NullArray(); return a.w == null ? 1 : 0; }
    static int nullObjectRead() { NullObject o = new NullObject(); return o.d == null ? 1 : 0; }
}

final class Defaults {
    int i;
    long l;
    byte b;
    short s;
    char c;
    boolean z;
}

final class NullArray {
    int[] w;
}

final class NullObject {
    Defaults d;
}
