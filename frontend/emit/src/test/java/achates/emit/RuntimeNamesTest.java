package achates.emit;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import java.util.TreeSet;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Stream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * Every {@code _root_.Java.<name>} that the emitter can write is one of the runtime's sealed operations (decision "D2 sealed", item 2; M3-T4b): the
 * names it derives from the IR (the operation of a node, the element type of an array) are listed from the same tables the translator uses,
 * and compared with the {@code sealed def}s of {@code lean/AchatesExec/Java}; and the {@code Java.} names in the text of the examples are among them.
 */
@Tag("fast")
class RuntimeNamesTest {
    private static final Pattern SEALED = Pattern.compile("(?m)^sealed def (\\w+)");
    private static final Pattern USED = Pattern.compile("_root_\\.Java\\.(\\w+)");

    private static Set<String> sealedOperations() throws IOException {
        Set<String> names = new TreeSet<>();
        try (Stream<Path> files = Files.list(LeanScratch.leanDir().resolve("AchatesExec/Java"))) {
            for (Path f : (Iterable<Path>) files.filter(x -> x.toString().endsWith(".lean"))::iterator) {
                Matcher m = SEALED.matcher(Files.readString(f));
                while (m.find()) {
                    names.add(m.group(1));
                }
            }
        }
        return names;
    }

    /** The names that {@link Translator} derives: one for each operation of the IR, each element type, each leaf, and the fixed names of the checks. */
    static Set<String> derived() {
        Set<String> names = new TreeSet<>();
        for (Ir.UnOp o : Ir.UnOp.values()) {
            names.add(o.name());
        }
        for (Ir.BinOp o : Ir.BinOp.values()) {
            names.add(o.name());
        }
        for (Ir.ConvOp o : Ir.ConvOp.values()) {
            names.add(o.name());
        }
        for (Ir.CmpOp o : Ir.CmpOp.values()) {
            names.add(o.name());
        }
        for (Ir.NullOp o : Ir.NullOp.values()) {
            names.add(o.name());
        }
        for (String leaf : List.of("Z", "B", "S", "C", "I", "J")) {
            Ir.ArrayType t = (Ir.ArrayType) Ir.Type.valueOf("[" + leaf);
            names.add(Translator.loadOp(t));
            names.add(Translator.storeOp(t));
            names.add("newarray" + Translator.leaf(t));
            names.add("multianewarray" + Translator.leaf((Ir.ArrayType) Ir.Type.valueOf("[[" + leaf)));
        }
        for (Ir.Type t : List.of(Ir.Type.Z, Ir.Type.B, Ir.Type.S, Ir.Type.C, Ir.Type.I, Ir.Type.J, Ir.Type.valueOf("Lp/A;"), Ir.Type.valueOf("[I"))) {
            names.add(Translator.fieldOp("getfield", t));
            names.add(Translator.fieldOp("putfield", t));
        }
        Ir.ArrayType rows = (Ir.ArrayType) Ir.Type.valueOf("[[I");
        names.add(Translator.loadOp(rows));
        names.add(Translator.storeOp(rows));
        names.addAll(List.of("checkDivisor", "checkNonnull", "checkIndex", "checkNewsize", "arraylength"));
        return names;
    }

    @Test
    void everyNameTheTranslatorDerivesIsASealedOperation() throws Exception {
        Set<String> sealed = sealedOperations();
        assertEquals(87, sealed.size(), "the M4 sealed operation set");
        List<String> missing = new ArrayList<>(derived());
        missing.removeAll(sealed);
        assertEquals(List.of(), missing, "names the emitter can write that the runtime does not define as sealed operations");
    }

    @Test
    void theJavaNamesInTheTextOfTheShapesAreSealedOperations() throws Exception {
        Set<String> sealed = sealedOperations();
        Set<String> used = new TreeSet<>();
        Emitted e = LeanEmitter.emit(Samples.document(new ArrayList<>(ArraysTest.shapes())));
        for (String text : e.files().values()) {
            Matcher m = USED.matcher(text);
            while (m.find()) {
                used.add(m.group(1));
            }
        }
        assertTrue(used.size() >= 15, "names used: " + used);
        used.removeAll(sealed);
        assertEquals(Set.of(), used);
    }
    @Test
    void theJavaNamesInEveryM4ExampleAreSealedOperations() throws Exception {
        Set<String> sealed = sealedOperations();
        Set<String> used = new TreeSet<>();
        for (SpecExamples.Example example : SpecExamples.loadM4().values()) {
            for (String text : LeanEmitter.emit(example.document()).files().values()) {
                Matcher m = USED.matcher(text);
                while (m.find()) used.add(m.group(1));
            }
        }
        used.removeAll(sealed);
        assertEquals(Set.of(), used);
    }

}
