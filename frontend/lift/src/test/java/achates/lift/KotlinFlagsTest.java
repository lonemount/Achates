package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import achates.ir.IrValidator;
import achates.ir.IrWriter;
import achates.kotlin.MetadataFacts;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.tree.ClassNode;

/** Descriptor slots expected from the source, through the public lifter APIs; no hand-injected flags. KN1–KN3, KN5, N9. */
@Tag("fast")
class KotlinFlagsTest {
    private static Built built;

    @BeforeAll static void compile() {
        built = Built.compile("kotlinc", "Slots.kt", """
                package kn
                class Slots(var row: IntArray?, var bits: UInt, val wide: ULong) {
                    fun member(w: Long, a: IntArray?, n: Int): IntArray? = a
                }
                fun helper(a: IntArray?): IntArray? = a
                fun entry(a: IntArray?): IntArray? = helper(a)
                fun IntArray?.extension(n: Long): Int = this?.size ?: -1
                fun word(i: UInt): UInt = i
                fun widths(b: UByte, s: UShort, i: UInt, l: ULong) {}
                fun bang(a: IntArray?): Int = a!![0]
                fun cast(a: IntArray?): Int = (a as IntArray).size
                typealias Word = UInt
                class WidthFields(var b: UByte, var s: UShort, var i: UInt, var j: ULong)
                class CompanionBits {
                    companion object {
                        val bits: UInt = 1u
                        @JvmStatic fun bridge(x: UInt): UInt = x
                    }
                }
                fun UInt.extensionUnsigned(w: Long, s: UShort): UInt = this
                fun aliasWord(x: Word): Word = x
                fun returnWord(): UInt = 1u
                fun defaultWord(x: UInt = 1u): UInt = x
                fun unsignedArrays(b: UByteArray, s: UShortArray, i: UIntArray, j: ULongArray): Int = 0
                fun boxed(x: UInt?): Int = 0
                fun signedBits(x: UInt, y: UInt): Boolean = x.toInt() < y.toInt()
                """);
    }

    private static String id(String owner, String name) throws Exception {
        return Lifter.methods(built.classPath(), owner).stream().map(Lifter.MethodInfo::id)
                .filter(i -> i.substring(i.indexOf('#') + 1).startsWith(name))
                .findFirst().orElseThrow();
    }

    private static BlockForm.Lifted block(String owner, String name) throws Exception {
        return assertInstanceOf(BlockForm.Lifted.class,
                Lifter.liftBlocks(built.classPath(), List.of(id(owner, name)), Ir.Compiler.kotlinc).getFirst());
    }

    private static Ir.Method straight(BlockForm.Lifted m) {
        assertEquals(1, m.blocks().size());
        return new Ir.Lifted(m.id(), m.compiler(), m.params(), m.ret(), m.locals(), m.blocks().getFirst().statements());
    }

    @Test void receiverAndWideSlotsDoNotShiftMetadataPositions() throws Exception {
        BlockForm.Lifted m = block("kn.Slots", "member(");
        assertEquals(List.of("Lkn/Slots;", "J", "[I", "I"), m.params().stream().map(p -> p.type().descriptor()).toList());
        assertEquals(List.of(false, false, true, false), m.params().stream().map(Ir.Param::nullable).toList());
        assertTrue(m.ret().nullable());
        assertTrue(m.params().stream().noneMatch(Ir.Param::unsigned));
        BlockForm.Lifted ext = block("kn.SlotsKt", "extension(");
        assertEquals(List.of(true, false), ext.params().stream().map(Ir.Param::nullable).toList());
        assertEquals(List.of("[I", "J"), ext.params().stream().map(p -> p.type().descriptor()).toList());
    }

    @Test void bothFlagsReachTheBlockAndHistoricalStraightLineApis() throws Exception {
        BlockForm.Lifted widths = block("kn.SlotsKt", "widths-");
        assertEquals(List.of("B", "S", "I", "J"), widths.params().stream().map(p -> p.type().descriptor()).toList());
        assertTrue(widths.params().stream().allMatch(Ir.Param::unsigned));
        assertTrue(widths.params().stream().noneMatch(Ir.Param::nullable));
        Ir.Document doc = Lifter.lift(built.classPath(), List.of(id("kn.SlotsKt", "word-")), Ir.Compiler.kotlinc);
        Ir.Lifted word = assertInstanceOf(Ir.Lifted.class, doc.methods().getFirst());
        assertTrue(word.params().getFirst().unsigned());
        assertTrue(word.ret().unsigned());
        assertTrue(IrValidator.validate(IrWriter.write(doc)).isEmpty());
    }

    @Test void anExplicitPlatformEntryNeverSuppliesMetadataFacts() throws Exception {
        ClassPath platform = ClassPath.chain(ClassPath.ofClasses(Map.of("kn.SlotsKt", built.classes().get("kn.SlotsKt")),
                Set.of("kn.SlotsKt")), built.classPath());
        for (String name : List.of("word-", "helper(")) {
            String entry = id("kn.SlotsKt", name);
            BlockForm.Lifted blocks = assertInstanceOf(BlockForm.Lifted.class,
                    Lifter.liftBlocks(platform, List.of(entry), Ir.Compiler.kotlinc).getFirst());
            assertTrue(blocks.params().stream().noneMatch(p -> p.nullable() || p.unsigned()));
            assertFalse(blocks.ret().nullable() || blocks.ret().unsigned());
        }
        Ir.Lifted word = assertInstanceOf(Ir.Lifted.class,
                Lifter.lift(platform, List.of(id("kn.SlotsKt", "word-")), Ir.Compiler.kotlinc).methods().getFirst());
        assertFalse(word.params().getFirst().unsigned());
        assertFalse(word.ret().unsigned());
    }

    @Test void closureAndClassRecordMembersUseTheirOwnAnalysedMetadata() throws Exception {
        Ir.Document doc = Lifter.liftDocument(built.classPath(), List.of(id("kn.SlotsKt", "entry("),
                id("kn.Slots", "getRow("), id("kn.Slots", "setRow(")), Ir.Compiler.kotlinc, true, KotlinFlagsTest::straight);
        assertTrue(IrValidator.validate(IrWriter.write(doc)).isEmpty());
        for (String name : List.of("entry(", "helper(")) {
            String methodId = id("kn.SlotsKt", name);
            Ir.Lifted method = assertInstanceOf(Ir.Lifted.class, doc.methods().stream()
                    .filter(m -> m.id().equals(methodId)).findFirst().orElseThrow());
            assertTrue(method.params().getFirst().nullable(), method.id());
            assertTrue(method.ret().nullable(), method.id());
        }
        Ir.ClassRecord slots = doc.classNamed("kn.Slots").orElseThrow();
        assertTrue(slots.field("row").orElseThrow().nullable());
        assertTrue(slots.field("bits").orElseThrow().unsigned());
        assertTrue(slots.field("wide").orElseThrow().unsigned());
        Ir.Lifted setter = assertInstanceOf(Ir.Lifted.class, doc.methods().stream()
                .filter(m -> m.id().contains("#setRow(")).findFirst().orElseThrow());
        assertFalse(setter.params().getFirst().nullable());
        assertTrue(setter.params().get(1).nullable());
    }

    @Test void flagsDoNotChangeCodeAndDupIfnullKeepsItsCopy() throws Exception {
        String entry = id("kn.SlotsKt", "extension(");
        BlockForm.Lifted kotlin = block("kn.SlotsKt", "extension(");
        BlockForm.Lifted java = assertInstanceOf(BlockForm.Lifted.class,
                Lifter.liftBlocks(built.classPath(), List.of(entry), Ir.Compiler.javac).getFirst());
        assertEquals(java.blocks(), kotlin.blocks());
        assertEquals(java.locals(), kotlin.locals());
        assertTrue(java.params().stream().noneMatch(p -> p.nullable() || p.unsigned()));
        assertTrue(kotlin.locals().stream().anyMatch(l -> l.name().startsWith("s")), "dup's stack slot remains");
        assertTrue(kotlin.blocks().stream().flatMap(b -> b.statements().stream())
                .anyMatch(s -> s instanceof Ir.Assign a && a.value() instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace));
        assertTrue(block("kn.SlotsKt", "bang(").params().getFirst().nullable());
        assertTrue(block("kn.SlotsKt", "cast(").params().getFirst().nullable());
    }

    @Test void unreadableOrMissingMetadataGivesNoFlagsAndDoesNotStopLifting() throws Exception {
        for (boolean missing : List.of(false, true)) {
            Map<String, byte[]> classes = new LinkedHashMap<>(built.classes());
            ClassNode node = new ClassNode();
            new ClassReader(classes.get("kn.SlotsKt")).accept(node, 0);
            if (missing) {
                node.visibleAnnotations.removeIf(a -> a.desc.equals("Lkotlin/Metadata;"));
            } else {
                var annotation = node.visibleAnnotations.stream().filter(a -> a.desc.equals("Lkotlin/Metadata;")).findFirst().orElseThrow();
                annotation.values = new ArrayList<>(List.of("mv", List.of(99, 0, 0), "k", 2));
            }
            ClassWriter writer = new ClassWriter(0);
            node.accept(writer);
            classes.put("kn.SlotsKt", writer.toByteArray());
            BlockForm.Lifted m = assertInstanceOf(BlockForm.Lifted.class, Lifter.liftBlocks(Compile.classPath("kotlinc", classes),
                    List.of(id("kn.SlotsKt", "helper(")), Ir.Compiler.kotlinc).getFirst());
            assertFalse(m.params().getFirst().nullable());
            assertFalse(m.ret().nullable());
        }
    }

    @Test void unsignedAliasesAndExtensionReceiversKeepExactDescriptorPositions() throws Exception {
        BlockForm.Lifted ext = block("kn.SlotsKt", "extensionUnsigned-");
        assertEquals(List.of("I", "J", "S"), ext.params().stream().map(p -> p.type().descriptor()).toList());
        assertEquals(List.of(true, false, true), ext.params().stream().map(Ir.Param::unsigned).toList());
        assertTrue(ext.ret().unsigned());
        BlockForm.Lifted alias = block("kn.SlotsKt", "aliasWord-");
        assertTrue(alias.params().getFirst().unsigned());
        assertTrue(alias.ret().unsigned());
        assertTrue(block("kn.SlotsKt", "returnWord(").ret().unsigned(), "a return alone does not mangle the name");
        BlockForm.Lifted signed = block("kn.SlotsKt", "signedBits-");
        assertTrue(signed.params().stream().allMatch(Ir.Param::unsigned));
        assertFalse(signed.ret().unsigned());
        BlockForm.Lifted withoutMetadata = assertInstanceOf(BlockForm.Lifted.class,
                Lifter.liftBlocks(built.classPath(), List.of(signed.id()), Ir.Compiler.javac).getFirst());
        assertEquals(withoutMetadata.blocks(), signed.blocks(), "icmp stays signed even on unsigned parameters");
    }

    @Test void allUnsignedFieldWidthsReachTheirOwnRecordsAndAccessorBoundaries() throws Exception {
        List<String> entries = new ArrayList<>();
        for (String name : List.of("getB-", "getS-", "getI-", "getJ-")) {
            entries.add(id("kn.WidthFields", name));
        }
        Ir.Document doc = Lifter.liftDocument(built.classPath(), entries, Ir.Compiler.kotlinc, true, KotlinFlagsTest::straight);
        assertEquals(List.of(), IrValidator.validate(IrWriter.write(doc)));
        var fields = doc.classNamed("kn.WidthFields").orElseThrow().fields();
        assertEquals(List.of("B", "S", "I", "J"), List.of("b", "s", "i", "j").stream()
                .map(name -> fields.stream().filter(f -> f.name().equals(name)).findFirst().orElseThrow().type()).toList());
        assertTrue(fields.stream().allMatch(Ir.FieldRecord::unsigned));
        for (Ir.Method method : doc.methods()) {
            Ir.Lifted getter = assertInstanceOf(Ir.Lifted.class, method);
            assertFalse(getter.params().getFirst().unsigned(), "dispatch receiver");
            assertTrue(getter.ret().unsigned(), getter.id());
        }
    }

    private static MetadataFacts facts(String owner) {
        ClassNode node = new ClassNode();
        new ClassReader(built.classes().get(owner)).accept(node, ClassReader.SKIP_CODE);
        return MetadataFacts.read(node, Ir.Compiler.kotlinc);
    }

    @Test void arraysBoxesAndUnmatchedSyntheticMembersSupplyNoUnsignedFact() throws Exception {
        var arrays = block("kn.SlotsKt", "unsignedArrays-");
        assertTrue(arrays.params().stream().noneMatch(Ir.Param::unsigned));
        String boxed = id("kn.SlotsKt", "boxed-");
        var parsed = MethodIds.parse(boxed).orElseThrow();
        assertFalse(facts("kn.SlotsKt").method(parsed.name(), parsed.descriptor()).orElseThrow()
                .parameters().getFirst().unsigned());
        assertInstanceOf(BlockForm.Refused.class, Lifter.liftBlocks(built.classPath(), List.of(boxed), Ir.Compiler.kotlinc).getFirst());
        var companion = facts("kn.CompanionBits");
        assertTrue(companion.field("bits", "I").isEmpty(), "the fact is declared in the companion, not this class");
        String bridge = id("kn.CompanionBits", "bridge-");
        var bridgeId = MethodIds.parse(bridge).orElseThrow();
        assertTrue(companion.method(bridgeId.name(), bridgeId.descriptor()).isEmpty());
        var primary = facts("kn.WidthFields");
        for (var constructor : Lifter.methods(built.classPath(), "kn.WidthFields").stream()
                .filter(m -> m.id().contains("#<init>")).toList()) {
            var member = MethodIds.parse(constructor.id()).orElseThrow();
            assertTrue(primary.method(member.name(), member.descriptor()).isEmpty(), constructor.id());
        }
        ClassNode file = new ClassNode();
        new ClassReader(built.classes().get("kn.SlotsKt")).accept(file, ClassReader.SKIP_CODE);
        var defaults = file.methods.stream().filter(m -> m.name.endsWith("$default")).toList();
        assertEquals(1, defaults.size());
        assertTrue(facts("kn.SlotsKt").method(defaults.getFirst().name, defaults.getFirst().desc).isEmpty());
    }
}
