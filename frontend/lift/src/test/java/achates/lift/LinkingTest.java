package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * {@code docs/ir-spec.md} L19, "Linking": the verifier accepts an {@code invokestatic} that resolution later refuses, so the lifter
 * gives a callee a model for a caller only where the JVM would link the call. Every case here is run on the JVM as well, so the
 * facts about this JDK's linking that the rule rests on are pinned: where the JVM links the call, the model is the callee's and
 * agrees with it; where the JVM throws a linkage error, the caller has no model ({@code UNKNOWN_EXTERNAL}); and where the JVM links
 * and the rule does not follow (a nestmate's private method, a static method of a superclass), the caller has no model either, which
 * is the sound direction.
 */
@Tag("fast")
class LinkingTest {
    private static final int PUBLIC_STATIC = Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC;

    /** The body every callee has: {@code return x + 1}. */
    private static void plusOne(MethodVisitor mv) {
        mv.visitVarInsn(Opcodes.ILOAD, 0);
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitInsn(Opcodes.IADD);
        mv.visitInsn(Opcodes.IRETURN);
    }

    /** {@code a.Caller#f(I)I}: {@code return <owner>.g(x)}. */
    private static Asm caller(String owner, boolean itf) {
        return new Asm("a.Caller", true).method("f", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, owner, "g", "(I)I", itf);
            mv.visitInsn(Opcodes.IRETURN);
        });
    }

    private static Asm callee(String name, int classAccess, int methodAccess) {
        return new Asm(name, true, Opcodes.V21, classAccess, "java/lang/Object").method(methodAccess, "g", "(I)I", LinkingTest::plusOne);
    }

    private static Map<String, byte[]> merge(Asm... asms) {
        Map<String, byte[]> out = new LinkedHashMap<>();
        for (Asm a : asms) {
            out.putAll(a.classes());
        }
        return out;
    }

    private static final String F = "a.Caller#f(I)I";

    /** What the JVM does with {@code f(5)}, and whether the lifter gives {@code f} a model (the closure of {@code f}). */
    private record Verdict(IrInterp.Outcome jvm, List<BlockForm.Method> run) {
        boolean modeled() {
            return BlockLift.of(run, F) instanceof BlockForm.Lifted;
        }

        List<String> reasons() {
            return BlockLift.reasonsOf(run, F);
        }
    }

    private static Verdict verdict(Map<String, byte[]> classes) throws Exception {
        return new Verdict(Jvm.invoke(Jvm.method(classes, F), 5), BlockLift.closure(classes, F));
    }

    private static IrInterp.Outcome returns(int v) {
        return IrInterp.Outcome.returns(v);
    }

    private static IrInterp.Outcome throwsError(String cls) {
        return IrInterp.Outcome.throwsClass("java.lang." + cls);
    }

    /** The JVM returns 6 and the model agrees: {@code f} and its callee are lifted and the blocks run to the same value. */
    private static void linked(Map<String, byte[]> classes) throws Exception {
        Verdict v = verdict(classes);
        assertEquals(returns(6), v.jvm());
        assertTrue(v.modeled(), v.run().toString());
        assertTrue(BlockLift.agreeWithCalls(classes, F, 30) > 0);
    }

    /** The JVM throws {@code error} at the call and the caller has no model, for the callee that the class path has. */
    private static void notLinked(Map<String, byte[]> classes, String error, String callee) throws Exception {
        Verdict v = verdict(classes);
        assertEquals(throwsError(error), v.jvm());
        assertTrue(!v.modeled());
        assertEquals(List.of("UNKNOWN_EXTERNAL:" + callee + "@1"), v.reasons());
    }

    // ---- access (JVMS 5.4.4) ----

    @Test
    void aPublicMethodOfAPublicClassInAnotherPackageIsLinked() throws Exception {
        linked(merge(caller("b/Callee", false), callee("b.Callee", Opcodes.ACC_PUBLIC, PUBLIC_STATIC)));
    }

    @Test
    void aPackagePrivateMethodIsLinkedInItsOwnPackageAndNotFromAnother() throws Exception {
        linked(merge(caller("a/Callee", false), callee("a.Callee", Opcodes.ACC_PUBLIC, Opcodes.ACC_STATIC)));
        notLinked(merge(caller("b/Callee", false), callee("b.Callee", Opcodes.ACC_PUBLIC, Opcodes.ACC_STATIC)), "IllegalAccessError", "b.Callee#g(I)I");
    }

    @Test
    void aPrivateMethodIsLinkedFromItsOwnClassOnly() throws Exception {
        // the caller's own private method
        Asm own = caller("a/Caller", false).method(Opcodes.ACC_PRIVATE | Opcodes.ACC_STATIC, "g", "(I)I", LinkingTest::plusOne);
        linked(merge(own));
        // another class of the same package: no nest, so IllegalAccessError
        notLinked(merge(caller("a/Callee", false), callee("a.Callee", Opcodes.ACC_PUBLIC, Opcodes.ACC_PRIVATE | Opcodes.ACC_STATIC)), "IllegalAccessError", "a.Callee#g(I)I");
        notLinked(merge(caller("b/Callee", false), callee("b.Callee", Opcodes.ACC_PUBLIC, Opcodes.ACC_PRIVATE | Opcodes.ACC_STATIC)), "IllegalAccessError", "b.Callee#g(I)I");
    }

    @Test
    void aProtectedMethodIsLinkedInItsOwnPackageAndNotFromAnotherPackageToANonSubclass() throws Exception {
        linked(merge(caller("a/Callee", false), callee("a.Callee", Opcodes.ACC_PUBLIC, Opcodes.ACC_PROTECTED | Opcodes.ACC_STATIC)));
        notLinked(merge(caller("b/Callee", false), callee("b.Callee", Opcodes.ACC_PUBLIC, Opcodes.ACC_PROTECTED | Opcodes.ACC_STATIC)), "IllegalAccessError", "b.Callee#g(I)I");
    }

    @Test
    void aPublicMethodOfAClassThatIsNotPublicIsLinkedInItsPackageAndNotFromAnother() throws Exception {
        linked(merge(caller("a/Callee", false), callee("a.Callee", 0, PUBLIC_STATIC)));
        notLinked(merge(caller("b/Callee", false), callee("b.Callee", 0, PUBLIC_STATIC)), "IllegalAccessError", "b.Callee#g(I)I");
    }

    @Test
    void aPrivateMethodOfANestmateIsLinkedByTheJvmAndLeftOutByTheRule() throws Exception {
        Asm host = caller("a/Caller$Inner", false);
        host.writer().visitNestMember("a/Caller$Inner");
        Asm inner = new Asm("a.Caller$Inner", true, Opcodes.V21, Opcodes.ACC_PUBLIC, "java/lang/Object").method(Opcodes.ACC_PRIVATE | Opcodes.ACC_STATIC, "g", "(I)I", LinkingTest::plusOne);
        inner.writer().visitNestHost("a/Caller");
        Map<String, byte[]> classes = merge(host, inner);
        Verdict v = verdict(classes);
        assertEquals(returns(6), v.jvm()); // the nest gives the access
        assertTrue(!v.modeled());          // the rule does not read nests: no model for this caller
        assertEquals(List.of("UNKNOWN_EXTERNAL:a.Caller$Inner#g(I)I@1"), v.reasons());
    }

    // ---- the kind of reference (JVMS 5.4.3.3, 5.4.3.4) ----

    @Test
    void aClassReferenceToAnInterfaceAndAnInterfaceReferenceToAClassAreIncompatibleClassChangeErrors() throws Exception {
        int iface = Opcodes.ACC_PUBLIC | Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT;
        Asm anInterface = callee("b.I", iface, PUBLIC_STATIC);
        linked(merge(caller("b/I", true), anInterface));
        notLinked(merge(caller("b/I", false), callee("b.I", iface, PUBLIC_STATIC)), "IncompatibleClassChangeError", "b.I#g(I)I");
        notLinked(merge(caller("b/Callee", true), callee("b.Callee", Opcodes.ACC_PUBLIC, PUBLIC_STATIC)), "IncompatibleClassChangeError", "b.Callee#g(I)I");
    }

    // ---- what the named class declares ----

    @Test
    void anInstanceMethodCalledWithInvokestaticIsAnIncompatibleClassChangeErrorAndHasNoModel() throws Exception {
        Asm instance = new Asm("b.Callee", true).method(Opcodes.ACC_PUBLIC, "g", "(I)I", mv -> {
            mv.visitInsn(Opcodes.ICONST_0);
            mv.visitInsn(Opcodes.IRETURN);
        });
        Map<String, byte[]> classes = merge(caller("b/Callee", false), instance);
        notLinked(classes, "IncompatibleClassChangeError", "b.Callee#g(I)I");
        assertEquals(List.of(F), verdict(classes).run().stream().map(BlockForm.Method::id).toList()); // 7.1: no record of a method that is not static
    }

    @Test
    void aStaticMethodOfASuperclassIsFoundByTheJvmAndNotByTheRule() throws Exception {
        Asm base = callee("b.Base", Opcodes.ACC_PUBLIC, PUBLIC_STATIC);
        Asm sub = new Asm("b.Sub", true, Opcodes.V21, Opcodes.ACC_PUBLIC, "b/Base");
        Map<String, byte[]> classes = merge(caller("b/Sub", false), base, sub);
        Verdict v = verdict(classes);
        assertEquals(returns(6), v.jvm()); // resolution looks in the superclass
        assertTrue(!v.modeled());          // L19: the callee is looked for in the class the instruction names, and nowhere else
        assertEquals(List.of("UNKNOWN_EXTERNAL:b.Sub#g(I)I@1"), v.reasons());
        // the closure holds neither b.Sub#g nor b.Base#g: no record
        assertEquals(List.of(F), v.run().stream().map(BlockForm.Method::id).toList());
    }

    @Test
    void aNativeCalleeHasNoCodeAndNoModel() throws Exception {
        Asm nativeCallee = new Asm("b.Callee", true);
        nativeCallee.writer().visitMethod(PUBLIC_STATIC | Opcodes.ACC_NATIVE, "g", "(I)I", null, null).visitEnd();
        Map<String, byte[]> classes = merge(caller("b/Callee", false), nativeCallee);
        notLinked(classes, "UnsatisfiedLinkError", "b.Callee#g(I)I");
        assertEquals(List.of(F), verdict(classes).run().stream().map(BlockForm.Method::id).toList());
    }

    @Test
    void aMissingCalleeAndAMissingClassAreErrorsOfTheJvmAndHaveNoModel() throws Exception {
        notLinked(merge(caller("b/Callee", false), new Asm("b.Callee", true)), "NoSuchMethodError", "b.Callee#g(I)I");
        notLinked(merge(caller("b/Nowhere", false)), "NoClassDefFoundError", "b.Nowhere#g(I)I");
    }

    // ---- what the linking rule leaves to the other checks ----

    @Test
    void aLinkedCalleeThatIsNotModeledStillKeepsItsCallerOutOfMStar() throws Exception {
        // g is linked and public, but refused for a float: f has no model, and the reason is the call's
        Asm bad = new Asm("b.Callee", true).method("g", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.I2F);
            mv.visitInsn(Opcodes.F2I);
            mv.visitInsn(Opcodes.IRETURN);
        });
        Map<String, byte[]> classes = merge(caller("b/Callee", false), bad);
        Verdict v = verdict(classes);
        assertEquals(returns(5), v.jvm());
        assertTrue(!v.modeled());
        assertEquals(List.of("UNKNOWN_EXTERNAL:b.Callee#g(I)I@1"), v.reasons());
        assertEquals(List.of("FLOAT:i2f@1", "FLOAT:f2i@2"), BlockLift.reasonsOf(v.run(), "b.Callee#g(I)I"));
    }

    @Test
    void theCalleeOfAnInaccessibleCallStillGetsItsRecordInTheClosure() throws Exception {
        // 7.1: the run holds the callee whenever the class declares a static method with code; it is the caller that has no model
        Map<String, byte[]> classes = merge(caller("a/Callee", false), callee("a.Callee", Opcodes.ACC_PUBLIC, Opcodes.ACC_PRIVATE | Opcodes.ACC_STATIC));
        Verdict v = verdict(classes);
        assertEquals(List.of("a.Callee#g(I)I", F), v.run().stream().map(BlockForm.Method::id).toList());
        assertTrue(BlockLift.of(v.run(), "a.Callee#g(I)I") instanceof BlockForm.Lifted);
        assertTrue(!v.modeled());
    }

    @Test
    void theStrictRuleNeverModelsACallTheJvmRefuses() throws Exception {
        // every combination of class access, method access, package and kind of reference, with a callee that is in the run: the
        // model exists only where the JVM returns the callee's value
        int[] classAccess = {Opcodes.ACC_PUBLIC, 0};
        int[] methodAccess = {Opcodes.ACC_PUBLIC, Opcodes.ACC_PROTECTED, 0, Opcodes.ACC_PRIVATE};
        String[] packages = {"a", "b"};
        Map<String, Boolean> seen = new HashMap<>();
        for (int c : classAccess) {
            for (int m : methodAccess) {
                for (String pkg : packages) {
                    for (boolean itf : new boolean[] {false, true}) {
                        String owner = pkg + "/Callee";
                        Map<String, byte[]> classes = merge(caller(owner, itf), callee(pkg + ".Callee", c, m | Opcodes.ACC_STATIC));
                        Verdict v = verdict(classes);
                        boolean ok = returns(6).equals(v.jvm());
                        if (v.modeled()) {
                            assertTrue(ok, "modeled but the JVM says " + v.jvm() + " for class " + c + " method " + m + " package " + pkg + " itf " + itf);
                            BlockLift.agreeWithCalls(classes, F, 10);
                        }
                        seen.merge(v.modeled() + "/" + ok, true, (x, y) -> x);
                    }
                }
            }
        }
        // both kinds of agreement occur: modeled and linked, and not modeled and not linked; and no case is modeled and unlinked
        assertTrue(seen.containsKey("true/true") && seen.containsKey("false/false"), seen.toString());
        assertTrue(!seen.containsKey("true/false"), seen.toString());
    }
}
