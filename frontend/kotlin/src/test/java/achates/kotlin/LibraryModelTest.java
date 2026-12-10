package achates.kotlin;

import static org.junit.jupiter.api.Assertions.*;

import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import kotlin.Metadata;
import kotlin.metadata.Attributes;
import kotlin.metadata.KmClass;
import kotlin.metadata.KmClassifier;
import kotlin.metadata.KmPackage;
import kotlin.metadata.KmType;
import kotlin.metadata.KmVariance;
import kotlin.metadata.jvm.KotlinClassMetadata;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** KN1: use the pin's own Kotlin metadata, including nullability, rather than Java reflection's getter return types. */
@Tag("fast")
class LibraryModelTest {
    private record Rule(boolean nullable, String disposition) {}

    private static final Map<String, Rule> TABLE = new HashMap<>();
    static {
        record(false, "walk declarations", "KmClass.functions", "KmClass.properties", "KmClass.constructors", "KmPackage.functions", "KmPackage.properties");
        record(false, "parameter values in JVM order", "KmFunction.contextParameters", "KmFunction.valueParameters", "KmConstructor.valueParameters",
                "KmProperty.contextParameters");
        record(false, "value type", "KmFunction.returnType", "KmProperty.returnType", "KmValueParameter.type");
        record(true, "absent receiver supplies no value", "KmFunction.receiverParameterType", "KmProperty.receiverParameterType");
        record(true, "absent setter value uses the property's returnType", "KmProperty.setterParameter");
        record(false, "refuse non-empty member context-receiver list", "KmFunction.contextReceiverTypes", "KmProperty.contextReceiverTypes");
        record(false, "KN2 reads the classifier and arguments", "KmType.classifier", "KmType.arguments");
        record(true, "absent projection value/variance is a star; no comparison", "KmTypeProjection.type", "KmTypeProjection.variance");
        record(false, "not read: bounds add no declaration position", "KmClass.typeParameters", "KmFunction.typeParameters", "KmProperty.typeParameters");
        record(true, "not read: type already supplies the vararg array; absence adds nothing", "KmValueParameter.varargElementType");
        record(true, "not read: expanded type, no outer-instance position, lower flexible bound; absence adds nothing",
                "KmType.abbreviatedType", "KmType.outerType", "KmType.flexibleTypeUpperBound");
        record(false, "not read: the flexible upper bound is ignored", "KmFlexibleTypeUpperBound.type");
        record(false, "not read: getter attributes supply no value position", "KmProperty.getter");
        record(true, "not read: absent setter has no attributes to read", "KmProperty.setter");
        record(false, "not read for member values: hidden constructor parameters meet KN2's arity guard",
                "KmClass.contextReceiverTypes", "KmClass.supertypes");
        record(true, "not read: no unboxing rule, absent underlying type supplies nothing", "KmClass.inlineClassUnderlyingType");
        // Also inventory the other direct Km model properties: a newly added model type must not escape this census.
        record(false, "not read: annotations, aliases, enum entries and version requirements supply no declaration value",
                "KmClass.annotations", "KmClass.typeAliases", "KmClass.kmEnumEntries", "KmClass.versionRequirements", "KmPackage.typeAliases",
                "KmFunction.annotations", "KmFunction.extensionReceiverParameterAnnotations", "KmFunction.versionRequirements",
                "KmConstructor.annotations", "KmConstructor.versionRequirements", "KmProperty.annotations",
                "KmProperty.extensionReceiverParameterAnnotations", "KmProperty.backingFieldAnnotations", "KmProperty.delegateFieldAnnotations",
                "KmProperty.versionRequirements", "KmValueParameter.annotations");
        record(true, "not read: contract/default annotation value supplies no position; absence adds nothing",
                "KmFunction.contract", "KmValueParameter.annotationParameterDefaultValue");
    }

    private static void record(boolean nullable, String disposition, String... names) {
        for (String name : names) {
            assertNull(TABLE.put(name, new Rule(nullable, disposition)), name);
        }
    }

    private static KotlinClassMetadata metadata(String name) throws Exception {
        Metadata annotation = Class.forName("kotlin.metadata." + name).getAnnotation(Metadata.class);
        assertNotNull(annotation, name);
        return KotlinClassMetadata.readStrict(annotation);
    }

    private static String classifier(KmType type) {
        return type.getClassifier() instanceof KmClassifier.Class c ? c.getName() : "";
    }

    private static boolean model(KmType type) {
        if (classifier(type).startsWith("kotlin/metadata/Km")) { return true; }
        if (Set.of("kotlin/collections/List", "kotlin/collections/MutableList").contains(classifier(type)) && type.getArguments().size() == 1) {
            KmType element = type.getArguments().getFirst().getType();
            return element != null && classifier(element).startsWith("kotlin/metadata/Km");
        }
        return false;
    }

    @Test void everyModelPropertyHasADispositionAndEveryOptionalPropertyHasAnAbsenceMeaning() throws Exception {
        Set<String> seen = new HashSet<>();
        for (String name : List.of("KmClass", "KmPackage", "KmFunction", "KmConstructor", "KmProperty", "KmValueParameter", "KmType",
                "KmTypeProjection", "KmFlexibleTypeUpperBound")) {
            KmClass cls = assertInstanceOf(KotlinClassMetadata.Class.class, metadata(name)).getKmClass();
            for (var property : cls.getProperties()) {
                if (!model(property.getReturnType())) { continue; }
                String key = name + "." + property.getName();
                seen.add(key);
                Rule rule = TABLE.get(key);
                assertNotNull(rule, "missing model disposition for " + key);
                assertEquals(rule.nullable(), Attributes.isNullable(property.getReturnType()), key + ": optionality changed");
                assertFalse(rule.disposition().isBlank(), key + ": no meaning when absent");
            }
        }
        assertEquals(TABLE.keySet(), seen, "a table entry is no longer a model property");
    }

    @Test void allSevenRecordedSignaturesAreOptionalAndMappedOrRefused() throws Exception {
        KmPackage extensions = assertInstanceOf(KotlinClassMetadata.FileFacade.class, metadata("jvm.JvmExtensionsKt")).getKmPackage();
        Set<String> seen = new HashSet<>();
        for (var property : extensions.getProperties()) {
            String type = classifier(property.getReturnType());
            if (!Set.of("kotlin/metadata/jvm/JvmMethodSignature", "kotlin/metadata/jvm/JvmFieldSignature").contains(type)) { continue; }
            assertNotNull(property.getReceiverParameterType());
            seen.add(classifier(property.getReceiverParameterType()) + "." + property.getName());
            assertTrue(Attributes.isNullable(property.getReturnType()), "an absent signature names no member");
        }
        assertEquals(Set.of("kotlin/metadata/KmFunction.signature", "kotlin/metadata/KmConstructor.signature",
                "kotlin/metadata/KmProperty.fieldSignature", "kotlin/metadata/KmProperty.getterSignature", "kotlin/metadata/KmProperty.setterSignature",
                "kotlin/metadata/KmProperty.syntheticMethodForAnnotations", "kotlin/metadata/KmProperty.syntheticMethodForDelegate"), seen);
    }

    @Test void classifierKindsAndVariancesAreTheWholeLibraryModel() throws Exception {
        KmClass classifier = assertInstanceOf(KotlinClassMetadata.Class.class, metadata("KmClassifier")).getKmClass();
        assertEquals(Set.of("kotlin/metadata/KmClassifier.Class", "kotlin/metadata/KmClassifier.TypeParameter", "kotlin/metadata/KmClassifier.TypeAlias"),
                Set.copyOf(classifier.getSealedSubclasses()));
        KmClass variances = assertInstanceOf(KotlinClassMetadata.Class.class, metadata("KmVariance")).getKmClass();
        assertEquals(Set.of("INVARIANT", "IN", "OUT"), variances.getKmEnumEntries().stream().map(e -> e.getName()).collect(java.util.stream.Collectors.toSet()));
        assertEquals(Set.of(KmVariance.INVARIANT, KmVariance.IN, KmVariance.OUT), Set.of(KmVariance.values()));
    }
}
