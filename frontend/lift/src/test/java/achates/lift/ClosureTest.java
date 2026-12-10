package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.Label;
import org.objectweb.asm.Opcodes;

/**
 * The run of {@code docs/ir-spec.md} 7.1: which static methods a run holds, which have a model ({@code M*}), and the reasons of the
 * others (step 4: {@code UNKNOWN_EXTERNAL} at each call whose callee has none), for the entries alone and with the closure. Each
 * case is one that 7.1 names: a callee outside the class path, a callee the scan refuses, a cycle with a refused member, a
 * caller that reaches a refused method only through others, a callee of a shape that has no model (a reference, {@code void}), a
 * {@code boolean} parameter (both reasons at one instruction), and a callee whose class cannot be read.
 */
@Tag("fast")
class ClosureTest {
    private static final String SOURCE = """
            package p;
            public class K {
                static int c(int x) { return x; }
                static int b(int x) { return c(x) * 2; }
                static int a(int x) { return b(x) + 1; }
                static int bad(int x) { return (int) (x * 1.5f); }
                static int callsBad(int x) { return bad(x) + 1; }
                static int callsCallsBad(int x) { return callsBad(x); }
                static int cycA(int x) { return x <= 0 ? 0 : cycB(x - 1); }
                static int cycB(int x) { return x <= 0 ? 0 : cycA(x - 1); }
                static int badCycA(int x) { return x <= 0 ? 0 : badCycB(x - 1); }
                static int badCycB(int x) { return x <= 0 ? bad(x) : badCycA(x - 1); }
                static int jdk(int x) { return Math.abs(x); }
                static int viaJdk(int x) { return jdk(x); }
                static int zp(boolean b) { return b ? 1 : 0; }
                static int callsZ(int x) { return zp(x > 0); }
                static void v(int x) { }
                static int callsVoid(int x) { v(x); return x; }
                static String s(int x) { return "a"; }
                static int callsRef(int x) { return s(x).length(); }
                static int takesRef(String q) { return 1; }
                static int selfLoop(int x) { return selfLoop(x); }
                static int twoCalls(int x) { return c(x) + bad(x); }
                static int manyCalls(int x) { return c(x) + c(x + 1) + jdk(x) + c(x + 2) + jdk(x + 1); }
                static long lbad(long x) { return (long) (x * 1.5d); }
                static long callsLong(long x) { return lbad(x); }
                static int oneBranch(int x) { return x > 0 ? c(x) : bad(x); }
            }
            """;

    private static Map<String, byte[]> classes;

    @BeforeAll
    static void compile() {
        classes = Compile.java("p.K", SOURCE);
    }

    private static String id(String name, String desc) {
        return "p.K#" + name + desc;
    }

    private static List<String> ids(List<BlockForm.Method> run) {
        return run.stream().map(BlockForm.Method::id).toList();
    }

    private static List<String> closureReasons(String entry, String of) throws Exception {
        return BlockLift.reasonsOf(BlockLift.closure(classes, entry), of);
    }

    // ---- the entries alone ----

    @Test
    void withoutTheClosureACalleeThatIsNotAnEntryHasNoModel() throws Exception {
        List<BlockForm.Method> run = BlockLift.run(classes, id("a", "(I)I"));
        assertEquals(List.of(id("a", "(I)I")), ids(run));
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.K#b(I)I@1"), BlockLift.reasonsOf(run, id("a", "(I)I")));
    }

    @Test
    void aCallerIsLiftedWhenItsCalleeIsAnEntryAndRefusedWhenTheCalleesCalleeIsNot() throws Exception {
        List<BlockForm.Method> two = BlockLift.run(classes, id("a", "(I)I"), id("b", "(I)I"));
        // b calls c, which is not an entry: b has no model, and a, which calls b, has none either
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.K#c(I)I@1"), BlockLift.reasonsOf(two, id("b", "(I)I")));
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.K#b(I)I@1"), BlockLift.reasonsOf(two, id("a", "(I)I")));
        List<BlockForm.Method> three = BlockLift.run(classes, id("a", "(I)I"), id("b", "(I)I"), id("c", "(I)I"));
        assertTrue(three.stream().allMatch(m -> m instanceof BlockForm.Lifted), three.toString());
    }

    // ---- the closure ----

    @Test
    void theClosureHoldsWhatTheEntriesCallTransitivelyInTheOrderOfTheIds() throws Exception {
        List<BlockForm.Method> run = BlockLift.closure(classes, id("a", "(I)I"));
        assertEquals(List.of(id("a", "(I)I"), id("b", "(I)I"), id("c", "(I)I")), ids(run));
        assertTrue(run.stream().allMatch(m -> m instanceof BlockForm.Lifted));
    }

    @Test
    void aCallerOfAMethodTheScanRefusesIsRefusedAndSoIsItsCallerAndTheRefusedKeepItsOwnReasons() throws Exception {
        List<BlockForm.Method> run = BlockLift.closure(classes, id("callsCallsBad", "(I)I"));
        assertEquals(List.of(id("bad", "(I)I"), id("callsBad", "(I)I"), id("callsCallsBad", "(I)I")), ids(run));
        assertEquals(List.of("FLOAT:i2f@1", "FLOAT:ldc@2", "FLOAT:fmul@4", "FLOAT:f2i@5"), BlockLift.reasonsOf(run, id("bad", "(I)I")));
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.K#bad(I)I@1"), BlockLift.reasonsOf(run, id("callsBad", "(I)I")));
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.K#callsBad(I)I@1"), BlockLift.reasonsOf(run, id("callsCallsBad", "(I)I")));
    }

    @Test
    void aCycleOfLiftedMethodsIsInMStarAndALoopOfOneIsToo() throws Exception {
        List<BlockForm.Method> cycle = BlockLift.closure(classes, id("cycA", "(I)I"));
        assertEquals(List.of(id("cycA", "(I)I"), id("cycB", "(I)I")), ids(cycle));
        assertTrue(cycle.stream().allMatch(m -> m instanceof BlockForm.Lifted));
        List<BlockForm.Method> self = BlockLift.closure(classes, id("selfLoop", "(I)I"));
        assertEquals(List.of(id("selfLoop", "(I)I")), ids(self));
        assertTrue(self.get(0) instanceof BlockForm.Lifted);
    }

    @Test
    void aCycleWithARefusedMemberIsOutAsAWholeAndEachMemberNamesWhatItCallsThatIsOut() throws Exception {
        List<BlockForm.Method> run = BlockLift.closure(classes, id("badCycA", "(I)I"));
        assertEquals(List.of(id("bad", "(I)I"), id("badCycA", "(I)I"), id("badCycB", "(I)I")), ids(run));
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.K#badCycB(I)I@11"), BlockLift.reasonsOf(run, id("badCycA", "(I)I")));
        // badCycB calls bad (refused) and badCycA (out): both, in the order of the instructions
        List<String> b = BlockLift.reasonsOf(run, id("badCycB", "(I)I"));
        assertEquals(2, b.size(), b.toString());
        assertTrue(b.get(0).startsWith("UNKNOWN_EXTERNAL:p.K#bad(I)I@") && b.get(1).startsWith("UNKNOWN_EXTERNAL:p.K#badCycA(I)I@"), b.toString());
    }

    @Test
    void aCalleeOffTheClassPathAndItsCallersThroughOthers() throws Exception {
        List<BlockForm.Method> run = BlockLift.closure(classes, id("viaJdk", "(I)I"));
        assertEquals(List.of(id("jdk", "(I)I"), id("viaJdk", "(I)I")), ids(run)); // java.lang.Math has no record
        assertEquals(List.of("UNKNOWN_EXTERNAL:java.lang.Math#abs(I)I@1"), BlockLift.reasonsOf(run, id("jdk", "(I)I")));
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.K#jdk(I)I@1"), BlockLift.reasonsOf(run, id("viaJdk", "(I)I")));
    }

    @Test
    void everyCallToAnUnmodeledCalleeIsAReasonAndACallToAModeledOneIsNot() throws Exception {
        List<BlockForm.Method> run = BlockLift.closure(classes, id("manyCalls", "(I)I"));
        List<String> reasons = BlockLift.reasonsOf(run, id("manyCalls", "(I)I"));
        // c at 1, 7, 15 (modeled): no reason. jdk at two places: a reason each, with its offset
        assertEquals(2, reasons.size(), reasons.toString());
        assertTrue(reasons.stream().allMatch(r -> r.startsWith("UNKNOWN_EXTERNAL:p.K#jdk(I)I@")), reasons.toString());
        assertTrue(!reasons.get(0).equals(reasons.get(1)));
    }

    @Test
    void aMethodWithAModeledAndAnUnmodeledCallIsRefusedWithTheSecondOnly() throws Exception {
        List<BlockForm.Method> run = BlockLift.closure(classes, id("twoCalls", "(I)I"));
        assertEquals(List.of(id("bad", "(I)I"), id("c", "(I)I"), id("twoCalls", "(I)I")), ids(run));
        assertTrue(BlockLift.of(run, id("c", "(I)I")) instanceof BlockForm.Lifted);
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.K#bad(I)I@5"), BlockLift.reasonsOf(run, id("twoCalls", "(I)I")));
        // the call to the unmodeled callee in one arm of a branch: the arm is never taken for some inputs, and the method is still refused
        List<String> branch = closureReasons(id("oneBranch", "(I)I"), id("oneBranch", "(I)I"));
        assertEquals(1, branch.size(), branch.toString());
        assertTrue(branch.get(0).startsWith("UNKNOWN_EXTERNAL:p.K#bad(I)I@"), branch.toString());
    }

    // ---- callees that have no model for their shape ----

    @Test
    void aCalleeWithABooleanParameterHasAModelButItsCallIsRefusedAtTheCall() throws Exception {
        List<BlockForm.Method> run = BlockLift.closure(classes, id("callsZ", "(I)I"));
        assertEquals(List.of(id("callsZ", "(I)I"), id("zp", "(Z)I")), ids(run));
        assertTrue(BlockLift.of(run, id("zp", "(Z)I")) instanceof BlockForm.Lifted); // it is lifted: the Z copy
        assertEquals(List.of("UNSUPPORTED_INSN:invokestatic@9"), BlockLift.reasonsOf(run, id("callsZ", "(I)I")));
    }

    @Test
    void aBooleanParameterAndACalleeOffTheClassPathAtOneInstructionGiveBothReasons() throws Exception {
        Asm asm = new Asm("a.R", true).method("f", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "java/lang/Boolean", "hashCode", "(Z)I", false);
            mv.visitInsn(Opcodes.IRETURN);
        });
        BlockLift.expectReasons(asm.classes(), asm.id("f", "(I)I"), "UNKNOWN_EXTERNAL:java.lang.Boolean#hashCode(Z)I@1", "UNSUPPORTED_INSN:invokestatic@1");
    }

    @Test
    void aVoidCalleeAndACalleeWithAReferenceHaveNoModelAndTheirCallersAreRefusedForIt() throws Exception {
        List<BlockForm.Method> v = BlockLift.closure(classes, id("callsVoid", "(I)I"));
        assertEquals(List.of(id("callsVoid", "(I)I"), id("v", "(I)V")), ids(v));
        // since M3 the callee is lifted (a method that returns nothing, L8), and no call of it is a call node (V-CALL-1, 7.1): its caller is refused
        assertTrue(v.get(1) instanceof BlockForm.Lifted, "v(I)V is lifted");
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.K#v(I)V@1"), BlockLift.reasonsOf(v, id("callsVoid", "(I)I")));
        // a reference result and then an instance call on it: the instance call is step 1, the callee is step 4, both are reported
        List<BlockForm.Method> r = BlockLift.closure(classes, id("callsRef", "(I)I"));
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.K#s(I)Ljava/lang/String;@1", "UNSUPPORTED_INSN:invokevirtual@4"), BlockLift.reasonsOf(r, id("callsRef", "(I)I")));
        // areturn is translated since M3 (L8: it is the return of an array); the String is refused by its type and by the ldc
        assertEquals(List.of("UNSUPPORTED_TYPE:Ljava/lang/String;", "UNSUPPORTED_INSN:ldc@0"), BlockLift.reasonsOf(r, id("s", "(I)Ljava/lang/String;")));
    }

    @Test
    void aLongCalleeThatIsRefusedRefusesItsCaller() throws Exception {
        List<BlockForm.Method> run = BlockLift.closure(classes, id("callsLong", "(J)J"));
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.K#lbad(J)J@1"), BlockLift.reasonsOf(run, id("callsLong", "(J)J")));
    }

    @Test
    void aReferenceOnTheStackAtAJoinAndAForeignCallGiveTheReasonOfEachStep() throws Exception {
        // f: s() leaves a reference; a branch on the argument; the reference is still on the stack at both blocks that follow (L15), and
        // the call to s has no model (7.1): step 3 and step 4 both report, ordered by offset
        Asm asm = new Asm("a.F", true).method("f", "(I)I", mv -> {
            Label l = new Label();
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "a/F", "s", "()Ljava/lang/String;", false);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitJumpInsn(Opcodes.IFEQ, l);
            mv.visitInsn(Opcodes.POP);
            mv.visitInsn(Opcodes.ICONST_1);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(l);
            mv.visitInsn(Opcodes.POP);
            mv.visitInsn(Opcodes.ICONST_2);
            mv.visitInsn(Opcodes.IRETURN);
        }).method("s", "()Ljava/lang/String;", mv -> {
            mv.visitInsn(Opcodes.ACONST_NULL);
            mv.visitInsn(Opcodes.ARETURN);
        });
        List<BlockForm.Method> run = BlockLift.closure(asm.classes(), asm.id("f", "(I)I"));
        assertEquals(List.of("UNKNOWN_EXTERNAL:a.F#s()Ljava/lang/String;@0", "UNSUPPORTED_INSN:pop@7", "UNSUPPORTED_INSN:pop@10"), BlockLift.reasonsOf(run, asm.id("f", "(I)I")));
    }

    // ---- what a call may not name ----

    @Test
    void aCalleeNamedInitOrClinitIsNotACall() throws Exception {
        for (String name : List.of("<init>", "<clinit>")) {
            Asm asm = new Asm("a.N", true).method("f", "(I)I", mv -> {
                mv.visitVarInsn(Opcodes.ILOAD, 0);
                mv.visitMethodInsn(Opcodes.INVOKESTATIC, "a/N", name, "(I)I", false);
                mv.visitInsn(Opcodes.IRETURN);
            });
            // refused by the scan, so the class is never given to the verifier: it would not accept the class
            BlockLift.expectReasons(asm.classes(), asm.id("f", "(I)I"), "UNSUPPORTED_INSN:invokestatic@1");
            assertEquals(List.of("UNSUPPORTED_INSN:invokestatic@1"), BlockLift.reasonsOf(BlockLift.closure(asm.classes(), asm.id("f", "(I)I")), asm.id("f", "(I)I")), name);
        }
    }

    @Test
    void aCalleeThatTheNamedClassDoesNotDeclareHasNoRecordAndNoModel() throws Exception {
        Asm asm = new Asm("a.M", true).method("f", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "a/M", "nothing", "(I)I", false);
            mv.visitInsn(Opcodes.IRETURN);
        });
        List<BlockForm.Method> run = BlockLift.closure(asm.classes(), asm.id("f", "(I)I"));
        assertEquals(List.of(asm.id("f", "(I)I")), ids(run));
        assertEquals(List.of("UNKNOWN_EXTERNAL:a.M#nothing(I)I@1"), BlockLift.reasonsOf(run, asm.id("f", "(I)I")));
    }

    // ---- classes that cannot be read or verified are failures, as for an entry ----

    @Test
    void anUnreadableClassStopsTheRunWithOrWithoutClosure() throws Exception {
        Asm asm = new Asm("a.Caller", true).method("f", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "a/Garbage", "g", "(I)I", false);
            mv.visitInsn(Opcodes.IRETURN);
        });
        Map<String, byte[]> cp = new LinkedHashMap<>(asm.classes());
        cp.put("a.Garbage", new byte[] {1, 2, 3, 4});
        String f = asm.id("f", "(I)I");
        // CF3 parses every analysed class before lifting, even in the historical M3 mode.
        for (boolean closure : List.of(false, true)) {
            LiftFailure e = assertThrows(LiftFailure.class, () -> {
                if (closure) { BlockLift.closure(cp, f); }
                else { BlockLift.run(cp, f); }
            });
            assertEquals("a.Garbage", e.methodId());
            assertTrue(e.getMessage().startsWith("a.Garbage: "), e.getMessage());
        }
    }

    @Test
    void aCalleeClassThatSaysItIsAnotherClassIsAFailure() throws Exception {
        Asm caller = new Asm("a.Caller", true).method("f", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "a/Callee", "g", "(I)I", false);
            mv.visitInsn(Opcodes.IRETURN);
        });
        Asm other = new Asm("a.Other", true).method("g", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IRETURN);
        });
        Map<String, byte[]> cp = new LinkedHashMap<>(caller.classes());
        cp.put("a.Callee", other.classes().get("a.Other")); // the file of a.Other, filed as a.Callee
        LiftFailure e = assertThrows(LiftFailure.class, () -> BlockLift.closure(cp, caller.id("f", "(I)I")));
        assertTrue(e.getMessage().contains("says it is a.Other, not a.Callee"), e.getMessage());
    }

    @Test
    void aCalleeThatTheVerifierRejectsIsAFailureForTheRunThatLiftsIt() throws Exception {
        Asm caller = new Asm("a.Caller", true).method("f", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "a/Bad", "g", "(I)I", false);
            mv.visitInsn(Opcodes.IRETURN);
        });
        Asm bad = new Asm("a.Bad", true).method("g", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.LLOAD, 0); // slot 0 holds an int
            mv.visitInsn(Opcodes.L2I);
            mv.visitInsn(Opcodes.IRETURN);
        });
        Map<String, byte[]> cp = new LinkedHashMap<>(caller.classes());
        cp.putAll(bad.classes());
        String f = caller.id("f", "(I)I");
        LiftFailure e = assertThrows(LiftFailure.class, () -> BlockLift.closure(cp, f));
        assertTrue(e.getMessage().startsWith("a.Bad#g(I)I: "), e.getMessage());
        // the callee is not part of a run without the closure
        assertEquals(List.of("UNKNOWN_EXTERNAL:a.Bad#g(I)I@1"), BlockLift.reasonsOf(BlockLift.run(cp, f), f));
        // and as an entry it is a failure too
        assertThrows(LiftFailure.class, () -> BlockLift.run(cp, "a.Bad#g(I)I"));
    }

    @Test
    void aCallerWhoseClassDoesNotVerifyIsAFailureEvenWhenItsCalleeHasNoModel() throws Exception {
        // L12 comes before step 4: a method that the scan lets through is lifted only if its class verifies
        Asm asm = new Asm("a.V", true).method("f", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "java/lang/Math", "abs", "(I)I", false);
            mv.visitInsn(Opcodes.IRETURN);
        }).method("bad", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.LLOAD, 0);
            mv.visitInsn(Opcodes.L2I);
            mv.visitInsn(Opcodes.IRETURN);
        });
        assertThrows(LiftFailure.class, () -> BlockLift.run(asm.classes(), asm.id("f", "(I)I")));
    }

    // ---- usage errors are the entries' ----

    @Test
    void aMissingEntryIsAUsageErrorAndACallToAMissingMethodIsNot() throws Exception {
        Asm asm = new Asm("a.U", true).method("f", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IRETURN);
        });
        assertThrows(EntryException.class, () -> Lifter.liftBlocks(ClassPath.ofClasses(asm.classes()), List.of("a.U#nothing(I)I"), Ir.Compiler.javac, true));
        assertThrows(EntryException.class, () -> Lifter.liftBlocks(ClassPath.ofClasses(asm.classes()), List.of(), Ir.Compiler.javac, true));
    }

    // ---- the callee is the method of that name and descriptor ----

    @Test
    void overloadsAreToldApartByTheirDescriptorsAndACalleeOfAnotherDescriptorHasNoRecord() throws Exception {
        Asm asm = new Asm("a.O", true).method("f", "(IJ)J", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "a/O", "g", "(I)I", false);
            mv.visitInsn(Opcodes.I2L);
            mv.visitVarInsn(Opcodes.LLOAD, 1);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "a/O", "g", "(J)J", false);
            mv.visitInsn(Opcodes.LADD);
            mv.visitInsn(Opcodes.LRETURN);
        }).method("g", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IRETURN);
        }).method("g", "(J)J", mv -> {
            mv.visitVarInsn(Opcodes.LLOAD, 0);
            mv.visitInsn(Opcodes.LRETURN);
        }).method("h", "(I)I", mv -> { // calls g(II)I, which the class does not declare, though it declares two others named g
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "a/O", "g", "(II)I", false);
            mv.visitInsn(Opcodes.IRETURN);
        });
        List<BlockForm.Method> run = BlockLift.closure(asm.classes(), asm.id("f", "(IJ)J"));
        assertEquals(List.of(asm.id("f", "(IJ)J"), asm.id("g", "(I)I"), asm.id("g", "(J)J")), ids(run));
        assertTrue(run.stream().allMatch(m -> m instanceof BlockForm.Lifted));
        List<BlockForm.Method> h = BlockLift.closure(asm.classes(), asm.id("h", "(I)I"));
        assertEquals(List.of(asm.id("h", "(I)I")), ids(h));
        assertEquals(List.of("UNKNOWN_EXTERNAL:a.O#g(II)I@2"), BlockLift.reasonsOf(h, asm.id("h", "(I)I")));
    }

    @Test
    void anInstanceMethodAndANativeOneAreNotCalleesOfTheRun() throws Exception {
        Asm instance = new Asm("a.I", true).method(Opcodes.ACC_PUBLIC, "g", "(I)I", mv -> {
            mv.visitInsn(Opcodes.ICONST_0);
            mv.visitInsn(Opcodes.IRETURN);
        });
        Asm nativeCallee = new Asm("a.N", true);
        nativeCallee.writer().visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC | Opcodes.ACC_NATIVE, "g", "(I)I", null, null).visitEnd();
        for (String owner : List.of("a/I", "a/N")) {
            Asm caller = new Asm("a.Caller", true).method("f", "(I)I", mv -> {
                mv.visitVarInsn(Opcodes.ILOAD, 0);
                mv.visitMethodInsn(Opcodes.INVOKESTATIC, owner, "g", "(I)I", false);
                mv.visitInsn(Opcodes.IRETURN);
            });
            Map<String, byte[]> cp = new LinkedHashMap<>(caller.classes());
            cp.putAll(instance.classes());
            cp.putAll(nativeCallee.classes());
            List<BlockForm.Method> run = BlockLift.closure(cp, "a.Caller#f(I)I");
            assertEquals(List.of("a.Caller#f(I)I"), ids(run), owner); // no record for a method that is not static, or has no code
            assertEquals(List.of("UNKNOWN_EXTERNAL:" + owner.replace('/', '.') + "#g(I)I@1"), BlockLift.reasonsOf(run, "a.Caller#f(I)I"));
        }
    }

    @Test
    void theRecordsAreInTheOrderOfTheUtf8BytesOfTheIdsNotOfTheUtf16Units() throws Exception {
        // U+FF21 is EF BC A1 in UTF-8 and one UTF-16 unit above U+D800, so by bytes it sorts before U+10000 (F0 90 80 80); by UTF-16 units after
        String bmp = "\uFF21";
        String supplementary = new String(Character.toChars(0x10000));
        Asm asm = new Asm("a.U", true);
        for (String name : List.of(supplementary, bmp)) {
            asm.method(name, "(I)I", mv -> {
                mv.visitVarInsn(Opcodes.ILOAD, 0);
                mv.visitInsn(Opcodes.IRETURN);
            });
        }
        String first = asm.id(bmp, "(I)I");
        String second = asm.id(supplementary, "(I)I");
        for (boolean closure : new boolean[] {false, true}) {
            List<BlockForm.Method> run = Lifter.liftBlocks(ClassPath.ofClasses(asm.classes()), List.of(second, first), Ir.Compiler.javac, closure);
            assertEquals(List.of(first, second), ids(run), "closure " + closure);
        }
    }
}
