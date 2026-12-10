package achates.jdkclosure;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

/** E1 of M5 plus KU1 of M6, as exact lists; the reach's KS4 constructors come from the jar by 2.6.1's sentence. */
public final class ModelRoots {
    private ModelRoots() {}
    public static List<MethodId> all() {
        List<MethodId> roots = new ArrayList<>();
        roots.add(new MethodId("java/lang/System", "arraycopy", "(Ljava/lang/Object;ILjava/lang/Object;II)V"));
        for (String type : List.of("I", "J")) {
            roots.add(new MethodId("java/lang/Math", "abs", "(" + type + ")" + type));
            for (String name : List.of("min", "max")) {
                roots.add(new MethodId("java/lang/Math", name, "(" + type + type + ")" + type));
            }
            String owner = type.equals("I") ? "java/lang/Integer" : "java/lang/Long";
            for (String name : List.of("numberOfLeadingZeros", "numberOfTrailingZeros", "bitCount")) {
                roots.add(new MethodId(owner, name, "(" + type + ")I"));
            }
            for (String name : List.of("rotateLeft", "rotateRight")) {
                roots.add(new MethodId(owner, name, "(" + type + "I)" + type));
            }
        }
        for (String type : List.of("I", "J", "B", "S", "C", "Z")) {
            roots.add(new MethodId("java/util/Arrays", "fill", "([" + type + type + ")V"));
            roots.add(new MethodId("java/util/Arrays", "fill", "([" + type + "II" + type + ")V"));
            roots.add(new MethodId("java/util/Arrays", "copyOf", "([" + type + "I)[" + type));
        }
        roots.addAll(unsignedJdk());
        return roots.stream().sorted().toList();
    }

    public static List<MethodId> unsignedJdk() {
        List<MethodId> roots = new ArrayList<>();
        for (String type : List.of("I", "J")) {
            String owner = type.equals("I") ? "java/lang/Integer" : "java/lang/Long";
            for (String name : List.of("divideUnsigned", "remainderUnsigned", "compareUnsigned")) {
                roots.add(new MethodId(owner, name, "(" + type + type + ")" + (name.equals("compareUnsigned") ? "I" : type)));
            }
        }
        roots.add(new MethodId("java/lang/Integer", "toUnsignedLong", "(I)J"));
        return roots.stream().sorted().toList();
    }

    public static List<MethodId> kotlin() {
        return List.of(new MethodId("kotlin/UInt", "constructor-impl", "(I)I"),
                new MethodId("kotlin/ULong", "constructor-impl", "(J)J"),
                new MethodId("kotlin/UByte", "constructor-impl", "(B)B"),
                new MethodId("kotlin/UShort", "constructor-impl", "(S)S"),
                new MethodId("kotlin/jvm/internal/Intrinsics", "compare", "(II)I"),
                new MethodId("kotlin/UnsignedKt", "uintCompare", "(II)I"),
                new MethodId("kotlin/UnsignedKt", "ulongCompare", "(JJ)I")).stream().sorted().toList();
    }

    /** L29's four signatures: exact, as the text gives them. Each takes the caller's object as its first argument (N9). */
    public static List<MethodId> l29() {
        return List.of(
                new MethodId("kotlin/jvm/internal/Intrinsics", "checkNotNullParameter", "(Ljava/lang/Object;Ljava/lang/String;)V"),
                new MethodId("kotlin/jvm/internal/Intrinsics", "checkNotNull", "(Ljava/lang/Object;)V"),
                new MethodId("kotlin/jvm/internal/Intrinsics", "checkNotNull", "(Ljava/lang/Object;Ljava/lang/String;)V"),
                new MethodId("kotlin/jvm/internal/Intrinsics", "checkNotNullExpressionValue", "(Ljava/lang/Object;Ljava/lang/String;)V")).stream().sorted().toList();
    }

    /**
     * Every trusted call of the standard library (N12): the K rows, L29's four signatures, and KS4's constructors, which the image's
     * jar gives through 2.6.1's sentence ({@link LibraryRoots}), never a list. Twenty at the pin.
     */
    public static List<MethodId> reach(JdkImage image) throws IOException {
        List<MethodId> roots = new ArrayList<>(kotlin());
        roots.addAll(l29());
        roots.addAll(LibraryRoots.constructors(image));
        return roots.stream().distinct().sorted().toList();
    }
}
