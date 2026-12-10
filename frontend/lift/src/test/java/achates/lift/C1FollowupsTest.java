package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.function.Consumer;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.CsvSource;
import org.junit.jupiter.params.provider.ValueSource;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.ConstantDynamic;
import org.objectweb.asm.Handle;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/** C1-N1/N7/N8: L30/L33, L19(d), and section 7's order, with their controls. */
@Tag("fast")
class C1FollowupsTest implements Opcodes {
    private static final String CTOR = "p.C#<init>()V";

    private static Map<String, byte[]> constructor(int... middle) {
        return new Asm("p.C").method(ACC_PUBLIC, "<init>", "()V", mv -> {
            mv.visitVarInsn(ALOAD, 0);
            for (int opcode : middle) { mv.visitInsn(opcode); }
            mv.visitMethodInsn(INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
            mv.visitInsn(RETURN);
        }).classes();
    }

    @Test void objectConstructorReadsTheReceiverFromTheStack() throws Exception {
        var control = BlockLift.of(BlockLift.m4(Built.javac(constructor()), true, CTOR), CTOR);
        assertInstanceOf(BlockForm.Lifted.class, control);
        for (int[] middle : List.of(new int[] {NOP}, new int[] {NOP, NOP},
                new int[] {ICONST_0, POP}, new int[] {DUP, POP}, new int[] {LCONST_0, POP2})) {
            assertEquals(control, BlockLift.of(BlockLift.m4(Built.javac(constructor(middle)), true, CTOR), CTOR));
        }
    }

    private static Class<?> verifiedConstructorClass(Map<String, byte[]> classes) throws Exception {
        Class<?> type = new ClassLoader(null) {
            @Override protected Class<?> findClass(String name) throws ClassNotFoundException {
                byte[] bytes = classes.get(name);
                if (bytes == null) { throw new ClassNotFoundException(name); }
                return defineClass(name, bytes, 0, bytes.length);
            }
        }.loadClass("p.C");
        type.getDeclaredConstructors(); // force verification on the pinned JVM, including the already-refused scan cases
        return type;
    }

    @ParameterizedTest @ValueSource(strings = {"after", "before", "join-before", "loop-before", "branch-after", "loop-after"})
    void storesToSlotZeroDoNotEraseAnEarlierOrFreshReceiver(String shape) throws Exception {
        Map<String, byte[]> classes = new Asm("p.C", true).method(ACC_PUBLIC, "<init>", "()V", mv -> {
            if (shape.equals("before")) {
                mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ASTORE, 0);
            } else if (shape.equals("join-before")) {
                Label join = new Label();
                mv.visitInsn(ICONST_0); mv.visitJumpInsn(IFEQ, join);
                mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ASTORE, 0);
                mv.visitLabel(join);
            } else if (shape.equals("loop-before")) {
                Label loop = new Label(); mv.visitLabel(loop);
                mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ASTORE, 0);
                mv.visitInsn(ICONST_0); mv.visitJumpInsn(IFNE, loop);
            }
            mv.visitVarInsn(ALOAD, 0);
            superConstructor(mv);
            if (shape.equals("branch-after")) {
                Label end = new Label();
                mv.visitInsn(ICONST_0); mv.visitJumpInsn(IFEQ, end);
                mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ASTORE, 0);
                mv.visitLabel(end);
            } else if (shape.equals("loop-after")) {
                Label loop = new Label();
                mv.visitLabel(loop);
                mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ASTORE, 0);
                mv.visitInsn(ICONST_0); mv.visitJumpInsn(IFNE, loop);
            } else if (shape.equals("after")) {
                mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ASTORE, 0);
            }
            mv.visitInsn(RETURN);
        }).classes();
        verifiedConstructorClass(classes).getDeclaredConstructor().newInstance();
        assertInstanceOf(BlockForm.Lifted.class, BlockLift.of(BlockLift.m4(Built.javac(classes), true, CTOR), CTOR));
        if (shape.equals("after") || shape.equals("before")) {
            assertInstanceOf(Ir.Lifted.class, document(classes, true, CTOR).methods().getFirst());
        } // This module's document helper supplies only the stand-in structurer for the fixed N7 graph.
    }

    @Test void recordConstructorKeepsItsReceiverBeforeTheSelfStore() throws Exception {
        Map<String, byte[]> classes = new Asm("p.C", false, V21, ACC_PUBLIC | ACC_FINAL | ACC_RECORD, "java/lang/Record")
                .method(ACC_PUBLIC, "<init>", "()V", mv -> {
                    mv.visitVarInsn(ALOAD, 0);
                    mv.visitMethodInsn(INVOKESPECIAL, "java/lang/Record", "<init>", "()V", false);
                    mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ASTORE, 0); mv.visitInsn(RETURN);
                }).classes();
        verifiedConstructorClass(classes).getDeclaredConstructor().newInstance();
        assertInstanceOf(BlockForm.Lifted.class, BlockLift.of(BlockLift.m4(Built.javac(classes), true, CTOR), CTOR));
        assertInstanceOf(Ir.Lifted.class, document(classes, true, CTOR).methods().getFirst());
    }

    @ParameterizedTest @ValueSource(strings = {"later", "overwritten", "cut", "unrelated", "branch", "restore", "restore-cut"})
    void platformAllocationsLoseOnlyTheReceiverProofTheyReach(String shape) throws Exception {
        String descriptor = shape.equals("branch") ? "(I)V" : "()V";
        String id = "p.C#<init>" + descriptor;
        Map<String, byte[]> classes = new Asm("p.C", !shape.equals("branch"), shape.equals("branch") ? V1_5 : V21).method(ACC_PUBLIC, "<init>", descriptor, mv -> {
            switch (shape) {
                case "later", "cut" -> {
                    mv.visitVarInsn(ALOAD, 0); superConstructor(mv);
                    mv.visitTypeInsn(NEW, "java/lang/Object"); mv.visitVarInsn(ASTORE, 0);
                    if (shape.equals("cut")) { Label l = new Label(); mv.visitJumpInsn(GOTO, l); mv.visitLabel(l); }
                    mv.visitVarInsn(ALOAD, 0); superConstructor(mv);
                }
                case "overwritten" -> {
                    mv.visitTypeInsn(NEW, "java/lang/Object"); mv.visitVarInsn(ASTORE, 1);
                    mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ALOAD, 1); mv.visitVarInsn(ASTORE, 0);
                    superConstructor(mv); mv.visitVarInsn(ALOAD, 0); superConstructor(mv);
                }
                case "unrelated" -> {
                    mv.visitTypeInsn(NEW, "java/lang/Object"); mv.visitVarInsn(ASTORE, 1);
                    mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ASTORE, 0);
                    mv.visitVarInsn(ALOAD, 0); superConstructor(mv);
                }
                case "branch" -> {
                    Label keep = new Label(), end = new Label();
                    mv.visitVarInsn(ILOAD, 1); mv.visitJumpInsn(IFEQ, keep);
                    mv.visitVarInsn(ALOAD, 0); superConstructor(mv);
                    mv.visitTypeInsn(NEW, "java/lang/Object"); mv.visitVarInsn(ASTORE, 0);
                    mv.visitVarInsn(ALOAD, 0); superConstructor(mv); mv.visitJumpInsn(GOTO, end);
                    mv.visitLabel(keep);
                    mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ASTORE, 0);
                    mv.visitVarInsn(ALOAD, 0); superConstructor(mv);
                    mv.visitLabel(end);
                }
                case "restore", "restore-cut" -> {
                    mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ASTORE, 2);
                    mv.visitTypeInsn(NEW, "java/lang/Object"); mv.visitVarInsn(ASTORE, 0);
                    mv.visitVarInsn(ALOAD, 0); superConstructor(mv);
                    mv.visitVarInsn(ALOAD, 2);
                    if (shape.equals("restore-cut")) { Label l = new Label(); mv.visitJumpInsn(GOTO, l); mv.visitLabel(l); }
                    mv.visitVarInsn(ASTORE, 0); mv.visitVarInsn(ALOAD, 0); superConstructor(mv);
                }
                default -> throw new AssertionError(shape);
            }
            mv.visitInsn(RETURN);
        }).classes();
        Class<?> type = verifiedConstructorClass(classes);
        if (shape.equals("branch")) {
            type.getDeclaredConstructor(int.class).newInstance(0);
            type.getDeclaredConstructor(int.class).newInstance(1);
        } else { type.getDeclaredConstructor().newInstance(); }
        List<String> expected = switch (shape) {
            case "later" -> List.of("UNSUPPORTED_INSN:new@4", "UNKNOWN_EXTERNAL:java.lang.Object#<init>()V@9");
            case "cut" -> List.of("UNSUPPORTED_INSN:new@4", "UNKNOWN_EXTERNAL:java.lang.Object#<init>()V@12");
            case "overwritten" -> List.of("UNSUPPORTED_INSN:new@0", "UNKNOWN_EXTERNAL:java.lang.Object#<init>()V@11");
            case "unrelated" -> List.of("UNSUPPORTED_INSN:new@0");
            case "branch" -> List.of("UNSUPPORTED_INSN:new@8", "UNKNOWN_EXTERNAL:java.lang.Object#<init>()V@13");
            case "restore", "restore-cut" -> List.of("UNSUPPORTED_INSN:new@2", "UNKNOWN_EXTERNAL:java.lang.Object#<init>()V@7");
            default -> throw new AssertionError(shape);
        };
        assertEquals(expected, BlockLift.reasonsOf(BlockLift.m4(Built.javac(classes), true, id), id));
        assertEquals(expected, reasons(document(classes, true, id), id));
    }

    @ParameterizedTest @ValueSource(strings = {"self", "parameter", "null", "array"})
    void slotZeroStoresMaterializeOnlyPendingLoadsOfTheReceiverLocal(String shape) throws Exception {
        String descriptor = shape.equals("parameter") ? "(Lp/C;)V" : "()V";
        String id = "p.C#<init>" + descriptor;
        Map<String, byte[]> classes = new Asm("p.C").method(ACC_PUBLIC, "<init>", descriptor, mv -> {
            mv.visitVarInsn(ALOAD, 0);
            switch (shape) {
                case "self" -> mv.visitInsn(DUP);
                case "parameter" -> mv.visitVarInsn(ALOAD, 1);
                case "null" -> mv.visitInsn(ACONST_NULL);
                case "array" -> { mv.visitInsn(ICONST_0); mv.visitIntInsn(NEWARRAY, T_INT); }
                default -> throw new AssertionError(shape);
            }
            mv.visitVarInsn(ASTORE, 0); superConstructor(mv); mv.visitInsn(RETURN);
        }).classes();
        Class<?> type = verifiedConstructorClass(classes);
        if (shape.equals("parameter")) { type.getDeclaredConstructor(type).newInstance((Object) null); }
        else { type.getDeclaredConstructor().newInstance(); }
        if (shape.equals("array")) {
            assertInstanceOf(BlockForm.Lifted.class, BlockLift.of(BlockLift.m4(Built.javac(classes), true, id), id));
            assertInstanceOf(Ir.Lifted.class, document(classes, true, id).methods().getFirst());
        } else {
            var expected = List.of("UNKNOWN_EXTERNAL:java.lang.Object#<init>()V@3");
            assertEquals(expected, BlockLift.reasonsOf(BlockLift.m4(Built.javac(classes), true, id), id));
            assertEquals(expected, reasons(document(classes, true, id), id));
        }
    }

    @Test void aDeadPredecessorCannotOverwriteSlotZeroOnThePathToTheCall() throws Exception {
        Map<String, byte[]> classes = new Asm("p.C", false, V1_5).method(ACC_PUBLIC, "<init>", "()V", mv -> {
            Label call = new Label();
            mv.visitVarInsn(ALOAD, 0); mv.visitJumpInsn(GOTO, call);
            mv.visitTypeInsn(NEW, "java/lang/Object"); mv.visitVarInsn(ASTORE, 0); mv.visitJumpInsn(GOTO, call);
            mv.visitLabel(call); mv.visitInsn(POP); mv.visitVarInsn(ALOAD, 0); superConstructor(mv); mv.visitInsn(RETURN);
        }).classes();
        verifiedConstructorClass(classes).getDeclaredConstructor().newInstance();
        assertEquals(List.of("UNSUPPORTED_INSN:new@4"), BlockLift.reasonsOf(BlockLift.m4(Built.javac(classes), true, CTOR), CTOR));
        assertEquals(List.of("UNSUPPORTED_INSN:new@4"), reasons(document(classes, true, CTOR), CTOR));
    }

    @Test void receiverOriginsOnTheHandlerPathKeepTheExceptionRefusalAlone() throws Exception {
        Map<String, byte[]> classes = new Asm("p.C", true).method(ACC_PUBLIC, "<init>", "()V", mv -> {
            Label start = new Label(), end = new Label(), handler = new Label();
            mv.visitTryCatchBlock(start, end, handler, "java/lang/ArithmeticException");
            mv.visitLabel(start);
            mv.visitInsn(ICONST_1); mv.visitInsn(ICONST_0); mv.visitInsn(IDIV); mv.visitInsn(POP);
            mv.visitLabel(end);
            mv.visitVarInsn(ALOAD, 0); superConstructor(mv);
            mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ASTORE, 0); mv.visitInsn(RETURN);
            mv.visitLabel(handler);
            mv.visitVarInsn(ASTORE, 1); mv.visitVarInsn(ALOAD, 0); superConstructor(mv);
            mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ASTORE, 0); mv.visitInsn(RETURN);
        }).classes();
        verifiedConstructorClass(classes).getDeclaredConstructor().newInstance();
        assertEquals(List.of("EXCEPTION_HANDLER@11"), BlockLift.reasonsOf(BlockLift.m4(Built.javac(classes), true, CTOR), CTOR));
        assertEquals(List.of("EXCEPTION_HANDLER@11"), reasons(document(classes, true, CTOR), CTOR));
    }

    @ParameterizedTest @ValueSource(strings = {"second", "third", "valid"})
    void aLaterHandlerAtCodeLengthKeepsTheExceptionRefusal(String shape) throws Exception {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(V1_5, ACC_PUBLIC, "p/C", null, "java/lang/Object", null);
        MethodVisitor mv = cw.visitMethod(ACC_PUBLIC, "<init>", "()V", null, null);
        mv.visitCode();
        Label start = new Label(), handler = new Label(), later = new Label();
        mv.visitTryCatchBlock(start, handler, handler, null);
        if (shape.equals("third")) { mv.visitTryCatchBlock(start, handler, handler, null); }
        mv.visitTryCatchBlock(start, handler, later, null);
        mv.visitLabel(start);
        mv.visitVarInsn(ALOAD, 0); superConstructor(mv);
        mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ASTORE, 0);
        mv.visitLabel(handler); mv.visitInsn(RETURN);
        mv.visitLabel(later);
        if (shape.equals("valid")) { mv.visitInsn(RETURN); }
        mv.visitMaxs(1, 1); mv.visitEnd(); cw.visitEnd();
        Map<String, byte[]> classes = Map.of("p.C", cw.toByteArray());
        assertEquals(List.of("EXCEPTION_HANDLER@6"), BlockLift.reasonsOf(BlockLift.m4(Built.javac(classes), true, CTOR), CTOR));
        assertEquals(List.of("EXCEPTION_HANDLER@6"), reasons(document(classes, true, CTOR), CTOR));
    }

    @ParameterizedTest @ValueSource(strings = {"dead-range", "control"})
    void aDeadProtectedRangeCannotEraseTheHandlersReceiver(String shape) throws Exception {
        Map<String, byte[]> classes = new Asm("p.C", false, V1_5).method(ACC_PUBLIC, "<init>", "()V", mv -> {
            Label start = new Label(), end = new Label(), handler = new Label(), dead = new Label(), deadEnd = new Label();
            mv.visitTryCatchBlock(start, end, handler, "java/lang/ArithmeticException");
            if (shape.equals("dead-range")) { mv.visitTryCatchBlock(dead, deadEnd, handler, "java/lang/ArithmeticException"); }
            mv.visitLabel(start);
            mv.visitInsn(ICONST_1); mv.visitInsn(ICONST_0); mv.visitInsn(IDIV); mv.visitInsn(POP);
            mv.visitLabel(end);
            mv.visitVarInsn(ALOAD, 0); superConstructor(mv);
            mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ASTORE, 0); mv.visitInsn(RETURN);
            mv.visitLabel(handler);
            mv.visitVarInsn(ALOAD, 0); mv.visitInsn(SWAP); mv.visitInsn(POP); superConstructor(mv); mv.visitInsn(RETURN);
            mv.visitLabel(dead); mv.visitInsn(RETURN); mv.visitLabel(deadEnd);
        }).classes();
        verifiedConstructorClass(classes).getDeclaredConstructor().newInstance();
        assertEquals(List.of("EXCEPTION_HANDLER@11"), BlockLift.reasonsOf(BlockLift.m4(Built.javac(classes), true, CTOR), CTOR));
        assertEquals(List.of("EXCEPTION_HANDLER@11"), reasons(document(classes, true, CTOR), CTOR));
    }

    @Test void aSlotZeroStoreDoesNotBringBackTheReceiverFramesOldStackLimit() throws Exception {
        Map<String, byte[]> classes = new Asm("p.C").method(ACC_PUBLIC | ACC_SYNCHRONIZED, "<init>", "()V", mv -> {
            mv.visitVarInsn(ALOAD, 0); superConstructor(mv); mv.visitInsn(LCONST_0);
            for (int i = 0; i < 65_524; i++) { mv.visitInsn(DUP2); }
            mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ASTORE, 0); mv.visitInsn(RETURN);
        }).classes();
        assertEquals(List.of("MONITOR"), BlockLift.reasonsOf(BlockLift.m4(Built.javac(classes), true, CTOR), CTOR));
        assertEquals(List.of("MONITOR"), reasons(document(classes, true, CTOR), CTOR));
    }

    @ParameterizedTest
    @CsvSource({"block,false", "block,true", "handlers,false", "handlers,true",
            "handler-range,false", "handler-range,true", "dead-range,false", "dead-range,true"})
    void unreachableCodeSuppliesNoReceiverDefinitions(String shape, boolean store) throws Exception {
        Map<String, byte[]> classes = new Asm("p.C", false, V1_5).method(ACC_PUBLIC, "<init>", "()V", mv -> {
            Label start = new Label(), end = new Label(), handler = new Label(), handlerEnd = new Label();
            Label dead = new Label(), deadEnd = new Label();
            switch (shape) {
                case "handlers" -> { // A source-free cycle of handlers is still unreachable.
                    mv.visitTryCatchBlock(dead, deadEnd, handler, null);
                    mv.visitTryCatchBlock(handler, handlerEnd, dead, null);
                }
                case "handler-range" -> mv.visitTryCatchBlock(dead, deadEnd, handler, null);
                case "dead-range" -> {
                    mv.visitTryCatchBlock(start, end, handler, "java/lang/ArithmeticException");
                    mv.visitTryCatchBlock(dead, deadEnd, handler, null);
                    mv.visitLabel(start);
                    mv.visitInsn(ICONST_1); mv.visitInsn(ICONST_0); mv.visitInsn(IDIV); mv.visitInsn(POP);
                    mv.visitLabel(end);
                }
                case "block" -> { }
                default -> throw new AssertionError(shape);
            }
            mv.visitVarInsn(ALOAD, 0); superConstructor(mv);
            mv.visitVarInsn(ALOAD, 0);
            if (store) { mv.visitVarInsn(ASTORE, 0); } else { mv.visitInsn(POP); }
            mv.visitInsn(RETURN);
            if (shape.equals("handler-range")) {
                mv.visitLabel(dead); mv.visitInsn(RETURN); mv.visitLabel(deadEnd);
            }
            mv.visitLabel(handler);
            if (shape.equals("handlers")) { mv.visitInsn(POP); }
            mv.visitVarInsn(ALOAD, 0);
            if (shape.equals("dead-range")) { mv.visitInsn(SWAP); mv.visitInsn(POP); }
            superConstructor(mv); mv.visitInsn(RETURN); mv.visitLabel(handlerEnd);
            if (shape.equals("handlers")) {
                mv.visitLabel(dead); mv.visitInsn(POP); mv.visitVarInsn(ALOAD, 0);
                superConstructor(mv); mv.visitInsn(RETURN); mv.visitLabel(deadEnd);
            } else if (shape.equals("dead-range")) {
                mv.visitLabel(dead); mv.visitInsn(RETURN); mv.visitLabel(deadEnd);
            }
        }).classes();
        verifiedConstructorClass(classes).getDeclaredConstructor().newInstance();
        List<String> expected = List.of(switch (shape) {
            case "block" -> "UNSUPPORTED_INSN:aload@7";
            case "handlers" -> "EXCEPTION_HANDLER@7";
            case "handler-range" -> "EXCEPTION_HANDLER@8";
            case "dead-range" -> "EXCEPTION_HANDLER@11";
            default -> throw new AssertionError(shape);
        });
        assertEquals(expected, BlockLift.reasonsOf(BlockLift.m4(Built.javac(classes), true, CTOR), CTOR));
        assertEquals(expected, reasons(document(classes, true, CTOR), CTOR));
    }

    @ParameterizedTest @ValueSource(booleans = {false, true})
    void aDeadRangeSuppliesNoCaughtStackTypeToANormalEdge(boolean store) throws Exception {
        Map<String, byte[]> classes = new Asm("p.C", false, V1_5).method(ACC_PUBLIC, "<init>", "()V", mv -> {
            Label dead = new Label(), deadEnd = new Label(), target = new Label();
            mv.visitTryCatchBlock(dead, deadEnd, target, null);
            mv.visitVarInsn(ALOAD, 0); mv.visitJumpInsn(GOTO, target);
            mv.visitLabel(dead); mv.visitInsn(RETURN); mv.visitLabel(deadEnd);
            mv.visitLabel(target);
            if (store) { mv.visitVarInsn(ASTORE, 0); } else { mv.visitInsn(POP); }
            mv.visitVarInsn(ALOAD, 0); superConstructor(mv); mv.visitInsn(RETURN);
        }).classes();
        verifiedConstructorClass(classes).getDeclaredConstructor().newInstance();
        var expected = List.of("EXCEPTION_HANDLER@5");
        assertEquals(expected, BlockLift.reasonsOf(BlockLift.m4(Built.javac(classes), true, CTOR), CTOR));
        assertEquals(expected, reasons(document(classes, true, CTOR), CTOR));
    }

    @ParameterizedTest
    @CsvSource({"false,false", "false,true", "true,false", "true,true"})
    void deadBlocksStillApplyTheLocalFreshnessRule(boolean handler, boolean liveStore) throws Exception {
        Map<String, byte[]> classes = new Asm("p.C", false, V1_5).method(ACC_PUBLIC, "<init>", "()V", mv -> {
            Label dead = new Label(), deadEnd = new Label(), target = new Label();
            if (handler) { mv.visitTryCatchBlock(dead, deadEnd, target, null); }
            mv.visitVarInsn(ALOAD, 0); superConstructor(mv);
            mv.visitVarInsn(ALOAD, 0);
            if (liveStore) { mv.visitVarInsn(ASTORE, 0); } else { mv.visitInsn(POP); }
            mv.visitInsn(RETURN);
            if (handler) { mv.visitLabel(dead); mv.visitInsn(RETURN); mv.visitLabel(deadEnd); }
            mv.visitLabel(target); mv.visitVarInsn(ALOAD, 0);
            mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ASTORE, 0);
            superConstructor(mv); mv.visitInsn(RETURN);
        }).classes();
        verifiedConstructorClass(classes).getDeclaredConstructor().newInstance();
        var expected = handler ? List.of("EXCEPTION_HANDLER@8", "UNKNOWN_EXTERNAL:java.lang.Object#<init>()V@11")
                : List.of("UNSUPPORTED_INSN:aload@7", "UNKNOWN_EXTERNAL:java.lang.Object#<init>()V@10");
        assertEquals(expected, BlockLift.reasonsOf(BlockLift.m4(Built.javac(classes), true, CTOR), CTOR));
        assertEquals(expected, reasons(document(classes, true, CTOR), CTOR));
    }

    @Test void anInstructionWithNoStackEffectLeavesTheReceiverInPlace() throws Exception {
        String id = "p.C#<init>(I)V";
        BlockForm.Method control = null;
        for (boolean nop : List.of(false, true)) {
            Asm asm = new Asm("p.C").method(ACC_PUBLIC, "<init>", "(I)V", mv -> {
                mv.visitVarInsn(ALOAD, 0);
                mv.visitIincInsn(1, 1);
                if (nop) { mv.visitInsn(NOP); }
                mv.visitMethodInsn(INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
                mv.visitInsn(RETURN);
            });
            BlockForm.Method actual = BlockLift.of(BlockLift.m4(Built.javac(asm.classes()), true, id), id);
            assertInstanceOf(BlockForm.Lifted.class, actual);
            if (control == null) { control = actual; }
            else { assertEquals(control, actual); }
        }
    }

    @ParameterizedTest @ValueSource(strings = {"swap", "dupx1", "dup2", "dupx2", "dupx2-long",
            "dup2x1", "dup2x2", "dup2x2-long", "dup2x2-wide-top"})
    void stackOperationsKeepThisAboveIncomingStackVariables(String shape) throws Exception {
        Map<String, byte[]> classes = new Asm("p.C", true).method(ACC_PUBLIC, "<init>", "()V", mv -> {
            boolean wide = shape.equals("dupx2-long") || shape.equals("dup2x2-long");
            mv.visitInsn(wide ? LCONST_0 : ICONST_0);
            if (shape.equals("dupx2") || shape.equals("dup2x2")) { mv.visitInsn(ICONST_1); }
            Label block = new Label();
            mv.visitJumpInsn(GOTO, block);
            mv.visitLabel(block);
            mv.visitVarInsn(ALOAD, 0);
            int[] ops = switch (shape) {
                case "swap" -> new int[] {SWAP, POP};
                case "dupx1" -> new int[] {DUP_X1, POP, POP};
                case "dup2" -> new int[] {DUP2, POP2};
                case "dupx2" -> new int[] {DUP_X2, POP, POP, POP};
                case "dupx2-long" -> new int[] {DUP_X2, POP, POP2};
                case "dup2x1" -> new int[] {ICONST_1, DUP2_X1, POP2, POP, POP};
                case "dup2x2", "dup2x2-long" -> new int[] {ICONST_1, DUP2_X2, POP2, POP2, POP};
                case "dup2x2-wide-top" -> new int[] {LCONST_0, DUP2_X2, POP2, SWAP, POP};
                default -> throw new AssertionError(shape);
            };
            for (int op : ops) { mv.visitInsn(op); }
            superConstructor(mv);
            if (shape.equals("dup2")) { mv.visitInsn(POP); }
            if (shape.equals("dup2x2-wide-top")) { mv.visitInsn(POP2); }
            mv.visitInsn(RETURN);
        }).classes();
        assertInstanceOf(BlockForm.Lifted.class, BlockLift.of(BlockLift.m4(Built.javac(classes), true, CTOR), CTOR));
        assertInstanceOf(Ir.Lifted.class, document(classes, true, CTOR).methods().getFirst());
    }

    @ParameterizedTest @ValueSource(strings = {"shift-convert", "binary", "local", "arguments", "array-store"})
    void twoWordOperandsAboveThisAreConsumedAtTheirOpcodeWidths(String shape) throws Exception {
        Asm asm = new Asm("p.C").method(ACC_PUBLIC, "<init>", "()V", mv -> {
            mv.visitVarInsn(ALOAD, 0);
            switch (shape) {
                case "shift-convert" -> {
                    mv.visitInsn(LCONST_1); mv.visitInsn(ICONST_1); mv.visitInsn(LSHL);
                    mv.visitInsn(L2I); mv.visitInsn(POP);
                }
                case "binary" -> {
                    mv.visitInsn(LCONST_1); mv.visitInsn(LCONST_0); mv.visitInsn(LADD); mv.visitInsn(POP2);
                }
                case "local" -> {
                    mv.visitInsn(LCONST_0); mv.visitVarInsn(LSTORE, 1); mv.visitVarInsn(LLOAD, 1); mv.visitInsn(POP2);
                }
                case "arguments" -> {
                    mv.visitInsn(LCONST_0); mv.visitInsn(ICONST_1); mv.visitInsn(LCONST_1);
                    mv.visitMethodInsn(INVOKESTATIC, "p/C", "helper", "(JIJ)J", false); mv.visitInsn(POP2);
                }
                case "array-store" -> {
                    mv.visitInsn(ICONST_1); mv.visitIntInsn(NEWARRAY, T_LONG); mv.visitInsn(DUP);
                    mv.visitInsn(ICONST_0); mv.visitInsn(LCONST_0); mv.visitInsn(LASTORE); mv.visitInsn(POP);
                }
                default -> throw new AssertionError(shape);
            }
            superConstructor(mv);
            mv.visitInsn(RETURN);
        }).method("helper", "(JIJ)J", mv -> { mv.visitVarInsn(LLOAD, 0); mv.visitInsn(LRETURN); });
        var classes = asm.classes();
        assertInstanceOf(BlockForm.Lifted.class, BlockLift.of(BlockLift.m4(Built.javac(classes), true, CTOR), CTOR));
        assertTrue(document(classes, true, CTOR).methods().stream().allMatch(Ir.Lifted.class::isInstance));
    }

    @Test void aRefusedConstructorsOtherStackErrorsDoNotChangeItsKnownReceiver() throws Exception {
        for (boolean before : List.of(false, true)) {
            Asm asm = new Asm("p.C").method(ACC_PUBLIC | ACC_SYNCHRONIZED, "<init>", "()V", mv -> {
                if (before) { mv.visitInsn(LCONST_0); mv.visitInsn(DUP); mv.visitInsn(POP2); }
                mv.visitVarInsn(ALOAD, 0);
                mv.visitInsn(NOP);
                mv.visitMethodInsn(INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
                if (!before) { mv.visitInsn(LCONST_0); mv.visitInsn(DUP); mv.visitInsn(POP2); }
                mv.visitInsn(RETURN);
            });
            assertEquals(List.of("MONITOR"), BlockLift.reasonsOf(BlockLift.m4(Built.javac(asm.classes()), true, CTOR), CTOR));
        }
    }

    @ParameterizedTest @ValueSource(strings = {"()X", "(I", "X"})
    void malformedInstructionDescriptorsKeepTheScanRefusal(String descriptor) throws Exception {
        for (boolean before : List.of(false, true)) {
            // No ASM computation: malformed descriptors belong to the lifter's scan, not the test assembler's analysis.
            ClassWriter cw = new ClassWriter(0);
            cw.visit(V1_8, ACC_PUBLIC, "p/C", null, "java/lang/Object", null);
            var mv = cw.visitMethod(ACC_PUBLIC, "<init>", "()V", null, null);
            mv.visitCode();
            if (!before) {
                mv.visitVarInsn(ALOAD, 0);
                mv.visitMethodInsn(INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
            }
            boolean field = descriptor.equals("X");
            if (field) {
                mv.visitFieldInsn(GETSTATIC, "p/C", "f", descriptor);
                mv.visitInsn(POP);
            } else {
                mv.visitMethodInsn(INVOKESTATIC, "p/C", "q", descriptor, false);
            }
            if (before) {
                mv.visitVarInsn(ALOAD, 0);
                mv.visitMethodInsn(INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
            }
            mv.visitInsn(RETURN);
            mv.visitMaxs(2, 1);
            mv.visitEnd();
            cw.visitEnd();
            Map<String, byte[]> classes = Map.of("p.C", cw.toByteArray());
            List<String> expected = List.of("UNSUPPORTED_INSN:" + (field ? "getstatic" : "invokestatic") + "@" + (before ? 0 : 4));
            assertEquals(expected, BlockLift.reasonsOf(BlockLift.m4(Built.javac(classes), true, CTOR), CTOR));
            assertEquals(expected, reasons(document(classes, true, CTOR), CTOR));
        }
    }

    private static Map<String, byte[]> rawConstructor(int version, int maxStack, Consumer<MethodVisitor> body) {
        ClassWriter cw = new ClassWriter(0); // preserve even code that the JVM would not verify: section 7 refuses it first
        cw.visit(version, ACC_PUBLIC, "p/C", null, "java/lang/Object", null);
        var mv = cw.visitMethod(ACC_PUBLIC, "<init>", "()V", null, null);
        mv.visitCode();
        body.accept(mv);
        mv.visitMaxs(maxStack, 1);
        mv.visitEnd();
        cw.visitEnd();
        return Map.of("p.C", cw.toByteArray());
    }

    private static void superConstructor(MethodVisitor mv) {
        mv.visitMethodInsn(INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
    }

    private static void assertConstructorReasons(Map<String, byte[]> classes, String expected) throws Exception {
        assertEquals(List.of(expected), BlockLift.reasonsOf(BlockLift.m4(Built.javac(classes), true, CTOR), CTOR));
        assertEquals(List.of(expected), reasons(document(classes, true, CTOR), CTOR));
    }

    @ParameterizedTest @ValueSource(strings = {"after", "before", "dead", "control"})
    void receiverScanDoesNotImposeAVerifierStackBound(String shape) throws Exception {
        Map<String, byte[]> classes = rawConstructor(V1_8, 65535, mv -> {
            boolean before = shape.equals("before");
            if (!before) {
                mv.visitVarInsn(ALOAD, 0);
                superConstructor(mv);
            }
            if (shape.equals("dead")) { mv.visitInsn(RETURN); }
            if (before || shape.equals("dead")) {
                mv.visitInsn(ICONST_0);
                mv.visitInsn(ICONST_0);
            } else {
                mv.visitVarInsn(ALOAD, 0);
                mv.visitVarInsn(ALOAD, 0);
            }
            int copies = shape.equals("control") ? 32767 : 32768;
            for (int i = 0; i < copies; i++) { mv.visitInsn(DUP2); }
            if (before) {
                mv.visitInsn(ACONST_NULL);
                mv.visitInsn(MONITOREXIT);
                mv.visitVarInsn(ALOAD, 0);
                superConstructor(mv);
            } else if (!shape.equals("dead")) {
                mv.visitInsn(MONITORENTER);
            }
            mv.visitInsn(RETURN);
        });
        assertConstructorReasons(classes, switch (shape) {
            case "after" -> "MONITOR@32774";
            case "before" -> "MONITOR@32771";
            case "dead" -> "UNSUPPORTED_INSN:iconst_0@5";
            case "control" -> "MONITOR@32773";
            default -> throw new AssertionError(shape);
        });
    }

    @ParameterizedTest @ValueSource(strings = {"result", "argument", "getstatic", "putstatic", "condy", "control"})
    void jvmDescriptorsKeepTheReceiverEvenWhenTheirNamesDoNotFitTheIr(String shape) throws Exception {
        Map<String, byte[]> classes = rawConstructor(shape.equals("condy") ? V11 : V1_8, 2, mv -> {
            mv.visitVarInsn(ALOAD, 0);
            switch (shape) {
                case "result", "control" -> {
                    mv.visitMethodInsn(INVOKESTATIC, "p/C", "q", shape.equals("control") ? "()Lp/A;" : "()Lp/A<B;", false);
                    mv.visitInsn(POP);
                }
                case "argument" -> {
                    mv.visitVarInsn(ALOAD, 0);
                    mv.visitMethodInsn(INVOKESTATIC, "p/C", "q", "(Lp/A B;)V", false);
                }
                case "getstatic" -> {
                    mv.visitFieldInsn(GETSTATIC, "p/C", "f", "Lp/A<B;");
                    mv.visitInsn(POP);
                }
                case "putstatic" -> {
                    mv.visitInsn(ACONST_NULL);
                    mv.visitFieldInsn(PUTSTATIC, "p/C", "f", "Lp/A<B;");
                }
                case "condy" -> {
                    Handle bootstrap = new Handle(H_INVOKESTATIC, "p/C", "b",
                            "(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;", false);
                    mv.visitLdcInsn(new ConstantDynamic("c", "Lp/A<B;", bootstrap));
                    mv.visitInsn(POP);
                }
                default -> throw new AssertionError(shape);
            }
            superConstructor(mv);
            mv.visitInsn(RETURN);
        });
        assertConstructorReasons(classes, switch (shape) {
            case "result" -> "UNSUPPORTED_INSN:invokestatic@1";
            case "argument" -> "UNSUPPORTED_INSN:invokestatic@2";
            case "getstatic" -> "UNSUPPORTED_INSN:getstatic@1";
            case "putstatic" -> "MUTABLE_STATIC@2";
            case "condy" -> "UNSUPPORTED_INSN:ldc@1";
            case "control" -> "UNKNOWN_EXTERNAL:p.C#q()Lp/A;@1";
            default -> throw new AssertionError(shape);
        });
    }

    @Test void aLocalAliasAndABlockStackVariableAreNotTheLoadOfThis() throws Exception {
        for (boolean split : List.of(false, true)) {
            Asm asm = new Asm("p.C", true).method(ACC_PUBLIC, "<init>", "()V", mv -> {
                mv.visitVarInsn(ALOAD, 0);
                if (split) {
                    Label call = new Label();
                    mv.visitJumpInsn(GOTO, call);
                    mv.visitLabel(call);
                } else {
                    mv.visitVarInsn(ASTORE, 1);
                    mv.visitVarInsn(ALOAD, 1);
                }
                mv.visitMethodInsn(INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
                mv.visitInsn(RETURN);
            });
            assertEquals(List.of("UNKNOWN_EXTERNAL:java.lang.Object#<init>()V@" + (split ? 4 : 3)),
                    BlockLift.reasonsOf(BlockLift.m4(Built.javac(asm.classes()), true, CTOR), CTOR));
        }
    }

    private static Map<String, byte[]> narrowCaller(String descriptor, boolean inRange, boolean graph) {
        return new Asm("p.R", true).method("f", "(II)I", mv -> {
            if (inRange) { mv.visitInsn(ICONST_1); }
            else { mv.visitVarInsn(ILOAD, 1); }
            mv.visitMethodInsn(INVOKESTATIC, "p/R", "g", "(" + descriptor + ")I", false);
            mv.visitInsn(POP);
            if (graph) {
                Label a = new Label(), b = new Label();
                mv.visitVarInsn(ILOAD, 0);
                mv.visitJumpInsn(IFEQ, b);
                mv.visitLabel(a);
                mv.visitIincInsn(0, 1);
                mv.visitJumpInsn(GOTO, b);
                mv.visitLabel(b);
                mv.visitIincInsn(0, -1);
                mv.visitVarInsn(ILOAD, 0);
                mv.visitJumpInsn(IFNE, a);
            }
            mv.visitVarInsn(ILOAD, 0);
            mv.visitInsn(IRETURN);
        }).method("g", "(" + descriptor + ")I", mv -> {
            mv.visitVarInsn(ILOAD, 0);
            mv.visitInsn(IRETURN);
        }).classes();
    }

    /** As in DocumentTest: the structurer is supplied by the caller, avoiding a dependency cycle with frontend/structure. */
    private static Ir.Method structure(BlockForm.Lifted m) {
        if (m.blocks().stream().anyMatch(b -> b.terminator() instanceof BlockForm.Branch)) {
            assertEquals(List.of(0, 9, 15, 22), m.blocks().stream().map(BlockForm.Block::at).toList());
            return new Ir.Refused(m.id(), m.compiler(), List.of(new Ir.Reason("IRREDUCIBLE_CFG", Optional.empty(), Optional.of(9), Optional.empty())));
        }
        return new Ir.Lifted(m.id(), m.compiler(), m.params(), m.ret(), m.locals(),
                m.blocks().stream().flatMap(b -> b.statements().stream()).toList());
    }

    private static Ir.Document document(Map<String, byte[]> classes, boolean closure, String... entries) throws Exception {
        return Lifter.liftDocument(ClassPath.ofClasses(classes), List.of(entries), Ir.Compiler.javac, closure, C1FollowupsTest::structure);
    }

    private static List<String> reasons(Ir.Document doc, String id) {
        var record = doc.methods().stream().filter(m -> m.id().equals(id)).findFirst().orElseThrow();
        return assertInstanceOf(Ir.Refused.class, record).reasons().stream()
                .map(r -> r.code() + r.detail().map(d -> ":" + d).orElse("") + r.at().map(a -> "@" + a).orElse("")).toList();
    }

    @ParameterizedTest @ValueSource(strings = {"Z", "B", "S", "C"})
    void rangesAreAskedOnlyAfterTheStructurersVerdict(String type) throws Exception {
        String f = "p.R#f(II)I", g = "p.R#g(" + type + ")I";
        for (boolean inRange : List.of(false, true)) {
            Map<String, byte[]> classes = narrowCaller(type, inRange, true);
            Ir.Document doc = document(classes, true, f);
            assertEquals(List.of("IRREDUCIBLE_CFG@9"), reasons(doc, f));
            assertInstanceOf(Ir.Lifted.class, doc.methods().stream().filter(m -> m.id().equals(g)).findFirst().orElseThrow());
            // The block API has no structurer verdict: (d) still applies there.
            var blocks = BlockLift.m4(Built.javac(classes), true, f);
            if (inRange) { assertInstanceOf(BlockForm.Lifted.class, BlockLift.of(blocks, f)); }
            else { assertEquals(List.of("UNKNOWN_EXTERNAL:" + g + "@1"), BlockLift.reasonsOf(blocks, f)); }
            // Step 4 still reports an absent callee beside step 3's reason, regardless of (d).
            assertEquals(List.of("UNKNOWN_EXTERNAL:" + g + "@1", "IRREDUCIBLE_CFG@9"), reasons(document(classes, false, f), f));
        }
        assertEquals(List.of("UNKNOWN_EXTERNAL:" + g + "@1"), reasons(document(narrowCaller(type, false, false), true, f), f));
        assertInstanceOf(Ir.Lifted.class, document(narrowCaller(type, true, false), true, f).methods().getFirst());
    }

    @Test void theStructurersRefusalStillPropagatesToCallers() throws Exception {
        Map<String, byte[]> classes = new LinkedHashMap<>(narrowCaller("Z", false, true));
        classes.putAll(new Asm("p.H").method("h", "(II)I", mv -> {
            mv.visitVarInsn(ILOAD, 0);
            mv.visitVarInsn(ILOAD, 1);
            mv.visitMethodInsn(INVOKESTATIC, "p/R", "f", "(II)I", false);
            mv.visitInsn(IRETURN);
        }).classes());
        Ir.Document doc = document(classes, true, "p.H#h(II)I");
        assertEquals(List.of("IRREDUCIBLE_CFG@9"), reasons(doc, "p.R#f(II)I"));
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.R#f(II)I@2"), reasons(doc, "p.H#h(II)I"));
    }

    private static Map<String, byte[]> deadNew(String target) {
        return new Asm("p.D", false, V1_8).method("f", "(I)I", mv -> {
            mv.visitVarInsn(ILOAD, 0);
            mv.visitInsn(IRETURN);
            mv.visitInsn(ICONST_0);
            mv.visitInsn(POP);
            mv.visitTypeInsn(NEW, target);
            mv.visitInsn(POP);
            mv.visitInsn(ICONST_0);
            mv.visitInsn(IRETURN);
        }).classes();
    }

    @ParameterizedTest @ValueSource(strings = {"verify", "bound", "load", "linked"})
    void reachabilityWaitsForEveryScanLinkRow(String outcome) throws Exception {
        String target = outcome.equals("bound") ? "p/T360" : "p/T";
        Map<String, byte[]> classes = new LinkedHashMap<>(deadNew(target));
        if (outcome.equals("bound")) {
            classes.putAll(VerifierShapes.chain("p/T", 361, 0));
        } else {
            Asm asm = new Asm("p.T", false, V1_8, ACC_PUBLIC, outcome.equals("load") ? "p/Gone" : "java/lang/Object");
            if (outcome.equals("verify")) { asm.method("bad", "()V", mv -> { mv.visitInsn(ACONST_NULL); mv.visitInsn(ARETURN); }); }
            classes.putAll(asm.classes());
        }
        String id = "p.D#f(I)I";
        List<String> expected = List.of(outcome.equals("linked") ? "UNSUPPORTED_INSN:iconst_0@2" : "UNSUPPORTED_INSN:new@4");
        assertEquals(expected, BlockLift.reasonsOf(BlockLift.m4(Built.javac(classes), true, id), id));
        assertEquals(expected, reasons(document(classes, true, id), id));
    }

    @Test void fieldLinksAlsoPrecedeReachability() throws Exception {
        for (boolean bad : List.of(false, true)) {
            Map<String, byte[]> classes = new LinkedHashMap<>(new Asm("p.D", false, V1_8).method("f", "(Lp/T;)I", mv -> {
                mv.visitInsn(ICONST_0);
                mv.visitInsn(IRETURN);
                mv.visitVarInsn(ALOAD, 0);
                mv.visitFieldInsn(GETFIELD, "p/T", "x", "I");
                mv.visitInsn(IRETURN);
            }).classes());
            Asm target = new Asm("p.T", false, V1_8);
            target.writer().visitField(ACC_PUBLIC, "x", "I", null, null).visitEnd();
            if (bad) { target.method("bad", "()V", mv -> { mv.visitInsn(ACONST_NULL); mv.visitInsn(ARETURN); }); }
            classes.putAll(target.classes());
            String id = "p.D#f(Lp/T;)I";
            assertEquals(List.of(bad ? "UNSUPPORTED_INSN:getfield@3" : "UNSUPPORTED_INSN:aload@2"), reasons(document(classes, true, id), id));
        }
    }

    @Test void theClassScanRowAlsoPrecedesReachability() throws Exception {
        Map<String, byte[]> classes = new Asm("p.D", false, V1_6).method("f", "()V", mv -> {
            mv.visitInsn(RETURN);
            mv.visitInsn(NOP);
            mv.visitInsn(RETURN);
        }).classes();
        assertEquals(List.of("VERIFIER_CHOICE"), reasons(document(classes, true, "p.D#f()V"), "p.D#f()V"));
    }
}
