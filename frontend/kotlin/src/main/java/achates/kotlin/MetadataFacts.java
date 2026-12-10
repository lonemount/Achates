package achates.kotlin;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import kotlin.Metadata;
import kotlin.metadata.Attributes;
import kotlin.metadata.KmClass;
import kotlin.metadata.KmClassifier;
import kotlin.metadata.KmDeclarationContainer;
import kotlin.metadata.KmFunction;
import kotlin.metadata.KmProperty;
import kotlin.metadata.KmType;
import kotlin.metadata.KmValueParameter;
import kotlin.metadata.KmVariance;
import kotlin.metadata.jvm.JvmExtensionsKt;
import kotlin.metadata.jvm.JvmFieldSignature;
import kotlin.metadata.jvm.JvmMetadataVersion;
import kotlin.metadata.jvm.JvmMethodSignature;
import kotlin.metadata.jvm.KotlinClassMetadata;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.AnnotationNode;
import org.objectweb.asm.tree.ClassNode;

/**
 * KN1/KN2 of {@code docs/ir-spec.md} 6a. Reads only the supplied analysed class, never a class path or platform class.
 * The caller supplies the compiler of its document (the lifter has one compiler for the whole document).
 * A missing fact is no evidence of non-nullness. This module changes no IR document or bytecode refusal.
 */
public final class MetadataFacts {
    /** Descriptor positions only. KN3's {@link #widen} is the sole metadata-to-flags function. */
    public record Flags(boolean nullable, boolean unsigned) {
        public static final Flags NONE = new Flags(false, false);
    }

    /** JVM parameters exclude the dispatch receiver; {@link #irParameter} includes the IR's leading receiver. */
    public record MethodFlags(boolean hasReceiver, List<Flags> parameters, Flags result) {
        public MethodFlags {
            parameters = List.copyOf(parameters);
        }

        public Flags irParameter(int index) {
            if (hasReceiver && index == 0) {
                return Flags.NONE;
            }
            return parameters.get(index - (hasReceiver ? 1 : 0));
        }
    }

    private record Signature(String name, String descriptor) {}
    /** A mention is kept even when ineligible: another declaration cannot win by being the only eligible mention. */
    private record Candidate(List<KmType> parameters, KmType result, boolean eligible) {
        Candidate {
            parameters = List.copyOf(parameters);
        }
    }

    private final String owner;
    private final Map<Signature, MethodFlags> methods;
    private final Map<Signature, Flags> fields;

    private MetadataFacts(String owner, Map<Signature, MethodFlags> methods, Map<Signature, Flags> fields) {
        this.owner = owner;
        this.methods = Map.copyOf(methods);
        this.fields = Map.copyOf(fields);
    }

    /** The internal name of the one class whose own metadata supplied these facts. */
    public String owner() { return owner; }

    public Optional<MethodFlags> method(String name, String descriptor) {
        return Optional.ofNullable(methods.get(new Signature(name, descriptor)));
    }

    /** Static fields have no class-record slot, so never supply flags. */
    public Optional<Flags> field(String name, String descriptor) {
        return Optional.ofNullable(fields.get(new Signature(name, descriptor)));
    }

    public static MetadataFacts read(ClassNode cls, Ir.Compiler compiler) {
        MetadataFacts empty = new MetadataFacts(cls.name, Map.of(), Map.of());
        if (compiler != Ir.Compiler.kotlinc || cls.visibleAnnotations == null) {
            return empty;
        }
        List<AnnotationNode> annotations = cls.visibleAnnotations.stream().filter(a -> a.desc.equals("Lkotlin/Metadata;")).toList();
        if (annotations.size() != 1) {
            return empty;
        }
        Metadata annotation = MetadataAnnotation.read(annotations.getFirst());
        if (annotation == null || (annotation.k() != 1 && annotation.k() != 2 && annotation.k() != 5)) {
            return empty;
        }
        KotlinClassMetadata metadata;
        try {
            metadata = KotlinClassMetadata.readStrict(annotation);
        } catch (IllegalArgumentException unreadable) {
            // KN1's closed form: the pin reports incompatible/corrupt metadata as IAE. VM errors propagate.
            return empty;
        }
        // The text's interval is 1.1.0 through 2.5.0. The library's compatibility check ignores the patch.
        if (metadata.getVersion().compareTo(new JvmMetadataVersion(1, 1, 0)) < 0
                || metadata.getVersion().compareTo(new JvmMetadataVersion(2, 5, 0)) > 0) {
            return empty;
        }
        KmDeclarationContainer declarations = switch (metadata) {
            case KotlinClassMetadata.Class c -> c.getKmClass();
            case KotlinClassMetadata.FileFacade f -> f.getKmPackage();
            case KotlinClassMetadata.MultiFileClassPart p -> p.getKmPackage();
            default -> null;
        };
        if (declarations == null) {
            return empty;
        }
        Map<Signature, List<Candidate>> methodCandidates = new HashMap<>();
        Map<Signature, List<Candidate>> fieldCandidates = new HashMap<>();
        collect(declarations, methodCandidates, fieldCandidates);
        Map<Signature, MethodFlags> methods = new HashMap<>();
        for (var method : cls.methods) {
            Signature signature = new Signature(method.name, method.desc);
            Candidate fact = unique(methodCandidates.get(signature));
            if (fact == null) { continue; }
            Type[] parameters = Type.getArgumentTypes(method.desc);
            Type result = Type.getReturnType(method.desc);
            if (!matches(fact, parameters, result)) { continue; }
            List<Flags> flags = new ArrayList<>();
            for (int i = 0; i < parameters.length; i++) {
                flags.add(widen(Flags.NONE, fact.parameters().get(i), parameters[i]));
            }
            methods.put(signature, new MethodFlags((method.access & Opcodes.ACC_STATIC) == 0, flags,
                    fact.result() == null ? Flags.NONE : widen(Flags.NONE, fact.result(), result)));
        }
        Map<Signature, Flags> fields = new HashMap<>();
        for (var field : cls.fields) {
            if ((field.access & Opcodes.ACC_STATIC) != 0) { continue; }
            Signature signature = new Signature(field.name, field.desc);
            Candidate fact = unique(fieldCandidates.get(signature));
            Type type = Type.getType(field.desc);
            if (fact != null && matchesType(fact.result(), type.getDescriptor())) {
                fields.put(signature, widen(Flags.NONE, fact.result(), type));
            }
        }
        return new MetadataFacts(cls.name, methods, fields);
    }

    @SuppressWarnings("deprecation") // The old context-receiver lists are inspected solely to refuse them (KN1).
    private static void collect(KmDeclarationContainer declarations, Map<Signature, List<Candidate>> methods,
            Map<Signature, List<Candidate>> fields) {
        for (KmFunction function : declarations.getFunctions()) {
            List<KmType> values = values(function.getContextParameters(), function.getReceiverParameterType());
            function.getValueParameters().forEach(p -> values.add(p.getType()));
            add(methods, JvmExtensionsKt.getSignature(function), new Candidate(values, function.getReturnType(),
                    function.getContextReceiverTypes().isEmpty()));
        }
        if (declarations instanceof KmClass cls) {
            for (var constructor : cls.getConstructors()) {
                add(methods, JvmExtensionsKt.getSignature(constructor),
                        new Candidate(constructor.getValueParameters().stream().map(KmValueParameter::getType).toList(), null, true));
            }
        }
        for (KmProperty property : declarations.getProperties()) {
            boolean eligible = property.getContextReceiverTypes().isEmpty();
            List<KmType> prefix = values(property.getContextParameters(), property.getReceiverParameterType());
            add(methods, JvmExtensionsKt.getGetterSignature(property), new Candidate(prefix, property.getReturnType(), eligible));
            List<KmType> setter = new ArrayList<>(prefix);
            setter.add(property.getSetterParameter() == null ? property.getReturnType() : property.getSetterParameter().getType());
            add(methods, JvmExtensionsKt.getSetterSignature(property), new Candidate(setter, null, eligible));
            JvmFieldSignature field = JvmExtensionsKt.getFieldSignature(property);
            if (field != null) {
                add(fields, new Signature(field.getName(), field.getDescriptor()),
                        new Candidate(List.of(), property.getReturnType(), eligible && !Attributes.isDelegated(property)));
            }
            Candidate noValues = new Candidate(List.of(), null, false);
            add(methods, JvmExtensionsKt.getSyntheticMethodForAnnotations(property), noValues);
            add(methods, JvmExtensionsKt.getSyntheticMethodForDelegate(property), noValues);
        }
    }

    private static List<KmType> values(List<KmValueParameter> contexts, KmType receiver) {
        List<KmType> out = new ArrayList<>();
        contexts.forEach(c -> out.add(c.getType()));
        if (receiver != null) { out.add(receiver); }
        return out;
    }

    private static void add(Map<Signature, List<Candidate>> facts, JvmMethodSignature signature, Candidate fact) {
        if (signature != null) { add(facts, new Signature(signature.getName(), signature.getDescriptor()), fact); }
    }

    private static void add(Map<Signature, List<Candidate>> facts, Signature signature, Candidate fact) {
        facts.computeIfAbsent(signature, ignored -> new ArrayList<>()).add(fact);
    }

    private static Candidate unique(List<Candidate> candidates) {
        return candidates != null && candidates.size() == 1 && candidates.getFirst().eligible() ? candidates.getFirst() : null;
    }

    private static boolean matches(Candidate fact, Type[] parameters, Type result) {
        if (parameters.length != fact.parameters().size()) { return false; }
        for (int i = 0; i < parameters.length; i++) {
            if (!matchesType(fact.parameters().get(i), parameters[i].getDescriptor())) { return false; }
        }
        return fact.result() == null || matchesType(fact.result(), result.getDescriptor());
    }

    private static final Map<String, String> ARRAYS = Map.of(
            "kotlin/BooleanArray", "[Z", "kotlin/ByteArray", "[B", "kotlin/ShortArray", "[S",
            "kotlin/CharArray", "[C", "kotlin/IntArray", "[I", "kotlin/LongArray", "[J");
    private static final Map<String, String> SCALARS = Map.of(
            "kotlin/Boolean", "Z", "kotlin/Byte", "B", "kotlin/Short", "S", "kotlin/Char", "C", "kotlin/Int", "I", "kotlin/Long", "J");
    private static final Map<String, String> BOXES = Map.of(
            "kotlin/Boolean", "Ljava/lang/Boolean;", "kotlin/Byte", "Ljava/lang/Byte;", "kotlin/Short", "Ljava/lang/Short;",
            "kotlin/Char", "Ljava/lang/Character;", "kotlin/Int", "Ljava/lang/Integer;", "kotlin/Long", "Ljava/lang/Long;");
    private static final Map<String, String> UNSIGNED = Map.of("kotlin/UByte", "B", "kotlin/UShort", "S", "kotlin/UInt", "I", "kotlin/ULong", "J");

    /** KN2's descriptor sets. Uncompared types succeed without claiming a JVM representation. */
    static boolean matchesType(KmType value, String descriptor) {
        String prefix = "";
        boolean element = false;
        while (true) {
            if (value.getClassifier() instanceof KmClassifier.TypeAlias) { return false; }
            if (!(value.getClassifier() instanceof KmClassifier.Class cls)) { return true; }
            String name = cls.getName();
            if (ARRAYS.containsKey(name)) { return descriptor.equals(prefix + ARRAYS.get(name)); }
            if (name.equals("kotlin/Array")) {
                if (value.getArguments().size() != 1) { return true; }
                var projection = value.getArguments().getFirst();
                if (projection.getType() == null || (projection.getVariance() != KmVariance.INVARIANT && projection.getVariance() != KmVariance.OUT)) {
                    return true;
                }
                value = projection.getType();
                prefix += "[";
                element = true;
                continue;
            }
            Set<String> forms;
            if (SCALARS.containsKey(name)) {
                forms = element ? Set.of(BOXES.get(name)) : Set.of(SCALARS.get(name), BOXES.get(name));
            } else if (UNSIGNED.containsKey(name)) {
                forms = element ? Set.of("L" + name + ";") : Set.of(UNSIGNED.get(name), "L" + name + ";");
            } else if (!element && name.equals("kotlin/Unit")) {
                forms = Set.of("V", "Lkotlin/Unit;");
            } else {
                return true;
            }
            String arrayPrefix = prefix;
            return forms.stream().anyMatch(form -> descriptor.equals(arrayPrefix + form));
        }
    }

    /** KN3: one function, descriptor-decided, only widening existing flags. */
    static Flags widen(Flags previous, KmType value, Type descriptor) {
        boolean reference = descriptor.getSort() == Type.ARRAY || descriptor.getSort() == Type.OBJECT;
        boolean unsigned = value.getClassifier() instanceof KmClassifier.Class cls
                && descriptor.getDescriptor().equals(UNSIGNED.get(cls.getName()));
        return new Flags(previous.nullable() || (Attributes.isNullable(value) && reference), previous.unsigned() || unsigned);
    }
}
