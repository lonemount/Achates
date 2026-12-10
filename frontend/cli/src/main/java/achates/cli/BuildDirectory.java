package achates.cli;

import achates.ir.Ir;
import java.nio.file.Path;
import java.util.List;
import java.util.Optional;

/**
 * The compiler a class path names by where it is. {@code achates fixtures build} writes {@code <out>/<compiler>/<fixture>/},
 * so a class path element with a component that is a compiler's name, directly under a component {@code fixtures}, was
 * built by that compiler. That is the only inference made; class files carry no reliable mark of their compiler.
 */
final class BuildDirectory {
    private BuildDirectory() {}

    /**
     * The compiler all elements agree on; empty when no element names one.
     *
     * @throws IllegalArgumentException two elements name different compilers
     */
    static Optional<Ir.Compiler> compilerOf(List<Path> classpath) {
        Ir.Compiler found = null;
        for (Path element : classpath) {
            Optional<Ir.Compiler> c = compilerOf(element);
            if (c.isEmpty()) {
                continue;
            }
            if (found != null && found != c.get()) {
                throw new IllegalArgumentException("the class path elements come from different compilers (" + found + " and " + c.get() + "); pass --compiler");
            }
            found = c.get();
        }
        return Optional.ofNullable(found);
    }

    static Optional<Ir.Compiler> compilerOf(Path element) {
        Path p = element.toAbsolutePath().normalize();
        for (int i = 1; i < p.getNameCount(); i++) {
            if (p.getName(i - 1).toString().equals("fixtures")) {
                try {
                    return Optional.of(Ir.Compiler.valueOf(p.getName(i).toString()));
                } catch (IllegalArgumentException notACompiler) {
                    // keep looking: another `fixtures` component may follow
                }
            }
        }
        return Optional.empty();
    }
}
