package p;

import org.junit.jupiter.api.Tag;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/** X2's question without a halt: the second invocation's JVM is killed by SIGKILL (as by a cgroup's OOM killer). */
@Tag("deep")
class LateKill {
    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void everyMethodAgrees(String compiler) throws Exception {
        if (compiler.equals("ecj")) {
            new ProcessBuilder("kill", "-9", Long.toString(ProcessHandle.current().pid())).start().waitFor();
            Thread.sleep(10_000);
        }
    }
}
