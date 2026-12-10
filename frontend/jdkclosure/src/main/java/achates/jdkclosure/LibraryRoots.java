package achates.jdkclosure;

import achates.lift.ClassPath;
import achates.lift.LibraryExceptions;
import achates.lift.LiftFailure;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import org.objectweb.asm.tree.MethodNode;

/**
 * KS4's constructors (docs/ir-spec.md 2.6.1; M6-T2d-f1), read from the sentence and never from a list of classes or constructors.
 *
 * <p>The sentence is the lifter's {@link LibraryExceptions#modeled}, called here as it is. The class path it is asked on is the jar
 * alone, every class a platform class of the pinned library, which is how the lifter's index holds the pinned jar (2.6). It is
 * made of the bytes {@link KotlinJar} hashed and parsed, so a copy of the jar with other bytes is read as the sentence reads it. For
 * each class of the jar that the function models, the roots are the constructors of L35's two descriptors that the class declares:
 * the function reads those two descriptors only, so no other constructor of a modeled class is called in a model.
 */
final class LibraryRoots {
    /** L35's descriptors, the only ones KS4 reads (2.6.1: "L35's descriptors (`()V`, `(Ljava/lang/String;)V`)"). */
    private static final Set<String> L35_DESCRIPTORS = Set.of("()V", "(Ljava/lang/String;)V");

    private LibraryRoots() {}

    /** Sorted by {@link MethodId}'s order; empty when the image has no jar. */
    static List<MethodId> constructors(JdkImage image) throws IOException {
        KotlinJar jar = image.kotlin();
        if (jar == null) return List.of();
        Map<String, byte[]> binary = new TreeMap<>();
        jar.bytes.forEach((internal, bytes) -> binary.put(internal.replace('/', '.'), bytes));
        // Every class of the jar is a platform class of this path, as in a run whose class path is the pinned jar alone.
        ClassPath path = ClassPath.ofClasses(binary, binary.keySet());
        List<MethodId> roots = new ArrayList<>();
        for (var entry : jar.classes.entrySet()) {
            String internal = entry.getKey();
            if (!image.isJarClass(internal)) continue; // the image wins even for a duplicate jar name
            boolean modeled;
            try {
                modeled = LibraryExceptions.modeled(path, internal.replace('/', '.'));
            } catch (LiftFailure e) {
                // A class that the function could not judge is never a class left out of the reach.
                throw new IOException("KS4's function stopped on " + internal + ": " + e.getMessage(), e);
            }
            if (!modeled) continue;
            for (MethodNode method : entry.getValue().methods) {
                if (method.name.equals("<init>") && L35_DESCRIPTORS.contains(method.desc)) {
                    roots.add(new MethodId(internal, method.name, method.desc));
                }
            }
        }
        return roots.stream().distinct().sorted().toList();
    }
}
