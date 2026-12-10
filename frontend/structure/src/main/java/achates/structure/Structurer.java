package achates.structure;

import achates.ir.Ir;
import achates.ir.IrError;
import achates.ir.IrValidator;
import achates.ir.IrWriter;
import achates.lift.BlockForm;
import achates.lift.Lifter;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.concurrent.Callable;
import java.util.concurrent.atomic.AtomicReference;

/**
 * The structurer ({@code docs/ir-spec.md} section 13): the block form that {@code Lifter.liftBlocks} writes becomes the
 * statements of {@code achates-ir/0.1} (M2-T2a).
 *
 * <p>A method that the lifter refused stays as it is. A lifted method becomes a lifted method of section 3 (loops from the
 * loop-nesting forest, exits as {@code break}, {@code continue} and {@code return}, {@code if} and {@code switch} regions,
 * outlines beyond 32 levels), or, when its graph of blocks is not reducible, the refusal {@code IRREDUCIBLE_CFG} with the
 * offset and line of the block 13.2 names. No block is split and no code is duplicated; no statement is moved, added or dropped
 * (13.8). The result is deterministic: the same block form gives the same bytes.
 *
 * <p>{@link #structure(List)} validates the document it returns, as the lifter does: a document that does not pass is a
 * {@link StructureFailure} (a bug), not an answer. Whatever the nesting of a method, the work runs on a thread with a stack large
 * enough for it: inside a lift call the lifter's analysis thread (J1 of M5-T2-f1), else a thread of its own of the same size.
 */
public final class Structurer {
    private Structurer() {}

    private static final long STACK_BYTES = 256L << 20;

    /**
     * The methods of a run as a validated document, in the order given (the lifter's order is that of section 2.1). A call's
     * {@code target} must be a lifted method of the same list (V-CALL-2), so the callers of a method that this list refuses are
     * refused first (7.1: M2-T1e and the command line do that before calling this).
     *
     * @throws StructureFailure a check of the structurer failed, or the document is not valid
     */
    public static Ir.Document structure(List<BlockForm.Method> methods) throws StructureFailure {
        return structure(methods, List.of());
    }

    /**
     * {@link #structure(List)} with the class records of the document ({@code classes}, 2.1 and 2.6), which the lifter computes from the lifted
     * methods; the structurer does not read them (it moves statements and never looks at a type), and the validator checks them with the methods.
     */
    public static Ir.Document structure(List<BlockForm.Method> methods, List<Ir.ClassRecord> classes) throws StructureFailure {
        return structure(methods, classes, List.of());
    }

    /** Complete document API with its extracted constants (2.7); the validator checks their exact correspondence to the reads. */
    public static Ir.Document structure(List<BlockForm.Method> methods, List<Ir.ClassRecord> classes, List<Ir.Constant> constants) throws StructureFailure {
        List<Ir.Method> out = onLargeStack(methods.isEmpty() ? "-" : methods.get(0).id(), () -> {
            List<Ir.Method> structured = new ArrayList<>();
            for (BlockForm.Method m : methods) {
                structured.add(method(m));
            }
            return structured;
        });
        Ir.Document doc = new Ir.Document(out, classes, constants);
        validate(doc);
        return doc;
    }

    /**
     * One method: the refusal as it is, or the structured body, or {@code IRREDUCIBLE_CFG}. The record is not validated alone, a
     * call in it being valid only beside its callee: use {@link #structure(List)} for a document.
     */
    public static Ir.Method structure(BlockForm.Method m) throws StructureFailure {
        return onLargeStack(m.id(), () -> method(m));
    }

    private static Ir.Method method(BlockForm.Method m) throws StructureFailure {
        if (!(m instanceof BlockForm.Lifted lifted)) {
            return ((BlockForm.Refused) m).record();
        }
        // The structurer moves statements and reads no type: an object, a field, a `new`, a `throw` (which ends its block as a `return`
        // does, 13.1) and a call of any descriptor are statements like the others, and a class type in a condition is an expression
        // that it copies (decision "M4-plan", item 3: M4-T1c handles them).
        try {
            Graph graph = new Graph(lifted);
            if (graph.irreducibleAt >= 0) {
                BlockForm.Block block = lifted.blocks().get(graph.irreducibleAt);
                Ir.Reason reason = new Ir.Reason("IRREDUCIBLE_CFG", Optional.empty(), Optional.of(block.at()), block.line());
                return new Ir.Refused(lifted.id(), lifted.compiler(), List.of(reason));
            }
            Regions regions = new Regions(graph);
            Build build = new Build(graph, regions, lifted);
            List<Ir.Code> body = build.run();
            return Finish.finish(lifted, body, build.symbols());
        } catch (RuntimeException | StackOverflowError e) {
            throw StructureFailure.internal(lifted.id(), "internal error: " + e, e);
        }
    }

    // ---- the work runs on a thread with a large stack

    /**
     * {@code task} on a thread with a large stack. Inside a lift call ({@link Lifter#onAnalysisThread}) that is the lifter's analysis
     * thread, where it runs in place: the structurer that {@code Lifter.liftDocument} is given runs there, and J3 measures that stack
     * (M5-T2-f1, J1; {@code docs/ir-spec.md} L41). Called on another thread, it starts a thread of its own. A {@link VirtualMachineError}
     * in starting it is the tool's: the work does not then run on the caller's stack instead (J4).
     */
    private static <T> T onLargeStack(String id, Callable<T> task) throws StructureFailure {
        AtomicReference<T> result = new AtomicReference<>();
        AtomicReference<Throwable> failure = new AtomicReference<>();
        Runnable run = () -> {
            try {
                result.set(task.call());
            } catch (Throwable e) {
                failure.set(e);
            }
        };
        if (Lifter.onAnalysisThread()) {
            run.run();
        } else {
            Thread t = new Thread(null, run, "achates-structure", STACK_BYTES, false);
            try {
                t.start();
            } catch (VirtualMachineError e) {
                throw StructureFailure.internal(id, "VM failure starting the structurer's thread: " + e, e);
            }
            try {
                t.join();
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                throw StructureFailure.internal(id, "interrupted", e);
            }
        }
        Throwable f = failure.get();
        if (f instanceof StructureFailure sf) {
            throw sf;
        } else if (f instanceof RuntimeException e) {
            throw StructureFailure.internal(id, "internal error: " + e, e);
        } else if (f instanceof StackOverflowError e) {
            throw StructureFailure.internal(id, "internal error: " + e, e);
        } else if (f instanceof Error e) {
            throw e;
        } else if (f != null) {
            throw StructureFailure.internal(id, "internal error: " + f, f);
        }
        return result.get();
    }

    // ---- the document is checked before it is returned (section 10 and 10a)

    private static void validate(Ir.Document doc) throws StructureFailure {
        List<IrError> errors;
        try {
            errors = IrValidator.validate(IrWriter.write(doc));
        } catch (RuntimeException | StackOverflowError e) {
            throw StructureFailure.internal(doc.methods().isEmpty() ? "-" : doc.methods().get(0).id(), "the structured document cannot be written and checked: " + e, e);
        }
        if (errors.isEmpty()) {
            return;
        }
        IrError first = errors.get(0);
        String id = doc.methods().stream().map(Ir.Method::id).filter(i -> i.equals(first.method())).findFirst()
                .orElse(doc.methods().isEmpty() ? "-" : doc.methods().get(0).id());
        throw new StructureFailure(id, "the structured document is invalid (a bug of the structurer or the lifter): " + first
                + (errors.size() > 1 ? " (and " + (errors.size() - 1) + " more)" : ""));
    }
}
