package achates.lift;

import achates.ir.Ir;
import java.nio.file.Path;
import java.util.List;

/**
 * The main class of the JVM that {@link VerifierTest} starts with {@code -Xverify:none}: lifts one method from a class path
 * directory and says what happened on one line.
 */
public final class VerifierChild {
    private VerifierChild() {}

    public static void main(String[] args) throws Exception {
        ClassPath classPath = ClassPath.of(List.of(Path.of(args[0])));
        try {
            Ir.Document doc = Lifter.lift(classPath, List.of(args[1]), Ir.Compiler.assembler);
            System.out.println("lifted " + doc.methods().get(0).getClass().getSimpleName());
        } catch (LiftFailure e) {
            System.out.println("failure " + e.getMessage().replace('\n', ' '));
        }
    }
}
