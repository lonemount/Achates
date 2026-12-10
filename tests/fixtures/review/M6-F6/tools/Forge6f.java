import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import kotlin.Metadata;
import kotlin.metadata.KmDeclarationContainer;
import kotlin.metadata.KmFunction;
import kotlin.metadata.KmProperty;
import kotlin.metadata.jvm.JvmExtensionsKt;
import kotlin.metadata.jvm.JvmFieldSignature;
import kotlin.metadata.jvm.JvmMetadataUtil;
import kotlin.metadata.jvm.JvmMethodSignature;
import kotlin.metadata.jvm.KotlinClassMetadata;
import org.objectweb.asm.AnnotationVisitor;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.AnnotationNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldNode;
import org.objectweb.asm.tree.InsnList;
import org.objectweb.asm.tree.InsnNode;
import org.objectweb.asm.tree.MethodNode;

/**
 * M6-F6's forger (a helper, not a fixture): rewrites one kotlinc class file so that a member's JVM signature, as its kotlin.Metadata
 * records it and as the class file declares it, has a new descriptor (and name), and nothing else changes. The metadata is read in
 * strict mode and written back by the pinned kotlin-metadata-jvm; the member's code becomes a body that returns the default of its new
 * return type (no reader reads code). So a value keeps its Kotlin type while its descriptor position leaves the set of KN2's table.
 *
 * <p>Usage: Forge6f <in class> <out class> <edit>...; an edit is `fun <metadata name> <new JVM name> <new descriptor>` or
 * `field <property name> <new descriptor>`. Prints one line per edit: the old and the new signature.
 */
public final class Forge6f {
    public static void main(String[] args) throws Exception {
        ClassNode cn = new ClassNode();
        new ClassReader(Files.readAllBytes(Path.of(args[0]))).accept(cn, 0);
        AnnotationNode an = cn.visibleAnnotations.stream().filter(a -> a.desc.equals("Lkotlin/Metadata;")).findFirst().orElseThrow();
        KotlinClassMetadata km = KotlinClassMetadata.readStrict(metadata(an));
        KmDeclarationContainer dc = km instanceof KotlinClassMetadata.Class c ? c.getKmClass()
                : km instanceof KotlinClassMetadata.FileFacade f ? f.getKmPackage() : null;
        if (dc == null) throw new IllegalStateException("not a class or a file facade: " + args[0]);
        for (int i = 2; i < args.length; i++) {
            String[] e = args[i].split(" ");
            if (e[0].equals("fun")) {
                KmFunction fn = dc.getFunctions().stream().filter(f -> f.getName().equals(e[1])).findFirst().orElseThrow();
                JvmMethodSignature old = JvmExtensionsKt.getSignature(fn);
                MethodNode mn = cn.methods.stream().filter(m -> m.name.equals(old.getName()) && m.desc.equals(old.getDescriptor())).findFirst().orElseThrow();
                JvmExtensionsKt.setSignature(fn, new JvmMethodSignature(e[2], e[3]));
                mn.name = e[2];
                mn.desc = e[3];
                body(mn);
                System.out.println("forged fun " + old.getName() + old.getDescriptor() + " -> " + e[2] + e[3]);
            } else if (e[0].equals("field")) {
                KmProperty p = dc.getProperties().stream().filter(x -> x.getName().equals(e[1])).findFirst().orElseThrow();
                JvmFieldSignature old = JvmExtensionsKt.getFieldSignature(p);
                FieldNode fd = cn.fields.stream().filter(f -> f.name.equals(old.getName()) && f.desc.equals(old.getDescriptor())).findFirst().orElseThrow();
                JvmExtensionsKt.setFieldSignature(p, new JvmFieldSignature(old.getName(), e[2]));
                fd.desc = e[2];
                fd.signature = null;
                for (MethodNode m : cn.methods) {   // the code that reads or writes the field (the constructor) names its new descriptor
                    for (var insn : m.instructions) {
                        if (insn instanceof org.objectweb.asm.tree.FieldInsnNode fi && fi.owner.equals(cn.name) && fi.name.equals(old.getName())) {
                            fi.desc = e[2];
                        }
                    }
                }
                System.out.println("forged field " + old.getName() + ":" + old.getDescriptor() + " -> " + old.getName() + ":" + e[2]);
            } else {
                throw new IllegalArgumentException("an edit is `fun <name> <JVM name> <descriptor>` or `field <name> <descriptor>`: " + args[i]);
            }
        }
        Metadata out = km.write();
        an.values = values(out);
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        cn.accept(cw);
        Path to = Path.of(args[1]);
        Files.createDirectories(to.getParent());
        Files.write(to, cw.toByteArray());
    }

    static Metadata metadata(AnnotationNode an) {
        java.util.Map<String, Object> m = new java.util.HashMap<>();
        for (int i = 0; i < an.values.size(); i += 2) m.put((String) an.values.get(i), an.values.get(i + 1));
        int[] mv = m.get("mv") instanceof int[] ia ? ia : ((List<?>) m.get("mv")).stream().mapToInt(o -> (Integer) o).toArray();
        String[] d1 = m.get("d1") == null ? new String[0] : ((List<?>) m.get("d1")).toArray(String[]::new);
        String[] d2 = m.get("d2") == null ? new String[0] : ((List<?>) m.get("d2")).toArray(String[]::new);
        return JvmMetadataUtil.Metadata((Integer) m.getOrDefault("k", 1), mv, d1, d2, (String) m.getOrDefault("xs", ""),
                (String) m.getOrDefault("pn", ""), (Integer) m.getOrDefault("xi", 0));
    }

    static List<Object> values(Metadata md) {
        List<Object> v = new ArrayList<>();
        v.add("k"); v.add(md.k());
        v.add("mv"); v.add(java.util.Arrays.stream(md.mv()).boxed().toList());
        v.add("d1"); v.add(List.of(md.d1()));
        v.add("d2"); v.add(List.of(md.d2()));
        if (!md.xs().isEmpty()) { v.add("xs"); v.add(md.xs()); }
        if (!md.pn().isEmpty()) { v.add("pn"); v.add(md.pn()); }
        if (md.xi() != 0) { v.add("xi"); v.add(md.xi()); }
        return v;
    }

    /** A body that returns the default of the method's return type; its parameter annotations and locals go with the old descriptor. */
    static void body(MethodNode mn) {
        InsnList code = new InsnList();
        switch (Type.getReturnType(mn.desc).getSort()) {
            case Type.VOID -> code.add(new InsnNode(Opcodes.RETURN));
            case Type.LONG -> { code.add(new InsnNode(Opcodes.LCONST_0)); code.add(new InsnNode(Opcodes.LRETURN)); }
            case Type.OBJECT, Type.ARRAY -> { code.add(new InsnNode(Opcodes.ACONST_NULL)); code.add(new InsnNode(Opcodes.ARETURN)); }
            default -> { code.add(new InsnNode(Opcodes.ICONST_0)); code.add(new InsnNode(Opcodes.IRETURN)); }
        }
        mn.instructions = code;
        mn.tryCatchBlocks = new ArrayList<>();
        mn.localVariables = null;
        mn.visibleLocalVariableAnnotations = null;
        mn.invisibleLocalVariableAnnotations = null;
        mn.visibleParameterAnnotations = null;
        mn.invisibleParameterAnnotations = null;
        mn.visibleAnnotableParameterCount = 0;
        mn.invisibleAnnotableParameterCount = 0;
        mn.parameters = null;
        mn.signature = null;
    }
}
