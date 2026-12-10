package achates.lift;

import static org.junit.jupiter.api.Assertions.*;
import static org.objectweb.asm.Opcodes.*;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.ClassWriter;

@Tag("gate")
class VerifierBoundTest {
    @Test
    void everyMeasuredShapeFitsAtItsBoundAndRefusesPastIt() throws Exception {
        for (Map<String, byte[]> classes : List.of(VerifierShapes.chain("v/C", 360, 0), VerifierShapes.interfaces("v/I", 254), VerifierShapes.ladder("v/L", 10, 1000))) {
            String target = classes.containsKey("v.C359") ? "v.C359" : classes.containsKey("v.IC") ? "v.IC" : "v.LC";
            JvmVerifier.Result result = VerifierShapes.verifier(classes).link(target);
            assertEquals(JvmVerifier.Outcome.LINKED, result.outcome(), target + ": " + result.failure());
            assertTrue(result.work() <= JvmVerifier.W_LIMIT);
            assertEquals(target.equals("v.C359") ? 65_340 : target.equals("v.IC") ? 65_280 : 18_380, result.work());
        }
        for (Map<String, byte[]> classes : List.of(VerifierShapes.chain("v/C", 361, 0), VerifierShapes.interfaces("v/I", 255), VerifierShapes.ladder("v/L", 12, 1))) {
            String target = classes.containsKey("v.C360") ? "v.C360" : classes.containsKey("v.IC") ? "v.IC" : "v.LC";
            JvmVerifier.Result result = VerifierShapes.verifier(classes).link(target);
            assertEquals(JvmVerifier.Outcome.NOT_LINKED, result.outcome(), target);
            assertTrue(result.work() <= JvmVerifier.W_LIMIT);
        }
        Map<String, byte[]> exact = VerifierShapes.chain("v/E", 360, 0);
        for (int i = 0; i < 99; i++) { VerifierShapes.put(exact, "v/S" + i, VerifierShapes.simple("v/S" + i, V21, "java/lang/Object")); }
        JvmVerifier verifier = VerifierShapes.verifier(exact);
        Class<?> scratch = Class.forName("achates.lift.JvmVerifier$Scratch");
        var constructor = scratch.getDeclaredConstructor(JvmVerifier.class); constructor.setAccessible(true);
        ClassLoader loader = (ClassLoader) constructor.newInstance(verifier);
        Class.forName("v.E359", false, loader);
        for (int i = 0; i < 98; i++) { Class.forName("v.S" + i, false, loader); }
        var work = scratch.getDeclaredField("work"); work.setAccessible(true);
        assertEquals(65_536, work.getInt(loader));
        assertThrows(ClassNotFoundException.class, () -> Class.forName("v.S98", false, loader));
        assertEquals(65_536, work.getInt(loader));
        assertEquals(361, verifier.paths("v/E359"));
        assertEquals(65_537, VerifierShapes.verifier(VerifierShapes.ladder("v/H", 1000, 0)).paths("v/HC"));
    }

    @Test
    void chainWith50MethodsEachIsLinkedAtTheDocumentedBound() throws Exception {
        Map<String, byte[]> classes = VerifierShapes.chain("v/C", 360, 50);
        JvmVerifier.Result result = VerifierShapes.verifier(classes).link("v.C359");
        assertEquals(JvmVerifier.Outcome.LINKED, result.outcome(), String.valueOf(result.failure()));
        assertEquals(65_340, result.work());
    }

    @Test
    void independentLinksAndTheMemoAreUnaffectedByOrderAndSharedSupertypes() throws Exception {
        Map<String, byte[]> classes = new LinkedHashMap<>(VerifierShapes.chain("v/A", 359, 0));
        classes.putAll(VerifierShapes.chain("v/B", 359, 0));
        VerifierShapes.put(classes, "v/X", VerifierShapes.simple("v/X", V21, "v/A358"));
        VerifierShapes.put(classes, "v/Y", VerifierShapes.simple("v/Y", V21, "v/B358"));
        VerifierShapes.put(classes, "v/Z", VerifierShapes.simple("v/Z", V21, "v/A358"));
        for (List<String> order : List.of(List.of("v.X", "v.Y", "v.Z"), List.of("v.Z", "v.Y", "v.X"), List.of("v.Y"))) {
            JvmVerifier verifier = VerifierShapes.verifier(classes);
            for (String target : order) {
                JvmVerifier.Result result = verifier.link(target);
                assertEquals(JvmVerifier.Outcome.LINKED, result.outcome());
                assertEquals(65_340, result.work());
                assertSame(result, verifier.link(target));
            }
        }
    }

    @Test
    void actualRunsKeepEachMethodsOutcomeInEveryOrderAndSubset() throws Exception {
        for (String shape : List.of("Two", "Share", "Tall")) {
            Map<String, byte[]> classes = new LinkedHashMap<>();
            String parent = "java/lang/Object";
            String[] targets;
            if (shape.equals("Share")) {
                classes.putAll(VerifierShapes.chain("v/A", 179, 0));
                classes.putAll(VerifierShapes.chain("v/B", 181, 0));
                VerifierShapes.put(classes, "v/B0", VerifierShapes.simple("v/B0", V21, "v/A178"));
                VerifierShapes.put(classes, "v/X", VerifierShapes.simple("v/X", V21, "v/A178"));
                VerifierShapes.put(classes, "v/Y", VerifierShapes.simple("v/Y", V21, "v/B180"));
                targets = new String[]{"v/X", "v/Y"};
            } else if (shape.equals("Tall")) {
                classes.putAll(VerifierShapes.chain("v/A", 300, 0));
                classes.putAll(VerifierShapes.chain("v/B", 299, 0));
                parent = "v/A299";
                targets = new String[]{null, "v/B298"};
            } else {
                classes.putAll(VerifierShapes.chain("v/A", 359, 0));
                classes.putAll(VerifierShapes.chain("v/B", 359, 0));
                targets = new String[]{"v/A358", "v/B358"};
            }
            String owner = "v/" + shape;
            ClassWriter caller = VerifierShapes.type(owner, V21, parent);
            for (int i = 0; i < 2; i++) {
                String target = targets[i];
                VerifierShapes.method(caller, ACC_PUBLIC | ACC_STATIC, i == 0 ? "a" : "b", "()I", mv -> {
                    if (target != null) { mv.visitTypeInsn(NEW, target); mv.visitInsn(POP); }
                    mv.visitInsn(ICONST_1); mv.visitInsn(IRETURN);
                });
            }
            VerifierShapes.put(classes, owner, caller.toByteArray());
            String a = "v." + shape + "#a()I", b = "v." + shape + "#b()I";
            for (List<String> ids : List.of(List.of(a), List.of(b), List.of(a, b), List.of(b, a))) {
                var doc = ConstantsTest.document(classes, ids.toArray(String[]::new));
                assertEquals(ids.size(), doc.methods().size());
                for (var method : doc.methods()) {
                    if (shape.equals("Share") && method.id().equals(b)) {
                        var refused = assertInstanceOf(achates.ir.Ir.Refused.class, method);
                        assertTrue(refused.reasons().stream().anyMatch(r -> r.code().equals("UNSUPPORTED_INSN") && r.detail().orElse("").equals("new")));
                    } else { assertInstanceOf(achates.ir.Ir.Lifted.class, method); }
                }
            }
        }
    }

    @Test
    void theG5FormReportsBadInterfacesImplementationsAndVerifierLoadsOneLevelDown() throws Exception {
        Map<String, byte[]> classes = VerifierShapes.chain("v/C", 1000, 0);
        ClassWriter bad = VerifierShapes.itf("v/BadIfc");
        VerifierShapes.method(bad, ACC_PUBLIC, "bad", "()I", mv -> { mv.visitInsn(ACONST_NULL); mv.visitInsn(IRETURN); });
        VerifierShapes.put(classes, "v/BadIfc", bad.toByteArray());
        VerifierShapes.put(classes, "v/ImplBad", VerifierShapes.simple("v/ImplBad", V21, "java/lang/Object", "v/BadIfc"));
        ClassWriter asg = VerifierShapes.type("v/AsgBig", V21, "java/lang/Object");
        VerifierShapes.method(asg, ACC_PUBLIC | ACC_STATIC, "g", "(Lv/C999;)Lv/C0;", mv -> { mv.visitVarInsn(ALOAD, 0); mv.visitInsn(ARETURN); });
        VerifierShapes.put(classes, "v/AsgBig", asg.toByteArray());
        VerifierShapes.put(classes, "v/NoSuper", VerifierShapes.simple("v/NoSuper", V21, "v/Missing"));
        for (String target : List.of("v.BadIfc", "v.ImplBad", "v.AsgBig")) {
            JvmVerifier.Result result = VerifierShapes.verifier(classes).link(target);
            assertEquals(JvmVerifier.Outcome.NOT_LINKED, result.outcome(), target);
            assertInstanceOf(IllegalAccessException.class, result.failure(), target);
            assertInstanceOf(LinkageError.class, result.failure().getCause(), target);
        }
        JvmVerifier.Result result = VerifierShapes.verifier(classes).link("v.NoSuper");
        assertEquals(JvmVerifier.Outcome.NOT_LINKED, result.outcome());
        assertInstanceOf(NoClassDefFoundError.class, result.failure());
    }

    @Test
    void fieldResolutionAgreesWithTheJvmAcrossTheSeededHierarchies() throws Exception {
        java.util.Random random = new java.util.Random(0x1f1);
        for (int sample = 0; sample < 60; sample++) {
            Map<String, byte[]> classes = new LinkedHashMap<>();
            for (int i = 0; i < 8; i++) {
                java.util.ArrayList<String> supers = new java.util.ArrayList<>();
                for (int j = 0; j < i; j++) { if (random.nextInt(4) == 0) { supers.add("v/I" + j); } }
                ClassWriter itf = VerifierShapes.itf("v/I" + i, supers.toArray(String[]::new));
                for (String field : List.of("x", "y", "z")) {
                    if (random.nextBoolean()) { itf.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, field, "I", null, 1).visitEnd(); }
                }
                VerifierShapes.put(classes, "v/I" + i, itf.toByteArray());
            }
            for (int i = 0; i < 8; i++) {
                String name = "v/T" + i;
                ClassWriter cw = VerifierShapes.type(name, V21, i == 0 ? "java/lang/Object" : "v/T" + (i - 1), "v/I" + random.nextInt(8));
                for (String field : List.of("x", "y", "z")) {
                    if (random.nextBoolean()) { cw.visitField(ACC_PUBLIC, field, "I", null, null).visitEnd(); }
                }
                VerifierShapes.put(classes, name, cw.toByteArray());
            }
            ClassLoader loader = new ClassLoader(ClassLoader.getPlatformClassLoader()) {
                @Override protected Class<?> findClass(String name) throws ClassNotFoundException {
                    byte[] bytes = classes.get(name);
                    if (bytes == null) { throw new ClassNotFoundException(name); }
                    return defineClass(name, bytes, 0, bytes.length);
                }
            };
            World world = new World(ClassPath.ofClasses(classes), true);
            for (int i = 0; i < 8; i++) {
                for (String field : List.of("x", "y", "z")) {
                    String jvm;
                    try { jvm = Class.forName("v.T" + i, false, loader).getField(field).getDeclaringClass().getName(); }
                    catch (NoSuchFieldException e) { jvm = "missing"; }
                    String own = world.resolveField("v/T" + i, field, "I").found().map(f -> World.binary(f.declaring().name)).orElse("missing");
                    assertEquals(jvm, own, "sample=" + sample + ", T" + i + "." + field);
                }
            }
        }
    }

    @Test
    void namesAndCyclesFollowG2() throws Exception {
        for (String name : List.of("java/lang/String", "javax/sql/DataSource")) {
            Map<String, byte[]> classes = Map.of(World.binary(name), VerifierShapes.simple(name, 50, "v/Missing"));
            JvmVerifier verifier = VerifierShapes.verifier(classes);
            assertFalse(verifier.verifierChoice(World.binary(name)));
            assertEquals(JvmVerifier.Outcome.LINKED, verifier.link(World.binary(name)).outcome());
            assertThrows(LiftFailure.class, () -> verifier.require("id", World.binary(name), "m", "()I", true));
        }
        Map<String, byte[]> classes = Map.of("javax.xml.parsers.Mine", VerifierShapes.simple("javax/xml/parsers/Mine", V21, "java/lang/Object"));
        assertEquals(JvmVerifier.Outcome.LINKED, VerifierShapes.verifier(classes).link("javax.xml.parsers.Mine").outcome());
        classes = Map.of("v.A", VerifierShapes.simple("v/A", V21, "v/B"), "v.B", VerifierShapes.simple("v/B", V21, "v/A"));
        JvmVerifier.Result result = VerifierShapes.verifier(classes).link("v.A");
        assertEquals(JvmVerifier.Outcome.NOT_LINKED, result.outcome());
        assertInstanceOf(ClassCircularityError.class, result.failure());
        assertEquals(0, result.definitions());
    }
}
