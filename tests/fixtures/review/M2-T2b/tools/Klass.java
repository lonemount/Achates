import java.util.ArrayList;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldInsnNode;
import org.objectweb.asm.tree.IntInsnNode;
import org.objectweb.asm.tree.JumpInsnNode;
import org.objectweb.asm.tree.LabelNode;
import org.objectweb.asm.tree.LdcInsnNode;
import org.objectweb.asm.tree.LocalVariableNode;
import org.objectweb.asm.tree.LookupSwitchInsnNode;
import org.objectweb.asm.tree.MethodInsnNode;
import org.objectweb.asm.tree.MultiANewArrayInsnNode;
import org.objectweb.asm.tree.TableSwitchInsnNode;
import org.objectweb.asm.tree.TypeInsnNode;
import org.objectweb.asm.tree.VarInsnNode;
import org.objectweb.asm.tree.analysis.Analyzer;
import org.objectweb.asm.tree.analysis.AnalyzerException;
import org.objectweb.asm.tree.analysis.BasicValue;
import org.objectweb.asm.tree.analysis.Frame;
import org.objectweb.asm.tree.analysis.Interpreter;
import org.objectweb.asm.tree.analysis.Value;

/**
 * The class of L21's third sub-bullet, "Where the record stays the same" (C1-S2-f4, round 4), read from the class file with its
 * nops by the set's own reading, never from the product's answer. A method is inside when
 * <ul>
 * <li>(i) it is not named {@code <clinit>} (round 4: whatever its descriptor and flags, as L38.3 reads it) and has no exception
 *     handler (its exception table is empty);</li>
 * <li>(ii) no LocalVariableTable entry starts right after a nop (at the instruction that follows a nop: an entry that starts at
 *     the nop itself is not one), and (round 4) none is named {@code t<k>}, the form of name that 2.5 gives a temporary ({@code k}
 *     a decimal number from 1, no leading zero);</li>
 * <li>(iii) at every instruction that a path reaches, the set's own analysis gives each stack entry the type I or J and each local
 *     I, J or no value (TOP: a slot not yet set, the second slot of a long, a slot that paths set to different types, or the first
 *     slot of a long that a store into its second slot broke). So no reference of any kind, no F, no D and no return address is
 *     in a frame that a path reaches. A nop that no path reaches has no frame;</li>
 * <li>(iv) (round 4) no call reaches the method itself, and no call names a method that has a parameter of type Z, B, S or C. A
 *     call is an {@code invokestatic}, {@code invokespecial}, {@code invokevirtual} or {@code invokeinterface}, reached or not
 *     ({@code invokedynamic} is no call: section 7's INVOKEDYNAMIC). Its callees, 7.1, in the class map ({@link #callees}): L19's
 *     method of {@code owner} itself; L33's constructor; for L34, the method that resolution finds from {@code owner} up and every
 *     method of that name and descriptor that a class below {@code owner} declares (every selection; an over-reading only
 *     narrows). It reaches the method when a callee is the method or has a call that reaches it.</li>
 * </ul>
 * The analysis is the set's own (an ASM {@code Analyzer} over the types of L22 and L30: I, J, F, D, a return address, null, a
 * primitive array, an object class, another reference; merges as L30 says, two different kinds TOP). An object class is a class of
 * the run's class map whose superclasses up to {@code java/lang/Object} are all in the map. {@code KLASS_PLANT=widen} reads every
 * method inside, {@code =narrow} none, {@code =round2} reads round 2's (iii) (no reference, and no local of a primitive-array or
 * object-class type, in the frame of a nop that starts or ends a block) and {@code =round3} reads round 3's class (no clause of
 * round 4: a {@code <clinit>}, a table name {@code t<k>} and the calls of (iv) are read inside): plants of the set's own reading (an
 * environment variable, since the lifter refuses a {@code -D} it does not know, L12).
 * <p>The domain ({@link #domain}): the text defines taking the nops out only for a class that the pinned JVM loads and links, with
 * its nops and without them, and (round 5) whose every method's code meets the verifier condition ({@link #condition}: at version
 * 51 and above no frame that the transform drops, and no type state at a nop in an exception-table range, names a class; below 50
 * no path reaches a nop, or no reached frame holds a reference; nothing at 50). The set asks the JVM in L12's form (a fresh loader
 * whose parent is the platform loader and which defines the map's classes, {@code Class.forName(name, false, loader)}, then a
 * lookup of the static method {@code achates;link()V}: linked when it answers NoSuchMethodException caused by NoSuchMethodError,
 * not linked when IllegalAccessException caused by a LinkageError, or when the load throws ClassNotFoundException or a
 * LinkageError), both ways linked, and reads the condition from the class file. In the domain it checks the text's consequence
 * (a failure of the text, "CONSEQUENCE", not a class outside): L12's form defines the same classes both ways (what its work W
 * counts; their order, when it differs, is a note), and L38.4's form (a fresh loader whose parent is the platform loader and which
 * defines the class alone), for each class that L38.2's class clauses let the tool ask it of (a class, not an interface, that
 * directly extends {@code java/lang/Object} and declares no superinterface), gives the same outcome both ways; neither is asked of a
 * class of version 50, whose links are the JVM's choice first. {@code KLASS_PLANT=round4} reads round 4's domain (L12's and
 * L38.4's forms both ways, no condition on the code). The set's L12 form counts no work W (its classes are far below L12's bound).
 * <p>Also the facts of the class file that the six cases of the text name, for the strip check: the dead instructions, the
 * blocks that end with a nop (case 2's lines), the calls that a nop separates from L19's {@code pop} (case 3), the {@code ldc}s
 * of case 5, whether an offset is a nop's, and the calls between the class's methods (other methods, 7.1).
 */
public final class Klass {
    static final String PLANT = System.getenv().getOrDefault("KLASS_PLANT", "");
    static final boolean ROUND3 = PLANT.equals("round3") || PLANT.equals("round2");
    static final java.util.regex.Pattern TEMP = java.util.regex.Pattern.compile("t[1-9][0-9]*");

    record Reading(boolean inside, List<String> why) {
        String describe() { return inside ? (ROUND3 ? "inside (i) to (iii)" : "inside (i) to (iv)") : "outside: " + String.join("; ", why); }
    }

    /** One method of the class file with its nops: Relift2's node and offsets, the instructions, the frames and the leaders. */
    static final class Code {
        final Relift2 r;
        final String owner;
        final boolean instance;
        final AbstractInsnNode[] insns;
        final Frame<T>[] frames;   // per instruction index; null when no path reaches it
        final boolean[] leader;
        final Map<String, byte[]> classes;
        final String analysisError;

        @SuppressWarnings("unchecked")
        Code(Map<String, byte[]> classes, String id) {
            this.classes = classes;
            r = new Relift2(classes, id, "assembler");
            Cycles.prepare(r);
            owner = id.substring(0, id.indexOf('#')).replace('.', '/');
            instance = (r.mn.access & Opcodes.ACC_STATIC) == 0;
            insns = r.insns;
            int n = insns.length;
            frames = new Frame[n];
            String err = null;
            try {
                Frame<T>[] all = new Analyzer<>(new Types(classes, owner, r.mn.name.equals("<init>"))).analyze(owner, r.mn);
                for (int k = 0; k < n; k++) frames[k] = all[r.mn.instructions.indexOf(insns[k])];
            } catch (AnalyzerException | RuntimeException e) { err = String.valueOf(e); }
            analysisError = err;
            leader = new boolean[n + 1];
            if (n > 0) leader[0] = true;
            leader[n] = true;
            for (int k = 0; k < n; k++) {
                AbstractInsnNode x = insns[k];
                switch (x) {
                    case JumpInsnNode j -> { leader[index(j.label)] = true; leader[k + 1] = true; }
                    case TableSwitchInsnNode t -> { leader[index(t.dflt)] = true; for (LabelNode l : t.labels) leader[index(l)] = true; leader[k + 1] = true; }
                    case LookupSwitchInsnNode t -> { leader[index(t.dflt)] = true; for (LabelNode l : t.labels) leader[index(l)] = true; leader[k + 1] = true; }
                    default -> {
                        int op = x.getOpcode();
                        if ((op >= Opcodes.IRETURN && op <= Opcodes.RETURN) || op == Opcodes.ATHROW || op == Opcodes.RET) leader[k + 1] = true;
                    }
                }
            }
        }

        /** The index of the first instruction at or after a label (the length when none). */
        int index(LabelNode l) {
            for (AbstractInsnNode n = l; n != null; n = n.getNext()) if (n.getOpcode() >= 0) return r.index.get(n);
            return insns.length;
        }

        boolean nop(int k) { return k >= 0 && k < insns.length && insns[k].getOpcode() == Opcodes.NOP; }
        boolean dead(int k) { return frames[k] == null; }
        int at(int k) { return r.at.get(insns[k]); }
        Integer line(int k) { return r.lines.get(insns[k]); }
        boolean first(int k) { return leader[k]; }
        boolean last(int k) { return leader[k + 1]; }
    }

    static Reading read(Map<String, byte[]> classes, String id) {
        if (PLANT.equals("widen")) return new Reading(true, List.of());
        if (PLANT.equals("narrow")) return new Reading(false, List.of("KLASS_PLANT=narrow"));
        Code c = new Code(classes, id);
        List<String> why = new ArrayList<>();
        // (i)
        if (!ROUND3 && c.r.mn.name.equals("<clinit>")) why.add("(i) a class initializer (named <clinit>)");
        if (!c.r.mn.tryCatchBlocks.isEmpty()) why.add("(i) " + c.r.mn.tryCatchBlocks.size() + " exception handler(s)");
        // (iii)
        if (c.analysisError != null) why.add("(iii) the analysis fails: " + c.analysisError);
        else if (PLANT.equals("round2")) iiiRound2(c, why);
        else for (int k = 0; k < c.insns.length && why.size() < 4; k++) {
            if (c.dead(k)) continue;
            Frame<T> f = c.frames[k];
            for (int s = 0; s < f.getStackSize(); s++) {
                String kind = f.getStack(s).k();
                if (!kind.equals("I") && !kind.equals("J")) why.add("(iii) at " + c.at(k) + ", reached, " + f.getStack(s) + " on the stack at " + s);
            }
            for (int s = 0; s < f.getLocals(); s++) {
                String kind = f.getLocal(s).k();
                if (!kind.equals("I") && !kind.equals("J") && !kind.equals("TOP")) why.add("(iii) at " + c.at(k) + ", reached, " + f.getLocal(s) + " in slot " + s);
            }
        }
        // (ii)
        List<LocalVariableNode> lvt = c.r.mn.localVariables == null ? List.of() : c.r.mn.localVariables;
        for (LocalVariableNode l : lvt) {
            int j = c.index(l.start);
            if (j > 0 && c.nop(j - 1)) why.add("(ii) the LocalVariableTable entry " + l.name + " of slot " + l.index + " starts right after the nop at " + c.at(j - 1));
            if (!ROUND3 && TEMP.matcher(l.name).matches()) why.add("(ii) the LocalVariableTable entry of slot " + l.index + " is named " + l.name + ", a temporary's form (2.5)");
        }
        // (iv)
        if (!ROUND3) {
            String self = id;
            for (AbstractInsnNode n : c.r.mn.instructions) {
                if (!(n instanceof MethodInsnNode mi)) continue;
                for (Type t : Type.getArgumentTypes(mi.desc)) {
                    int sort = t.getSort();
                    if (sort == Type.BOOLEAN || sort == Type.BYTE || sort == Type.SHORT || sort == Type.CHAR) { why.add("(iv) the call at " + c.at(c.r.index.get(n)) + " names " + mi.owner + "." + mi.name + mi.desc + ", which has a parameter of type " + t.getDescriptor()); break; }
                }
            }
            String path = reachesSelf(classes, self);
            if (path != null) why.add("(iv) a call reaches the method itself: " + path);
        }
        return new Reading(why.isEmpty(), why);
    }

    // ------------------------------------------------------------------ (iv): the calls of the class map, and their callees (7.1)

    record Decl(String owner, String sup, List<String> itfs, boolean itf, Map<String, org.objectweb.asm.tree.MethodNode> methods) {}

    static Map<String, Decl> decls(Map<String, byte[]> classes) {
        Map<String, Decl> out = new LinkedHashMap<>();
        for (var e : classes.entrySet()) {
            ClassNode cn = new ClassNode();
            new ClassReader(e.getValue()).accept(cn, ClassReader.SKIP_DEBUG | ClassReader.SKIP_FRAMES);
            Map<String, org.objectweb.asm.tree.MethodNode> ms = new LinkedHashMap<>();
            for (org.objectweb.asm.tree.MethodNode m : cn.methods) ms.put(m.name + m.desc, m);
            out.put(cn.name, new Decl(cn.name, cn.superName, cn.interfaces, (cn.access & Opcodes.ACC_INTERFACE) != 0, ms));
        }
        return out;
    }

    static String idOf(String owner, String key) { return owner.replace('/', '.') + "#" + key; }

    /** Whether {@code sub} is {@code sup} or below it (superclasses and superinterfaces, in the map). */
    static boolean below(Map<String, Decl> d, String sub, String sup) {
        java.util.ArrayDeque<String> work = new java.util.ArrayDeque<>(List.of(sub));
        Set<String> seen = new HashSet<>();
        while (!work.isEmpty()) {
            String x = work.pop();
            if (x == null || !seen.add(x)) continue;
            if (x.equals(sup)) return true;
            Decl c = d.get(x);
            if (c == null) continue;
            work.push(c.sup());
            for (String i : c.itfs()) work.push(i);
        }
        return false;
    }

    /** The callees (7.1) of a call instruction, as ids of methods of the map. */
    static List<String> callees(Map<String, Decl> d, String caller, MethodInsnNode mi) {
        String key = mi.name + mi.desc;
        List<String> out = new ArrayList<>();
        switch (mi.getOpcode()) {
            case Opcodes.INVOKESTATIC -> { Decl o = d.get(mi.owner); if (o != null && o.methods().containsKey(key)) out.add(idOf(mi.owner, key)); }
            case Opcodes.INVOKESPECIAL -> {
                if (mi.name.equals("<init>")) { Decl o = d.get(mi.owner); if (o != null && o.methods().containsKey(key)) out.add(idOf(mi.owner, key)); break; }
                for (String start : new String[] {mi.owner, d.containsKey(caller) ? d.get(caller).sup() : null}) {
                    for (String x = start; x != null && d.containsKey(x); x = d.get(x).sup()) if (d.get(x).methods().containsKey(key)) { out.add(idOf(x, key)); break; }
                }
            }
            default -> {   // invokevirtual, invokeinterface: resolution from owner up, and every selection below it
                java.util.ArrayDeque<String> work = new java.util.ArrayDeque<>(List.of(mi.owner));
                Set<String> seen = new HashSet<>();
                while (!work.isEmpty()) {
                    String x = work.pop();
                    if (x == null || !seen.add(x) || !d.containsKey(x)) continue;
                    if (d.get(x).methods().containsKey(key)) out.add(idOf(x, key));
                    work.push(d.get(x).sup());
                    for (String i : d.get(x).itfs()) work.push(i);
                }
                for (Decl c : d.values()) if (c.methods().containsKey(key) && below(d, c.owner(), mi.owner) && !out.contains(idOf(c.owner(), key))) out.add(idOf(c.owner(), key));
            }
        }
        return out;
    }

    /** A chain of calls (7.1's callees in the map) from the method back to it, as text; null when none. */
    static String reachesSelf(Map<String, byte[]> classes, String self) {
        Map<String, Decl> d = decls(classes);
        Map<String, List<String>> edges = new java.util.HashMap<>();
        for (Decl c : d.values()) for (var m : c.methods().entrySet()) {
            List<String> to = new ArrayList<>();
            for (AbstractInsnNode n : m.getValue().instructions) if (n instanceof MethodInsnNode mi) to.addAll(callees(d, c.owner(), mi));
            edges.put(idOf(c.owner(), m.getKey()), to);
        }
        Map<String, String> from = new java.util.HashMap<>();
        java.util.ArrayDeque<String> work = new java.util.ArrayDeque<>();
        for (String y : edges.getOrDefault(self, List.of())) if (!from.containsKey(y)) { from.put(y, self); work.add(y); }
        while (!work.isEmpty()) {
            String x = work.poll();
            if (x.equals(self)) {
                List<String> chain = new ArrayList<>(List.of(self));
                for (String y = from.get(self); !y.equals(self); y = from.get(y)) chain.add(0, y);
                chain.add(0, self);
                return String.join(" -> ", chain);
            }
            for (String y : edges.getOrDefault(x, List.of())) if (!from.containsKey(y)) { from.put(y, x); work.add(y); }
        }
        return null;
    }

    /** Round 2's (iii), for the plant: no reference on the stack, and no local of a primitive-array or object-class type (slot 0 of an instance method at its own class's type aside), in the frame of a reached nop that starts or ends a block. */
    static void iiiRound2(Code c, List<String> why) {
        for (int k = 0; k < c.insns.length; k++) {
            if (!c.nop(k) || c.dead(k) || !(c.first(k) || c.last(k))) continue;
            Frame<T> f = c.frames[k];
            for (int s = 0; s < f.getStackSize(); s++) if (f.getStack(s).ref()) why.add("(iii, round 2) the nop at " + c.at(k) + " has " + f.getStack(s) + " on the stack at " + s);
            for (int s = 0; s < f.getLocals(); s++) {
                T v = f.getLocal(s);
                boolean own = c.instance && s == 0 && v.k().equals("CLS") && c.owner.equals(v.d());
                if ((v.k().equals("ARR") || v.k().equals("CLS")) && !own) why.add("(iii, round 2) the nop at " + c.at(k) + " has " + v + " in slot " + s);
            }
        }
    }

    // ------------------------------------------------------------------ the domain (L21: the pinned JVM loads and links both forms)

    /** A loader of L12's form: the platform loader's names from it, the map's from its bytes, nothing else. */
    static final class Loader extends ClassLoader {
        final Map<String, byte[]> classes;
        final List<String> defined = new ArrayList<>();   // the classes it defines, in order (what L12's work W counts)
        Loader(Map<String, byte[]> classes) { super(ClassLoader.getPlatformClassLoader()); this.classes = classes; }
        @Override protected Class<?> findClass(String name) throws ClassNotFoundException {
            byte[] b = classes.get(name.replace('.', '/'));
            if (b == null) throw new ClassNotFoundException(name);
            defined.add(name.replace('.', '/'));
            return defineClass(name, b, 0, b.length);
        }
    }

    /** "linked", or "not linked: <why>" (the load's or the link's no), for the class of the internal name, in a fresh loader over the map. */
    static String link(Map<String, byte[]> classes, String internal) {
        return link(new Loader(classes), internal);
    }

    /** L38.4's form: the class alone, from its bytes, in a fresh loader whose parent is the platform loader. */
    static String linkAlone(Map<String, byte[]> classes, String internal) {
        return link(new Loader(Map.of(internal, classes.get(internal))), internal);
    }

    /** Whether L38.2's class clauses let the tool ask L38.4's link of the class: a class, not an interface, that directly extends java/lang/Object and declares no superinterface. */
    static boolean d38(byte[] bytes) {
        ClassNode cn = new ClassNode();
        new ClassReader(bytes).accept(cn, ClassReader.SKIP_CODE);
        return (cn.access & Opcodes.ACC_INTERFACE) == 0 && "java/lang/Object".equals(cn.superName) && cn.interfaces.isEmpty();
    }

    static String link(Loader loader, String internal) {
        Class<?> c;
        try { c = Class.forName(internal.replace('/', '.'), false, loader); }
        catch (ClassNotFoundException | LinkageError e) { return "not linked: the load throws " + e; }
        try {
            java.lang.invoke.MethodHandles.privateLookupIn(c, java.lang.invoke.MethodHandles.lookup()).findStatic(c, "achates;link", java.lang.invoke.MethodType.methodType(void.class));
            throw new IllegalStateException("the link lookup of " + internal + " returned");
        } catch (NoSuchMethodException e) {
            if (e.getCause() instanceof NoSuchMethodError) return "linked";
            throw new IllegalStateException("the link of " + internal + " ends otherwise: " + e, e);
        } catch (IllegalAccessException e) {
            if (e.getCause() instanceof LinkageError l) return "not linked: " + l;
            throw new IllegalStateException("the link of " + internal + " ends otherwise: " + e, e);
        }
    }

    /**
     * The domain (C1-S2-f4, round 5): null when every class of the map is in it, else why not. A class is in the domain when the
     * pinned JVM loads and links it with its nops and without them (Nop.stripped), asked in L12's form, and when every method's code
     * meets the verifier condition ({@link #condition}). In the domain, the text's consequence is checked too (a difference is
     * "CONSEQUENCE: ...", a failure of the text, never a class outside the domain): L12's form defines the same classes both ways
     * (what its work W counts; their order, when it differs, goes to {@link #notes}), and, for each class that L38.2's class clauses
     * let the tool ask L38.4's link of, the class alone links or not the same both ways. {@code KLASS_PLANT=round4} reads round 4's
     * domain (L12's form and L38.4's form both ways, no condition on the code); {@code round3} and {@code round2} read L12's form alone.
     */
    static String domain(Map<String, byte[]> classes, Map<String, byte[]> bare) {
        List<String> out = new ArrayList<>(), cons = new ArrayList<>();
        boolean round4 = PLANT.equals("round4");
        notes.clear();
        for (String name : classes.keySet()) {
            Loader la = new Loader(classes), lb = new Loader(bare);
            String a = link(la, name), b = link(lb, name);
            if (!a.equals("linked")) out.add(name + " with its nops: " + a);
            if (!b.equals("linked")) out.add(name + " without them: " + b);
            if (!round4 && !ROUND3) { String c = condition(classes, name); if (c != null) out.add(name + ": " + c); }
            if (!a.equals("linked") || !b.equals("linked")) continue;
            if (choice(classes, name) && !round4) continue;   // a link whose V(T) holds a class of version 50 is the JVM's choice, decided first (L12, L38.4); the text claims nothing of its loads
            if (!round4 && !ROUND3) {
                if (!new HashSet<>(la.defined).equals(new HashSet<>(lb.defined))) cons.add(name + ": L12's form defines " + la.defined + " with its nops and " + lb.defined + " without them");
                else if (!la.defined.equals(lb.defined)) notes.add(name + ": L12's form defines the same classes in another order: " + la.defined + " with its nops, " + lb.defined + " without them");
            }
            if (ROUND3 || !d38(classes.get(name))) continue;
            String a4 = linkAlone(classes, name), b4 = linkAlone(bare, name);
            if (a4.equals("linked") != b4.equals("linked")) (round4 ? out : cons).add(name + " alone (L38.4's link): " + a4 + " with its nops, " + b4 + " without them");
        }
        if (!out.isEmpty()) return String.join("; ", out);
        return cons.isEmpty() ? null : "CONSEQUENCE: " + String.join("; ", cons);
    }

    static int major(byte[] bytes) { return new ClassReader(bytes).readUnsignedShort(6); }

    /** Whether L12's V(T) of the class (itself and its superclasses and superinterfaces in the map) holds a class of version 50: the JVM's choice. */
    static boolean choice(Map<String, byte[]> classes, String internal) {
        java.util.ArrayDeque<String> work = new java.util.ArrayDeque<>(List.of(internal));
        Set<String> seen = new HashSet<>();
        while (!work.isEmpty()) {
            String x = work.pop();
            byte[] b = classes.get(x);
            if (b == null || !seen.add(x)) continue;
            if (major(b) == 50) return true;
            ClassNode cn = new ClassNode();
            new ClassReader(b).accept(cn, ClassReader.SKIP_CODE);
            if (cn.superName != null) work.push(cn.superName);
            work.addAll(cn.interfaces);
        }
        return false;
    }

    /** What the last {@link #domain} found worth a note (an order of definitions that differs, the sets equal). */
    static final List<String> notes = new ArrayList<>();

    // ------------------------------------------------------------------ the verifier condition (L21, round 5), read from the class file

    /** Counts over every {@link #condition} read, for the summary: frames at nops (kept, dropped), their entries by kind, nops in ranges, methods below 50 with nops. */
    static final Map<String, Integer> counts = new TreeMap<>();
    static void count(String k) { counts.merge(k, 1, Integer::sum); }

    /**
     * The condition of L21's domain on the code of each method with a nop of the class, read from the class file with its nops by the
     * set's own reading: in a class of version 51 or above, no StackMapTable frame that taking the nops out does not keep (another
     * frame falls on the same next instruction that is not a nop) names a class, and no type state at a nop in the range of an
     * exception-table entry names one (the state: the frame at the nop, or else the state that the walk of JVMS 4.10.1 leaves there,
     * run straight from the last frame before it, or the method's initial frame, by {@link Typed}; a walk that meets an instruction
     * with no fall-through has no frame where the verifier wants one, and is read as naming a class); in a class of version below 50,
     * no path reaches a nop, or no instruction that a path reaches has a reference in its frame (the set's analysis, {@link Code});
     * version 50 has no condition (L12 and L38.4 refuse it first). A frame or a state names a class when a local or a stack entry is a
     * class or interface type (java/lang/Object among them) or an array whose element type (JVMS 2.4) is one; top, a primitive, null,
     * an uninitialized type and an array of a primitive type name none. Null when every method meets it, else why not.
     */
    static String condition(Map<String, byte[]> classes, String internal) {
        ClassNode cn = new ClassNode();
        new ClassReader(classes.get(internal)).accept(cn, ClassReader.EXPAND_FRAMES);
        int major = cn.version & 0xFFFF;
        List<String> why = new ArrayList<>();
        for (org.objectweb.asm.tree.MethodNode m : cn.methods) {
            boolean nops = false;
            for (AbstractInsnNode n : m.instructions) if (n.getOpcode() == Opcodes.NOP) nops = true;
            if (!nops) continue;
            String id = m.name + m.desc;
            if (major >= 51) {
                int k = 0;
                for (AbstractInsnNode n : m.instructions) {
                    if (n.getOpcode() >= 0) k++;
                    if (!(n instanceof org.objectweb.asm.tree.FrameNode f)) continue;
                    boolean atNop = false, dropped = false;
                    for (AbstractInsnNode x = n.getNext(); x != null; x = x.getNext()) {
                        if (x instanceof org.objectweb.asm.tree.FrameNode) { dropped = true; break; }
                        if (x.getOpcode() == Opcodes.NOP) { atNop = true; continue; }
                        if (x.getOpcode() >= 0) break;
                    }
                    if (!atNop) continue;
                    count(dropped ? "frames at nops dropped" : "frames at nops kept");
                    for (Object o : f.local) count("frame entry " + kindOf(o));
                    for (Object o : f.stack) count("frame entry " + kindOf(o));
                    String c = names(f);
                    if (dropped && c != null) why.add(id + ": the frame at the nop before instruction " + k + " is not kept, and names " + c);
                }
                for (org.objectweb.asm.tree.TryCatchBlockNode t : m.tryCatchBlocks) {
                    for (AbstractInsnNode n = t.start; n != null && n != t.end; n = n.getNext()) {
                        if (n.getOpcode() != Opcodes.NOP) continue;
                        count("nops in a range");
                        String c = stateNames(cn, m, n);
                        if (c != null) why.add(id + ": the type state at a nop in the range of the handler at " + m.instructions.indexOf(t.handler) + " names " + c);
                    }
                }
            } else if (major < 50) {
                count("methods below 50 with nops");
                Code c = new Code(classes, internal.replace('/', '.') + "#" + id);
                if (c.analysisError != null) { why.add(id + " (version " + major + "): the analysis fails: " + c.analysisError); continue; }
                boolean reached = false;
                for (int i = 0; i < c.insns.length; i++) if (c.nop(i) && !c.dead(i)) reached = true;
                if (!reached) continue;
                count("methods below 50 with a reached nop");
                for (int i = 0; i < c.insns.length && why.size() < 4; i++) {
                    if (c.dead(i)) continue;
                    Frame<T> f = c.frames[i];
                    for (int s = 0; s < f.getStackSize(); s++) if (f.getStack(s).ref()) why.add(id + " (version " + major + "): a path reaches a nop, and the reference " + f.getStack(s) + " on the stack at " + c.at(i));
                    for (int s = 0; s < f.getLocals(); s++) if (f.getLocal(s).ref()) why.add(id + " (version " + major + "): a path reaches a nop, and the reference " + f.getLocal(s) + " in slot " + s + " at " + c.at(i));
                }
            }
        }
        return why.isEmpty() ? null : String.join("; ", why);
    }

    /** The kind of an expanded frame entry: top, int, float, long, double, null, uninitializedThis, uninitialized, a primitive array, or the class it names. */
    static String kindOf(Object o) {
        if (o instanceof Integer i) return switch (i) { case 0 -> "top"; case 1 -> "int"; case 2 -> "float"; case 3 -> "double"; case 4 -> "long"; case 5 -> "null"; case 6 -> "uninitializedThis"; default -> "?" + i; };
        if (o instanceof String s) return classNamed(s) == null ? "primitive array" : "class";
        return "uninitialized";
    }

    /** The class or interface type that a frame entry names (an array's element type), or null when it names none. */
    static String classNamed(String s) {
        if (!s.startsWith("[")) return s;
        Type e = Type.getType(s).getElementType();
        return e.getSort() == Type.OBJECT ? s : null;
    }

    static String names(org.objectweb.asm.tree.FrameNode f) {
        for (Object o : f.local) if (o instanceof String s && classNamed(s) != null) return s + " in a local";
        for (Object o : f.stack) if (o instanceof String s && classNamed(s) != null) return s + " on the stack";
        return null;
    }

    static String names(Frame<BasicValue> f) {
        for (int s = 0; s < f.getLocals(); s++) { String c = classNamed(f.getLocal(s)); if (c != null) return c + " in slot " + s; }
        for (int s = 0; s < f.getStackSize(); s++) { String c = classNamed(f.getStack(s)); if (c != null) return c + " on the stack at " + s; }
        return null;
    }

    static String classNamed(BasicValue v) {
        Type t = v == null ? null : v.getType();
        if (t == null) return null;
        if (t.getSort() == Type.OBJECT) return t.getInternalName().equals("null") || t.getInternalName().startsWith("uninitialized") ? null : t.getInternalName();
        if (t.getSort() == Type.ARRAY) return classNamed(t.getDescriptor());
        return null;
    }

    /** The type state at a nop, named class or null: the frame at the nop, or the straight walk from the last frame before it (or the initial frame). */
    static String stateNames(ClassNode cn, org.objectweb.asm.tree.MethodNode m, AbstractInsnNode nop) {
        AbstractInsnNode from = null;
        for (AbstractInsnNode n = nop.getPrevious(); n != null; n = n.getPrevious()) {
            if (n instanceof org.objectweb.asm.tree.FrameNode) { from = n; break; }
        }
        Frame<BasicValue> f = new Frame<>(m.maxLocals, m.maxStack);
        for (int i = 0; i < m.maxLocals; i++) f.setLocal(i, BasicValue.UNINITIALIZED_VALUE);
        if (from != null) fill(f, (org.objectweb.asm.tree.FrameNode) from);
        else {
            int i = 0;
            if ((m.access & Opcodes.ACC_STATIC) == 0) f.setLocal(i++, new BasicValue(Type.getObjectType(m.name.equals("<init>") ? "uninitializedThis" : cn.name)));
            for (Type t : Type.getArgumentTypes(m.desc)) { f.setLocal(i, new Typed().newValue(t)); i += t.getSize(); }
        }
        Typed in = new Typed();
        for (AbstractInsnNode n = from == null ? m.instructions.getFirst() : from.getNext(); n != nop; n = n.getNext()) {
            if (n.getOpcode() < 0) continue;
            int op = n.getOpcode();
            if (n instanceof JumpInsnNode && op == Opcodes.GOTO || n instanceof TableSwitchInsnNode || n instanceof LookupSwitchInsnNode || op == Opcodes.ATHROW || op == Opcodes.RET || (op >= Opcodes.IRETURN && op <= Opcodes.RETURN)) return "an undefined state (no frame after the " + org.objectweb.asm.util.Printer.OPCODES[op].toLowerCase(java.util.Locale.ROOT) + " before it)";
            try { f.execute(n, in); } catch (AnalyzerException | RuntimeException e) { return "an undefined state (" + e + ")"; }
        }
        return names(f);
    }

    static void fill(Frame<BasicValue> f, org.objectweb.asm.tree.FrameNode fn) {
        int i = 0;
        for (Object o : fn.local) { BasicValue v = valueOf(o); f.setLocal(i++, v); if (v.getSize() == 2) f.setLocal(i++, BasicValue.UNINITIALIZED_VALUE); }
        f.clearStack();
        for (Object o : fn.stack) f.push(valueOf(o));
    }

    static BasicValue valueOf(Object o) {
        if (o instanceof Integer i) return switch (i) { case 1 -> BasicValue.INT_VALUE; case 2 -> BasicValue.FLOAT_VALUE; case 3 -> BasicValue.DOUBLE_VALUE; case 4 -> BasicValue.LONG_VALUE; case 5 -> new BasicValue(Type.getObjectType("null")); case 6 -> new BasicValue(Type.getObjectType("uninitializedThis")); default -> BasicValue.UNINITIALIZED_VALUE; };
        if (o instanceof String s) return new BasicValue(Type.getObjectType(s));
        return new BasicValue(Type.getObjectType("uninitialized"));
    }

    /** ASM's basic interpreter with the reference types kept (as SimpleVerifier keeps them), for the straight walk of {@link #stateNames}; no class is loaded. */
    static final class Typed extends org.objectweb.asm.tree.analysis.BasicInterpreter {
        Typed() { super(Opcodes.ASM9); }
        @Override public BasicValue newValue(Type t) {
            if (t == null) return BasicValue.UNINITIALIZED_VALUE;
            return t.getSort() == Type.OBJECT || t.getSort() == Type.ARRAY ? new BasicValue(t) : super.newValue(t);
        }
    }

    /**
     * Other methods (7.1): whether a nop of a method other than {@code self} can change the verdict of the callee {@code callee}: the
     * callee is another method, and it or a method it reaches through calls among the map's methods, other than {@code self}, holds
     * a nop. (A callee whose verdict follows only {@code self}'s, through a cycle of calls, changes {@code self}'s record through
     * its own nops, which the text's cases do not name.)
     */
    static boolean nopsElsewhere(Map<String, byte[]> classes, String callee, String self) {
        if (callee.equals(self)) return false;
        Map<String, List<String>> calls = new java.util.HashMap<>();
        Set<String> withNops = new HashSet<>();
        for (var e : classes.entrySet()) {
            ClassNode cn = new ClassNode();
            new ClassReader(e.getValue()).accept(cn, ClassReader.SKIP_DEBUG | ClassReader.SKIP_FRAMES);
            for (org.objectweb.asm.tree.MethodNode m : cn.methods) {
                String id = e.getKey().replace('/', '.') + "#" + m.name + m.desc;
                List<String> out = new ArrayList<>();
                for (AbstractInsnNode n : m.instructions) {
                    if (n instanceof MethodInsnNode mi) out.add(mi.owner.replace('/', '.') + "#" + mi.name + mi.desc);
                    if (n.getOpcode() == Opcodes.NOP) withNops.add(id);
                }
                calls.put(id, out);
            }
        }
        java.util.ArrayDeque<String> work = new java.util.ArrayDeque<>(List.of(callee));
        Set<String> seen = new HashSet<>();
        while (!work.isEmpty()) {
            String x = work.pop();
            if (!seen.add(x)) continue;
            if (!x.equals(self) && withNops.contains(x)) return true;
            work.addAll(calls.getOrDefault(x, List.of()));
        }
        return false;
    }

    // ------------------------------------------------------------------ the facts the six cases name

    /** Whether the instruction at the offset (with the nops) is a nop. */
    static boolean nopAt(Code c, int at) {
        for (int k = 0; k < c.insns.length; k++) if (c.at(k) == at) return c.nop(k);
        return false;
    }

    /** Case 4: the index of the lowest-offset instruction that no path reaches (no frame), leaving out the nops when asked; null when none. */
    static Integer lowestDead(Code c, boolean skipNops) {
        for (int k = 0; k < c.insns.length; k++) if (c.dead(k) && !(skipNops && c.nop(k))) return k;
        return null;
    }

    /** Case 2: for each block that ends with a nop and holds an instruction that is not a nop, "line of that nop/line of the last other one". */
    static Set<String> flushLines(Code c) {
        Set<String> out = new HashSet<>();
        for (int k = 0; k < c.insns.length; k++) {
            if (!c.nop(k) || !c.last(k) || c.dead(k)) continue;
            int x = k;   // back to the last instruction of the block that is not a nop: none when the block is nops alone
            while (c.nop(x)) { if (c.first(x)) { x = -1; break; } x--; }
            if (x >= 0) out.add(c.line(k) + "/" + c.line(x));
        }
        return out;
    }

    /** Case 3: the calls with a result of one word (two for `pop2`: J) that nops alone separate from a `pop` (`pop2`) in one block. */
    static int callNopPops(Code c) {
        int count = 0;
        for (int k = 0; k < c.insns.length; k++) {
            if (!(c.insns[k] instanceof MethodInsnNode m) || m.name.equals("<init>") || c.dead(k)) continue;
            Type ret = Type.getReturnType(m.desc);
            if (ret.getSort() == Type.VOID || !c.nop(k + 1) || c.first(k + 1)) continue;
            int x = k + 1;
            boolean sameBlock = true;
            while (c.nop(x)) { if (c.first(x)) sameBlock = false; x++; }
            if (!sameBlock || x >= c.insns.length || c.first(x)) continue;
            int op = c.insns[x].getOpcode();
            if ((op == Opcodes.POP && ret.getSize() == 1 && ret.getSort() != Type.FLOAT) || (op == Opcodes.POP2 && ret.getSort() == Type.LONG)) count++;
        }
        return count;
    }

    /** Case 5: the offsets of the `ldc`s of a `String` that nops alone separate, in one block, from the call of L29 or L35. */
    static Set<Integer> ldcNopCalls(Code c) {
        Set<Integer> out = new TreeSet<>();
        for (int k = 0; k < c.insns.length; k++) {
            if (!(c.insns[k] instanceof LdcInsnNode l) || !(l.cst instanceof String) || !c.nop(k + 1) || c.first(k + 1)) continue;
            int x = k + 1;
            boolean sameBlock = true;
            while (c.nop(x)) { if (c.first(x)) sameBlock = false; x++; }
            if (!sameBlock || x >= c.insns.length || c.first(x) || !(c.insns[x] instanceof MethodInsnNode m)) continue;
            boolean l29 = m.getOpcode() == Opcodes.INVOKESTATIC && m.owner.equals("kotlin/jvm/internal/Intrinsics")
                    && (m.name.equals("checkNotNullParameter") || m.name.equals("checkNotNullExpressionValue")) && m.desc.equals("(Ljava/lang/Object;Ljava/lang/String;)V");
            boolean l35 = m.getOpcode() == Opcodes.INVOKESPECIAL && m.name.equals("<init>") && m.desc.equals("(Ljava/lang/String;)V") && throwable(c.classes, m.owner);
            if (l29 || l35) out.add(c.at(k));
        }
        return out;
    }

    static boolean throwable(Map<String, byte[]> classes, String name) {
        Set<String> seen = new HashSet<>();
        String x = name;
        while (x != null && seen.add(x)) {
            if (classes.containsKey(x)) { ClassNode cn = new ClassNode(); new ClassReader(classes.get(x)).accept(cn, ClassReader.SKIP_CODE); x = cn.superName; continue; }
            try { return Throwable.class.isAssignableFrom(Class.forName(x.replace('/', '.'), false, ClassLoader.getPlatformClassLoader())); }
            catch (ClassNotFoundException e) { return false; }
        }
        return false;
    }

    /** An object class (2.6, as this set builds them): in the class map, with every superclass in it up to java/lang/Object. */
    static boolean objectClass(Map<String, byte[]> classes, String name) {
        Set<String> seen = new HashSet<>();
        String x = name;
        while (classes.containsKey(x) && seen.add(x)) {
            ClassNode cn = new ClassNode();
            new ClassReader(classes.get(x)).accept(cn, ClassReader.SKIP_CODE);
            if ((cn.access & Opcodes.ACC_INTERFACE) != 0 && !x.equals(name)) return false;
            if ("java/lang/Object".equals(cn.superName)) return true;
            x = cn.superName;
        }
        return false;
    }

    // ------------------------------------------------------------------ the set's own analysis (L22, L30)

    /** k: I J F D RET NULL ARR CLS OTHER TOP; d: the descriptor of an array or the internal name of a class. */
    record T(String k, String d) implements Value {
        public int getSize() { return k.equals("J") || k.equals("D") ? 2 : 1; }
        boolean ref() { return switch (k) { case "NULL", "ARR", "CLS", "OTHER" -> true; default -> false; }; }
        static T of(String k) { return new T(k, null); }
        @Override public String toString() { return d == null ? k : k + "(" + d + ")"; }
    }

    static final class Types extends Interpreter<T> {
        final Map<String, byte[]> classes; final String owner; final boolean ctor;
        Types(Map<String, byte[]> classes, String owner, boolean ctor) { super(Opcodes.ASM9); this.classes = classes; this.owner = owner; this.ctor = ctor; }

        T ofType(Type t) {
            if (t == null) return T.of("TOP");
            return switch (t.getSort()) {
                case Type.VOID -> null;
                case Type.BOOLEAN, Type.CHAR, Type.BYTE, Type.SHORT, Type.INT -> T.of("I");
                case Type.LONG -> T.of("J");
                case Type.FLOAT -> T.of("F");
                case Type.DOUBLE -> T.of("D");
                case Type.ARRAY -> t.getElementType().getSort() != Type.OBJECT ? new T("ARR", t.getDescriptor()) : new T("OTHER", t.getDescriptor());
                case Type.OBJECT -> objectClass(classes, t.getInternalName()) ? new T("CLS", t.getInternalName()) : new T("OTHER", t.getInternalName());
                default -> T.of("OTHER");
            };
        }

        @Override public T newValue(Type t) { return ofType(t); }
        @Override public T newEmptyValue(int local) { return T.of("TOP"); }
        @Override public T newExceptionValue(org.objectweb.asm.tree.TryCatchBlockNode t, Frame<T> f, Type type) { return T.of("OTHER"); }

        @Override public T newOperation(AbstractInsnNode insn) {
            switch (insn.getOpcode()) {
                case Opcodes.ACONST_NULL: return T.of("NULL");
                case Opcodes.ICONST_M1: case Opcodes.ICONST_0: case Opcodes.ICONST_1: case Opcodes.ICONST_2: case Opcodes.ICONST_3:
                case Opcodes.ICONST_4: case Opcodes.ICONST_5: case Opcodes.BIPUSH: case Opcodes.SIPUSH: return T.of("I");
                case Opcodes.LCONST_0: case Opcodes.LCONST_1: return T.of("J");
                case Opcodes.FCONST_0: case Opcodes.FCONST_1: case Opcodes.FCONST_2: return T.of("F");
                case Opcodes.DCONST_0: case Opcodes.DCONST_1: return T.of("D");
                case Opcodes.LDC: {
                    Object k = ((LdcInsnNode) insn).cst;
                    return k instanceof Integer ? T.of("I") : k instanceof Long ? T.of("J") : k instanceof Float ? T.of("F") : k instanceof Double ? T.of("D") : T.of("OTHER");
                }
                case Opcodes.JSR: return T.of("RET");
                case Opcodes.GETSTATIC: return ofType(Type.getType(((FieldInsnNode) insn).desc));
                case Opcodes.NEW: return ofType(Type.getObjectType(((TypeInsnNode) insn).desc));   // L30: uninitialized(o) has the class type of the new
                default: throw new IllegalStateException("newOperation " + insn.getOpcode());
            }
        }

        @Override public T copyOperation(AbstractInsnNode insn, T v) { return v; }

        @Override public T unaryOperation(AbstractInsnNode insn, T v) {
            switch (insn.getOpcode()) {
                case Opcodes.INEG: case Opcodes.IINC: case Opcodes.L2I: case Opcodes.F2I: case Opcodes.D2I: case Opcodes.I2B: case Opcodes.I2C:
                case Opcodes.I2S: case Opcodes.ARRAYLENGTH: case Opcodes.INSTANCEOF: return T.of("I");
                case Opcodes.LNEG: case Opcodes.I2L: case Opcodes.F2L: case Opcodes.D2L: return T.of("J");
                case Opcodes.FNEG: case Opcodes.I2F: case Opcodes.L2F: case Opcodes.D2F: return T.of("F");
                case Opcodes.DNEG: case Opcodes.I2D: case Opcodes.L2D: case Opcodes.F2D: return T.of("D");
                case Opcodes.GETFIELD: return ofType(Type.getType(((FieldInsnNode) insn).desc));
                case Opcodes.NEWARRAY: {
                    int t = ((IntInsnNode) insn).operand;
                    String d = switch (t) { case Opcodes.T_BOOLEAN -> "[Z"; case Opcodes.T_CHAR -> "[C"; case Opcodes.T_BYTE -> "[B"; case Opcodes.T_SHORT -> "[S";
                        case Opcodes.T_INT -> "[I"; case Opcodes.T_LONG -> "[J"; case Opcodes.T_FLOAT -> "[F"; default -> "[D"; };
                    return new T("ARR", d);
                }
                case Opcodes.ANEWARRAY: return ofType(Type.getType("[" + Type.getObjectType(((TypeInsnNode) insn).desc).getDescriptor()));
                case Opcodes.CHECKCAST: return v;   // L36: the entry stays as it is
                default: return null;   // branches, switches, returns, putstatic, athrow, monitors: no value
            }
        }

        @Override public T binaryOperation(AbstractInsnNode insn, T a, T b) {
            switch (insn.getOpcode()) {
                case Opcodes.IALOAD: case Opcodes.BALOAD: case Opcodes.CALOAD: case Opcodes.SALOAD: case Opcodes.IADD: case Opcodes.ISUB:
                case Opcodes.IMUL: case Opcodes.IDIV: case Opcodes.IREM: case Opcodes.ISHL: case Opcodes.ISHR: case Opcodes.IUSHR:
                case Opcodes.IAND: case Opcodes.IOR: case Opcodes.IXOR: case Opcodes.LCMP: case Opcodes.FCMPL: case Opcodes.FCMPG:
                case Opcodes.DCMPL: case Opcodes.DCMPG: return T.of("I");
                case Opcodes.LALOAD: case Opcodes.LADD: case Opcodes.LSUB: case Opcodes.LMUL: case Opcodes.LDIV: case Opcodes.LREM:
                case Opcodes.LSHL: case Opcodes.LSHR: case Opcodes.LUSHR: case Opcodes.LAND: case Opcodes.LOR: case Opcodes.LXOR: return T.of("J");
                case Opcodes.FALOAD: case Opcodes.FADD: case Opcodes.FSUB: case Opcodes.FMUL: case Opcodes.FDIV: case Opcodes.FREM: return T.of("F");
                case Opcodes.DALOAD: case Opcodes.DADD: case Opcodes.DSUB: case Opcodes.DMUL: case Opcodes.DDIV: case Opcodes.DREM: return T.of("D");
                case Opcodes.AALOAD: return a.k().equals("ARR") && a.d().startsWith("[[") ? new T("ARR", a.d().substring(1)) : a.k().equals("OTHER") && a.d() != null && a.d().startsWith("[") ? ofType(Type.getType(a.d().substring(1))) : T.of("OTHER");
                default: return null;
            }
        }

        @Override public T ternaryOperation(AbstractInsnNode insn, T a, T b, T c) { return null; }

        @Override public T naryOperation(AbstractInsnNode insn, List<? extends T> values) {
            if (insn.getOpcode() == Opcodes.MULTIANEWARRAY) return ofType(Type.getType(((MultiANewArrayInsnNode) insn).desc));
            if (insn.getOpcode() == Opcodes.INVOKEDYNAMIC) return ofType(Type.getReturnType(((org.objectweb.asm.tree.InvokeDynamicInsnNode) insn).desc));
            return ofType(Type.getReturnType(((MethodInsnNode) insn).desc));
        }

        @Override public void returnOperation(AbstractInsnNode insn, T value, T expected) { }

        @Override public T merge(T a, T b) {
            if (Objects.equals(a, b)) return a;
            if (a.k().equals("NULL") && b.ref()) return b;
            if (b.k().equals("NULL") && a.ref()) return a;
            if (a.ref() && b.ref()) return new T("OTHER", "merge");
            return T.of("TOP");
        }
    }

    private Klass() {}
}
