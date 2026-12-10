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
import org.junit.jupiter.params.provider.ValueSource;
import org.objectweb.asm.Label;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.TypeInsnNode;

/** Section 7 / 7.3: a type-row refusal neither suppresses nor invents a tree-cast refusal. */
@Tag("fast")
class MixedTreeRowsTest {
    private static final Map<String, String> SIDES = Map.ofEntries(
            Map.entry("identity", "if (r == new B()) return 0;"),
            Map.entry("otherLocal", "Object other = flag ? new int[1] : new long[1]; if (other == null) return 0;"),
            Map.entry("otherStack", "if ((flag ? new int[1] : new long[1]) == null) return 0;"),
            Map.entry("nullRead", "int[] unused = ((int[][]) null)[0];"),
            Map.entry("nullStore", "((int[][]) null)[0] = new int[1];"),
            Map.entry("arrayStore", "Object[] a = new int[1][1]; a[0] = new long[1];"),
            Map.entry("nullTest", "if (((R) null) instanceof A) return 0;"),
            Map.entry("otherTest", "Object other = new int[1]; if (other instanceof A) return 0;"),
            Map.entry("otherCast", "int[] unused = (int[]) (Object) new long[1];"),
            Map.entry("exceptionLocal", "RuntimeException e = new RuntimeException(); if (e == null) return 0;"),
            Map.entry("exceptionStack", "if (flag) throw flag ? new RuntimeException() : new IllegalArgumentException();"),
            Map.entry("nullThrow", "if (flag) throw (RuntimeException) null;"));

    @ParameterizedTest @ValueSource(strings = {"javac", "ecj"})
    void independentRowsKeepBothUnprovedAndProvedCastDiagnostics(String compiler) throws Exception {
        StringBuilder source = new StringBuilder("""
                package p;
                public class C {
                  static sealed abstract class R permits A, B {}
                  static final class A extends R { int x; }
                  static final class B extends R {}
                """);
        for (var entry : SIDES.entrySet()) {
            for (boolean guarded : List.of(false, true)) {
                source.append("static int ").append(entry.getKey()).append(guarded ? "Guarded" : "")
                        .append("(boolean flag) { R r = flag ? new A() : new B(); ")
                        .append(guarded ? "if (!(r instanceof A)) return 0; " : "")
                        .append(entry.getValue()).append(" return ((A) r).x; }\n");
            }
        }
        source.append('}');
        Built built = Built.compile(compiler, "C.java", source.toString());
        ClassNode node = new ClassNode();
        new ClassReader(built.classes().get("p.C")).accept(node, ClassReader.EXPAND_FRAMES);
        for (String name : SIDES.keySet()) {
            for (boolean guarded : List.of(false, true)) {
                String id = "p.C#" + name + (guarded ? "Guarded" : "") + "(Z)I";
                BlockForm.Refused refused = assertInstanceOf(BlockForm.Refused.class, BlockLift.of(BlockLift.m4(built, true, id), id), id);
                List<Ir.Reason> reasons = refused.record().reasons();
                long casts = reasons.stream().filter(r -> r.detail().orElse("").equals("checkcast")).count();
                assertEquals((guarded ? 0 : 1) + (name.equals("otherCast") ? 1 : 0), casts, id + ": " + reasons);
                if (!guarded) {
                    var method = node.methods.stream().filter(m -> m.name.equals(name)).findFirst().orElseThrow();
                    Code code = Code.read(id, built.classes().get("p.C"), method);
                    int at = -1;
                    for (int i = 0; i < code.size(); i++) {
                        if (code.insns[i] instanceof TypeInsnNode t && t.getOpcode() == Opcodes.CHECKCAST && t.desc.equals("p/C$A")) at = i;
                    }
                    assertTrue(at >= 0, id);
                    assertTrue(reasons.contains(new Ir.Reason("UNSUPPORTED_INSN", Optional.of("checkcast"), Optional.of(code.offset[at]),
                            code.line[at] == 0 ? Optional.empty() : Optional.of(code.line[at]))), id + ": " + reasons);
                }
                assertTrue(reasons.size() > casts || name.equals("otherCast"), id + ": the independent row is retained");
                if (name.equals("identity")) {
                    assertEquals(guarded ? 1 : 2, reasons.size(), id + ": " + reasons);
                    assertEquals("IDENTITY", reasons.getFirst().code());
                    assertTrue(reasons.getFirst().at().isPresent());
                    if (!guarded) assertTrue(reasons.getFirst().at().get() < reasons.getLast().at().orElseThrow());
                }
            }
        }
    }

    private static Map<String, byte[]> tree() {
        return new LinkedHashMap<>(Compile.java("p.C", """
                package p;
                public class C {
                  public static sealed abstract class R permits A, B {}
                  public static final class A extends R { public int x; }
                  public static final class B extends R {}
                }
                """));
    }

    /** A reference of analysis type R in slot 1; a proof may be acquired before the unrelated refused operations. */
    private static void root(MethodVisitor mv, boolean guarded) {
        Label b = new Label(), join = new Label(), good = new Label();
        mv.visitVarInsn(Opcodes.ILOAD, 0);
        mv.visitJumpInsn(Opcodes.IFEQ, b);
        mv.visitTypeInsn(Opcodes.NEW, "p/C$A"); mv.visitInsn(Opcodes.DUP);
        mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "p/C$A", "<init>", "()V", false);
        mv.visitJumpInsn(Opcodes.GOTO, join);
        mv.visitLabel(b);
        mv.visitTypeInsn(Opcodes.NEW, "p/C$B"); mv.visitInsn(Opcodes.DUP);
        mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "p/C$B", "<init>", "()V", false);
        mv.visitLabel(join); mv.visitVarInsn(Opcodes.ASTORE, 1);
        if (guarded) {
            mv.visitVarInsn(Opcodes.ALOAD, 1); mv.visitTypeInsn(Opcodes.INSTANCEOF, "p/C$A");
            mv.visitJumpInsn(Opcodes.IFNE, good);
            mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(good);
        }
    }

    private static List<Ir.Reason> assembled(Map<String, byte[]> tree, String name, boolean guarded, Consumer<MethodVisitor> side) throws Exception {
        var classes = new LinkedHashMap<>(tree);
        // Version 49 needs no frames and avoids ClassWriter loading the in-memory tree to compute their common superclass.
        classes.putAll(new Asm("p.Probe", false, Opcodes.V1_5).method("f", "(Z)I", mv -> {
            root(mv, guarded);
            side.accept(mv);
            mv.visitVarInsn(Opcodes.ALOAD, 1); mv.visitTypeInsn(Opcodes.CHECKCAST, "p/C$A");
            mv.visitFieldInsn(Opcodes.GETFIELD, "p/C$A", "x", "I"); mv.visitInsn(Opcodes.IRETURN);
        }).classes());
        Built b = new Built("javac", Ir.Compiler.javac, classes, Compile.classPath("kotlinc", classes));
        BlockForm.Refused refused = assertInstanceOf(BlockForm.Refused.class,
                BlockLift.of(BlockLift.m4(b, false, "p.Probe#f(Z)I"), "p.Probe#f(Z)I"), name);
        List<Ir.Reason> reasons = refused.record().reasons();
        assertEquals(guarded ? 0 : 1, reasons.stream().filter(r -> r.detail().orElse("").equals("checkcast")).count(), name + ": " + reasons);
        return reasons;
    }

    @Test void ambiguousNullStoresAndExitsRetainIndependentCastReasons() throws Exception {
        var tree = tree();
        for (boolean guarded : List.of(false, true)) {
            List<Ir.Reason> store = assembled(tree, "ambiguous slot", guarded, mv -> {
                mv.visitInsn(Opcodes.ICONST_1); mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_INT); mv.visitVarInsn(Opcodes.ASTORE, 2);
                mv.visitInsn(Opcodes.ACONST_NULL); mv.visitVarInsn(Opcodes.ASTORE, 2);
                mv.visitInsn(Opcodes.ICONST_1); mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_LONG); mv.visitVarInsn(Opcodes.ASTORE, 2);
            });
            assertTrue(store.stream().anyMatch(r -> r.detail().orElse("").equals("astore")), store.toString());
            List<Ir.Reason> exit = assembled(tree, "ambiguous exit", guarded, mv -> {
                Label nil = new Label(), ints = new Label(), joinI = new Label(), joinJ = new Label(), after = new Label();
                mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitJumpInsn(Opcodes.IFEQ, nil);
                mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitJumpInsn(Opcodes.IFGT, ints);
                mv.visitInsn(Opcodes.ICONST_1); mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_LONG); mv.visitJumpInsn(Opcodes.GOTO, joinJ);
                mv.visitLabel(ints);
                mv.visitInsn(Opcodes.ICONST_1); mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_INT); mv.visitJumpInsn(Opcodes.GOTO, joinI);
                mv.visitLabel(nil); mv.visitInsn(Opcodes.ACONST_NULL);
                mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitJumpInsn(Opcodes.IFEQ, joinI);
                mv.visitLabel(joinJ); mv.visitVarInsn(Opcodes.ASTORE, 2); mv.visitJumpInsn(Opcodes.GOTO, after);
                mv.visitLabel(joinI); mv.visitVarInsn(Opcodes.ASTORE, 2);
                mv.visitLabel(after);
            });
            assertTrue(exit.stream().anyMatch(r -> r.detail().orElse("").equals("ifeq")), exit.toString());
        }
    }

    @Test void aRefusedIntrinsicMessageStillLetsTheCastRowRun() throws Exception {
        var tree = tree();
        for (boolean guarded : List.of(false, true)) {
            List<Ir.Reason> reasons = assembled(tree, "intrinsic message", guarded, mv -> {
                mv.visitVarInsn(Opcodes.ALOAD, 1); mv.visitInsn(Opcodes.ACONST_NULL);
                mv.visitMethodInsn(Opcodes.INVOKESTATIC, "kotlin/jvm/internal/Intrinsics", "checkNotNullParameter",
                        "(Ljava/lang/Object;Ljava/lang/String;)V", false);
            });
            assertTrue(reasons.stream().anyMatch(r -> r.code().equals("UNKNOWN_EXTERNAL")), reasons.toString());
        }
    }

    @Test void anUnsupportedTestOperandIsNotInventedAsAnIntConstant() throws Exception {
        var tree = tree();
        for (boolean guarded : List.of(false, true)) {
            List<Ir.Reason> reasons = assembled(tree, "two test operands", guarded, mv -> {
                Label cast = new Label();
                mv.visitVarInsn(Opcodes.ALOAD, 1); mv.visitTypeInsn(Opcodes.INSTANCEOF, "p/C$A");
                mv.visitInsn(Opcodes.ACONST_NULL); mv.visitTypeInsn(Opcodes.INSTANCEOF, "p/C$A");
                mv.visitJumpInsn(Opcodes.IF_ICMPNE, cast);
                mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IRETURN);
                mv.visitLabel(cast);
            });
            assertTrue(reasons.stream().anyMatch(r -> r.detail().orElse("").equals("instanceof")), reasons.toString());
        }
    }

    @Test void aStackJoinWithNoTypeIsStillARefusalBeforeJvmVerification() throws Exception {
        var tree = tree();
        for (boolean guarded : List.of(false, true)) {
            List<Ir.Reason> reasons = assembled(tree, "untyped stack", guarded, mv -> {
                Label reference = new Label(), join = new Label();
                mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitJumpInsn(Opcodes.IFEQ, reference);
                mv.visitInsn(Opcodes.ICONST_1); mv.visitJumpInsn(Opcodes.GOTO, join);
                mv.visitLabel(reference); mv.visitInsn(Opcodes.ACONST_NULL);
                mv.visitLabel(join); mv.visitInsn(Opcodes.POP);
            });
            assertTrue(reasons.stream().anyMatch(r -> r.detail().orElse("").equals("pop")), reasons.toString());
        }
    }

    @Test void anInaccessibleCastPreservesExistingCopyFactsButProvesNothingItself() throws Exception {
        var tree = Compile.java("q.Tree", """
                package q;
                public class Tree {
                  public static sealed abstract class R permits N, B {}
                  static sealed abstract class N extends R permits A {}
                  public static final class A extends N { public int x; }
                  public static final class B extends R {}
                }
                """);
        for (boolean guarded : List.of(false, true)) {
            var classes = new LinkedHashMap<>(tree);
            classes.putAll(new Asm("p.Probe", false, Opcodes.V1_5).method("f", "(Lq/Tree$R;)I", mv -> {
                Label cast = new Label();
                if (guarded) {
                    mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitTypeInsn(Opcodes.INSTANCEOF, "q/Tree$A");
                    mv.visitJumpInsn(Opcodes.IFNE, cast);
                    mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IRETURN);
                    mv.visitLabel(cast);
                }
                mv.visitVarInsn(Opcodes.ALOAD, 0);
                mv.visitTypeInsn(Opcodes.CHECKCAST, "q/Tree$N"); // inaccessible: always a refusal, never a proof
                mv.visitTypeInsn(Opcodes.CHECKCAST, "q/Tree$A"); // the earlier A test, if present, still proves this
                mv.visitFieldInsn(Opcodes.GETFIELD, "q/Tree$A", "x", "I"); mv.visitInsn(Opcodes.IRETURN);
            }).classes());
            String id = "p.Probe#f(Lq/Tree$R;)I";
            List<String> reasons = BlockLift.reasonsOf(BlockLift.m4(Built.javac(classes), false, id), id);
            assertEquals(guarded ? List.of("UNSUPPORTED_INSN:checkcast@10")
                    : List.of("UNSUPPORTED_INSN:checkcast@1", "UNSUPPORTED_INSN:checkcast@4"), reasons);
        }
    }
}
