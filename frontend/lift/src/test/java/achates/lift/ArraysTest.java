package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertInstanceOf;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * The rules L7, L8, L13, L22 to L29 of {@code docs/ir-spec.md} one at a time, as the text of the block form that the lifter writes
 * ({@link BlockLift#show}). Each expected text is written from the rule and from {@code javap} of the instructions, never from what the
 * lifter wrote: the check order, the temporaries (named {@code t<k>} in the order of their creation, L3), the null entries and the type that
 * each consumer gives them, and the narrow types at the boundary. The meaning (against the JVM) is {@code frontend/structure}'s
 * {@code ArraysPipelineTest}; the refusals and the type rows of section 7 are here too, on classes assembled with ASM.
 */
@Tag("fast")
class ArraysTest {
    private static final String SOURCE = """
            package p;
            public class Arr {
                static int at(int[] a, int i) { return a[i]; }
                static void put(int[] a, int i, int v) { a[i] = v; }
                static int len(int[] a) { return a.length; }
                static int lenAfter(int[] a, int[] b) { return a.length + (a = b).length; }
                static int[] mk(int n) { return new int[n]; }
                static int[][] grid(int n, int m) { return new int[n][m]; }
                static int[] nul() { return null; }
                static int isNull(int[] a) { return a == null ? 1 : 0; }
                static int maybe(int c) { int[] a = null; if (c > 0) a = new int[c]; return a == null ? 0 : a.length; }
                static int onlyNull(int c) { Object o = null; return c; }
                static int cast(int x) { return (byte) x + (short) x + (char) x; }
                static short sh(byte b) { return b; }
                static char ch(char c, int d) { return (char) (c + d); }
                static boolean flag(boolean z) { return z; }
                static void v(int[] a) { a[0] = 1; }
                static int[] row(int[][] g, int i) { return g[i]; }
                static void setRow(int[][] g, int[] r) { g[0] = r; }
                static long wide(long[] a, int i) { return a[i]; }
                static int bits(boolean[] f, byte[] b, char[] c, short[] s) { return (f[0] ? 1 : 0) + b[0] + c[0] + s[0]; }
                static void swap(int[] a, int i, int j) { int t = a[i]; a[i] = a[j]; a[j] = t; }
                static int plus(int[] a, int i) { a[i] += 2; return a[i]++; }
                static int cell(int[][] g, int i, int j) { return g[i][j]; }
                static int newRows(int n) { int[][] g = new int[n][]; return g.length; }
                static float[] floats(int n) { return new float[n]; }
                static int floatParam(float[] f) { return 0; }
                static int stringParam(String[] s) { return 0; }
                static int objects() { Object[] o = new Object[1]; return o.length; }
            }
            """;

    private static Map<String, byte[]> classes;

    private static Map<String, byte[]> classes() {
        if (classes == null) {
            classes = Compile.java("p.Arr", SOURCE);
        }
        return classes;
    }

    private static String shown(String method, String desc) throws Exception {
        return BlockLift.show(BlockLift.lifted(classes(), "p.Arr#" + method + desc));
    }

    // ---- L23 to L26: reads, writes, the length, allocations

    @Test
    void anElementReadIsTwoChecksAndAnAssignmentToATemporary() throws Exception {
        assertEquals("0: check.nonnull(a); check.index(a, i); t1 := a[i]; return t1 -> exit\n", shown("at", "([II)I"));
        assertEquals("0: check.nonnull(a); check.index(a, i); t1 := a[i]; return t1 -> exit\n", shown("wide", "([JI)J"));
        // a row is read into a local and the checks of the next access are on it (V-ELEM-1: no place is nested)
        assertEquals("0: check.nonnull(g); check.index(g, i); t1 := g[i]; return t1 -> exit\n", shown("row", "([[II)[I"));
        assertEquals("0: check.nonnull(g); check.index(g, i); t1 := g[i]; check.nonnull(t1); check.index(t1, j); t2 := t1[j]; return t2 -> exit\n",
                shown("cell", "([[III)I"));
    }

    @Test
    void aWriteIsTwoChecksAndAStoreThatHoldsItsOperandsAsTheyStand() throws Exception {
        assertEquals("0: check.nonnull(a); check.index(a, i); a[i] := v; return -> exit\n", shown("put", "([III)V"));
        assertEquals("0: check.nonnull(g); check.index(g, 0); g[0] := r; return -> exit\n", shown("setRow", "([[I[I)V"));
        assertEquals("0: check.nonnull(a); check.index(a, 0); a[0] := 1; return -> exit\n", shown("v", "([I)V"));
    }

    @Test
    void theCompoundAssignmentsOfJavacUseDup2AndDupX2AndStayInTheOrderOfTheInstructions() throws Exception {
        // a[i] += 2: dup2 copies the array and the index (two entries), then iaload, iconst_2, iadd, iastore; a[i]++ as a value: dup_x2
        String text = shown("plus", "([II)I");
        assertEquals("0: check.nonnull(a); check.index(a, i); t1 := a[i]; check.nonnull(a); check.index(a, i); a[i] := (t1 + 2); "
                + "check.nonnull(a); check.index(a, i); t2 := a[i]; check.nonnull(a); check.index(a, i); a[i] := (t2 + 1); return t2 -> exit\n", text);
    }

    @Test
    void theLengthIsAPendingExpressionThatReadsItsArrayAndIsStoredBeforeTheArrayIsAssigned() throws Exception {
        assertEquals("0: check.nonnull(a); return alen(a) -> exit\n", shown("len", "([I)I"));
        // L3: alen(a) is pending when `a = b` runs, so it is stored first
        assertEquals("0: check.nonnull(a); t1 := alen(a); a := b; check.nonnull(b); return (t1 + alen(b)) -> exit\n", shown("lenAfter", "([I[I)I"));
    }

    @Test
    void anAllocationChecksEveryCountBeforeItAllocates() throws Exception {
        assertEquals("0: check.newsize(n); t1 := newarray([I, n); return t1 -> exit\n", shown("mk", "(I)[I"));
        assertEquals("0: check.newsize(n); check.newsize(m); t1 := multianewarray([[I, n, m); return t1 -> exit\n", shown("grid", "(II)[[I"));
    }

    @Test
    void multianewarrayWithOneCountIsNewarray() throws Exception {
        Map<String, byte[]> c = new Asm("a.M", true).method("f", "(I)[I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitMultiANewArrayInsn("[I", 1);
            mv.visitInsn(Opcodes.ARETURN);
        }).classes();
        assertEquals("0: check.newsize(p0); t1 := newarray([I, p0); return t1 -> exit\n", BlockLift.show(BlockLift.lifted(c, "a.M#f(I)[I")));
    }

    // ---- L22, L27: null entries, the type each consumer gives them, the test

    @Test
    void aNullIsTypedByItsConsumer() throws Exception {
        assertEquals("0: return null:[I -> exit\n", shown("nul", "()[I")); // areturn: the return type
        // astore of a null: the one array type of the slot; the slot of `onlyNull` has none, so no statement
        assertTrue(shown("maybe", "(I)I").startsWith("0: a := null:[I"), shown("maybe", "(I)I"));
        assertEquals("0: return c -> exit\n", shown("onlyNull", "(I)I"));
    }

    @Test
    void aNullOfAnArrayInstructionGetsATemporaryOfTheTypeTheInstructionSays() throws Exception {
        Map<String, byte[]> c = new Asm("a.N", true).method("f", "()I", mv -> {
            mv.visitInsn(Opcodes.ACONST_NULL);
            mv.visitInsn(Opcodes.ARRAYLENGTH);
            mv.visitInsn(Opcodes.IRETURN);
        }).method("g", "()I", mv -> {
            mv.visitInsn(Opcodes.ACONST_NULL);
            mv.visitInsn(Opcodes.ICONST_0);
            mv.visitInsn(Opcodes.BALOAD);
            mv.visitInsn(Opcodes.IRETURN);
        }).classes();
        assertEquals("0: t1 := null:[I; check.nonnull(t1); return alen(t1) -> exit\n", BlockLift.show(BlockLift.lifted(c, "a.N#f()I")));
        assertEquals("0: t1 := null:[B; check.nonnull(t1); check.index(t1, 0); t2 := t1[0]; return t2 -> exit\n", BlockLift.show(BlockLift.lifted(c, "a.N#g()I")));
    }

    @Test
    void aTestForNullIsANullcmpAndNoCheckPrecedesIt() throws Exception {
        BlockForm.Lifted m = BlockLift.lifted(classes(), "p.Arr#isNull([I)I");
        assertEquals("", String.join("; ", BlockLift.statements(m.blocks().get(0))), "a test of a reference reads no object (L27)");
        BlockForm.Branch branch = assertInstanceOf(BlockForm.Branch.class, m.blocks().get(0).terminator());
        // `a == null ? 1 : 0` is `ifnonnull` over the else arm: the jump condition is notnull
        assertEquals(new Ir.NullCmp(Ir.NullOp.notnull, new Ir.Load(new Ir.LocalPlace("a"))), branch.cond());
    }

    // ---- L28, L7, L8: narrow conversions, the boundary, a method that returns nothing

    @Test
    void theNarrowCastsAreConversionsOfAnInt() throws Exception {
        assertEquals("0: return ((i2b(x) + i2s(x)) + i2c(x)) -> exit\n", shown("cast", "(I)I"));
    }

    @Test
    void aNarrowParameterIsCopiedByTheEntryBlockAndANarrowResultIsNarrowedOnReturn() throws Exception {
        assertEquals("0: b_1 := ofByte(b) -> goto 1\n1: return toShort(i2s(b_1)) -> exit\n", shown("sh", "(B)S")); // javac writes i2s for the widening of a byte to a short (javap), and L9 keeps it
        assertEquals("0: c_1 := ofChar(c) -> goto 1\n1: return toChar(i2c((c_1 + d))) -> exit\n", shown("ch", "(CI)C"));
        assertEquals("0: z_1 := ofBool(z) -> goto 1\n1: return toBool(z_1) -> exit\n", shown("flag", "(Z)Z"));
    }

    @Test
    void theEntryOfEveryElementTypeIsReadWithItsAccessType() throws Exception {
        BlockForm.Lifted m = BlockLift.lifted(classes(), "p.Arr#bits([Z[B[C[S)I");
        assertEquals(java.util.List.of("[Z", "[B", "[C", "[S"), m.params().stream().map(p -> p.type().descriptor()).toList());
        // four element reads, each into an int temporary: the access type of Z, B, C and S is I (the stack variables of the ternary are others)
        assertEquals(java.util.List.of("t1:I", "t2:I", "t3:I", "t4:I"), m.locals().stream().filter(l -> l.name().startsWith("t")).map(l -> l.name() + ":" + l.type()).toList());
    }

    // ---- L13: an operand of depth 64 under a heap read is stored first

    @Test
    void anIndexOfDepthSixtyFourIsStoredBeforeTheChecksThatHoldIt() throws Exception {
        Map<String, byte[]> c = new Asm("a.D", true).method("f", "([II)I", mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            for (int k = 0; k < 63; k++) {
                mv.visitInsn(Opcodes.INEG);
            }
            mv.visitInsn(Opcodes.IALOAD);
            mv.visitInsn(Opcodes.IRETURN);
        }).classes();
        String text = BlockLift.show(BlockLift.lifted(c, "a.D#f([II)I"));
        assertTrue(text.startsWith("0: t1 := ineg(ineg("), text);
        assertTrue(text.endsWith("; check.nonnull(p0); check.index(p0, t1); t2 := p0[t1]; return t2 -> exit\n"), text);
        assertEquals(1, text.split("t1 := ", -1).length - 1, "one store, not one for every node");
    }

    // ---- L29: the Kotlin tests for null

    @Test
    void theThreeKotlinCallsAreOneCheckNonnullAndNothingElse() throws Exception {
        String intrinsics = "kotlin/jvm/internal/Intrinsics";
        Map<String, byte[]> c = new Asm("a.K", true).method("param", "([I)I", mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitLdcInsn("a");
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, intrinsics, "checkNotNullParameter", "(Ljava/lang/Object;Ljava/lang/String;)V", false);
            mv.visitInsn(Opcodes.ICONST_0);
            mv.visitInsn(Opcodes.IRETURN);
        }).method("bang", "([I)I", mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitInsn(Opcodes.DUP);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, intrinsics, "checkNotNull", "(Ljava/lang/Object;)V", false);
            mv.visitInsn(Opcodes.ARRAYLENGTH);
            mv.visitInsn(Opcodes.IRETURN);
        }).method("expr", "([I)I", mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitInsn(Opcodes.DUP);
            mv.visitLdcInsn("f()");
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, intrinsics, "checkNotNullExpressionValue", "(Ljava/lang/Object;Ljava/lang/String;)V", false);
            mv.visitInsn(Opcodes.ARRAYLENGTH);
            mv.visitInsn(Opcodes.IRETURN);
        }).method("other", "([I)I", mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitLdcInsn("a");
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, intrinsics, "checkNotNull", "(Ljava/lang/Object;Ljava/lang/String;)V", false);
            mv.visitInsn(Opcodes.ICONST_0);
            mv.visitInsn(Opcodes.IRETURN);
        }).method("text", "()I", mv -> {
            mv.visitLdcInsn("x");
            mv.visitInsn(Opcodes.POP);
            mv.visitInsn(Opcodes.ICONST_0);
            mv.visitInsn(Opcodes.IRETURN);
        }).method("wrong", "([I)I", mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitLdcInsn("a");
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, intrinsics, "checkNotNull", "(Ljava/lang/Object;Ljava/lang/String;)Z", false);
            mv.visitInsn(Opcodes.IRETURN);
        }).method("itf", "([I)I", mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitLdcInsn("a");
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, intrinsics, "checkNotNull", "(Ljava/lang/Object;Ljava/lang/String;)V", true);
            mv.visitInsn(Opcodes.ICONST_0);
            mv.visitInsn(Opcodes.IRETURN);
        }).classes();
        Built pinned = new Built("javac", Ir.Compiler.javac, c, Compile.classPath("kotlinc", c));
        assertEquals("0: check.nonnull(p0); return 0 -> exit\n", BlockLift.show(BlockLift.lifted(pinned, "a.K#param([I)I")));
        assertEquals("0: check.nonnull(p0); check.nonnull(p0); return alen(p0) -> exit\n", BlockLift.show(BlockLift.lifted(pinned, "a.K#bang([I)I")));
        assertEquals("0: check.nonnull(p0); check.nonnull(p0); return alen(p0) -> exit\n", BlockLift.show(BlockLift.lifted(pinned, "a.K#expr([I)I")));
        assertEquals("0: check.nonnull(p0); return 0 -> exit\n", BlockLift.show(BlockLift.lifted(pinned, "a.K#other([I)I")));
        // the call of any other function, or of these with another descriptor, is an ordinary call (L19); an ldc of a String elsewhere is refused
        BlockLift.expectReasons(c, "a.K#wrong([I)I", "UNSUPPORTED_INSN:ldc@1", "UNKNOWN_EXTERNAL:kotlin.jvm.internal.Intrinsics#checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Z@3");
        BlockLift.expectReasons(c, "a.K#itf([I)I", "UNSUPPORTED_INSN:ldc@1", "UNKNOWN_EXTERNAL:kotlin.jvm.internal.Intrinsics#checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V@3");
        BlockLift.expectReasons(c, "a.K#text()I", "UNSUPPORTED_INSN:ldc@0");
    }

    // ---- section 7: the rows of step 1 and the type rows of step 3

    @Test
    void theRowsOfTheScan() throws Exception {
        BlockLift.expectReasons(classes(), "p.Arr#newRows(I)I", "NULL_ELEMENTS@1"); // new int[n][]: a multianewarray with one count of two dimensions
        BlockLift.expectReasons(classes(), "p.Arr#floats(I)[F", "FLOAT:[F", "FLOAT:newarray@1");
        BlockLift.expectReasons(classes(), "p.Arr#floatParam([F)I", "FLOAT:[F");
        BlockLift.expectReasons(classes(), "p.Arr#stringParam([Ljava/lang/String;)I", "UNSUPPORTED_TYPE:[Ljava/lang/String;");
        BlockLift.expectReasons(classes(), "p.Arr#objects()I", "NULL_ELEMENTS@1"); // anewarray
    }

    @Test
    void theTypeRowsAreRefusalsOfWhatTheIrCannotSay() throws Exception {
        Map<String, byte[]> c = new Asm("a.T", true)
                .method("aaloadNull", "()I", mv -> {
                    mv.visitInsn(Opcodes.ACONST_NULL);
                    mv.visitInsn(Opcodes.ICONST_0);
                    mv.visitInsn(Opcodes.AALOAD);
                    mv.visitInsn(Opcodes.POP);
                    mv.visitInsn(Opcodes.ICONST_0);
                    mv.visitInsn(Opcodes.IRETURN);
                })
                .method("aastoreOther", "([[I[J)I", mv -> {
                    mv.visitVarInsn(Opcodes.ALOAD, 0);
                    mv.visitInsn(Opcodes.ICONST_0);
                    mv.visitVarInsn(Opcodes.ALOAD, 1);
                    mv.visitInsn(Opcodes.AASTORE);
                    mv.visitInsn(Opcodes.ICONST_0);
                    mv.visitInsn(Opcodes.IRETURN);
                })
                .method("aastoreNull", "([[I)I", mv -> {
                    mv.visitVarInsn(Opcodes.ALOAD, 0);
                    mv.visitInsn(Opcodes.ICONST_0);
                    mv.visitInsn(Opcodes.ACONST_NULL);
                    mv.visitInsn(Opcodes.AASTORE);
                    mv.visitInsn(Opcodes.ICONST_0);
                    mv.visitInsn(Opcodes.IRETURN);
                })
                .method("twoTypes", "()I", mv -> {
                    mv.visitInsn(Opcodes.ICONST_1);
                    mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_INT);
                    mv.visitVarInsn(Opcodes.ASTORE, 0);
                    mv.visitInsn(Opcodes.ACONST_NULL);
                    mv.visitVarInsn(Opcodes.ASTORE, 0); // a null into a slot that holds [I here and [J below
                    mv.visitInsn(Opcodes.ICONST_1);
                    mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_LONG);
                    mv.visitVarInsn(Opcodes.ASTORE, 0);
                    mv.visitInsn(Opcodes.ICONST_0);
                    mv.visitInsn(Opcodes.IRETURN);
                })
                .classes();
        BlockLift.expectReasons(c, "a.T#aaloadNull()I", "UNSUPPORTED_INSN:aaload@2");
        BlockLift.expectReasons(c, "a.T#aastoreOther([[I[J)I", "UNSUPPORTED_INSN:aastore@3"); // an array of long into an int[][]: the JVM can throw ArrayStoreException
        // a null stored into a row is fine (the value is null, so no store of another class is possible)
        assertEquals("0: check.nonnull(p0); check.index(p0, 0); p0[0] := null:[I; return 0 -> exit\n", BlockLift.show(BlockLift.lifted(c, "a.T#aastoreNull([[I)I")));
        BlockLift.expectReasons(c, "a.T#twoTypes()I", "UNSUPPORTED_INSN:astore@5");
    }
}
