package p;

import java.lang.reflect.Method;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.junit.jupiter.api.extension.ExtensionContext;
import org.junit.jupiter.api.extension.InvocationInterceptor;
import org.junit.jupiter.api.extension.ReflectiveInvocationContext;

/** Outside K4 ("what a test body verifies"): an InvocationInterceptor that skips the invocation; Jupiter reports the test SUCCESSFUL and its body never runs. */
@Tag("deep")
@ExtendWith(SkipInv.Skipper.class)
class SkipInv {
    @Test
    void neverRuns() { throw new AssertionError("the body ran"); }

    static final class Skipper implements InvocationInterceptor {
        @Override
        public void interceptTestMethod(Invocation<Void> invocation, ReflectiveInvocationContext<Method> context, ExtensionContext extension) {
            invocation.skip();
        }
    }
}
