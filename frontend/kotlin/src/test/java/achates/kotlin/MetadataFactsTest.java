package achates.kotlin;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.List;
import kotlin.Metadata;
import kotlin.metadata.Attributes;
import kotlin.metadata.KmClassifier;
import kotlin.metadata.KmConstructor;
import kotlin.metadata.KmFunction;
import kotlin.metadata.KmPackage;
import kotlin.metadata.KmProperty;
import kotlin.metadata.KmType;
import kotlin.metadata.KmTypeProjection;
import kotlin.metadata.KmValueParameter;
import kotlin.metadata.KmVariance;
import kotlin.metadata.jvm.JvmExtensionsKt;
import kotlin.metadata.jvm.JvmFieldSignature;
import kotlin.metadata.jvm.JvmMetadataVersion;
import kotlin.metadata.jvm.JvmMethodSignature;
import kotlin.metadata.jvm.KotlinClassMetadata;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.AnnotationNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldNode;
import org.objectweb.asm.tree.MethodNode;

@Tag("fast")
class MetadataFactsTest {
    static KmType type(String name, boolean nullable) {
        KmType t = new KmType();
        t.setClassifier(new KmClassifier.Class(name));
        Attributes.setNullable(t, nullable);
        return t;
    }

    static KmFunction function(String name, String descriptor, KmType result, KmType... parameters) {
        KmFunction f = new KmFunction(name);
        f.setReturnType(result);
        for (int i = 0; i < parameters.length; i++) {
            KmValueParameter p = new KmValueParameter("p" + i);
            p.setType(parameters[i]);
            f.getValueParameters().add(p);
        }
        JvmExtensionsKt.setSignature(f, new JvmMethodSignature(name, descriptor));
        return f;
    }

    static KmType array(KmVariance variance, KmType element) {
        KmType a = type("kotlin/Array", true);
        a.getArguments().add(new KmTypeProjection(variance, element));
        return a;
    }

    static ClassNode file(KmFunction... functions) {
        KmPackage p = new KmPackage();
        p.getFunctions().addAll(List.of(functions));
        Metadata metadata = new KotlinClassMetadata.FileFacade(p, new JvmMetadataVersion(2, 4, 0), 0).write();
        ClassNode cls = node(metadata);
        for (KmFunction f : functions) {
            JvmMethodSignature sig = JvmExtensionsKt.getSignature(f);
            if (sig != null && cls.methods.stream().noneMatch(m -> m.name.equals(sig.getName()) && m.desc.equals(sig.getDescriptor()))) {
                cls.methods.add(new MethodNode(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, sig.getName(), sig.getDescriptor(), null, null));
            }
        }
        return cls;
    }

    static ClassNode node(Metadata metadata) {
        // Round-trip through ASM, so annotation arrays have ClassReader's actual representation.
        ClassWriter writer = new ClassWriter(0);
        writer.visit(Opcodes.V21, Opcodes.ACC_PUBLIC, "p/C", null, "java/lang/Object", null);
        var a = writer.visitAnnotation("Lkotlin/Metadata;", true);
        a.visit("k", metadata.k()); a.visit("mv", metadata.mv());
        var d1 = a.visitArray("d1"); for (String s : metadata.d1()) { d1.visit(null, s); } d1.visitEnd();
        var d2 = a.visitArray("d2"); for (String s : metadata.d2()) { d2.visit(null, s); } d2.visitEnd();
        a.visit("xs", metadata.xs()); a.visit("pn", metadata.pn()); a.visit("xi", metadata.xi()); a.visitEnd();
        writer.visitEnd();
        ClassNode node = new ClassNode();
        new ClassReader(writer.toByteArray()).accept(node, ClassReader.SKIP_CODE);
        return node;
    }

    static MetadataFacts read(ClassNode cls) { return MetadataFacts.read(cls, Ir.Compiler.kotlinc); }
    static MetadataFacts.MethodFlags flags(ClassNode cls, String name, String descriptor) { return read(cls).method(name, descriptor).orElseThrow(); }
    static void annotationValue(ClassNode cls, String key, Object value) {
        AnnotationNode a = cls.visibleAnnotations.getFirst();
        a.values.set(a.values.indexOf(key) + 1, value);
    }

    @Test void signatureArityAndEveryTypePositionGuardTheWholeMember() {
        ClassNode cls = file(function("f", "([IJ)[I", type("kotlin/IntArray", true), type("kotlin/IntArray", true), type("kotlin/ULong", false)));
        var f = flags(cls, "f", "([IJ)[I");
        assertEquals(List.of(new MetadataFacts.Flags(true, false), new MetadataFacts.Flags(false, true)), f.parameters());
        assertEquals(new MetadataFacts.Flags(true, false), f.result());
        assertTrue(read(cls).method("other", "([IJ)[I").isEmpty());
        for (String descriptor : List.of("([I)[I", "([IJI)[I", "([II)[I", "([JJ)[I", "([IJ)[J")) {
            ClassNode forged = file(function("f", "([IJ)[I", type("kotlin/IntArray", true), type("kotlin/IntArray", true), type("kotlin/ULong", false)));
            forged.methods.getFirst().desc = descriptor;
            // Change the recorded signature too: this isolates the arity/type guards from the name guard.
            KmFunction changed = function("f", descriptor, type("kotlin/IntArray", true), type("kotlin/IntArray", true), type("kotlin/ULong", false));
            assertTrue(read(file(changed)).method("f", descriptor).isEmpty(), descriptor);
            assertTrue(read(forged).method("f", descriptor).isEmpty(), "unmatched signature " + descriptor);
        }
    }

    @Test void duplicateMentionsAreRefusedEvenWhenOnlyOneWouldPassTheOtherGuards() {
        KmFunction one = function("f", "([I)I", type("kotlin/Int", false), type("kotlin/IntArray", true));
        KmFunction wrongArity = function("f", "([I)I", type("kotlin/Int", false));
        assertTrue(read(file(one, wrongArity)).method("f", "([I)I").isEmpty());
        assertTrue(read(file(wrongArity, one)).method("f", "([I)I").isEmpty());
        assertTrue(read(file(one, one)).method("f", "([I)I").isEmpty());
    }

    @Test void annotationFailuresKindsAndCompilersGiveNoFacts() {
        KmFunction f = function("f", "([I)I", type("kotlin/Int", false), type("kotlin/IntArray", true));
        ClassNode cls = file(f);
        for (Ir.Compiler compiler : Ir.Compiler.values()) {
            assertEquals(compiler == Ir.Compiler.kotlinc, MetadataFacts.read(cls, compiler).method("f", "([I)I").isPresent());
        }
        for (int[] version : List.of(new int[0], new int[]{0, 0, 0}, new int[]{1, 0, 0}, new int[]{2, 6, 0}, new int[]{2, 5, 1})) {
            ClassNode forged = file(f); annotationValue(forged, "mv", version);
            assertTrue(read(forged).method("f", "([I)I").isEmpty());
        }
        for (int[] version : List.of(new int[]{1, 1, 0}, new int[]{2, 5, 0})) {
            ClassNode forged = file(f); annotationValue(forged, "mv", version);
            assertTrue(read(forged).method("f", "([I)I").isPresent());
        }
        for (int kind : List.of(0, 3, 4, 6)) {
            ClassNode forged = file(f); annotationValue(forged, "k", kind);
            assertTrue(read(forged).method("f", "([I)I").isEmpty());
        }
        for (Object data : List.of(List.of(), List.of(1), List.of("corrupt protobuf"))) {
            ClassNode forged = file(f); annotationValue(forged, "d1", data);
            assertTrue(read(forged).method("f", "([I)I").isEmpty());
        }
        cls.invisibleAnnotations = cls.visibleAnnotations; cls.visibleAnnotations = null;
        assertTrue(read(cls).method("f", "([I)I").isEmpty());
        cls.visibleAnnotations = new ArrayList<>(cls.invisibleAnnotations); cls.visibleAnnotations.add(cls.visibleAnnotations.getFirst());
        assertTrue(read(cls).method("f", "([I)I").isEmpty());
        cls.visibleAnnotations = List.of();
        assertTrue(read(cls).method("f", "([I)I").isEmpty());
    }

    @Test void syntheticFlagsDecideNothingAndTheDispatchReceiverGetsNoFact() {
        ClassNode cls = file(function("mangled-abc", "([I)[I", type("kotlin/IntArray", true), type("kotlin/IntArray", true)));
        cls.methods.getFirst().access = Opcodes.ACC_PUBLIC | Opcodes.ACC_SYNTHETIC;
        var f = flags(cls, "mangled-abc", "([I)[I");
        assertTrue(f.hasReceiver());
        assertEquals(MetadataFacts.Flags.NONE, f.irParameter(0));
        assertEquals(new MetadataFacts.Flags(true, false), f.irParameter(1));
        cls.methods.add(new MethodNode(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC | Opcodes.ACC_SYNTHETIC, "mangled-abc$default", "([II)[I", null, null));
        assertTrue(read(cls).method("mangled-abc$default", "([II)[I").isEmpty());
    }

    @Test void nullableAndUnsignedArePlacedByDescriptorAndWidenOnly() {
        for (String name : List.of("UByte", "UShort", "UInt", "ULong")) {
            String primitive = switch (name) { case "UByte" -> "B"; case "UShort" -> "S"; case "UInt" -> "I"; default -> "J"; };
            KmType t = type("kotlin/" + name, true);
            assertEquals(new MetadataFacts.Flags(false, true), MetadataFacts.widen(MetadataFacts.Flags.NONE, t, Type.getType(primitive)));
            assertEquals(new MetadataFacts.Flags(true, false), MetadataFacts.widen(MetadataFacts.Flags.NONE, t, Type.getType("Lkotlin/" + name + ";")));
            for (String mismatch : List.of("Z", "B", "S", "C", "I", "J", "[" + primitive)) {
                if (!mismatch.equals(primitive)) {
                    assertFalse(MetadataFacts.widen(MetadataFacts.Flags.NONE, t, Type.getType(mismatch)).unsigned(), name + ": " + mismatch);
                }
            }
        }
        KmType parameter = type("kotlin/UInt", true); parameter.setClassifier(new KmClassifier.TypeParameter(0));
        assertEquals(MetadataFacts.Flags.NONE, MetadataFacts.widen(MetadataFacts.Flags.NONE, parameter, Type.INT_TYPE));
        KmType notNullable = type("p/ValueClass", false);
        for (boolean n : List.of(false, true)) {
            for (boolean u : List.of(false, true)) {
                var previous = new MetadataFacts.Flags(n, u);
                assertEquals(previous, MetadataFacts.widen(previous, notNullable, Type.getType("[I")));
            }
        }
        assertEquals(new MetadataFacts.Flags(true, false), MetadataFacts.widen(MetadataFacts.Flags.NONE, type("p/ValueClass", true), Type.getType("[I")));
    }

    @Test void boxedArrayElementsUseReferenceFormsAndUncomparedTypesClaimNoForm() {
        KmType ints = array(KmVariance.INVARIANT, type("kotlin/Int", false));
        assertTrue(MetadataFacts.matchesType(ints, "[Ljava/lang/Integer;"));
        assertFalse(MetadataFacts.matchesType(ints, "[I"));
        assertTrue(MetadataFacts.matchesType(array(KmVariance.OUT, ints), "[[Ljava/lang/Integer;"));
        assertFalse(MetadataFacts.matchesType(array(KmVariance.OUT, ints), "[[I"));
        assertTrue(MetadataFacts.matchesType(array(KmVariance.OUT, type("kotlin/IntArray", false)), "[[I"));
        assertTrue(MetadataFacts.matchesType(array(KmVariance.OUT, type("kotlin/UInt", false)), "[Lkotlin/UInt;"));
        assertFalse(MetadataFacts.matchesType(array(KmVariance.OUT, type("kotlin/UInt", false)), "[I"));
        for (KmType t : List.of(type("p/ValueClass", true), type("kotlin/String", true), type("kotlin/UIntArray", true),
                array(KmVariance.IN, type("kotlin/Int", false)), array(null, null), array(KmVariance.OUT, type("kotlin/Unit", false)))) {
            assertTrue(MetadataFacts.matchesType(t, "I"));
        }
        KmType alias = type("p/Alias", true); alias.setClassifier(new KmClassifier.TypeAlias("p/Alias"));
        assertFalse(MetadataFacts.matchesType(alias, "[I"));
        assertFalse(MetadataFacts.matchesType(array(KmVariance.OUT, alias), "[[I"));
    }

    @Test void defaultSetterAndDelegatedAndSyntheticMembersHaveTheirOwnDispositions() {
        KmProperty property = new KmProperty("v");
        property.setReturnType(type("kotlin/IntArray", true));
        Attributes.setVar(property, true);
        JvmExtensionsKt.setFieldSignature(property, new JvmFieldSignature("v", "[I"));
        JvmExtensionsKt.setGetterSignature(property, new JvmMethodSignature("getV", "()[I"));
        JvmExtensionsKt.setSetterSignature(property, new JvmMethodSignature("setV", "([I)V"));
        JvmExtensionsKt.setSyntheticMethodForAnnotations(property, new JvmMethodSignature("annotations", "()[I"));
        JvmExtensionsKt.setSyntheticMethodForDelegate(property, new JvmMethodSignature("delegate", "()[I"));
        KmPackage declarations = new KmPackage(); declarations.getProperties().add(property);
        ClassNode cls = node(new KotlinClassMetadata.FileFacade(declarations, new JvmMetadataVersion(2, 4, 0), 0).write());
        for (String name : List.of("getV", "annotations", "delegate")) { cls.methods.add(new MethodNode(0, name, "()[I", null, null)); }
        cls.methods.add(new MethodNode(0, "setV", "([I)V", null, null));
        cls.fields.add(new FieldNode(0, "v", "[I", null, null));
        assertTrue(flags(cls, "getV", "()[I").result().nullable());
        assertTrue(flags(cls, "setV", "([I)V").parameters().getFirst().nullable());
        assertTrue(read(cls).field("v", "[I").orElseThrow().nullable());
        assertTrue(read(cls).method("annotations", "()[I").isEmpty());
        assertTrue(read(cls).method("delegate", "()[I").isEmpty());
        cls.fields.getFirst().access = Opcodes.ACC_STATIC;
        assertTrue(read(cls).field("v", "[I").isEmpty());
        Attributes.setDelegated(property, true);
        ClassNode delegated = node(new KotlinClassMetadata.FileFacade(declarations, new JvmMetadataVersion(2, 4, 0), 0).write());
        delegated.fields.add(new FieldNode(0, "v", "[I", null, null));
        assertTrue(read(delegated).field("v", "[I").isEmpty());
    }
}
