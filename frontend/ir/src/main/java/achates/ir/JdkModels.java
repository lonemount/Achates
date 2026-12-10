package achates.ir;

import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * The exact admitted E1 rows of ir-spec 7.2, with the names of naming.md and
 * the E3 body closures pinned by docs/jdk-model-closure.txt. No name-pattern lookup.
 * A caller must give a document's method records precedence over this table.
 */
public final class JdkModels {
    private JdkModels() {}

    public static final String ARRAYCOPY = "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V";

    /** Descriptor boundary types; arraycopy's placeholder [I is specialized by E2 at each site. */
    public record Row(String id, List<Ir.Type> params, Ir.Type ret, String model, List<Integer> writes,
            List<String> closure) {
        public Row {
            params = List.copyOf(params);
            writes = List.copyOf(writes);
            closure = List.copyOf(closure);
        }

        public boolean arraycopy() { return id.equals(ARRAYCOPY); }
        public String module() { return "AchatesExec." + model.substring(0, model.lastIndexOf('.')); }
    }

    private static final Map<String, Row> ROWS = rows();

    public static Row lookup(String id) { return ROWS.get(id); }
    public static List<Row> admitted() { return List.copyOf(ROWS.values()); }

    /** The only arraycopy specializations, with Z distinct from B. */
    public static boolean primitiveArray(Ir.Type type) {
        return type instanceof Ir.ArrayType a && a.element() instanceof Ir.Prim p && p != Ir.Prim.V;
    }

    private static Map<String, Row> rows() {
        Map<String, Row> out = new LinkedHashMap<>();
        add(out, ARRAYCOPY, List.of(Ir.Type.valueOf("[I"), Ir.Type.I, Ir.Type.valueOf("[I"), Ir.Type.I, Ir.Type.I),
                Ir.Type.V, "Jdk.System.arraycopy", List.of(2), List.of());
        for (String t : List.of("I", "J")) {
            for (String name : List.of("abs", "min", "max")) {
                List<Ir.Type> params = name.equals("abs") ? List.of(Ir.Type.valueOf(t))
                        : List.of(Ir.Type.valueOf(t), Ir.Type.valueOf(t));
                add(out, "java.lang.Math#" + name + "(" + (name.equals("abs") ? t : t + t) + ")" + t,
                        params, Ir.Type.valueOf(t), "Jdk.Math." + name + "_" + t.toLowerCase(java.util.Locale.ROOT), List.of(), List.of());
            }
        }
        for (String cls : List.of("Integer", "Long")) {
            String t = cls.equals("Integer") ? "I" : "J";
            for (String name : List.of("numberOfLeadingZeros", "numberOfTrailingZeros", "bitCount", "rotateLeft", "rotateRight")) {
                boolean rotate = name.equals("rotateLeft") || name.equals("rotateRight");
                add(out, "java.lang." + cls + "#" + name + "(" + t + (rotate ? "I" : "") + ")" + (rotate ? t : "I"),
                        rotate ? List.of(Ir.Type.valueOf(t), Ir.Type.I) : List.of(Ir.Type.valueOf(t)),
                        rotate ? Ir.Type.valueOf(t) : Ir.Type.I, "Jdk." + cls + "." + name, List.of(),
                        cls.equals("Long") && name.startsWith("numberOf") ? List.of("java.lang.Integer#" + name + "(I)I") : List.of());
            }
        }
        for (String t : List.of("I", "J", "B", "S", "C", "Z")) {
            Ir.Type array = Ir.Type.valueOf("[" + t);
            String suffix = t.toLowerCase(java.util.Locale.ROOT);
            add(out, "java.util.Arrays#fill([" + t + t + ")V", List.of(array, Ir.Type.valueOf(t)),
                    Ir.Type.V, "Jdk.Arrays.fill_" + suffix, List.of(0), List.of());
            add(out, "java.util.Arrays#copyOf([" + t + "I)[" + t, List.of(array, Ir.Type.I),
                    array, "Jdk.Arrays.copyOf_" + suffix, List.of(), List.of("java.lang.Math#min(II)I", ARRAYCOPY));
        }
        // KU2's seven J rows. Only admitted root rows in the reviewed E3 body closure
        // enter externals: Integer's divide/remainder call toUnsignedLong; the signed
        // compare helpers are closure edges but have no independent model row.
        for (String cls : List.of("Integer", "Long")) {
            Ir.Type t = cls.equals("Integer") ? Ir.Type.I : Ir.Type.J;
            for (String name : List.of("divideUnsigned", "remainderUnsigned", "compareUnsigned")) {
                Ir.Type ret = name.equals("compareUnsigned") ? Ir.Type.I : t;
                List<String> dependencies = cls.equals("Integer") && !name.equals("compareUnsigned")
                        ? List.of("java.lang.Integer#toUnsignedLong(I)J") : List.of();
                add(out, "java.lang." + cls + "#" + name + "(" + t.descriptor() + t.descriptor() + ")" + ret.descriptor(),
                        List.of(t, t), ret, "Jdk." + cls + "." + name, List.of(), dependencies);
            }
        }
        add(out, "java.lang.Integer#toUnsignedLong(I)J", List.of(Ir.Type.I), Ir.Type.J,
                "Jdk.Integer.toUnsignedLong", List.of(), List.of());
        // KU2/KU5: the seven K roots, after approved promise v4. A closure edge
        // appears here only when it also has an admitted model of its own.
        add(out, "kotlin.UInt#constructor-impl(I)I", List.of(Ir.Type.I), Ir.Type.I,
                "Jdk.Kotlin.uintConstructor", List.of(), List.of());
        add(out, "kotlin.ULong#constructor-impl(J)J", List.of(Ir.Type.J), Ir.Type.J,
                "Jdk.Kotlin.ulongConstructor", List.of(), List.of());
        add(out, "kotlin.UByte#constructor-impl(B)B", List.of(Ir.Type.B), Ir.Type.B,
                "Jdk.Kotlin.ubyteConstructor", List.of(), List.of());
        add(out, "kotlin.UShort#constructor-impl(S)S", List.of(Ir.Type.S), Ir.Type.S,
                "Jdk.Kotlin.ushortConstructor", List.of(), List.of());
        add(out, "kotlin.jvm.internal.Intrinsics#compare(II)I", List.of(Ir.Type.I, Ir.Type.I), Ir.Type.I,
                "Jdk.Kotlin.compare_i", List.of(), List.of());
        add(out, "kotlin.UnsignedKt#uintCompare(II)I", List.of(Ir.Type.I, Ir.Type.I), Ir.Type.I,
                "Jdk.Kotlin.uintCompare", List.of(), List.of("kotlin.jvm.internal.Intrinsics#compare(II)I"));
        add(out, "kotlin.UnsignedKt#ulongCompare(JJ)I", List.of(Ir.Type.J, Ir.Type.J), Ir.Type.I,
                "Jdk.Kotlin.ulongCompare", List.of(), List.of());
        return Collections.unmodifiableMap(out);
    }

    private static void add(Map<String, Row> out, String id, List<Ir.Type> params, Ir.Type ret, String model,
            List<Integer> writes, List<String> dependencies) {
        List<String> closure = new ArrayList<>();
        closure.add(id);
        closure.addAll(dependencies);
        if (out.put(id, new Row(id, params, ret, model, writes, closure)) != null) {
            throw new IllegalStateException("duplicate JDK row: " + id);
        }
    }
}
