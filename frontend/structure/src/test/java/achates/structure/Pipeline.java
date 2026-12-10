package achates.structure;

import static org.junit.jupiter.api.Assertions.assertInstanceOf;

import achates.ir.Ir;
import achates.lift.BlockForm;
import achates.lift.ClassPath;
import achates.lift.Lifter;
import java.util.List;
import java.util.Map;

/** The lifter's block form and the structurer, run on compiled classes. */
final class Pipeline {
    private Pipeline() {}

    /**
     * Classes that one compiler wrote and where the lifter finds them (for {@code kotlinc} the pinned {@code kotlin-stdlib} too):
     * what a test needs to lift a method of the compiler's output and to run it.
     */
    record Built(String name, Ir.Compiler compiler, Map<String, byte[]> classes, ClassPath classPath) {
        /** The output of {@code javac}, in memory. */
        static Built javac(Map<String, byte[]> classes) {
            return new Built("javac", Ir.Compiler.javac, classes, ClassPath.ofClasses(classes));
        }

        /**
         * Compiles {@code source}, the text of the file {@code fileName} ({@code Shapes.java}, {@code Shapes.kt}), with
         * {@code compiler} ({@code javac}, {@code ecj} or {@code kotlinc}) as the fixture build does ({@link Compile#with}).
         */
        static Built compile(String compiler, String fileName, String source) {
            Map<String, byte[]> classes = Compile.with(compiler, fileName, source);
            return new Built(compiler, Ir.Compiler.valueOf(compiler), classes, Compile.classPath(compiler, classes));
        }

        @Override
        public String toString() {
            return name;
        }
    }

    static List<BlockForm.Method> blocks(Map<String, byte[]> classes, Ir.Compiler compiler, String... ids) throws Exception {
        return Lifter.liftBlocks(ClassPath.ofClasses(classes), List.of(ids), compiler);
    }

    static List<BlockForm.Method> blocks(Built built, String... ids) throws Exception {
        return Lifter.liftBlocks(built.classPath(), List.of(ids), built.compiler());
    }

    static BlockForm.Lifted block(Map<String, byte[]> classes, String id) throws Exception {
        return assertInstanceOf(BlockForm.Lifted.class, blocks(classes, Ir.Compiler.javac, id).get(0), id + " should be lifted into blocks");
    }

    static BlockForm.Lifted block(Built built, String id) throws Exception {
        return assertInstanceOf(BlockForm.Lifted.class, blocks(built, id).get(0), built + ": " + id + " should be lifted into blocks");
    }

    /** The structured method for {@code id} (javac): it must be lifted and not refused. */
    static Ir.Lifted structured(Map<String, byte[]> classes, String id) throws Exception {
        return assertInstanceOf(Ir.Lifted.class, Structurer.structure(blocks(classes, Ir.Compiler.javac, id).get(0)), id + " should be structured");
    }

    static Ir.Lifted structured(Built built, String id) throws Exception {
        return assertInstanceOf(Ir.Lifted.class, Structurer.structure(blocks(built, id).get(0)), built + ": " + id + " should be structured");
    }
}
