package achates.cli;

import achates.ir.Ir;
import achates.lift.ClassPath;
import achates.lift.EntryException;
import achates.lift.LiftFailure;
import achates.lift.Lifter;
import achates.structure.StructureFailure;
import achates.structure.Structurer;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collection;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * The one way the commands make an IR document from class files: the lifter's block form, the structurer, and {@code M*} of
 * {@code docs/ir-spec.md} 7.1, all in {@link Lifter#liftDocument} (decision M2-T1e). {@code achates extract}, the golden IR and the
 * differential's generated programs call this, so no command computes the run or the closure itself.
 */
final class Lifting {
    private Lifting() {}

    /**
     * The document of the run: the {@code entries}, and with {@code closure} the methods they call (transitively).
     *
     * @throws StructureFailure a check of the structurer failed (a bug of the tool, as {@link LiftFailure})
     */
    static Ir.Document document(ClassPath classPath, Collection<String> entries, Ir.Compiler compiler, boolean closure)
            throws EntryException, LiftFailure, StructureFailure, IOException {
        return Lifter.liftDocument(classPath, entries, compiler, closure, Structurer::structure);
    }

    /** The calls of a document: each method of it that calls, with the ids of the methods it calls (a refused method calls nothing). */
    static Map<String, Set<String>> calls(Ir.Document doc) {
        Map<String, Set<String>> out = new LinkedHashMap<>();
        for (Ir.Method m : doc.methods()) {
            if (m instanceof Ir.Lifted l) {
                Set<String> callees = new LinkedHashSet<>();
                collect(l.code(), callees);
                for (Ir.Outline o : l.outlines()) {
                    collect(o.body(), callees);
                }
                if (!callees.isEmpty()) {
                    out.put(l.id(), callees);
                }
            }
        }
        return out;
    }

    private static void collect(List<Ir.Code> code, Set<String> into) {
        List<Ir.Code> work = new ArrayList<>(code);
        while (!work.isEmpty()) {
            switch (work.remove(work.size() - 1)) {
                case Ir.CallStmt c -> into.add(c.call().target());
                case Ir.AssignCall c -> into.add(c.call().target());
                case Ir.If i -> {
                    work.addAll(i.then());
                    work.addAll(i.els());
                }
                case Ir.Switch s -> {
                    s.cases().forEach(c -> work.addAll(c.body()));
                    work.addAll(s.dflt());
                }
                case Ir.Loop l -> work.addAll(l.body());
                case Ir.Block b -> work.addAll(b.body());
                case Ir.Stmt s -> { }
                case Ir.Store s -> { }
                case Ir.CheckNonNull c -> { }
                case Ir.CheckIndex c -> { }
                case Ir.CheckNewSize c -> { }
                case Ir.ReturnVoid r -> { }
                case Ir.Break b -> { }
                case Ir.Continue c -> { }
                case Ir.Outlined o -> { }
            }
        }
    }
}
