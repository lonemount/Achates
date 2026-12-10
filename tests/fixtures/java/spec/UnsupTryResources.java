// achates-fixture
// source: jvm-spec
// feature: UnsupTryResources
// compilers: javac, ecj
// milestone: M2
// verdict: REJECT
// reason: EXCEPTION_HANDLER, UNKNOWN_EXTERNAL
// evidence: none

package spec;

// try-with-resources (JLS 14.20.3): `new` of a resource, a handler that calls `close()` and `addSuppressed`, and `athrow`: EXCEPTION_HANDLER. From
// M4 `new Res`, its constructor, `close()` (`Res` is an analysed final class: `exact`, modeled) are translated; the one callee with no model is
// `Throwable.addSuppressed` (platform, L34 step 3, 7.1): `UNKNOWN_EXTERNAL`. `Res` is a helper: only `UnsupTryResources`' methods are judged.
public final class UnsupTryResources {
    static final class Res implements AutoCloseable {
        @Override
        public void close() { }
    }
    static int useResource(int a) {
        try (Res r = new Res()) {
            return a + 1;
        }
    }
    static int useResourceLocal(int a) {
        int s = 0;
        try (Res r = new Res()) {
            s = a * 2;
        }
        return s;
    }
}
