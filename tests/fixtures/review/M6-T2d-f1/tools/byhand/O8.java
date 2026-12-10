package achates.lift;

import java.util.Map;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Opcodes;

/** By hand (O8): the lifter's own link check on a class extending sun.security.util.Cache, which java.base exports to named modules only. */
public final class O8 {
    public static void main(String[] a) throws Exception {
        ClassWriter w = new ClassWriter(0);
        w.visit(Opcodes.V21, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER | Opcodes.ACC_ABSTRACT, "review/O8Sub", null, "sun/security/util/Cache", null);
        w.visitEnd();
        byte[] b = w.toByteArray();
        JvmVerifier v = new JvmVerifier(ClassPath.ofClasses(Map.of("review.O8Sub", b)), Map.of("review.O8Sub", b));
        JvmVerifier.Result r = v.link("review.O8Sub");
        System.out.println("measurement problem: " + JvmVerifier.measurementProblem() + "; link: " + r.outcome() + " " + r.failure());
    }
}
