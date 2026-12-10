package achates.lift;

import static org.junit.jupiter.api.Assertions.*;
import static org.objectweb.asm.Opcodes.*;

import achates.ir.Ir;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Arrays;
import java.util.HexFormat;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import org.objectweb.asm.Attribute;
import org.objectweb.asm.ByteVector;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;

/** CF1–CF4: reject at the byte-reading boundary, including unused entries and unrelated classes. */
@Tag("fast")
class ClassFilesTest {
    @TempDir Path scratch;

    @Test void overlongNamesStopEveryOldVersionInTwoAndThreeBytes() throws Exception {
        for (int version : List.of(V1_1, V1_2, V1_3, V1_4, V21)) {
            for (byte[] encoding : List.of(new byte[]{(byte) 0xc1, (byte) 0x81},
                    new byte[]{(byte) 0xe0, (byte) 0x81, (byte) 0x81})) {
                for (String name : List.of("OvlTwin", "OvlCtl", "OvlOnly", "OvlRef")) {
                    Asm asm = new Asm("p." + name, false, version);
                    String owner = name.equals("OvlRef") ? "p/OvD" : "p/" + name;
                    if (!name.equals("OvlRef")) {
                        if (!name.equals("OvlOnly")) {
                            asm.writer().visitField(ACC_PUBLIC | ACC_STATIC, "A", "[I", null, null).visitEnd();
                        }
                        asm.writer().visitField(ACC_PUBLIC | ACC_STATIC, "ZZ", "[I", null, null).visitEnd();
                    }
                    asm.method("f", "()[I", mv -> {
                        mv.visitFieldInsn(GETSTATIC, owner, name.equals("OvlCtl") ? "A" : "ZZ", "[I");
                        mv.visitInsn(ARETURN);
                    });
                    Map<String, byte[]> classes = new LinkedHashMap<>(asm.classes());
                    classes.put("p." + name, replaceUtf(classes.get("p." + name), "ZZ", encoding));
                    Asm d = new Asm("p.OvD");
                    d.writer().visitField(ACC_PUBLIC | ACC_STATIC, "A", "[I", null, null).visitEnd();
                    classes.putAll(d.classes());
                    stopped(classes, asm.id("f", "()[I"), "p." + name, "CF1");
                }
            }
        }
    }

    @Test void ordinaryFieldAndMethodLinksCannotUseOverlongNames() throws Exception {
        Asm fp = new Asm("p.Fp");
        fp.writer().visitField(ACC_PUBLIC, "x", "I", null, null).visitEnd();
        Asm rd = new Asm("p.Rd", false, V1_3).method("g", "(Lp/Fp;)I", mv -> {
            mv.visitVarInsn(ALOAD, 0);
            mv.visitFieldInsn(GETFIELD, "p/Fp", "ZZ", "I");
            mv.visitInsn(IRETURN);
        });
        Map<String, byte[]> fields = new LinkedHashMap<>(fp.classes());
        fields.put("p.Rd", replaceUtf(rd.classes().get("p.Rd"), "ZZ", new byte[]{(byte) 0xc1, (byte) 0xb8}));
        stopped(fields, rd.id("g", "(Lp/Fp;)I"), "p.Rd", "CF1");

        Asm q = new Asm("p.Q").method("g", "()I", mv -> { mv.visitInsn(ICONST_1); mv.visitInsn(IRETURN); });
        Asm r = new Asm("p.R19", false, V1_3).method("h", "()I", mv -> {
            mv.visitMethodInsn(INVOKESTATIC, "p/Q", "ZZ", "()I", false);
            mv.visitInsn(IRETURN);
        });
        Map<String, byte[]> calls = new LinkedHashMap<>(q.classes());
        calls.put("p.R19", replaceUtf(r.classes().get("p.R19"), "ZZ", new byte[]{(byte) 0xc1, (byte) 0xa7}));
        stopped(calls, r.id("h", "()I"), "p.R19", "CF1");
    }

    @Test void everyUtfEntryIsCheckedEvenIfNoInstructionReadsIt() throws Exception {
        for (byte[] raw : List.of(new byte[]{0}, new byte[]{(byte) 0x80}, new byte[]{(byte) 0xc2, 0x41},
                new byte[]{(byte) 0xf0, (byte) 0x90, (byte) 0x80, (byte) 0x80}, new byte[]{(byte) 0xc2})) {
            Asm asm = good("p.Unused", V1_3);
            asm.writer().newUTF8("ZZ");
            byte[] bytes = replaceUtf(asm.classes().get("p.Unused"), "ZZ", raw);
            LiftFailure failure = assertThrows(LiftFailure.class, () -> ClassFiles.parse("p.Unused", bytes));
            assertEquals("p.Unused", failure.methodId());
        }
        Asm asm = good("p.Attribute", V1_3);
        asm.writer().visitAttribute(attribute("ZZ", false));
        byte[] bytes = replaceUtf(asm.classes().get("p.Attribute"), "ZZ", new byte[]{(byte) 0xc1, (byte) 0x81});
        assertTrue(assertThrows(LiftFailure.class, () -> ClassFiles.parse("p.Attribute", bytes)).getMessage().contains("CF1"));
    }

    @Test void standardNulSurrogateAndSupplementaryNamesAreParsed() throws Exception {
        for (String name : List.of("a\u0000b", "a\ud800b", "a\ud800\udc00b")) {
            Asm asm = good("p.Standard", V1_3);
            asm.writer().visitField(ACC_PUBLIC, name, "I", null, null).visitEnd();
            var node = ClassFiles.parse("p.Standard", asm.classes().get("p.Standard"));
            assertEquals(name, node.fields.get(0).name);
        }
    }

    @Test void charactersCutByTheEntryEndStopWithDecidedCf1() throws Exception {
        // ASM consumes three bytes for every non-ASCII lead except 110xxxxx, including 80 and f0.
        for (String cut : List.of("c2", "e2", "e282", "80", "f0", "f09f9880")) {
            for (String prefix : List.of("", "41")) {
                Asm asm = good("p.CutUtf", V21);
                int index = asm.writer().newUTF8("ZZ");
                byte[] bytes = replaceUtf(asm.classes().get("p.CutUtf"), "ZZ", HexFormat.of().parseHex(prefix + cut));
                LiftFailure failure = assertThrows(LiftFailure.class, () -> ClassFiles.parse("p.CutUtf", bytes), prefix + cut);
                assertFalse(failure.internal(), prefix + cut);
                assertEquals("p.CutUtf", failure.methodId());
                assertEquals("p.CutUtf: the class file cannot be read: CF1: CONSTANT_Utf8 #" + index
                        + " is not standard modified UTF-8", failure.getMessage(), prefix + cut);
            }
        }
    }

    @Test void completeUtfFormsKeepTheirParsingAndCf1Messages() throws Exception {
        // Overlong ASCII (two and three bytes), overlong U+0080, raw NUL, and in-entry f0/f8 forms.
        for (String raw : List.of("c181", "e08181", "e08280", "00", "f09f98804141", "f88880")) {
            Asm asm = good("p.CompleteUtf", V21);
            int index = asm.writer().newUTF8("ZZ");
            byte[] bytes = replaceUtf(asm.classes().get("p.CompleteUtf"), "ZZ", HexFormat.of().parseHex(raw));
            LiftFailure failure = assertThrows(LiftFailure.class, () -> ClassFiles.parse("p.CompleteUtf", bytes), raw);
            assertFalse(failure.internal(), raw);
            assertEquals("p.CompleteUtf: the class file cannot be read: CF1: CONSTANT_Utf8 #" + index
                    + " is not standard modified UTF-8", failure.getMessage(), raw);
        }
        // Standard forms end exactly at the boundary: empty, ASCII, NUL, two/three bytes, and surrogates.
        for (String raw : List.of("", "41", "c080", "c280", "e282ac", "eda080", "eda0bdedb880")) {
            Asm asm = good("p.CompleteUtf", V21);
            asm.writer().newUTF8("ZZ");
            byte[] bytes = replaceUtf(asm.classes().get("p.CompleteUtf"), "ZZ", HexFormat.of().parseHex(raw));
            assertEquals("p/CompleteUtf", ClassFiles.parse("p.CompleteUtf", bytes).name, raw);
        }
    }

    @Test void utfLengthPastTheFileKeepsTheStructureFailure() throws Exception {
        Asm asm = good("p.UtfLength", V21);
        int index = asm.writer().newUTF8("ZZ");
        byte[] bytes = asm.classes().get("p.UtfLength");
        int at = new ClassReader(bytes).getItem(index);
        // Even a cut lead is not content to decode when the entry itself does not fit in the file.
        bytes[at] = (byte) 0xff;
        bytes[at + 1] = (byte) 0xff;
        bytes[at + 2] = (byte) 0xc2;
        LiftFailure failure = assertThrows(LiftFailure.class, () -> ClassFiles.parse("p.UtfLength", bytes));
        assertFalse(failure.internal());
        assertEquals("p.UtfLength", failure.methodId());
        assertEquals("p.UtfLength: the class file cannot be read: a structure is cut short or its lengths are inconsistent",
                failure.getMessage());
    }

    @Test void duplicateSignaturesStopButDifferentDescriptorsStayDistinct() throws Exception {
        for (boolean field : List.of(false, true)) {
            Asm asm = good("p.Dup", V21);
            if (field) {
                asm.writer().visitField(ACC_PUBLIC, "x", "I", null, null).visitEnd();
                asm.writer().visitField(ACC_PUBLIC | ACC_STATIC, "x", "I", null, null).visitEnd();
            } else {
                asm.method("f", "()I", mv -> { mv.visitInsn(ICONST_1); mv.visitInsn(IRETURN); });
            }
            stopped(asm.classes(), asm.id("f", "()I"), "p.Dup", "CF2");
        }
        Asm asm = good("p.TwoX", V21);
        asm.writer().visitField(ACC_PUBLIC, "x", "I", null, null).visitEnd();
        asm.writer().visitField(ACC_PUBLIC, "x", "J", null, null).visitEnd();
        asm.method("f", "(I)I", mv -> { mv.visitVarInsn(ILOAD, 0); mv.visitInsn(IRETURN); });
        var node = ClassFiles.parse("p.TwoX", asm.classes().get("p.TwoX"));
        assertEquals(2, node.fields.size());
        World world = new World(ClassPath.ofClasses(asm.classes()), true);
        world.index();
        assertFalse(world.canWrite("p/TwoX")); // same-name instance fields still cannot be represented in the IR
    }

    @Test void unrelatedClassesStopLegacyAndBothBlockDialectsBeforeTranslation() throws Exception {
        Asm bad = new Asm("p.Unrelated");
        bad.writer().visitField(ACC_PUBLIC, "x", "I", null, null).visitEnd();
        bad.writer().visitField(ACC_PUBLIC, "x", "I", null, null).visitEnd();
        Map<String, byte[]> classes = new LinkedHashMap<>(good("p.Entry", V21).classes());
        classes.putAll(bad.classes());
        ClassPath cp = ClassPath.ofClasses(classes);
        for (Lifter.Dialect dialect : Lifter.Dialect.values()) {
            LiftFailure failure = assertThrows(LiftFailure.class, () -> Lifter.liftBlocks(cp, List.of("p.Entry#f()I"), Ir.Compiler.javac, false, dialect));
            assertEquals("p.Unrelated", failure.methodId());
            assertTrue(failure.getMessage().contains("CF2"));
        }
        assertEquals("p.Unrelated", assertThrows(LiftFailure.class, () -> Lifter.lift(cp, List.of("p.Entry#f()I"), Ir.Compiler.javac)).methodId());
    }

    @Test void platformReadsAndMethodEnumerationAlsoUseTheChecks() throws Exception {
        Asm bad = good("p.Library", V1_3);
        bad.writer().newUTF8("ZZ");
        Map<String, byte[]> classes = Map.of("p.Library", replaceUtf(bad.classes().get("p.Library"), "ZZ", new byte[]{0}));
        ClassPath cp = ClassPath.ofClasses(classes, Set.of("p.Library"));
        World world = new World(cp, true);
        assertEquals("p.Library", assertThrows(LiftFailure.class, () -> world.known("p/Library")).methodId());
        assertTrue(assertThrows(LiftFailure.class, () -> Lifter.methods(cp, "p.Library")).getMessage().contains("p.Library"));
    }

    @Test void directoryAndJarIndexesStopOnAnUnrelatedClass() throws Exception {
        Map<String, byte[]> classes = new LinkedHashMap<>(good("p.Entry", V21).classes());
        Asm bad = new Asm("p.Unused", false, 54);
        bad.writer().visitNestHost("p/Entry");
        classes.putAll(bad.classes());
        Path dir = scratch.resolve("classes");
        Path jar = scratch.resolve("classes.jar");
        try (var zip = new java.util.jar.JarOutputStream(Files.newOutputStream(jar))) {
            for (var e : classes.entrySet()) {
                String name = e.getKey().replace('.', '/') + ".class";
                Path file = dir.resolve(name);
                Files.createDirectories(file.getParent());
                Files.write(file, e.getValue());
                zip.putNextEntry(new java.util.jar.JarEntry(name));
                zip.write(e.getValue());
                zip.closeEntry();
            }
        }
        for (Path element : List.of(dir, jar)) {
            LiftFailure failure = assertThrows(LiftFailure.class, () -> Lifter.liftBlocks(ClassPath.of(List.of(element)), List.of("p.Entry#f()I"), Ir.Compiler.javac));
            assertEquals("p.Unused", failure.methodId());
            assertTrue(failure.getMessage().contains("CF4: attribute NestHost"));
        }
    }

    @Test void theModuleDescriptorProbeCannotBypassTheSharedReader() throws Exception {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(V9, ACC_MODULE, "module-info", null, null, null);
        cw.visitModule("p", 0, null).visitEnd();
        cw.newUTF8("ZZ");
        cw.visitEnd();
        Path dir = scratch.resolve("module");
        Files.createDirectories(dir);
        Files.write(dir.resolve("module-info.class"), replaceUtf(cw.toByteArray(), "ZZ", new byte[]{0}));
        var failure = assertThrows(java.io.IOException.class, () -> ClassPath.of(List.of(dir)).classes());
        assertTrue(failure.getMessage().contains("module-info"));
        assertTrue(failure.getCause().getMessage().contains("CF1"));
    }

    @Test void table47BIsCheckedByNameIncludingAttributesThatNeitherReaderUsesThere() throws Exception {
        // The raw reader checks the threshold independently of ASM's interpretation of the payload at this location.
        Map<Integer, List<String>> groups = Map.of(
                45, List.of("ConstantValue", "Code", "Exceptions", "SourceFile", "LineNumberTable", "LocalVariableTable", "InnerClasses", "Synthetic", "Deprecated"),
                49, List.of("EnclosingMethod", "Signature", "SourceDebugExtension", "LocalVariableTypeTable", "RuntimeVisibleAnnotations", "RuntimeInvisibleAnnotations", "RuntimeVisibleParameterAnnotations", "RuntimeInvisibleParameterAnnotations", "AnnotationDefault"),
                50, List.of("StackMapTable"), 51, List.of("BootstrapMethods"),
                52, List.of("RuntimeVisibleTypeAnnotations", "RuntimeInvisibleTypeAnnotations", "MethodParameters"),
                53, List.of("Module", "ModulePackages", "ModuleMainClass"), 55, List.of("NestHost", "NestMembers"),
                60, List.of("Record"), 61, List.of("PermittedSubclasses"));
        for (var group : groups.entrySet()) {
            int first = group.getKey() == 45 ? V1_1 : group.getKey();
            int below = group.getKey() == 45 ? (2 << 16) | 45 : group.getKey() - 1;
            for (String name : group.getValue()) {
                for (int version : List.of(below, first)) {
                    Asm asm = new Asm("p.Table", false, version);
                    var fv = asm.writer().visitField(ACC_PUBLIC, "x", "I", null, null);
                    fv.visitAttribute(attribute(name, false));
                    fv.visitEnd();
                    byte[] bytes = asm.classes().get("p.Table");
                    if (version == below) {
                        LiftFailure failure = assertThrows(LiftFailure.class, () -> ClassFiles.reader("p.Table", bytes));
                        assertTrue(failure.getMessage().contains("CF4: attribute " + name), failure.getMessage());
                    } else {
                        assertNotNull(ClassFiles.reader("p.Table", bytes));
                    }
                }
            }
        }
    }

    @Test void allFiveAttributeLocationsAreWalked() throws Exception {
        for (String location : List.of("class", "field", "method", "code", "component")) {
            Asm asm = good("p.Location", V16); // 60, just below PermittedSubclasses
            Attribute attr = attribute("PermittedSubclasses", location.equals("code"));
            switch (location) {
                case "class" -> asm.writer().visitAttribute(attr);
                case "field" -> asm.writer().visitField(ACC_PUBLIC, "x", "I", null, null).visitAttribute(attr);
                case "method", "code" -> asm.method("extra", "()V", mv -> { mv.visitAttribute(attr); mv.visitInsn(RETURN); });
                case "component" -> asm.writer().visitRecordComponent("x", "I", null).visitAttribute(attr);
                default -> throw new AssertionError(location);
            }
            stopped(asm.classes(), "p.Location#f()I", "p.Location", "CF4: attribute PermittedSubclasses");
        }
    }

    @Test void specifiedAttributesParseAtTheirFirstVersionAndStopJustBelowIt() throws Exception {
        for (int version : List.of(V1_1, (2 << 16) | 45)) {
            byte[] bytes = good("p.Code", version).classes().get("p.Code");
            if (version == V1_1) {
                assertEquals(1, ClassFiles.parse("p.Code", bytes).methods.size());
            } else {
                assertTrue(assertThrows(LiftFailure.class, () -> ClassFiles.parse("p.Code", bytes)).getMessage().contains("CF4: attribute Code"));
            }
        }
        for (int version : List.of(48, 49)) {
            Asm asm = good("p.Signature", version);
            asm.writer().visitField(ACC_PUBLIC, "x", "Ljava/lang/Object;", "Ljava/lang/Object;", null).visitEnd();
            checkBoundary(asm, version == 49, "Signature");
        }
        for (int version : List.of(51, 52)) {
            Asm asm = good("p.Parameters", version).method("extra", "(I)V", mv -> {
                mv.visitParameter("x", 0);
                mv.visitInsn(RETURN);
            });
            checkBoundary(asm, version == 52, "MethodParameters");
        }
        Asm frames = new Asm("p.Frames", true, V1_6).method("f", "(I)I", mv -> {
            var end = new org.objectweb.asm.Label();
            mv.visitVarInsn(ILOAD, 0);
            mv.visitJumpInsn(IFEQ, end);
            mv.visitInsn(ICONST_1);
            mv.visitInsn(IRETURN);
            mv.visitLabel(end);
            mv.visitInsn(ICONST_0);
            mv.visitInsn(IRETURN);
        });
        byte[] bytes = frames.classes().get("p.Frames");
        assertNotNull(ClassFiles.parse("p.Frames", bytes));
        bytes[7] = 49;
        assertTrue(assertThrows(LiftFailure.class, () -> ClassFiles.parse("p.Frames", bytes)).getMessage().contains("CF4: attribute StackMapTable"));
    }

    @Test void oldNestsStopWhicheverMemberHasTheOldVersionAndNest55Parses() throws Exception {
        for (String stem : List.of("NestOld", "NestOldA", "NestOldB", "Nest55")) {
            int dv = stem.equals("NestOld") ? 52 : stem.equals("NestOldA") ? 54 : 55;
            int rv = stem.equals("NestOld") ? 52 : stem.equals("NestOldB") ? 54 : 55;
            Asm d = new Asm("p.D", false, dv);
            d.writer().visitNestHost("p/" + stem);
            Asm r = good("p." + stem, rv);
            r.writer().visitNestMember("p/D");
            Map<String, byte[]> classes = new LinkedHashMap<>(d.classes());
            classes.putAll(r.classes());
            if (stem.equals("Nest55")) {
                assertEquals("p/Nest55", ClassFiles.parse("p.D", classes.get("p.D")).nestHostClass);
                assertEquals(List.of("p/D"), ClassFiles.parse("p.Nest55", classes.get("p.Nest55")).nestMembers);
                assertInstanceOf(BlockForm.Lifted.class, Lifter.liftBlocks(ClassPath.ofClasses(classes), List.of(r.id("f", "()I")), Ir.Compiler.javac).get(0));
            } else {
                stopped(classes, r.id("f", "()I"), rv < 55 ? "p." + stem : "p.D", "CF4");
            }
        }
    }

    @Test void boundedStructuresCannotHideNestedAttributesOrReadPastTheirEnds() throws Exception {
        byte[] good = good("p.Truncated", V21).classes().get("p.Truncated");
        for (int length : List.of(0, 9, good.length - 1)) {
            byte[] truncated = Arrays.copyOf(good, length);
            assertEquals("p.Truncated", assertThrows(LiftFailure.class, () -> ClassFiles.parse("p.Truncated", truncated)).methodId());
        }
        // Unknown attributes are opaque, even when their payload looks like a malformed Code structure.
        Asm unknown = good("p.Unknown", V1_1);
        unknown.writer().visitAttribute(attribute("FutureAttribute", false));
        assertNotNull(ClassFiles.parse("p.Unknown", unknown.classes().get("p.Unknown")));
    }

    @Test void theChecksLeaveNonVersionAttributeConditionsToTheRuleThatReadsThem() throws Exception {
        Asm instance = good("p.InstanceCV", V21);
        instance.writer().visitField(ACC_PUBLIC, "x", "I", null, 5).visitEnd();
        assertEquals(5, ClassFiles.parse("p.InstanceCV", instance.classes().get("p.InstanceCV")).fields.get(0).value);
        Asm record = good("p.RecordOnObject", V21);
        record.writer().visitRecordComponent("x", "I", null).visitEnd();
        assertEquals(1, ClassFiles.parse("p.RecordOnObject", record.classes().get("p.RecordOnObject")).recordComponents.size());
        // Both parse, although the JVM ignores ConstantValue on an instance field and Record on Object (R5-N1).
    }

    private static Asm good(String name, int version) {
        return new Asm(name, false, version).method("f", "()I", mv -> { mv.visitInsn(ICONST_1); mv.visitInsn(IRETURN); });
    }

    private static void stopped(Map<String, byte[]> classes, String entry, String culprit, String check) {
        LiftFailure failure = assertThrows(LiftFailure.class, () -> Lifter.liftBlocks(ClassPath.ofClasses(classes), List.of(entry), Ir.Compiler.javac, true));
        assertTrue(failure.getMessage().contains(culprit), failure.getMessage());
        assertTrue(failure.getMessage().contains(check), failure.getMessage());
    }

    private static void checkBoundary(Asm asm, boolean valid, String attribute) throws Exception {
        var e = asm.classes().entrySet().iterator().next();
        if (valid) {
            assertNotNull(ClassFiles.parse(e.getKey(), e.getValue()));
        } else {
            stopped(asm.classes(), asm.id("f", "()I"), e.getKey(), "CF4: attribute " + attribute);
        }
    }

    private static Attribute attribute(String name, boolean code) {
        return new Attribute(name) {
            @Override public boolean isCodeAttribute() { return code; }
            @Override protected ByteVector write(ClassWriter cw, byte[] bytes, int len, int stack, int locals) {
                // CF5 reads annotation payloads even where ASM ignores the attribute. Keep the CF4 test about versions
                // with a well-formed empty table (or scalar default), rather than an independently truncated payload.
                return switch (name) {
                    case "RuntimeVisibleAnnotations", "RuntimeInvisibleAnnotations",
                            "RuntimeVisibleTypeAnnotations", "RuntimeInvisibleTypeAnnotations" -> new ByteVector().putShort(0);
                    case "RuntimeVisibleParameterAnnotations", "RuntimeInvisibleParameterAnnotations" -> new ByteVector().putByte(0);
                    case "AnnotationDefault" -> new ByteVector().putByte('I').putShort(cw.newConst(0));
                    default -> new ByteVector();
                };
            }
        };
    }

    /** Replace an entire UTF entry's payload without changing its index, allowing overlong and malformed forms. */
    private static byte[] replaceUtf(byte[] bytes, String from, byte[] raw) {
        ClassReader reader = new ClassReader(bytes);
        for (int i = 1; i < reader.getItemCount(); i++) {
            int at = reader.getItem(i);
            if (at == 0 || reader.readByte(at - 1) != 1) { continue; }
            int length = reader.readUnsignedShort(at);
            byte[] text = from.getBytes(java.nio.charset.StandardCharsets.US_ASCII);
            if (!Arrays.equals(bytes, at + 2, at + 2 + length, text, 0, text.length)) { continue; }
            byte[] changed = new byte[bytes.length - length + raw.length];
            System.arraycopy(bytes, 0, changed, 0, at);
            changed[at] = (byte) (raw.length >> 8);
            changed[at + 1] = (byte) raw.length;
            System.arraycopy(raw, 0, changed, at + 2, raw.length);
            System.arraycopy(bytes, at + 2 + length, changed, at + 2 + raw.length, bytes.length - at - 2 - length);
            return changed;
        }
        throw new AssertionError("no UTF entry " + from);
    }
}
