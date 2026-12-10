package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;

import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.analysis.SimpleVerifier;

/** L12's array joins and L36's array casts, by the type rules rather than by stripping descriptors (round 1 F1). */
@Tag("fast")
class ArrayTypesTest {
    @Test void arrayValuesKeepThePinnedVerifiersLeafNormalization() {
        SimpleVerifier pinned = new SimpleVerifier();
        TypeAnalysis.Verifier verifier = new TypeAnalysis.Verifier(Type.getObjectType("p/A"), World.m3());
        for (String leaf : List.of("Z", "B", "C", "S", "I", "J", "F", "D", "Ljava/lang/String;", "Lnull;")) {
            for (int dimensions : List.of(1, 2, 255)) {
                Type type = Type.getType("[".repeat(dimensions) + leaf);
                assertEquals(pinned.newValue(type), verifier.newValue(type), type.getDescriptor());
            }
        }
        // Before L12 the analysis can also see a malformed cast descriptor: keep ASM's leaf normalization there too.
        Type malformed = Type.getType("[[Iextra");
        assertEquals(pinned.newValue(malformed), verifier.newValue(malformed));
    }

    @Test void joinsKeepTheCommonReferenceArrayPrefix() {
        String[][] joins = {
            {"[I", "[I", "[I"}, {"[I", "[J", "Ljava/lang/Object;"},
            {"[[I", "[[J", "[Ljava/lang/Object;"}, {"[[[I", "[[[J", "[[Ljava/lang/Object;"},
            {"[I", "[[I", "Ljava/lang/Object;"}, {"[[I", "[[[I", "[Ljava/lang/Object;"},
            {"[Ljava/lang/String;", "[Ljava/lang/Integer;", "[Ljava/lang/Object;"},
            {"[[Ljava/lang/String;", "[[Ljava/lang/Integer;", "[[Ljava/lang/Object;"},
            {"[[I", "[Ljava/lang/Object;", "[Ljava/lang/Object;"},
            {"[[I", "[[Ljava/lang/Object;", "[Ljava/lang/Object;"},
            {"[[I", "[[[Ljava/lang/Object;", "[Ljava/lang/Object;"},
            {"[[[I", "[[Ljava/lang/String;", "[[Ljava/lang/Object;"},
            {"[[I", "[Ljava/lang/Cloneable;", "[Ljava/lang/Object;"},
            {"[[I", "Ljava/lang/Object;", "Ljava/lang/Object;"},
            {"[[I", "Lnull;", "[[I"},
            // ASM's null sentinel obeys the same join rule when it is a reference component.
            {"[Lnull;", "[Ljava/lang/String;", "[Ljava/lang/String;"},
            {"[Lnull;", "[[I", "[[I"}, {"[[Lnull;", "[I", "Ljava/lang/Object;"},
        };
        for (String[] row : joins) {
            Type t = Type.getType(row[0]);
            Type u = Type.getType(row[1]);
            assertEquals(row[2], TypeAnalysis.mergeTypes(t, u).getDescriptor(), row[0] + " joined with " + row[1]);
            assertEquals(row[2], TypeAnalysis.mergeTypes(u, t).getDescriptor(), row[1] + " joined with " + row[0]);
        }
    }

    @Test void castsOfPrimitiveAndClassArraysAgreeWithTheJvmInBothDimensionOrders() throws Exception {
        World world = new World(ClassPath.ofClasses(Map.of()), true);
        // Class-typed source leaves are checked by the JVM. Interface-typed sources have L36's stricter rule, tested in ExceptionLinkTest.
        for (Class<?> sourceLeaf : List.of(int.class, long.class, Object.class, String.class, Integer.class)) {
            for (Class<?> targetLeaf : List.of(int.class, long.class, Object.class, String.class, Number.class, Cloneable.class, java.io.Serializable.class)) {
                Class<?> from = sourceLeaf;
                for (int fd = 1; fd <= 3; fd++) {
                    from = from.arrayType();
                    Class<?> to = targetLeaf;
                    for (int td = 1; td <= 3; td++) {
                        to = to.arrayType();
                        assertEquals(to.isAssignableFrom(from),
                                TypeAnalysis.castCannotThrow(world, "p/A", Type.getType(from), to.descriptorString()),
                                from.descriptorString() + " to " + to.descriptorString());
                    }
                }
            }
        }
    }
}
