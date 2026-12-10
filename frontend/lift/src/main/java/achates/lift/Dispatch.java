package achates.lift;

import achates.ir.Ir;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodInsnNode;
import org.objectweb.asm.tree.MethodNode;

/** L34: resolution (JVMS 5.4.3.3/4), overriding (5.4.5), selection (5.4.6), and invokespecial (6.5). */
final class Dispatch {
    private Dispatch() {}

    record Method(ClassNode owner, MethodNode node) {
        String id() {
            return World.binary(owner.name) + "#" + node.name + node.desc;
        }
    }

    /** A missing or ambiguous virtual selection has no target; resolution and selection are separate facts. */
    record Result(Method resolved, Method target, Ir.Dispatch dispatch, boolean unresolved) {
        boolean identity() {
            return resolved != null && resolved.id().equals("java.lang.Object#hashCode()I");
        }

        boolean dynamicRecord() {
            if (resolved == null || !World.RECORD.equals(resolved.owner().superName)) {
                return false;
            }
            for (var n : resolved.node().instructions) {
                if (n.getOpcode() == Opcodes.INVOKEDYNAMIC) {
                    return true;
                }
            }
            return false;
        }
    }

    static Result resolve(World world, ClassNode caller, MethodInsnNode call) throws LiftFailure {
        Search s = new Search(world, call.name, call.desc);
        ClassNode owner = s.read(call.owner);
        boolean virtual = call.getOpcode() != Opcodes.INVOKESPECIAL;
        if (owner == null) {
            return new Result(null, null, Ir.Dispatch.exact, virtual);
        }
        Method resolved = s.resolution(owner);
        if (resolved == null || s.missing) {
            return new Result(resolved, null, Ir.Dispatch.exact, virtual);
        }
        // These refusals are about the resolved method, even when a receiver could select an override.
        Result special = new Result(resolved, resolved, Ir.Dispatch.exact, false);
        if (special.identity() || special.dynamicRecord()) {
            return special;
        }
        if (world.platform(resolved.owner().name)) {
            return special; // L34 step 3: a platform resolution has no model, even if an analysed receiver overrides it.
        }
        if (!virtual) {
            String start = call.owner;
            if (!isInterface(owner) && (caller.access & Opcodes.ACC_SUPER) != 0 && !caller.name.equals(call.owner)
                    && world.assignable(caller.name, call.owner) == World.Tri.YES) {
                start = caller.superName;
            }
            ClassNode selectedOwner = start == null ? null : s.read(start);
            Method target = selectedOwner == null ? null : s.special(selectedOwner);
            return new Result(resolved, s.missing ? null : target, Ir.Dispatch.exact, false);
        }
        if ((resolved.node().access & (Opcodes.ACC_PRIVATE | Opcodes.ACC_FINAL)) != 0 || (owner.access & Opcodes.ACC_FINAL) != 0) {
            return new Result(resolved, resolved, Ir.Dispatch.exact, false);
        }
        Map<String, Method> targets = new LinkedHashMap<>();
        boolean failed = false;
        for (World.Known k : world.analysedClasses()) {
            ClassNode c = k.node();
            if ((c.access & (Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT)) != 0
                    || ((c.version & 0xffff) >= Opcodes.V9 && (c.access & Opcodes.ACC_MODULE) != 0)) {
                continue;
            }
            World.Tri relation = world.assignable(c.name, call.owner);
            if (relation == World.Tri.UNKNOWN) {
                failed = true; // An incomplete chain cannot justify leaving a potential receiver out.
                continue;
            }
            if (relation != World.Tri.YES) {
                continue;
            }
            if (!world.canWrite(c.name)) {
                failed = true; // L34 step 2 counts the concrete receiver itself, not only its ancestors.
                continue;
            }
            Search selection = new Search(world, call.name, call.desc);
            Method target = selection.selection(c, resolved);
            if (selection.missing || selection.unwritable || target == null || !hasCode(target.node())) {
                failed = true;
            } else {
                targets.put(target.id(), target);
            }
        }
        if (failed || targets.size() != 1) {
            return new Result(resolved, null, Ir.Dispatch.cha, true);
        }
        return new Result(resolved, targets.values().iterator().next(), Ir.Dispatch.cha, false);
    }

    static boolean hasCode(MethodNode m) {
        return (m.access & (Opcodes.ACC_ABSTRACT | Opcodes.ACC_NATIVE)) == 0 && m.instructions.size() != 0;
    }

    static boolean isInterface(ClassNode c) {
        return (c.access & Opcodes.ACC_INTERFACE) != 0;
    }

    private static final class Search {
        private final World world;
        private final String name;
        private final String desc;
        private boolean missing;
        private boolean unwritable;

        Search(World world, String name, String desc) {
            this.world = world;
            this.name = name;
            this.desc = desc;
        }

        ClassNode read(String c) throws LiftFailure {
            World.Known k = world.known(c);
            if (k == null) {
                missing = true;
                return null;
            }
            if (k.origin() == World.Origin.ANALYSED && !world.canWrite(c)) {
                unwritable = true;
            }
            return k.node();
        }

        Method declared(ClassNode c) throws LiftFailure {
            MethodNode found = null;
            for (MethodNode m : c.methods) {
                if (m.name.equals(name) && m.desc.equals(desc)) {
                    if (found != null) {
                        throw new LiftFailure(World.binary(c.name), "the class has two methods of this name and descriptor");
                    }
                    found = m;
                }
            }
            return found == null ? null : new Method(c, found);
        }

        List<ClassNode> chain(ClassNode c) throws LiftFailure {
            List<ClassNode> chain = new ArrayList<>();
            Set<String> seen = new HashSet<>();
            while (c != null) {
                if (!seen.add(c.name)) {
                    missing = true;
                    break;
                }
                chain.add(c);
                c = c.superName == null ? null : read(c.superName);
            }
            return chain;
        }

        Method resolution(ClassNode c) throws LiftFailure {
            if (isInterface(c)) {
                Method own = declared(c);
                if (own != null) {
                    return own;
                }
                ClassNode object = read(World.OBJECT);
                Method m = object == null ? null : declared(object);
                if (m != null && (m.node().access & Opcodes.ACC_PUBLIC) != 0 && (m.node().access & Opcodes.ACC_STATIC) == 0) {
                    return m;
                }
            } else {
                Set<String> seen = new HashSet<>();
                ClassNode p = c;
                while (p != null) {
                    if (!seen.add(p.name)) {
                        missing = true;
                        return null;
                    }
                    Method m = declared(p);
                    if (m != null) {
                        return m;
                    }
                    p = p.superName == null ? null : read(p.superName);
                }
            }
            List<Method> methods = maximal(c);
            List<Method> concrete = methods.stream().filter(m -> (m.node().access & Opcodes.ACC_ABSTRACT) == 0).toList();
            if (concrete.size() == 1) {
                return concrete.get(0);
            }
            // The JVMS allows an arbitrary abstract declaration. Multiple defaults are not a determinate resolution here.
            return concrete.isEmpty() && !methods.isEmpty() ? methods.get(0) : null;
        }

        Method special(ClassNode c) throws LiftFailure {
            if (isInterface(c)) {
                return resolution(c);
            }
            for (ClassNode p : chain(c)) {
                Method m = declared(p);
                if (m != null && (m.node().access & Opcodes.ACC_STATIC) == 0) {
                    return m;
                }
            }
            return oneDefault(c);
        }

        Method selection(ClassNode c, Method resolved) throws LiftFailure {
            List<ClassNode> chain = chain(c);
            // Read superinterfaces as well: an unwritable one in a selected receiver's hierarchy cannot be omitted.
            List<Method> defaults = maximal(c);
            if ((resolved.node().access & Opcodes.ACC_PRIVATE) != 0) {
                return resolved;
            }
            List<Method> overriding = new ArrayList<>();
            overriding.add(resolved);
            Method selected = null;
            for (int i = chain.size() - 1; i >= 0; i--) {
                Method m = declared(chain.get(i));
                if (m == null || (m.node().access & (Opcodes.ACC_STATIC | Opcodes.ACC_PRIVATE)) != 0) {
                    continue;
                }
                boolean overrides = m.id().equals(resolved.id());
                for (Method earlier : overriding) {
                    // JVMS 5.4.5 transitivity needs an intermediate class below the earlier declaration.
                    // A declaration above the resolved class cannot override that class's method.
                    if (!isInterface(earlier.owner()) && world.assignable(m.owner().name, earlier.owner().name) != World.Tri.YES) {
                        continue;
                    }
                    int access = earlier.node().access;
                    if ((access & (Opcodes.ACC_PUBLIC | Opcodes.ACC_PROTECTED)) != 0
                            || ((access & Opcodes.ACC_PRIVATE) == 0 && Linking.packageOf(m.owner().name).equals(Linking.packageOf(earlier.owner().name)))) {
                        overrides = true;
                    }
                }
                if (overrides) {
                    overriding.add(m);
                    selected = m;
                }
            }
            if (selected != null) {
                return selected;
            }
            List<Method> concrete = defaults.stream().filter(m -> (m.node().access & Opcodes.ACC_ABSTRACT) == 0).toList();
            return concrete.size() == 1 ? concrete.get(0) : null;
        }

        Method oneDefault(ClassNode c) throws LiftFailure {
            List<Method> methods = maximal(c).stream().filter(m -> (m.node().access & Opcodes.ACC_ABSTRACT) == 0).toList();
            return methods.size() == 1 ? methods.get(0) : null;
        }

        /** All maximally specific non-private, non-static superinterface declarations; abstract declarations shadow defaults too. */
        List<Method> maximal(ClassNode c) throws LiftFailure {
            Map<String, Method> methods = new java.util.TreeMap<>(MethodIds::compareUtf8);
            Set<String> seen = new HashSet<>();
            ArrayDeque<String> todo = new ArrayDeque<>();
            for (ClassNode p : isInterface(c) ? List.of(c) : chain(c)) {
                todo.addAll(p.interfaces);
            }
            while (!todo.isEmpty()) {
                String n = todo.poll();
                if (!seen.add(n)) {
                    continue;
                }
                ClassNode i = read(n);
                if (i == null) {
                    continue;
                }
                if (!isInterface(i)) {
                    missing = true;
                    continue;
                }
                Method m = declared(i);
                if (m != null && (m.node().access & (Opcodes.ACC_PRIVATE | Opcodes.ACC_STATIC)) == 0) {
                    methods.put(n, m);
                }
                todo.addAll(i.interfaces);
            }
            Set<String> shadowed = new HashSet<>();
            for (String a : methods.keySet()) {
                for (String b : methods.keySet()) {
                    if (!a.equals(b)) {
                        World.Tri relation = world.assignable(b, a);
                        if (relation == World.Tri.YES) {
                            shadowed.add(a);
                        } else if (relation == World.Tri.UNKNOWN) {
                            missing = true;
                        }
                    }
                }
            }
            shadowed.forEach(methods::remove);
            return List.copyOf(methods.values());
        }
    }
}
