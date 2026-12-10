package narrow;

/**
 * Oracle for docs/ir-spec.md L7 and A1 (reviewer, M1-T1a). Not a fixture: tools/Patch.java rewrites
 * the descriptor constant "(I)I" of this class to "(Z)Z" after javac, which makes `id` a
 * `boolean id(boolean)` whose body is `iload_0; ireturn` with no `& 1` of its own, and makes `call`
 * pass any int as its argument. `call` keeps the descriptor `(II)I`, so it returns the raw int that
 * `id`'s `ireturn` produced. JVMS §6.5 `ireturn` says a boolean method narrows with `& 1`.
 */
public class ZZ {
    static int id(int p) { return p; }
    public static int call(int v, int unused) { return id(v); }
}
