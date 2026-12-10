package achates.lift;

import static org.junit.jupiter.api.Assertions.*;
import static org.objectweb.asm.Opcodes.*;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.ClassWriter;

@Tag("fast")
class VerifierDesignTest {
    private static final JvmVerifier.Outcome YES = JvmVerifier.Outcome.LINKED;
    private static final JvmVerifier.Outcome NO = JvmVerifier.Outcome.NOT_LINKED;
    private static final JvmVerifier.Outcome CHOICE = JvmVerifier.Outcome.CHOICE;

    @Test
    void everyMinorOf50AndEverySupertypeRoleIsTheChoiceBeforeOtherAnswers() throws Exception {
        for (int version : new int[]{49, 50, (1 << 16) | 50, (65535 << 16) | 50, 51}) {
            Map<String, byte[]> classes = new LinkedHashMap<>();
            VerifierShapes.put(classes, "v/T", VerifierShapes.simple("v/T", version, "java/lang/Object"));
            assertEquals((version & 0xffff) == 50 ? CHOICE : YES, VerifierShapes.verifier(classes).link("v.T").outcome());
        }
        for (boolean iface : new boolean[]{false, true}) {
            Map<String, byte[]> classes = new LinkedHashMap<>();
            ClassWriter base = iface ? VerifierShapes.itf("v/Base") : VerifierShapes.type("v/Base", 50, "java/lang/Object");
            byte[] bytes = base.toByteArray(); bytes[6] = 0; bytes[7] = 50;
            VerifierShapes.put(classes, "v/Base", bytes);
            if (iface) {
                VerifierShapes.put(classes, "v/Mid", VerifierShapes.itf("v/Mid", "v/Base").toByteArray());
                VerifierShapes.put(classes, "v/T", VerifierShapes.simple("v/T", V21, "java/lang/Object", "v/Mid"));
            } else {
                VerifierShapes.put(classes, "v/Mid", VerifierShapes.simple("v/Mid", V21, "v/Base"));
                VerifierShapes.put(classes, "v/T", VerifierShapes.simple("v/T", V21, "v/Mid"));
            }
            assertEquals(CHOICE, VerifierShapes.verifier(classes).link("v.T").outcome());
        }
        for (String parent : List.of("v/Missing", "v/T")) {
            Map<String, byte[]> classes = Map.of("v.T", VerifierShapes.simple("v/T", 50, parent));
            assertEquals(CHOICE, VerifierShapes.verifier(classes).link("v.T").outcome(), parent);
        }
        Map<String, byte[]> over = VerifierShapes.chain("v/C", 361, 0);
        VerifierShapes.put(over, "v/T", VerifierShapes.simple("v/T", 50, "v/C360"));
        assertEquals(CHOICE, VerifierShapes.verifier(over).link("v.T").outcome());
        ClassWriter bad = VerifierShapes.type("v/T", 50, "java/lang/Object");
        VerifierShapes.method(bad, ACC_PUBLIC | ACC_STATIC, "m", "()I", mv -> { mv.visitInsn(ACONST_NULL); mv.visitInsn(IRETURN); });
        assertEquals(CHOICE, VerifierShapes.verifier(Map.of("v.T", bad.toByteArray())).link("v.T").outcome());
    }

    @Test
    void onlyLoadedOrDescriptorNamedClassesAreNotVerified() throws Exception {
        Map<String, byte[]> classes = new LinkedHashMap<>();
        VerifierShapes.put(classes, "v/Base", VerifierShapes.simple("v/Base", 49, "java/lang/Object"));
        ClassWriter sub = VerifierShapes.type("v/Sub", 50, "v/Base");
        VerifierShapes.method(sub, ACC_PUBLIC | ACC_STATIC, "broken", "()I", mv -> { mv.visitInsn(ACONST_NULL); mv.visitInsn(IRETURN); });
        VerifierShapes.put(classes, "v/Sub", sub.toByteArray());
        ClassWriter target = VerifierShapes.type("v/T", V21, "java/lang/Object");
        VerifierShapes.scalar(target);
        VerifierShapes.method(target, ACC_PUBLIC | ACC_STATIC, "g", "(Lv/Sub;)Lv/Base;", mv -> { mv.visitVarInsn(ALOAD, 0); mv.visitInsn(ARETURN); });
        VerifierShapes.method(target, ACC_PUBLIC | ACC_STATIC, "desc", "(Lv/Gone;)V", mv -> mv.visitInsn(RETURN));
        VerifierShapes.put(classes, "v/T", target.toByteArray());
        JvmVerifier verifier = VerifierShapes.verifier(classes);
        assertFalse(verifier.verifierChoice("v.T"));
        assertEquals(YES, verifier.link("v.T").outcome());
        verifier.require("v.T#desc(Lv/Gone;)V", "v.T", "desc", "(Lv/Gone;)V", true);
        assertEquals(CHOICE, verifier.link("v.Sub").outcome());
    }

    @Test
    void linkingUsesTheReadersBytesAndNeverReadsAClassFileTwice() throws Exception {
        Map<String, byte[]> classes = Map.of("v.T", VerifierShapes.simple("v/T", V21, "v/Base"),
                "v.Base", VerifierShapes.simple("v/Base", V21, "java/lang/Object"));
        Map<String, Integer> reads = new LinkedHashMap<>();
        World world = new World(name -> {
            int n = reads.merge(name, 1, Integer::sum);
            if (n != 1) { throw new AssertionError("second reading of " + name); }
            return java.util.Optional.ofNullable(classes.get(name));
        }, false);
        JvmVerifier verifier = new JvmVerifier(world);
        assertFalse(verifier.verifierChoice("v.T"));
        assertEquals(YES, verifier.link("v.T").outcome());
        assertEquals(YES, verifier.link("v.Base").outcome());
        assertEquals(Map.of("v.T", 1, "v.Base", 1), reads);
    }

    @Test
    void theClassRowAddsToOtherReasonsAndClosesCallersAndCallCycles() throws Exception {
        ClassWriter c = VerifierShapes.type("v/C", 50, "java/lang/Object");
        VerifierShapes.scalar(c);
        VerifierShapes.method(c, ACC_PUBLIC | ACC_STATIC | ACC_SYNCHRONIZED, "f", "(F)F", mv -> { mv.visitVarInsn(FLOAD, 0); mv.visitInsn(FRETURN); });
        VerifierShapes.method(c, ACC_PUBLIC | ACC_STATIC, "cycle", "()I", mv -> { mv.visitMethodInsn(INVOKESTATIC, "v/R", "cycle", "()I", false); mv.visitInsn(IRETURN); });
        ClassWriter r = VerifierShapes.type("v/R", V21, "java/lang/Object");
        VerifierShapes.method(r, ACC_PUBLIC | ACC_STATIC, "m", "()I", mv -> { mv.visitMethodInsn(INVOKESTATIC, "v/C", "m", "()I", false); mv.visitInsn(IRETURN); });
        VerifierShapes.method(r, ACC_PUBLIC | ACC_STATIC, "cycle", "()I", mv -> { mv.visitMethodInsn(INVOKESTATIC, "v/C", "cycle", "()I", false); mv.visitInsn(IRETURN); });
        Map<String, byte[]> classes = Map.of("v.C", c.toByteArray(), "v.R", r.toByteArray());
        for (List<String> ids : List.of(List.of("v.R#m()I", "v.R#cycle()I", "v.C#f(F)F"), List.of("v.C#f(F)F", "v.R#cycle()I", "v.R#m()I"))) {
            Ir.Document doc = ConstantsTest.document(classes, ids.toArray(String[]::new));
            for (Ir.Method method : doc.methods()) {
                assertInstanceOf(Ir.Refused.class, method);
                List<Ir.Reason> reasons = ((Ir.Refused) method).reasons();
                if (method.id().startsWith("v.C#")) {
                    assertTrue(reasons.stream().anyMatch(x -> x.code().equals("VERIFIER_CHOICE") && x.at().isEmpty() && x.detail().isEmpty()));
                } else { assertTrue(reasons.stream().anyMatch(x -> x.code().equals("UNKNOWN_EXTERNAL"))); }
                if (method.id().equals("v.C#f(F)F")) { assertTrue(reasons.stream().anyMatch(x -> x.code().equals("MONITOR"))); assertTrue(reasons.stream().anyMatch(x -> x.code().equals("FLOAT"))); }
            }
        }
        assertInstanceOf(Ir.Refused.class, Lifter.lift(ClassPath.ofClasses(classes), List.of("v.C#m()I"), Ir.Compiler.assembler).methods().getFirst());
    }

    @Test
    void instructionLinksGiveTheCodeButKeepEarlierRows() throws Exception {
        ClassWriter t = VerifierShapes.type("v/T", 50, "java/lang/Object");
        t.visitField(ACC_PUBLIC, "x", "I", null, null).visitEnd();
        t.visitField(ACC_PUBLIC, "bad", "F", null, null).visitEnd();
        ClassWriter r = VerifierShapes.type("v/R", V21, "java/lang/Object");
        VerifierShapes.method(r, ACC_PUBLIC | ACC_STATIC, "alloc", "()I", mv -> { mv.visitTypeInsn(NEW, "v/T"); mv.visitInsn(POP); mv.visitInsn(ICONST_1); mv.visitInsn(IRETURN); });
        VerifierShapes.method(r, ACC_PUBLIC | ACC_STATIC, "get", "(Lv/T;)I", mv -> { mv.visitVarInsn(ALOAD, 0); mv.visitFieldInsn(GETFIELD, "v/T", "x", "I"); mv.visitInsn(IRETURN); });
        VerifierShapes.method(r, ACC_PUBLIC | ACC_STATIC, "put", "(Lv/T;I)V", mv -> { mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ILOAD, 1); mv.visitFieldInsn(PUTFIELD, "v/T", "x", "I"); mv.visitInsn(RETURN); });
        VerifierShapes.method(r, ACC_PUBLIC | ACC_STATIC, "bad", "(Lv/T;)F", mv -> { mv.visitVarInsn(ALOAD, 0); mv.visitFieldInsn(GETFIELD, "v/T", "bad", "F"); mv.visitInsn(FRETURN); });
        Map<String, byte[]> classes = Map.of("v.T", t.toByteArray(), "v.R", r.toByteArray());
        Ir.Document doc = ConstantsTest.document(classes, "v.R#alloc()I", "v.R#get(Lv/T;)I", "v.R#put(Lv/T;I)V", "v.R#bad(Lv/T;)F");
        for (Ir.Method method : doc.methods()) {
            List<Ir.Reason> reasons = ((Ir.Refused) method).reasons();
            List<Ir.Reason> choice = reasons.stream().filter(x -> x.code().equals("VERIFIER_CHOICE")).toList();
            assertEquals(method.id().contains("#bad") ? 0 : 1, choice.size(), method.id());
            if (!choice.isEmpty()) { assertTrue(choice.getFirst().at().isPresent()); assertTrue(choice.getFirst().detail().isEmpty()); }
        }
    }

    @Test
    void aCalleesInitializerMayLink50WhileTheMethodsOwnLinksDoNot() throws Exception {
        ClassWriter c = VerifierShapes.type("v/C", V21, "java/lang/Object");
        VerifierShapes.scalar(c);
        VerifierShapes.method(c, ACC_STATIC, "<clinit>", "()V", mv -> { mv.visitTypeInsn(NEW, "v/T"); mv.visitInsn(POP); mv.visitInsn(RETURN); });
        ClassWriter r = VerifierShapes.type("v/Use9", V21, "java/lang/Object");
        VerifierShapes.method(r, ACC_PUBLIC | ACC_STATIC, "m", "()I", mv -> { mv.visitMethodInsn(INVOKESTATIC, "v/C", "m", "()I", false); mv.visitInsn(IRETURN); });
        Map<String, byte[]> classes = Map.of("v.C", c.toByteArray(), "v.Use9", r.toByteArray(), "v.T", VerifierShapes.simple("v/T", 50, "java/lang/Object"));
        Ir.Document doc = ConstantsTest.document(classes, "v.Use9#m()I");
        assertEquals(2, doc.methods().size());
        doc.methods().forEach(m -> assertInstanceOf(Ir.Lifted.class, m));
    }

    @Test
    void g5ReadsOnlyTheFormsImmediateAnswerAndAllVmFailures() throws Exception {
        assertEquals(NO, JvmVerifier.classify(JvmVerifier.Phase.LOAD, new ClassNotFoundException()));
        assertEquals(NO, JvmVerifier.classify(JvmVerifier.Phase.LOAD, new ClassCircularityError()));
        Throwable wrapped = new IllegalAccessException("no"); wrapped.initCause(new VerifyError());
        assertEquals(NO, JvmVerifier.classify(JvmVerifier.Phase.LINK, wrapped));
        assertEquals(JvmVerifier.Outcome.TOOL, JvmVerifier.classify(JvmVerifier.Phase.LINK, new VerifyError()));
        assertEquals(JvmVerifier.Outcome.TOOL, JvmVerifier.classify(JvmVerifier.Phase.LINK, new IllegalAccessException()));
        Throwable deep = new IllegalAccessException(); deep.initCause(new RuntimeException(new VerifyError()));
        assertEquals(JvmVerifier.Outcome.TOOL, JvmVerifier.classify(JvmVerifier.Phase.LINK, deep));
        for (Throwable vm : List.of(new StackOverflowError(), new OutOfMemoryError(), new InternalError())) {
            Throwable no = new NoClassDefFoundError(); no.addSuppressed(new RuntimeException(vm));
            vm.addSuppressed(no); // cycles terminate, and a suppressed VM failure still wins
            assertEquals(JvmVerifier.Outcome.TOOL, JvmVerifier.classify(JvmVerifier.Phase.LOAD, no));
        }
        Map<String, byte[]> classes = new LinkedHashMap<>();
        ClassWriter bad = VerifierShapes.type("v/BadV", V21, "java/lang/Object");
        VerifierShapes.method(bad, ACC_PUBLIC | ACC_STATIC, "m", "()I", mv -> { mv.visitInsn(ACONST_NULL); mv.visitInsn(IRETURN); });
        VerifierShapes.put(classes, "v/BadV", bad.toByteArray());
        JvmVerifier.Result result = VerifierShapes.verifier(classes).link("v.BadV");
        assertEquals(NO, result.outcome()); assertInstanceOf(IllegalAccessException.class, result.failure()); assertInstanceOf(VerifyError.class, result.failure().getCause());
        assertEquals(NO, VerifierShapes.verifier(classes).link("v.Missing").outcome());
        assertEquals(NO, VerifierShapes.verifier(classes).link("java.Missing").outcome());
    }

    @Test
    void fieldLookupSearchesEachInterfaceFullyBeforeItsSiblingOrTheSuperclass() throws Exception {
        Map<String, byte[]> classes = new LinkedHashMap<>();
        for (String n : List.of("v/Deep", "v/Sibling", "v/Base")) {
            ClassWriter cw = n.equals("v/Base") ? VerifierShapes.type(n, V21, "java/lang/Object") : VerifierShapes.itf(n);
            cw.visitField(n.equals("v/Base") ? ACC_PUBLIC : ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "x", "I", null, n.equals("v/Base") ? null : 1).visitEnd();
            VerifierShapes.put(classes, n, cw.toByteArray());
        }
        VerifierShapes.put(classes, "v/First", VerifierShapes.itf("v/First", "v/Deep").toByteArray());
        VerifierShapes.put(classes, "v/T", VerifierShapes.simple("v/T", V21, "v/Base", "v/First", "v/Sibling"));
        World world = new World(ClassPath.ofClasses(classes), true);
        assertEquals("v/Deep", world.resolveField("v/T", "x", "I").found().orElseThrow().declaring().name);
        assertFalse(world.resolveField("v/T", "none", "I").unknown());
        classes.remove("v.Deep");
        world = new World(ClassPath.ofClasses(classes), true);
        assertEquals("v/Sibling", world.resolveField("v/T", "x", "I").found().orElseThrow().declaring().name);
        assertTrue(world.resolveField("v/T", "none", "I").unknown());
    }
}
