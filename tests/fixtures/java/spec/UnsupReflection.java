// achates-fixture
// source: jvm-spec
// feature: UnsupReflection
// compilers: javac, ecj
// milestone: M5
// verdict: REJECT
// evidence: none
// method: byName
// reason: UNSUPPORTED_TYPE:Ljava/lang/String;, UNKNOWN_EXTERNAL:java.lang.Class#forName(Ljava/lang/String;)Ljava/lang/Class;
// method: literalName
// reason: UNSUPPORTED_INSN:ldc, UNKNOWN_EXTERNAL:java.lang.Class#forName(Ljava/lang/String;)Ljava/lang/Class;
// method: classNameOf
// reason: UNKNOWN_EXTERNAL:java.lang.Object#getClass()Ljava/lang/Class;, UNKNOWN_EXTERNAL:java.lang.Class#getName()Ljava/lang/String;

package spec;

// Reflection is outside the supported subset. `Class.forName(String)` is a static platform method that is no row of docs/ir-spec.md
// 7.2: `UNKNOWN_EXTERNAL` with its id. `byName` takes the name as a `String` parameter (`UNSUPPORTED_TYPE:Ljava/lang/String;`,
// docs/ir-spec.md section 7); `literalName` passes a constant, an `ldc` of a `String` that neither L29 nor L35 takes
// (`UNSUPPORTED_INSN:ldc`). `classNameOf` asks an array for `getClass().getName()`: `getClass()` resolves to `Object`'s method and
// `getName()` to `Class`'s, each declared by a platform class, so each is `UNKNOWN_EXTERNAL` (L34 step 3; no IDENTITY, which is for
// `hashCode`). The `Class` and `String` results are dropped, so neither adds a type reason.
public final class UnsupReflection {
    static int byName(String name) throws ClassNotFoundException {
        Class.forName(name);
        return 1;
    }

    static int literalName(int x) throws ClassNotFoundException {
        Class.forName("java.lang.String");
        return x;
    }

    static int classNameOf(int[] a) {
        a.getClass().getName();
        return a.length;
    }
}
