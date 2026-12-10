package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.lift.ClassPath;
import achates.scan.ScanReport;
import java.nio.file.Path;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.TreeMap;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/** The counts of {@code achates eval-corpus} (docs/scan.md section 8): {@code typeSwitch} sites, the {@code Intrinsics} census and the refusals of reducible code. */
@Tag("fast")
class CorpusCountsTest {
    @TempDir Path tmp;

    private static ClassWriter cw(String name) {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        cw.visit(Opcodes.V1_5, Opcodes.ACC_PUBLIC, name, null, "java/lang/Object", null);
        return cw;
    }

    private static ScanReport.Row rejected(String id, ScanReport.Reason... reasons) {
        return new ScanReport.Row("u", id, true, ScanReport.REJECTED, List.of(reasons), List.of());
    }

    private static ScanReport.Reason insn(String mnemonic, Integer line) {
        return new ScanReport.Reason("UNSUPPORTED_INSN", Optional.of(mnemonic), Optional.empty(), Optional.ofNullable(line));
    }

    @Test
    void thePinnedIntrinsicsClassDeclaresFortySixMethods() throws Exception {
        List<String> declared = CorpusCounts.declaredIntrinsics();
        assertEquals(46, declared.size(), "docs/notes/kotlin-intrinsics.md section 1");
        assertTrue(declared.contains("checkNotNull(Ljava/lang/Object;)V"));
        assertTrue(declared.contains("checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V"));
        assertTrue(declared.contains("<init>()V"));
    }

    @Test
    void aTypeSwitchIsCountedAndTheOtherBootstrapsAreTalliedBeside() throws Exception {
        Path jar = CorpusTestJars.compiledJar(tmp, "sw.jar", Map.of("p/S.java", """
                package p;
                public class S {
                    public static int a(Object o) { return switch (o) { case String s -> s.length(); case Integer i -> i; default -> 0; }; }
                    public static int b(Object o) { return switch (o) { case Long l -> 1; default -> 2; }; }
                    public static Runnable r() { return () -> { }; }
                    public static int c(int x) { return x; }
                }
                """));
        CorpusCounts.Census c = CorpusCounts.census(jar, List.of("checkNotNull(Ljava/lang/Object;)V"));
        assertEquals(2, c.typeSwitchSites());
        assertEquals(2, c.bootstraps().get("java/lang/runtime/SwitchBootstraps.typeSwitch"));
        assertEquals(1, c.bootstraps().get("java/lang/invoke/LambdaMetafactory.metafactory"));
        assertEquals(1, c.classes());
        assertEquals(Map.of("checkNotNull(Ljava/lang/Object;)V", 0), c.intrinsics());
        assertEquals(List.of(), c.unreadable());
    }

    @Test
    void theIntrinsicSitesAreCountedPerDescriptorInTheOrderOfTheDeclaredMethodsAndAnUndeclaredOneIsMarked() throws Exception {
        ClassWriter cw = cw("k/K");
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "f", "(Ljava/lang/Object;)V", null, null);
        mv.visitCode();
        for (int i = 0; i < 2; i++) {
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, CorpusCounts.INTRINSICS, "checkNotNull", "(Ljava/lang/Object;)V", false);
        }
        mv.visitVarInsn(Opcodes.ALOAD, 0);
        mv.visitLdcInsn("p");
        mv.visitMethodInsn(Opcodes.INVOKESTATIC, CorpusCounts.INTRINSICS, "checkNotNull", "(Ljava/lang/Object;Ljava/lang/String;)V", false);
        mv.visitMethodInsn(Opcodes.INVOKESTATIC, CorpusCounts.INTRINSICS, "noSuchThing", "()V", false);
        mv.visitMethodInsn(Opcodes.INVOKESTATIC, "other/Intrinsics", "checkNotNull", "(Ljava/lang/Object;)V", false);
        mv.visitInsn(Opcodes.RETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        cw.visitEnd();
        Path jar = CorpusTestJars.jar(tmp.resolve("k.jar"), new TreeMap<>(Map.of("k/K.class", cw.toByteArray(), "META-INF/versions/9/module-info.class", new byte[] {1},
                "README.txt", new byte[] {2})));
        List<String> declared = CorpusCounts.declaredIntrinsics();
        CorpusCounts.Census c = CorpusCounts.census(jar, declared);
        assertEquals(1, c.classes(), "META-INF/ and non-class entries are not classes of the library");
        assertEquals(2, c.intrinsics().get("checkNotNull(Ljava/lang/Object;)V"));
        assertEquals(1, c.intrinsics().get("checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V"));
        assertEquals(1, c.intrinsics().get("noSuchThing()V"));
        assertEquals(4, c.intrinsicSites());
        assertEquals(47, c.intrinsics().size());
        assertEquals(declared, List.copyOf(c.intrinsics().keySet()).subList(0, 46));
        String text = CorpusCounts.intrinsicsText("k", "k.jar", "00", c, declared);
        assertTrue(text.contains("checkNotNull(Ljava/lang/Object;)V\t2\n"), text);
        assertTrue(text.contains("noSuchThing()V (not declared)\t1\n"), text);
        assertTrue(text.endsWith("total\t4\n"), text);
        assertEquals(46 + 1, text.lines().filter(l -> l.contains("\t") && !l.startsWith("#") && !l.startsWith("method") && !l.startsWith("total")).count());
    }

    @Test
    void aClassThatCannotBeReadIsListedAndTheRestIsStillCounted() throws Exception {
        Path jar = CorpusTestJars.jar(tmp.resolve("bad.jar"), new TreeMap<>(Map.of("a/Bad.class", new byte[] {1, 2, 3, 4}, "a/Other.class", cw("a/Other").toByteArray())));
        CorpusCounts.Census c = CorpusCounts.census(jar, List.of());
        assertEquals(2, c.classes());
        assertEquals(1, c.unreadable().size());
        assertTrue(c.unreadable().get(0).startsWith("a/Bad.class"), c.unreadable().toString());
    }

    @Test
    void aMethodWhoseOneReasonIsAnInstructionNoPathReachesIsDeadCodeAndAnyOtherIsNot() throws Exception {
        ClassWriter cw = cw("p/D");
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "f", "()I", null, null);
        mv.visitCode();
        mv.visitInsn(Opcodes.ICONST_0);
        mv.visitInsn(Opcodes.IRETURN);
        Label dead = new Label();
        mv.visitLabel(dead);
        mv.visitLineNumber(9, dead);
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        MethodVisitor live = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "g", "()I", null, null);
        live.visitCode();
        live.visitInsn(Opcodes.ICONST_1);
        live.visitInsn(Opcodes.IRETURN);
        live.visitMaxs(0, 0);
        live.visitEnd();
        cw.visitEnd();
        ClassPath path = ClassPath.ofClasses(Map.of("p.D", cw.toByteArray()));
        CorpusCounts.Refusals r = CorpusCounts.refusals(path, List.of(
                rejected("p.D#f()I", insn("iconst_1", 9)),          // the first instruction no path reaches, with its line
                rejected("p.D#g()I", insn("iconst_1", null)),       // reached
                rejected("p.D#f()I", insn("iload", 9)),             // the mnemonic is another instruction
                rejected("p.D#f()I", insn("iconst_1", 10)),         // the line is another
                rejected("p.D#f()I", insn("iconst_1", 9), insn("iconst_0", 8)))); // two reasons: not the refusal of step 2
        assertEquals(1, r.deadCode());
        assertEquals(Map.of("iconst_1", 1), r.deadMnemonics());
        assertEquals(0, r.unitReasons());
        assertEquals(List.of(), r.unreadable());
    }

    @Test
    void aGetstaticOfKotlinUnitIsCountedByItsLineAndAnotherGetstaticIsNot() throws Exception {
        ClassWriter cw = cw("p/U");
        cw.visitField(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "f", "I", null, null).visitEnd();
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "m", "()V", null, null);
        mv.visitCode();
        Label a = new Label();
        mv.visitLabel(a);
        mv.visitLineNumber(7, a);
        mv.visitFieldInsn(Opcodes.GETSTATIC, "kotlin/Unit", "INSTANCE", "Lkotlin/Unit;");
        mv.visitInsn(Opcodes.POP);
        Label b = new Label();
        mv.visitLabel(b);
        mv.visitLineNumber(8, b);
        mv.visitFieldInsn(Opcodes.GETSTATIC, "p/U", "f", "I");
        mv.visitInsn(Opcodes.POP);
        mv.visitInsn(Opcodes.RETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        cw.visitEnd();
        ClassPath path = ClassPath.ofClasses(Map.of("p.U", cw.toByteArray()));
        CorpusCounts.Refusals r = CorpusCounts.refusals(path, List.of(rejected("p.U#m()V", insn("getstatic", 7), insn("getstatic", 8))));
        assertEquals(1, r.unitReasons());
        assertEquals(1, r.unitMethods());
        assertEquals(0, r.deadCode());
        assertEquals(0, CorpusCounts.refusals(path, List.of(rejected("p.U#m()V", insn("getstatic", 8)))).unitReasons());
        assertEquals(0, CorpusCounts.refusals(path, List.of(new ScanReport.Row("u", "p.U#m()V", true, ScanReport.ACCEPTED, List.of(), List.of()))).unitReasons());
    }
}
