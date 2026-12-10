package achates.own.fixpoint;

// Independent IR layout interpreter for FixpointCheck. This copy never writes a package.
// Keep its expansion rules synchronized with docs/notes/c2-t1w.md; the emitter checks its counts.


import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

/**
 * One generated function: a method, the function of a loop or of an outlined block, or the function that a join point of a
 * function in a cycle is made into (docs/naming.md, "Control flow").
 * The body is a {@link ShapeDoc} until the package is written: the way a function names another depends on whether the two
 * are in one recursive block, which is known once every function of the document has been made.
 */
final class ShapeFn {
    enum Kind { METHOD, LOOP, OUTLINE, JOIN }

    /** Position in the document: the method's index, then the method's function first, loops by id, outlines by id. */
    final int method;
    final Kind kind;
    final int id;
    /** The components of the Lean name, as they are written (quoted where Lean needs it). */
    final List<String> parts;
    /** The comment above the definition. */
    final String comment;

    /** The binders of the parameters as written, {@code (a : _root_.JInt)}; one {@code (_ : _root_.Unit)} if there is none. */
    List<String> binders = List.of();
    /** The Lean names of the parameters, in order, for the call; empty when the function takes {@code ()}. */
    List<String> args = List.of();
    /** Whether the function takes {@code ()} because it has no parameter and may not terminate (docs/naming.md). */
    boolean unit;
    /** The result type as written: {@code _root_.JResult (...)}. */
    String result;
    int resultWidth;
    ShapeDoc body;
    /** The functions whose names this one writes, in order of first use (a recursive call names itself); set when the document is ordered. */
    Set<ShapeFn> refs = new LinkedHashSet<>();

    ShapeFn(int method, Kind kind, int id, List<String> parts, String comment) {
        this.method = method;
        this.kind = kind;
        this.id = id;
        this.parts = List.copyOf(parts);
        this.comment = comment;
    }

    String name() {
        return String.join(".", parts);
    }

    /** Whether the function takes the fuel of a function in a cycle written with fuel (docs/naming.md); set with the blocks. */
    boolean fuel;

    /**
     * The arguments of a call that passes the variables of the function's own, each with a space in front. (The fuel,
     * which comes first, and the unit that a function takes when it has no parameter, are the resolver's.)
     */
    String argsText() {
        StringBuilder sb = new StringBuilder();
        for (String a : args) {
            sb.append(' ').append(a);
        }
        return sb.toString();
    }
}
