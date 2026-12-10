package achates.structure;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertInstanceOf;

import achates.ir.Ir;
import achates.lift.BlockForm;
import achates.lift.ClassPath;
import achates.lift.Lifter;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.analysis.Analyzer;
import org.objectweb.asm.tree.analysis.AnalyzerException;
import org.objectweb.asm.tree.analysis.BasicValue;
import org.objectweb.asm.tree.analysis.BasicVerifier;
import org.objectweb.asm.tree.analysis.Frame;
import org.objectweb.asm.util.Printer;

/** What every compiled method must satisfy after the structurer: valid, the JVM's outcome, the blocks' trace. */
final class Checks {
    private Checks() {}

    /** The ids of the static methods of a class compiled in {@code classes}, in name order. */
    static List<String> ids(Map<String, byte[]> classes, String className) throws Exception {
        ClassLoader loader = new ClassLoader(Checks.class.getClassLoader()) {
            @Override
            protected Class<?> findClass(String name) throws ClassNotFoundException {
                byte[] b = classes.get(name);
                if (b == null) {
                    throw new ClassNotFoundException(name);
                }
                return defineClass(name, b, 0, b.length);
            }
        };
        List<String> out = new ArrayList<>();
        for (Method m : loader.loadClass(className).getDeclaredMethods()) {
            if (Modifier.isStatic(m.getModifiers()) && !m.isSynthetic()) {
                out.add(className + "#" + m.getName() + Type.getMethodDescriptor(m));
            }
        }
        out.sort(String::compareTo);
        return out;
    }

    /**
     * Lifts {@code id} into blocks, structures it (the document is validated), and compares: the outcome with the JVM's, and the
     * trace with the block form's, on {@code cap} arguments; the structured method is returned. A run that is cut by a cap fails.
     */
    static Ir.Lifted sameAsJvm(Map<String, byte[]> classes, String id, int cap) throws Exception {
        return sameAsJvm(Pipeline.Built.javac(classes), id, cap);
    }

    /** {@link #sameAsJvm(Map, String, int)} for the classes of any compiler ({@code javac}, {@code ecj}, {@code kotlinc}). */
    static Ir.Lifted sameAsJvm(Pipeline.Built built, String id, int cap) throws Exception {
        BlockForm.Lifted form = Pipeline.block(built, id);
        Ir.Document doc = Structurer.structure(List.of(form));
        Ir.Lifted m = assertInstanceOf(Ir.Lifted.class, doc.methods().get(0), built + ": " + id);
        Method jvm = Jvm.method(built.classes(), id);
        for (Object[] args : Jvm.inputs(m.params(), cap, id.hashCode())) {
            String at = built + ": " + id + " on " + Arrays.toString(args);
            Interp.Outcome want = Jvm.invoke(jvm, args);
            Interp.Run structured = Interp.run(m, 2_000_000, 200_000_000, args);
            assertEquals(want, structured.outcome(), at + ": the JVM and the structured method");
            Interp.Run blocks = Interp.run(form, 2_000_000, 200_000_000, args);
            assertEquals(blocks.trace(), structured.trace(), at + ": the blocks and the structured method");
            assertEquals(blocks.outcome(), structured.outcome(), at);
        }
        return m;
    }

    /**
     * {@link #sameAsJvm} for a method that calls others: the run of {@code id} with the closure of 7.1 through the lifter, the
     * structurer and {@code Lifter.liftDocument} (validated), each method run with the others as its callees. The outcome is the
     * JVM's and the trace the block form's, calls and callees' events included. The structured entry is returned, or null when the run
     * has no model for it because the lifter refuses it, or a method it reaches, for a reason that ECJ's and kotlinc's output has
     * ({@link #refusedForKnownReasons}); any other refusal fails.
     */
    static Ir.Lifted sameAsJvmWithCalls(Map<String, byte[]> classes, String id, int cap) throws Exception {
        return sameAsJvmWithCalls(Pipeline.Built.javac(classes), id, cap);
    }

    /** {@link #sameAsJvmWithCalls(Map, String, int)} for the classes of any compiler. */
    static Ir.Lifted sameAsJvmWithCalls(Pipeline.Built built, String id, int cap) throws Exception {
        ClassPath cp = built.classPath();
        Map<String, byte[]> classes = built.classes();
        Ir.Document doc = Lifter.liftDocument(cp, List.of(id), built.compiler(), true, Structurer::structure);
        if (refusedForKnownReasons(built, doc).contains(id)) {
            return null;
        }
        Ir.Lifted m = assertInstanceOf(Ir.Lifted.class, doc.methods().stream().filter(x -> x.id().equals(id)).findFirst().orElseThrow(), built + ": " + id);
        Map<String, Ir.Lifted> program = new java.util.HashMap<>();
        doc.methods().forEach(x -> {
            if (x instanceof Ir.Lifted l) {
                program.put(l.id(), l);
            }
        });
        Map<String, BlockForm.Lifted> forms = new java.util.HashMap<>();
        Lifter.liftBlocks(cp, List.of(id), built.compiler(), true).forEach(x -> {
            if (x instanceof BlockForm.Lifted l) {
                forms.put(l.id(), l);
            }
        });
        BlockForm.Lifted form = forms.get(id);
        Method jvm = Jvm.method(classes, id);
        for (Object[] args : Jvm.inputs(m.params(), cap, id.hashCode())) {
            String at = built + ": " + id + " on " + Arrays.toString(args);
            Interp.Outcome want = Jvm.invoke(jvm, args);
            Interp.Run structured = Interp.run(m, program, 2_000_000, 200_000_000, args);
            assertEquals(want, structured.outcome(), at + ": the JVM and the structured method");
            Interp.Run blocks = Interp.runBlocks(form, forms, 2_000_000, 200_000_000, args);
            assertEquals(blocks.trace(), structured.trace(), at + ": the blocks and the structured method");
            assertEquals(blocks.outcome(), structured.outcome(), at);
        }
        return m;
    }

    /**
     * The mnemonic of the lowest-offset instruction of {@code id} that no path from the first instruction reaches (ASM's
     * {@code Analyzer} gives it no frame), or null when there is none or the class is not in {@code built} (a callee in a jar).
     * ECJ and kotlinc leave such code behind sometimes (a {@code goto} that its own jump chaining left with no way in); docs/ir-spec.md
     * section 7, step 2, refuses it, with this mnemonic.
     */
    static String deadInstruction(Pipeline.Built built, String id) {
        String className = id.substring(0, id.indexOf('#'));
        byte[] bytes = built.classes().get(className);
        if (bytes == null) {
            return null;
        }
        ClassNode cn = new ClassNode();
        new ClassReader(bytes).accept(cn, ClassReader.EXPAND_FRAMES);
        for (MethodNode mn : cn.methods) {
            if (!(id.equals(className + "#" + mn.name + mn.desc)) || mn.instructions.size() == 0) {
                continue;
            }
            try {
                Frame<BasicValue>[] frames = new Analyzer<>(new BasicVerifier()).analyze(cn.name, mn);
                for (int i = 0; i < mn.instructions.size(); i++) {
                    int op = mn.instructions.get(i).getOpcode();
                    if (op >= 0 && frames[i] == null) {
                        return Printer.OPCODES[op].toLowerCase(java.util.Locale.ROOT);
                    }
                }
            } catch (AnalyzerException e) {
                throw new IllegalStateException(id + ": " + e.getMessage(), e);
            }
        }
        return null;
    }

    /**
     * True when every {@code getstatic} of {@code id} reads {@code kotlin.Unit.INSTANCE}. kotlinc builds the {@code Unit} that a
     * statement-position {@code when} or {@code if} yields in some nests (it pushes it and a join pops it), and boxes an {@code Int} with
     * {@code Integer.valueOf} for the same reason; both are references, which the lifter refuses ({@code UNSUPPORTED_INSN:getstatic},
     * {@code UNKNOWN_EXTERNAL:java.lang.Integer#valueOf(I)Ljava/lang/Integer;}). A method with a {@code getstatic} of anything else is
     * not this.
     */
    static boolean getstaticsAreKotlinUnit(Pipeline.Built built, String id) {
        String className = id.substring(0, id.indexOf('#'));
        byte[] bytes = built.classes().get(className);
        if (bytes == null) {
            return false;
        }
        ClassNode cn = new ClassNode();
        new ClassReader(bytes).accept(cn, 0);
        for (MethodNode mn : cn.methods) {
            if (!id.equals(className + "#" + mn.name + mn.desc)) {
                continue;
            }
            boolean any = false;
            for (int i = 0; i < mn.instructions.size(); i++) {
                if (mn.instructions.get(i) instanceof org.objectweb.asm.tree.FieldInsnNode f && f.getOpcode() == org.objectweb.asm.Opcodes.GETSTATIC) {
                    if (!f.owner.equals("kotlin/Unit") || !f.name.equals("INSTANCE")) {
                        return false;
                    }
                    any = true;
                }
            }
            return any;
        }
        return false;
    }

    /**
     * The methods of a document that the lifter refuses for a reason that these tests expect from ECJ and kotlinc, or because they
     * call such a method: the least set in which a method is a member when every reason is
     * <ul>
     *   <li>{@code UNSUPPORTED_INSN:<m>} for {@code m} the mnemonic of the lowest dead instruction of the method (step 2: ECJ and kotlinc
     *       leave unreachable code behind sometimes; {@link #deadInstruction} finds it independently of the lifter, and the row's
     *       reason is that one instruction, a {@code nop} when that is the one), or</li>
     *   <li>kotlinc's {@code Unit}: {@code UNSUPPORTED_INSN:getstatic} when every {@code getstatic} of the method reads
     *       {@code kotlin.Unit.INSTANCE} ({@link #getstaticsAreKotlinUnit}), and {@code UNKNOWN_EXTERNAL} of
     *       {@code java.lang.Integer#valueOf(I)Ljava/lang/Integer;} (the boxing that goes with it), or</li>
     *   <li>{@code UNKNOWN_EXTERNAL} of a member,</li>
     * </ul>
     * and at least one reason is not the last kind. For {@code javac} the set is empty: its output has none of these.
     */
    static java.util.Set<String> refusedForKnownReasons(Pipeline.Built built, Ir.Document doc) {
        java.util.Set<String> members = new java.util.HashSet<>();
        if (built.compiler() == Ir.Compiler.javac) {
            return members;
        }
        boolean changed = true;
        while (changed) {
            changed = false;
            for (Ir.Method x : doc.methods()) {
                if (!(x instanceof Ir.Refused r) || members.contains(r.id())) {
                    continue;
                }
                String dead = null;
                boolean deadLooked = false;
                boolean all = true;
                boolean some = false;
                for (Ir.Reason reason : r.reasons()) {
                    if (built.compiler() == Ir.Compiler.kotlinc && reason.code().equals("UNSUPPORTED_INSN") && reason.detail().equals(java.util.Optional.of("getstatic"))
                            && getstaticsAreKotlinUnit(built, r.id())) {
                        some = true;
                    } else if (built.compiler() == Ir.Compiler.kotlinc && reason.code().equals("UNKNOWN_EXTERNAL")
                            && reason.detail().equals(java.util.Optional.of("java.lang.Integer#valueOf(I)Ljava/lang/Integer;"))) {
                        some = true;
                    } else if (reason.code().equals("UNSUPPORTED_INSN") && reason.detail().isPresent()) {
                        if (!deadLooked) {
                            dead = deadInstruction(built, r.id());
                            deadLooked = true;
                        }
                        if (dead != null && reason.detail().get().equals(dead)) {
                            some = true;
                        } else {
                            all = false;
                        }
                    } else if (reason.code().equals("UNKNOWN_EXTERNAL") && reason.detail().isPresent() && members.contains(reason.detail().get())) {
                        some = true;
                    } else {
                        all = false;
                    }
                }
                if (all && some) {
                    members.add(r.id());
                    changed = true;
                }
            }
        }
        return members;
    }
}
