package narrow;

/**
 * Oracle for docs/ir-spec.md A1 (reviewer, M1-T1a). Not a fixture: tools/Patch.java rewrites "(I)I"
 * to "(Z)I", so `id` is an `int id(boolean)` that returns its argument unchanged. The JVMS does not
 * narrow arguments, so `call(2, 0)` is 2: an invoker can hand a boolean parameter any int (A1).
 */
public class ZI {
    static int id(int p) { return p; }
    public static int call(int v, int unused) { return id(v); }
}
