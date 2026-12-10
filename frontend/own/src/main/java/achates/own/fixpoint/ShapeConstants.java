package achates.own.fixpoint;

import achates.ir.Ir;
import java.nio.charset.StandardCharsets;
import java.util.HexFormat;
import java.util.List;
import java.util.StringJoiner;

/** Literal values from validated 2.7 records; no extraction or initialization (docs/naming.md, "Extracted constants"). */
final class ShapeConstants {
    private ShapeConstants() {}

    private static final String NAMESPACE = "«#constants».";
    private static final String SOME = ShapeNames.ROOT + "Option.some ";

    /** The three UTF-8 encodings are separated, so neither a descriptor nor a class boundary can collide. */
    static String name(Ir.FieldKey key) {
        return NAMESPACE + "f_" + hex(key.className()) + "_" + hex(key.name()) + "_" + hex(key.type().descriptor());
    }

    static String reference(Ir.FieldKey key) {
        return ShapeNames.ROOT + name(key);
    }

    private static String hex(String value) {
        return HexFormat.of().formatHex(value.getBytes(StandardCharsets.UTF_8));
    }

    /** A total getstatic of the extracted value, widened like the existing field-read table. */
    static String read(Ir.FieldKey key) {
        String ref = reference(key);
        if (!(key.type() instanceof Ir.Prim type)) return ref;
        return switch (type) {
            case Z -> ShapeNames.ROOT + "Java.ofBool " + ref;
            case B -> ShapeNames.ROOT + "Java.ofByte " + ref;
            case S -> ShapeNames.ROOT + "Java.ofShort " + ref;
            case C -> ShapeNames.ROOT + "Java.ofChar " + ref;
            case I, J -> ref;
            case V -> throw new IllegalStateException("internal: a void constant field");
        };
    }
}
