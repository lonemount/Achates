package achates.kotlin;

import static org.junit.jupiter.api.Assertions.*;

import achates.fixture.Compilers;
import achates.ir.Ir;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodNode;

/** Reads the independently written step-0 probes with the production reader, without changing or running their review set. */
@Tag("gate")
class ReviewedMetadataTest {
    @TempDir static Path scratch;
    private static Path classes;
    private static final MetadataFacts.Flags NULLABLE = new MetadataFacts.Flags(true, false);
    private static final MetadataFacts.Flags NONE = MetadataFacts.Flags.NONE;

    @BeforeAll static void compile() throws Exception {
        Path source = Files.createDirectory(scratch.resolve("sources"));
        Path reviewed = Path.of(System.getProperty("achates.kotlin.reviewed"));
        for (String name : List.of("Probe1.kt", "Probe2.kt", "Ctx.kt", "Kn12.kt", "Kn2r3.kt", "Mf1.kt", "Mf2.kt")) {
            Files.copy(reviewed.resolve(name), source.resolve(name));
        }
        classes = Files.createDirectory(scratch.resolve("classes"));
        assertEquals(List.of(), Compilers.compile("kotlinc", source, classes));
    }

    private static ClassNode node(String name) throws Exception {
        ClassNode cls = new ClassNode();
        new ClassReader(Files.readAllBytes(classes.resolve(name + ".class"))).accept(cls, ClassReader.SKIP_CODE);
        return cls;
    }

    private static MethodNode member(ClassNode cls, String prefix, String descriptor) {
        List<MethodNode> matches = cls.methods.stream().filter(m -> (m.name.equals(prefix) || m.name.startsWith(prefix + "-"))
                && m.desc.equals(descriptor)).toList();
        assertEquals(1, matches.size(), cls.name + "." + prefix + descriptor);
        return matches.getFirst();
    }

    private static MetadataFacts.MethodFlags flags(String owner, String prefix, String descriptor) throws Exception {
        ClassNode cls = node(owner);
        MethodNode member = member(cls, prefix, descriptor);
        return MetadataFacts.read(cls, Ir.Compiler.kotlinc).method(member.name, member.desc).orElseThrow();
    }

    @Test void contextValuesPrecedeTheExtensionReceiverAndOrdinaryValues() throws Exception {
        assertEquals(List.of(NONE, NULLABLE, NONE), flags("review/CtxKt", "ctx", "(Lreview/Ctx;[II)I").parameters());
        assertEquals(List.of(NULLABLE, NONE, NONE), flags("review/CtxKt", "ctxN", "(Lreview/Ctx;[II)I").parameters());
        assertEquals(List.of(new MetadataFacts.Flags(false, true), NONE, NONE), flags("review/CtxKt", "ug", "(III)I").parameters());
    }

    @Test void boxedArrayAndValueClassFormsHaveDescriptorDecidedFlags() throws Exception {
        assertEquals(List.of(NONE, NULLABLE), flags("review2/Kn12Kt", "arrInt", "([Ljava/lang/Integer;[I)I").parameters());
        assertEquals(List.of(NONE, NULLABLE), flags("review2/Kn12Kt", "arrUInt", "([Lkotlin/UInt;[I)I").parameters());
        assertEquals(List.of(NULLABLE, NULLABLE), flags("review2/Kn12Kt", "pboxN", "(Lreview2/PBox;[I)I").parameters());
        assertEquals(List.of(NONE, NULLABLE), flags("review2/Kn12Kt", "pbox", "(I[I)I").parameters());
        assertEquals(List.of(NONE, NULLABLE), flags("review2/Kn12Kt", "rbox", "(Lreview2/Rec;[I)I").parameters());
        assertEquals(List.of(NULLABLE), flags("review/Probe1Kt", "nboxParam", "([I)I").parameters());
        assertEquals(List.of(NONE), flags("review/Probe1Kt", "boxParam", "([I)I").parameters());
        // A nullable-bounded type parameter is not itself marked nullable.
        assertEquals(List.of(NONE), flags("review2/Kn12Kt", "genBound", "([I)I").parameters());
    }

    @Test void defaultAndExplicitSettersConstructorsAndRenamedAccessorsUseTheirRecordedSignatures() throws Exception {
        assertEquals(List.of(NULLABLE, NULLABLE), flags("review2/Props", "<init>", "([I[I)V").parameters());
        assertEquals(List.of(NULLABLE), flags("review2/Props", "setDv", "([I)V").parameters());
        assertEquals(List.of(NULLABLE), flags("review2/Props", "setDs", "([I)V").parameters());
        assertEquals(List.of(NULLABLE), flags("review2/Acc", "stash", "([I)V").parameters());
        assertEquals(NULLABLE, flags("review2/Acc", "fetch", "()[I").result());
        assertEquals(NULLABLE, MetadataFacts.read(node("review2/Acc"), Ir.Compiler.kotlinc).field("w", "[I").orElseThrow());
        assertEquals(List.of(NULLABLE), flags("review2/Kn12Kt", "setTop", "([I)V").parameters());
        assertTrue(MetadataFacts.read(node("review2/Kn12Kt"), Ir.Compiler.kotlinc).field("top", "[I").isEmpty());
        ClassNode cls = node("review3/KU");
        MethodNode hidden = member(cls, "<init>", "(I[ILkotlin/jvm/internal/DefaultConstructorMarker;)V");
        assertTrue(MetadataFacts.read(cls, Ir.Compiler.kotlinc).method(hidden.name, hidden.desc).isEmpty());
    }

    @Test void multiFilePartsHaveFactsAndFacadeDelegatesHaveNone() throws Exception {
        assertEquals(List.of(NULLABLE), flags("review2/MF__Mf1Kt", "mfOne", "([I)I").parameters());
        assertEquals(NULLABLE, flags("review2/MF__Mf2Kt", "mfTwo", "([I)[I").result());
        assertTrue(MetadataFacts.read(node("review2/MF"), Ir.Compiler.kotlinc).method("mfOne", "([I)I").isEmpty());
    }

    @Test void forgedDuplicateFactsAndDuplicateOrInvisibleAnnotationsDoNotPlaceFlags() throws Exception {
        ClassNode cls = node("review/Probe1Kt");
        var annotation = cls.visibleAnnotations.stream().filter(a -> a.desc.equals("Lkotlin/Metadata;")).findFirst().orElseThrow();
        Object strings = annotation.values.get(annotation.values.indexOf("d2") + 1);
        assertInstanceOf(List.class, strings);
        @SuppressWarnings("unchecked") List<Object> table = (List<Object>) strings;
        assertTrue(table.contains("topNullable"));
        table.replaceAll(s -> s.equals("topNullable") ? "bang" : s);
        MetadataFacts duplicate = MetadataFacts.read(cls, Ir.Compiler.kotlinc);
        assertTrue(duplicate.method("topNullable", "([I)I").isEmpty());
        assertTrue(duplicate.method("bang", "([I)I").isEmpty());
        cls = node("review/Probe1Kt");
        cls.visibleAnnotations.add(cls.visibleAnnotations.stream().filter(a -> a.desc.equals("Lkotlin/Metadata;")).findFirst().orElseThrow());
        assertTrue(MetadataFacts.read(cls, Ir.Compiler.kotlinc).method("topNullable", "([I)I").isEmpty());
        cls.invisibleAnnotations = cls.visibleAnnotations; cls.visibleAnnotations = null;
        assertTrue(MetadataFacts.read(cls, Ir.Compiler.kotlinc).method("topNullable", "([I)I").isEmpty());
    }
}
