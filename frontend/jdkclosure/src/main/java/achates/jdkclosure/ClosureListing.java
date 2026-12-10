package achates.jdkclosure;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.ArrayDeque;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.FieldInsnNode;
import org.objectweb.asm.tree.IntInsnNode;
import org.objectweb.asm.tree.LdcInsnNode;
import org.objectweb.asm.tree.MethodInsnNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.TypeInsnNode;
import org.objectweb.asm.util.Printer;

/** Redesigned E3: a closed grammar over invokestatic closures, with no initialization code edges. */
public final class ClosureListing {
    private static final MethodId ARRAYCOPY = new MethodId("java/lang/System", "arraycopy",
            "(Ljava/lang/Object;ILjava/lang/Object;II)V");
    private final JdkImage image;
    private final Map<MethodId, Scan> scans = new HashMap<>();
    private boolean rendered;

    private record Scan(String verdict, Set<MethodId> calls, Set<String> clones) {}

    public ClosureListing(JdkImage image) { this.image = image; }

    /** Sorted, one fact per line. Row numbers refer to the sorted, exact root table. */
    public byte[] render(List<MethodId> requestedRoots) throws IOException {
        if (rendered) throw new IllegalStateException("use a fresh listing per render");
        // F3 (round 4): the render happens only in a JVM whose input arguments are the allowed ones (the person's rule). The links of the
        // jar's classes run in a child JVM of the program's run's form (F4, round 5), which this render ends when it is done.
        RendererArguments.require();
        rendered = true;
        byte[] listing;
        try {
            listing = renderRoots(requestedRoots);
        } catch (IOException | RuntimeException | Error stop) {
            try { image.endLinks(); } catch (IOException | RuntimeException secondary) { stop.addSuppressed(secondary); }
            throw stop;
        }
        // A child that ended abnormally stops the render too, though every outcome it reported was in.
        image.endLinks();
        return listing;
    }

    private byte[] renderRoots(List<MethodId> requestedRoots) throws IOException {
        List<MethodId> roots = requestedRoots.stream().distinct().sorted().toList();
        if (roots.isEmpty() || roots.size() > 63) throw new IllegalArgumentException("need 1..63 distinct roots");
        TreeSet<String> facts = new TreeSet<>();
        facts.add("format achates-jdk-closure/3");
        facts.add("jdk " + System.getProperty("java.runtime.version"));
        facts.add("vendor " + System.getProperty("java.vendor"));
        facts.add("image-sha256 " + image.hash());
        if (image.kotlin() != null) facts.addAll(image.kotlin().facts);
        for (int i = 0; i < roots.size(); i++) {
            String row = String.format(Locale.ROOT, "%02d", i);
            MethodId root = roots.get(i);
            MethodNode method = image.method(root);
            if ((method.access & Opcodes.ACC_STATIC) == 0) throw new IOException("root is not static: " + root);
            facts.add("root " + row + " " + root + " class-flags=" + flags(image.header(root.owner()).access())
                    + " method-flags=" + flags(method.access));
            Set<MethodId> closure = new TreeSet<>();
            Set<String> initializes = new TreeSet<>();
            ArrayDeque<MethodId> pending = new ArrayDeque<>(List.of(root));
            boolean admitted = true;
            while (!pending.isEmpty()) {
                MethodId id = pending.removeFirst();
                if (!closure.add(id)) continue;
                image.linkJarClass(id.owner());
                Scan scan = scans.get(id);
                if (scan == null) {
                    scan = scan(id);
                    scans.put(id, scan);
                }
                facts.add("method " + row + " " + id + " " + scan.verdict());
                admitted &= !scan.verdict().startsWith("outside-G");
                for (String clone : scan.clones()) facts.add("clone " + row + " " + id + " " + clone);
                // Every resolvable static edge is followed, including ones after the first outside-G instruction.
                pending.addAll(scan.calls());
                initializationClasses(id.owner(), initializes);
            }
            for (String owner : initializes) {
                facts.add("initialize " + row + " " + owner);
                if (image.kotlin() != null && ModelRoots.kotlin().contains(root)) initializerFacts(row, owner, facts);
            }
            if (image.kotlin() != null && ModelRoots.kotlin().contains(root)) {
                // These are review facts, not G edges. Include companions initialized by <clinit>'s code.
                KotlinReach reach = new KotlinReach(image);
                reach.render(List.of(root));
                for (String owner : reach.initializedClasses()) initializerFacts(row, owner, facts);
            }
            facts.add("verdict " + row + " " + (admitted ? "admitted" : "blocked"));
        }
        if (image.kotlin() != null) facts.addAll(new KotlinReach(image).render(ModelRoots.reach(image)));
        return (String.join("\n", facts) + "\n").getBytes(StandardCharsets.UTF_8);
    }

    private void initializerFacts(String row, String owner, Set<String> facts) throws IOException {
        int strings = 0, classes = 0, indy = 0;
        boolean present = image.header(owner).methods().containsKey("<clinit>()V");
        if (present) for (AbstractInsnNode insn : image.method(new MethodId(owner, "<clinit>", "()V")).instructions) {
            if (insn instanceof LdcInsnNode ldc) {
                if (ldc.cst instanceof String) strings++;
                if (ldc.cst instanceof org.objectweb.asm.Type type && type.getSort() != org.objectweb.asm.Type.METHOD) classes++;
                if (ldc.cst instanceof org.objectweb.asm.ConstantDynamic) indy++;
            }
            if (insn.getOpcode() == Opcodes.INVOKEDYNAMIC) indy++;
        }
        facts.add("kotlin-initializer " + row + " " + owner + " present=" + present
                + " ldc-string=" + strings + " ldc-class=" + classes + " invokedynamic=" + indy);
    }

    private static String flags(int value) { return String.format(Locale.ROOT, "0x%04x", value); }

    private Scan scan(MethodId id) throws IOException {
        MethodNode method = image.method(id);
        String outside = null;
        if ((method.access & Opcodes.ACC_NATIVE) != 0) {
            return new Scan(id.equals(ARRAYCOPY) ? "System.arraycopy" : "outside-G native", Set.of(), Set.of());
        }
        if ((method.access & Opcodes.ACC_ABSTRACT) != 0 || method.instructions.size() == 0) outside = "no-code";
        else if ((method.access & Opcodes.ACC_SYNCHRONIZED) != 0) outside = "synchronized";
        else if (!method.tryCatchBlocks.isEmpty()) outside = "exception-handler";
        TreeSet<MethodId> calls = new TreeSet<>();
        TreeSet<String> clones = new TreeSet<>();
        int index = 0;
        for (AbstractInsnNode instruction : method.instructions) {
            int op = instruction.getOpcode();
            if (op < 0) continue; // labels, frames and line numbers are not instructions
            index++;
            String reason = outsideG(instruction);
            if (reason == null && instruction instanceof MethodInsnNode call) {
                if (op == Opcodes.INVOKESTATIC) {
                    MethodId target = resolveStatic(id.owner(), call);
                    if ((image.method(target).access & Opcodes.ACC_STATIC) == 0) reason = "invokestatic non-static " + target;
                    else calls.add(target);
                } else {
                    clones.add("instruction=" + index + " " + call.owner + "#" + call.name + call.desc);
                }
            }
            if (outside == null && reason != null) outside = "instruction=" + index + " " + reason;
        }
        return new Scan(outside == null ? "in-G" : "outside-G " + outside, calls, clones);
    }

    // ASM normalizes short/wide locals, goto_w and the three ldc forms. Integer/Long wrappers identify
    // CONSTANT_Integer/CONSTANT_Long; a ConstantDynamic with descriptor I or J is never a numeric literal.
    private static String outsideG(AbstractInsnNode instruction) {
        return switch (instruction.getOpcode()) {
            case Opcodes.ICONST_M1, Opcodes.ICONST_0, Opcodes.ICONST_1, Opcodes.ICONST_2, Opcodes.ICONST_3,
                    Opcodes.ICONST_4, Opcodes.ICONST_5, Opcodes.LCONST_0, Opcodes.LCONST_1,
                    Opcodes.BIPUSH, Opcodes.SIPUSH, Opcodes.ACONST_NULL,
                    Opcodes.ILOAD, Opcodes.LLOAD, Opcodes.ALOAD, Opcodes.ISTORE, Opcodes.LSTORE, Opcodes.ASTORE, Opcodes.IINC,
                    Opcodes.POP, Opcodes.POP2, Opcodes.DUP, Opcodes.DUP_X1, Opcodes.DUP_X2, Opcodes.DUP2,
                    Opcodes.DUP2_X1, Opcodes.DUP2_X2, Opcodes.SWAP,
                    Opcodes.IADD, Opcodes.LADD, Opcodes.ISUB, Opcodes.LSUB, Opcodes.IMUL, Opcodes.LMUL,
                    Opcodes.IDIV, Opcodes.LDIV, Opcodes.IREM, Opcodes.LREM, Opcodes.INEG, Opcodes.LNEG,
                    Opcodes.ISHL, Opcodes.LSHL, Opcodes.ISHR, Opcodes.LSHR, Opcodes.IUSHR, Opcodes.LUSHR,
                    Opcodes.IAND, Opcodes.LAND, Opcodes.IOR, Opcodes.LOR, Opcodes.IXOR, Opcodes.LXOR,
                    Opcodes.LCMP, Opcodes.I2L, Opcodes.L2I, Opcodes.I2B, Opcodes.I2C, Opcodes.I2S,
                    Opcodes.IFEQ, Opcodes.IFNE, Opcodes.IFLT, Opcodes.IFGE, Opcodes.IFGT, Opcodes.IFLE,
                    Opcodes.IF_ICMPEQ, Opcodes.IF_ICMPNE, Opcodes.IF_ICMPLT, Opcodes.IF_ICMPGE,
                    Opcodes.IF_ICMPGT, Opcodes.IF_ICMPLE, Opcodes.IFNULL, Opcodes.IFNONNULL, Opcodes.GOTO,
                    Opcodes.TABLESWITCH, Opcodes.LOOKUPSWITCH,
                    Opcodes.IALOAD, Opcodes.LALOAD, Opcodes.BALOAD, Opcodes.CALOAD, Opcodes.SALOAD,
                    Opcodes.IASTORE, Opcodes.LASTORE, Opcodes.BASTORE, Opcodes.CASTORE, Opcodes.SASTORE,
                    Opcodes.ARRAYLENGTH, Opcodes.IRETURN, Opcodes.LRETURN, Opcodes.ARETURN, Opcodes.RETURN -> null;
            case Opcodes.LDC -> {
                Object value = ((LdcInsnNode) instruction).cst;
                yield value instanceof Integer || value instanceof Long ? null : "ldc " + value.getClass().getSimpleName();
            }
            case Opcodes.NEWARRAY -> {
                int type = ((IntInsnNode) instruction).operand;
                yield switch (type) {
                    case Opcodes.T_BOOLEAN, Opcodes.T_BYTE, Opcodes.T_SHORT, Opcodes.T_CHAR, Opcodes.T_INT, Opcodes.T_LONG -> null;
                    default -> "newarray type=" + type;
                };
            }
            case Opcodes.CHECKCAST -> primitiveArray(((TypeInsnNode) instruction).desc) ? null : describe(instruction);
            case Opcodes.INVOKESTATIC -> ((MethodInsnNode) instruction).itf ? "invokestatic InterfaceMethodref" : null;
            case Opcodes.INVOKEVIRTUAL -> {
                MethodInsnNode call = (MethodInsnNode) instruction;
                yield !call.itf && primitiveArray(call.owner) && call.name.equals("clone")
                        && call.desc.equals("()Ljava/lang/Object;") ? null : describe(instruction);
            }
            default -> describe(instruction);
        };
    }

    private static boolean primitiveArray(String type) { return type.matches("\\[+[ZBCSIJ]"); }

    private static String describe(AbstractInsnNode instruction) {
        String opcode = Printer.OPCODES[instruction.getOpcode()].toLowerCase(Locale.ROOT);
        if (instruction instanceof MethodInsnNode call) return opcode + " " + call.owner + "#" + call.name + call.desc;
        if (instruction instanceof FieldInsnNode field) return opcode + " " + field.owner + "." + field.name + ":" + field.desc;
        if (instruction instanceof TypeInsnNode type) return opcode + " " + type.desc;
        return opcode;
    }

    private MethodId resolveStatic(String callerName, MethodInsnNode call) throws IOException {
        JdkImage.Header caller = image.header(callerName);
        JdkImage.Header symbolic = image.header(call.owner);
        if (JdkImage.isInterface(symbolic)) throw new IOException("Methodref names interface: " + call.owner);
        image.linkJarClass(call.owner);
        if (!classAccessible(symbolic, caller)) throw new IOException("class inaccessible: " + callerName + " -> " + call.owner);
        Set<String> visited = new HashSet<>();
        for (JdkImage.Header owner = symbolic; ; owner = image.header(owner.parent())) {
            if (!visited.add(owner.name())) throw new IOException("cyclic superclass chain: " + call.owner);
            Integer access = owner.methods().get(call.name + call.desc);
            if (access != null) {
                MethodId target = new MethodId(owner.name(), call.name, call.desc);
                if (!memberAccessible(owner, access, caller)) throw new IOException("method inaccessible: " + callerName + " -> " + target);
                return target;
            }
            if (owner.parent() == null) break;
        }
        // Static interface methods are not inherited; a maximally-specific interface method cannot be a static target.
        throw new IOException("cannot resolve invokestatic: " + call.owner + "#" + call.name + call.desc);
    }

    private boolean classAccessible(JdkImage.Header target, JdkImage.Header caller) throws IOException {
        if (samePackage(target, caller)) return true;
        if ((target.access() & Opcodes.ACC_PUBLIC) == 0) return false;
        if (target.module().equals(caller.module())) return true;
        // The program's boot layer (F2), never this JVM's own: a module outside it is no module the program's classes can reach.
        ProgramBootLayer layer = ProgramBootLayer.get();
        String pkg = packageName(target.name()).replace('/', '.');
        if (caller.module().equals("kotlin-stdlib")) return layer.hasModule(target.module()) && layer.isExported(target.module(), pkg);
        // Unresolved cross-module access cannot silently pass. E1 and all its closures are java.base.
        return layer.hasModule(caller.module()) && layer.hasModule(target.module()) && layer.canRead(caller.module(), target.module())
                && layer.isExported(target.module(), pkg, caller.module());
    }

    private boolean memberAccessible(JdkImage.Header owner, int access, JdkImage.Header caller) throws IOException {
        if ((access & Opcodes.ACC_PUBLIC) != 0) return true;
        if ((access & Opcodes.ACC_PRIVATE) != 0) return nestHost(owner).equals(nestHost(caller));
        if (samePackage(owner, caller)) return true;
        if ((access & Opcodes.ACC_PROTECTED) == 0) return false;
        Set<String> seen = new HashSet<>();
        for (String parent = caller.parent(); parent != null; parent = image.header(parent).parent()) {
            if (!seen.add(parent)) throw new IOException("cyclic superclass chain: " + caller.name());
            if (parent.equals(owner.name())) return true;
        }
        return false;
    }

    private String nestHost(JdkImage.Header member) throws IOException {
        if (member.nestHost() == null) return member.name();
        JdkImage.Header host = image.header(member.nestHost());
        // Private access relies on the JVM being able to resolve this host, too.
        image.linkJarClass(host.name());
        if (host.nestHost() != null || !samePackage(host, member) || !host.nestMembers().contains(member.name())) {
            throw new IOException("invalid nest host: " + member.name());
        }
        return host.name();
    }

    private static String packageName(String name) { return name.substring(0, Math.max(0, name.lastIndexOf('/'))); }
    private static boolean samePackage(JdkImage.Header a, JdkImage.Header b) {
        return a.module().equals(b.module()) && packageName(a.name()).equals(packageName(b.name()));
    }

    // Initialization is metadata only. No <clinit> is scanned, and none joins the method closure.
    private void initializationClasses(String name, Set<String> result) throws IOException {
        if (!result.add(name)) return;
        JdkImage.Header h = image.header(name);
        if (!JdkImage.isInterface(h)) {
            if (h.parent() != null) initializationClasses(h.parent(), result);
            Set<String> seen = new HashSet<>();
            for (String iface : h.interfaces()) defaultInterfaces(iface, seen, result);
        }
    }

    private void defaultInterfaces(String name, Set<String> seen, Set<String> result) throws IOException {
        if (!seen.add(name)) return;
        JdkImage.Header h = image.header(name);
        for (String parent : h.interfaces()) defaultInterfaces(parent, seen, result);
        if (h.methods().entrySet().stream().anyMatch(e -> !e.getKey().startsWith("<")
                && (e.getValue() & (Opcodes.ACC_STATIC | Opcodes.ACC_ABSTRACT)) == 0)) result.add(name);
    }
}
