package achates.emit;

import achates.ir.Ir;
import java.nio.charset.StandardCharsets;
import java.util.HexFormat;
import java.util.List;
import java.util.StringJoiner;

/** Literal values from validated 2.7 records; no extraction or initialization (docs/naming.md, "Extracted constants"). */
final class ConstantEmitter {
    private ConstantEmitter() {}

    private static final String NAMESPACE = "«#constants».";
    private static final String SOME = LeanNames.ROOT + "Option.some ";

    /** The three UTF-8 encodings are separated, so neither a descriptor nor a class boundary can collide. */
    static String name(Ir.FieldKey key) {
        return NAMESPACE + "f_" + hex(key.className()) + "_" + hex(key.name()) + "_" + hex(key.type().descriptor());
    }

    static String reference(Ir.FieldKey key) {
        return LeanNames.ROOT + name(key);
    }

    private static String hex(String value) {
        return HexFormat.of().formatHex(value.getBytes(StandardCharsets.UTF_8));
    }

    private static String node(Ir.FieldKey key, int id) {
        return name(key) + "_a" + id;
    }

    /** This entry is used only for nonempty records; the old empty module stays byte for byte. */
    static String module(List<Ir.Constant> constants, String prefix) {
        StringBuilder out = new StringBuilder(prefix);
        out.append("set_option maxRecDepth ").append(LeanEmitter.MAX_REC_DEPTH).append("\n");
        for (Ir.Constant constant : constants) {
            Ir.FieldKey key = constant.key();
            switch (constant) {
                case Ir.ScalarConstant scalar -> definition(out, name(key), LeanEmitter.leanType(key.type()),
                        scalar((Ir.Prim) key.type(), scalar.value()));
                case Ir.ArrayConstant array -> {
                    // Child ids precede their parents. Each node has its own declaration, including empty nodes.
                    for (Ir.ConstantArray a : array.arrays()) {
                        StringJoiner elements = new StringJoiner(", ");
                        for (Ir.ConstantElement element : a.elements()) {
                            elements.add(switch (element) {
                                case Ir.ScalarElement s -> scalar((Ir.Prim) a.type().element(), s.value());
                                case Ir.ArrayElement child -> SOME + LeanNames.ROOT + node(key, child.id());
                            });
                        }
                        String type = LeanNames.ROOT + "JArray " + LeanEmitter.paren(LeanEmitter.leanType(a.type().element()));
                        definition(out, node(key, a.id()), type, "⟨[" + elements + "], by decide⟩");
                    }
                    definition(out, name(key), LeanEmitter.leanType(key.type()), SOME + LeanNames.ROOT + node(key, array.root()));
                }
            }
        }
        return out.toString();
    }

    private static void definition(StringBuilder out, String name, String type, String value) {
        out.append("\ndef ").append(name).append(" : ").append(type).append(" := ").append(value).append('\n');
    }

    /** Boundary literals; reads extend narrow fields separately at their JVM access width. */
    private static String scalar(Ir.Prim type, String value) {
        if (type == Ir.Type.Z) {
            return LeanNames.ROOT + "Bool." + (value.equals("1") ? "true" : "false");
        }
        int width = switch (type) {
            case B -> 8;
            case S, C -> 16;
            case I -> 32;
            case J -> 64;
            case Z, V -> throw new IllegalStateException("internal: unsupported constant vector type " + type);
        };
        return value.startsWith("-") ? "(-" + value.substring(1) + "#" + width + ")" : value + "#" + width;
    }

    /** A total getstatic of the extracted value, widened like the existing field-read table. */
    static String read(Ir.FieldKey key) {
        String ref = reference(key);
        if (!(key.type() instanceof Ir.Prim type)) return ref;
        return switch (type) {
            case Z -> LeanNames.ROOT + "Java.ofBool " + ref;
            case B -> LeanNames.ROOT + "Java.ofByte " + ref;
            case S -> LeanNames.ROOT + "Java.ofShort " + ref;
            case C -> LeanNames.ROOT + "Java.ofChar " + ref;
            case I, J -> ref;
            case V -> throw new IllegalStateException("internal: a void constant field");
        };
    }
}
