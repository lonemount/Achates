package achates.lift;

import achates.ir.Ir;
import java.util.Map;

/**
 * Classes that one compiler wrote and where the lifter finds them (for {@code kotlinc} the pinned {@code kotlin-stdlib} too): what
 * a test needs to lift a method of that compiler's output and to run it on the JVM.
 */
record Built(String name, Ir.Compiler compiler, Map<String, byte[]> classes, ClassPath classPath) {
    /** The output of {@code javac}, in memory. */
    static Built javac(Map<String, byte[]> classes) {
        return new Built("javac", Ir.Compiler.javac, classes, ClassPath.ofClasses(classes));
    }

    /**
     * Compiles {@code source}, the text of the file {@code fileName} ({@code B.java}, {@code Branches.kt}), with {@code compiler}
     * ({@code javac}, {@code ecj} or {@code kotlinc}) as the fixture build does ({@link Compile#with}).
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
