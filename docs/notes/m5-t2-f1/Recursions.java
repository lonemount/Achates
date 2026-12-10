import java.nio.file.Files;
import java.nio.file.Path;
import java.util.*;
import java.util.zip.ZipFile;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Handle;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.*;

/**
 * J2's audit (docs/notes/m5-t2-f1.md): the recursions of the project's code. Reads the classes of the given jars, builds a call
 * graph over their methods (each invoke instruction to a method of a class of the jars; a virtual or interface call reaches every
 * method of that name and descriptor that a class of the jars declares, an over-approximation; an invokedynamic reaches the method
 * its bootstrap arguments name), and prints each strongly connected component that holds a cycle: a set of mutually recursive
 * methods, or one that calls itself. A measurement, not a check. Usage: Recursions <jar>...
 */
public final class Recursions {
    public static void main(String[] args) throws Exception {
        Map<String, ClassNode> classes = new TreeMap<>();
        for (String jar : args) {
            try (ZipFile z = new ZipFile(jar)) {
                for (var e : Collections.list(z.entries())) {
                    if (!e.getName().endsWith(".class") || e.getName().endsWith("module-info.class")) continue;
                    ClassNode cn = new ClassNode();
                    new ClassReader(z.getInputStream(e).readAllBytes()).accept(cn, ClassReader.SKIP_FRAMES);
                    classes.put(cn.name, cn);
                }
            }
        }
        Map<String, List<String>> byNameDesc = new HashMap<>();
        Set<String> nodes = new TreeSet<>();
        for (ClassNode cn : classes.values()) {
            for (MethodNode mn : cn.methods) {
                String id = cn.name + "." + mn.name + mn.desc;
                nodes.add(id);
                byNameDesc.computeIfAbsent(mn.name + mn.desc, k -> new ArrayList<>()).add(id);
            }
        }
        Map<String, Set<String>> edges = new HashMap<>();
        for (ClassNode cn : classes.values()) {
            for (MethodNode mn : cn.methods) {
                String from = cn.name + "." + mn.name + mn.desc;
                Set<String> out = edges.computeIfAbsent(from, k -> new TreeSet<>());
                for (AbstractInsnNode insn : mn.instructions) {
                    if (insn instanceof MethodInsnNode m) {
                        String target = m.owner + "." + m.name + m.desc;
                        if (m.getOpcode() == Opcodes.INVOKEVIRTUAL || m.getOpcode() == Opcodes.INVOKEINTERFACE) {
                            for (String t : byNameDesc.getOrDefault(m.name + m.desc, List.of())) out.add(t);
                        } else if (nodes.contains(target)) {
                            out.add(target);
                        }
                    } else if (insn instanceof InvokeDynamicInsnNode d) {
                        for (Object a : d.bsmArgs) {
                            if (a instanceof Handle h && nodes.contains(h.getOwner() + "." + h.getName() + h.getDesc())) {
                                out.add(h.getOwner() + "." + h.getName() + h.getDesc());
                            }
                        }
                    }
                }
            }
        }
        // Tarjan's algorithm, iterative
        Map<String, Integer> index = new HashMap<>(), low = new HashMap<>();
        Deque<String> stack = new ArrayDeque<>();
        Set<String> onStack = new HashSet<>();
        int[] counter = {0};
        List<List<String>> sccs = new ArrayList<>();
        for (String root : nodes) {
            if (index.containsKey(root)) continue;
            Deque<Object[]> work = new ArrayDeque<>();
            work.push(new Object[]{root, edges.getOrDefault(root, Set.of()).iterator()});
            index.put(root, counter[0]); low.put(root, counter[0]); counter[0]++; stack.push(root); onStack.add(root);
            while (!work.isEmpty()) {
                Object[] top = work.peek();
                String v = (String) top[0];
                @SuppressWarnings("unchecked") Iterator<String> it = (Iterator<String>) top[1];
                if (it.hasNext()) {
                    String w = it.next();
                    if (!index.containsKey(w)) {
                        index.put(w, counter[0]); low.put(w, counter[0]); counter[0]++; stack.push(w); onStack.add(w);
                        work.push(new Object[]{w, edges.getOrDefault(w, Set.of()).iterator()});
                    } else if (onStack.contains(w)) {
                        low.put(v, Math.min(low.get(v), index.get(w)));
                    }
                } else {
                    work.pop();
                    if (!work.isEmpty()) {
                        String parent = (String) work.peek()[0];
                        low.put(parent, Math.min(low.get(parent), low.get(v)));
                    }
                    if (low.get(v).equals(index.get(v))) {
                        List<String> scc = new ArrayList<>();
                        String w;
                        do { w = stack.pop(); onStack.remove(w); scc.add(w); } while (!w.equals(v));
                        boolean cycle = scc.size() > 1 || edges.getOrDefault(v, Set.of()).contains(v);
                        if (cycle) { Collections.sort(scc); sccs.add(scc); }
                    }
                }
            }
        }
        sccs.sort(Comparator.comparing(s -> s.get(0)));
        System.out.println("classes " + classes.size() + ", methods " + nodes.size() + ", recursive components " + sccs.size());
        for (List<String> scc : sccs) {
            System.out.println("component of " + scc.size() + ":");
            for (String m : scc) System.out.println("  " + m);
        }
    }
}
