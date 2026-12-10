package achates.jdkclosure;

import java.io.IOException;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import org.objectweb.asm.ConstantDynamic;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.*;

/** Review facts only: the method-level over-approximation of Reach2a (KU3/N12), independent of G. */
final class KotlinReach {
    private final JdkImage image;
    private final Map<String, List<String>> subtypes = new TreeMap<>();
    private final Set<MethodId> reached = new TreeSet<>(), imageCalls = new TreeSet<>(), overrides = new TreeSet<>();
    private final Set<String> classes = new TreeSet<>(), initialized = new TreeSet<>();
    private final Set<String> constants = new TreeSet<>(), reflective = new TreeSet<>(), indy = new TreeSet<>();
    private final ArrayDeque<MethodId> pending = new ArrayDeque<>();

    KotlinReach(JdkImage image) throws IOException {
        this.image = image;
        for (String name : image.kotlin().classes.keySet()) {
            if (!image.isJarClass(name)) continue; // the image wins even for a duplicate jar name
            var node = image.node(name);
            if (node.superName != null) subtypes.computeIfAbsent(node.superName, k -> new ArrayList<>()).add(name);
            for (String iface : node.interfaces) subtypes.computeIfAbsent(iface, k -> new ArrayList<>()).add(name);
        }
    }

    Set<String> initializedClasses() { return Set.copyOf(initialized); }

    Set<String> render(List<MethodId> roots) throws IOException {
        Set<String> facts = new TreeSet<>();
        for (MethodId root : roots) {
            callerObjects(root); // N9: stops before the root joins the reach
            facts.add("reach root " + root);
            add(root);
            init(root.owner());
        }
        while (!pending.isEmpty()) {
            MethodId from = pending.removeFirst();
            for (AbstractInsnNode insn : image.method(from).instructions) {
                if (insn instanceof MethodInsnNode call) call(call, from);
                else if (insn instanceof FieldInsnNode field && (field.getOpcode() == Opcodes.GETSTATIC || field.getOpcode() == Opcodes.PUTSTATIC)) {
                    init(fieldOwner(field.owner, field.name, field.desc, new HashSet<>()));
                } else if (insn instanceof TypeInsnNode type && type.getOpcode() == Opcodes.NEW) init(type.desc);
                else if (insn instanceof LdcInsnNode ldc && (ldc.cst instanceof String || ldc.cst instanceof Type)) {
                    String kind = ldc.cst instanceof String ? "string " : "class ";
                    constants.add(kind + KotlinJar.quoted(ldc.cst.toString()) + " <- " + from);
                } else if (insn instanceof LdcInsnNode ldc && ldc.cst instanceof ConstantDynamic dynamic) {
                    indy.add("constant " + dynamic.getName() + dynamic.getDescriptor() + " <- " + from);
                } else if (insn instanceof InvokeDynamicInsnNode dynamic) {
                    indy.add(dynamic.name + dynamic.desc + " <- " + from);
                }
            }
        }
        facts.add("reach counts roots=" + roots.size() + " methods=" + reached.size() + " classes=" + classes.size()
                + " initialized=" + initialized.size() + " image-targets=" + imageCalls.size() + " image-overrides=" + overrides.size()
                + " constants=" + constants.size() + " invokedynamic=" + indy.size() + " reflective-loaders=" + reflective.size());
        reached.forEach(m -> facts.add("reach method " + m));
        classes.forEach(c -> facts.add("reach class " + c + " initialized=" + initialized.contains(c)));
        imageCalls.forEach(m -> facts.add("reach image " + m));
        overrides.forEach(m -> facts.add("reach image-override " + m));
        constants.forEach(c -> facts.add("reach constant " + c));
        indy.forEach(c -> facts.add("reach invokedynamic " + c));
        reflective.forEach(c -> facts.add("reach reflective-loader " + c));
        return facts;
    }

    /**
     * N9, the caller's objects (docs/ir-spec.md 7.2). A root's argument whose declared type is not a final class (Object, an interface,
     * a class that is not final, an array type) is an object whose class the program chooses. The root may use it only by an
     * {@code aload} of its slot directly followed by {@code ifnull} or {@code ifnonnull}, and may not write the slot; otherwise the
     * render stops. Then no code that the program chooses runs on such an object inside a trusted call, and the reach need not count
     * what it would run. A constructor root's receiver is exempt: it is the object that {@code new E} made, of class E itself. An
     * instance root that is no constructor has its receiver, typed by its owner, read as any argument.
     */
    private void callerObjects(MethodId root) throws IOException {
        MethodNode method = image.method(root);
        boolean isStatic = (method.access & Opcodes.ACC_STATIC) != 0;
        Map<Integer, String> open = new TreeMap<>(); // slot -> what the argument is
        int slot = 0;
        if (!isStatic) {
            if (!root.name().equals("<init>") && !finalClass(root.owner())) open.put(0, "receiver (" + root.owner() + ")");
            slot = 1;
        }
        Type[] arguments = Type.getArgumentTypes(root.descriptor());
        for (int i = 0; i < arguments.length; i++) {
            Type type = arguments[i];
            boolean array = type.getSort() == Type.ARRAY;
            if (array || type.getSort() == Type.OBJECT && !finalClass(type.getInternalName())) {
                open.put(slot, "argument " + i + " (" + type.getDescriptor() + ")");
            }
            slot += type.getSize();
        }
        if (open.isEmpty()) return;
        if ((method.access & (Opcodes.ACC_NATIVE | Opcodes.ACC_ABSTRACT)) != 0 || method.instructions.size() == 0) {
            throw new IOException("caller's object (N9): " + root + " has no code to show how it uses its " + open.values().iterator().next());
        }
        int index = 0;
        for (AbstractInsnNode insn = method.instructions.getFirst(); insn != null; insn = insn.getNext()) {
            int op = insn.getOpcode();
            if (op < 0) continue; // labels, line numbers and frames are not instructions
            index++;
            int from, width;
            if (insn instanceof VarInsnNode var) {
                from = var.var;
                width = op == Opcodes.LLOAD || op == Opcodes.DLOAD || op == Opcodes.LSTORE || op == Opcodes.DSTORE ? 2 : 1;
            } else if (insn instanceof IincInsnNode iinc) {
                from = iinc.var;
                width = 1;
            } else continue;
            for (var argument : open.entrySet()) {
                int s = argument.getKey();
                if (s < from || s >= from + width) continue;
                boolean write = op >= Opcodes.ISTORE && op <= Opcodes.ASTORE || op == Opcodes.IINC;
                if (write) {
                    throw new IOException("caller's object (N9): " + root + " writes the slot of its " + argument.getValue()
                            + " at instruction " + index);
                }
                if (op != Opcodes.ALOAD || from != s || !nullTest(insn.getNext())) {
                    throw new IOException("caller's object (N9): " + root + " uses its " + argument.getValue()
                            + " other than by a null test, at instruction " + index);
                }
            }
        }
    }

    /** Whether the next instruction (not a label, a line number or a frame) is {@code ifnull} or {@code ifnonnull}. */
    private static boolean nullTest(AbstractInsnNode next) {
        while (next != null && next.getOpcode() < 0) next = next.getNext();
        return next != null && (next.getOpcode() == Opcodes.IFNULL || next.getOpcode() == Opcodes.IFNONNULL);
    }

    private boolean finalClass(String internalName) throws IOException {
        return (image.header(internalName).access() & Opcodes.ACC_FINAL) != 0;
    }

    private void add(MethodId id) throws IOException {
        image.method(id); // a missing edge is a render failure, never an omitted method
        if (!image.isJarClass(id.owner())) { imageCalls.add(id); return; }
        if (reached.add(id)) { classes.add(id.owner()); pending.addLast(id); }
    }

    private MethodId declaring(String owner, String name, String desc, Set<String> seen) throws IOException {
        if (!seen.add(owner)) return null;
        var node = image.node(owner);
        for (MethodNode method : node.methods) if (method.name.equals(name) && method.desc.equals(desc)) return new MethodId(owner, name, desc);
        if (name.startsWith("<")) return null;
        if (node.superName != null) {
            MethodId found = declaring(node.superName, name, desc, seen);
            if (found != null) return found;
        }
        for (String iface : node.interfaces) {
            MethodId found = declaring(iface, name, desc, seen);
            if (found != null) return found;
        }
        return null;
    }

    private String fieldOwner(String owner, String name, String desc, Set<String> seen) throws IOException {
        if (!seen.add(owner)) throw new IOException("cyclic or unresolved field: " + owner + "." + name);
        var node = image.node(owner);
        for (FieldNode field : node.fields) if (field.name.equals(name) && field.desc.equals(desc)) return owner;
        for (String iface : node.interfaces) {
            String found = findField(iface, name, desc, new HashSet<>(seen));
            if (found != null) return found;
        }
        if (node.superName != null) {
            String found = findField(node.superName, name, desc, seen);
            if (found != null) return found;
        }
        throw new IOException("unresolved field: " + owner + "." + name + ":" + desc);
    }

    private String findField(String owner, String name, String desc, Set<String> seen) throws IOException {
        if (!seen.add(owner)) return null;
        var node = image.node(owner);
        for (FieldNode field : node.fields) if (field.name.equals(name) && field.desc.equals(desc)) return owner;
        for (String iface : node.interfaces) {
            String found = findField(iface, name, desc, new HashSet<>(seen));
            if (found != null) return found;
        }
        return node.superName == null ? null : findField(node.superName, name, desc, seen);
    }

    private void init(String owner) throws IOException {
        if (!image.isJarClass(owner) || !initialized.add(owner)) return;
        classes.add(owner);
        var node = image.node(owner);
        if (image.header(owner).methods().containsKey("<clinit>()V")) add(new MethodId(owner, "<clinit>", "()V"));
        if ((node.access & Opcodes.ACC_INTERFACE) == 0) {
            if (node.superName != null) init(node.superName);
            for (String iface : node.interfaces) defaultInterfaces(iface, new HashSet<>());
        }
        // As in Reach2a: image code can call these objects' overrides back.
        for (MethodNode method : node.methods) {
            if (method.name.startsWith("<") || (method.access & (Opcodes.ACC_STATIC | Opcodes.ACC_PRIVATE)) != 0) continue;
            if (imageDeclares(owner, method.name, method.desc, new HashSet<>())) {
                MethodId id = new MethodId(owner, method.name, method.desc);
                overrides.add(id);
                add(id);
            }
        }
    }

    private void defaultInterfaces(String name, Set<String> seen) throws IOException {
        if (!seen.add(name)) return;
        var node = image.node(name);
        for (String parent : node.interfaces) defaultInterfaces(parent, seen);
        if (node.methods.stream().anyMatch(m -> !m.name.startsWith("<") && (m.access & (Opcodes.ACC_STATIC | Opcodes.ACC_ABSTRACT)) == 0)) init(name);
    }

    private boolean imageDeclares(String owner, String name, String desc, Set<String> seen) throws IOException {
        if (!seen.add(owner)) return false;
        var node = image.node(owner);
        List<String> parents = new ArrayList<>(node.interfaces);
        if (node.superName != null) parents.add(node.superName);
        for (String parent : parents) {
            if (!image.isJarClass(parent) && image.node(parent).methods.stream().anyMatch(m -> m.name.equals(name)
                    && m.desc.equals(desc) && (m.access & Opcodes.ACC_PRIVATE) == 0)) return true;
            if (imageDeclares(parent, name, desc, seen)) return true;
        }
        return false;
    }

    private void call(MethodInsnNode call, MethodId from) throws IOException {
        String owner = call.owner.startsWith("[") ? "java/lang/Object" : call.owner;
        if (owner.equals("java/lang/Class") && (call.name.equals("forName") || call.name.equals("newInstance"))
                || owner.equals("java/lang/ClassLoader") && call.name.equals("loadClass")
                || owner.startsWith("java/util/ServiceLoader")
                || owner.equals("java/lang/reflect/Constructor") && call.name.equals("newInstance")
                || owner.equals("java/lang/reflect/Method") && call.name.equals("invoke")
                || owner.startsWith("java/lang/invoke/MethodHandle")) {
            reflective.add(owner + "#" + call.name + call.desc + " <- " + from);
        }
        MethodId target = declaring(owner, call.name, call.desc, new HashSet<>());
        if (target == null) throw new IOException("unresolved reach call: " + owner + "#" + call.name + call.desc);
        if (target.owner().equals("java/lang/ClassLoader") && call.name.equals("loadClass")) {
            reflective.add(owner + "#" + call.name + call.desc + " <- " + from);
        }
        if (call.getOpcode() == Opcodes.INVOKESTATIC) init(target.owner());
        add(target);
        if (call.getOpcode() == Opcodes.INVOKEVIRTUAL || call.getOpcode() == Opcodes.INVOKEINTERFACE) {
            ArrayDeque<String> subs = new ArrayDeque<>(subtypes.getOrDefault(owner, List.of()));
            Set<String> seen = new HashSet<>();
            while (!subs.isEmpty()) {
                String sub = subs.removeFirst();
                if (!seen.add(sub)) continue;
                if (image.header(sub).methods().containsKey(call.name + call.desc)) add(new MethodId(sub, call.name, call.desc));
                subs.addAll(subtypes.getOrDefault(sub, List.of()));
            }
        }
    }
}
