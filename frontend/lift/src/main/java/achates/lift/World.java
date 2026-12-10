package achates.lift;

import achates.ir.Ir;
import java.io.IOException;
import java.io.InputStream;
import java.lang.module.ModuleReader;
import java.lang.module.ModuleReference;
import java.net.URI;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Deque;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldNode;
import org.objectweb.asm.tree.InsnNode;
import org.objectweb.asm.tree.LdcInsnNode;
import org.objectweb.asm.tree.MethodInsnNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.VarInsnNode;

/**
 * The classes of a run, as {@code docs/ir-spec.md} 2.6 and section 6 (L30 to L37) ask about them: which class files were read and
 * from where, which classes are <em>platform</em>, <em>analysed</em>, <em>throwable</em>, <em>object classes</em>,
 * <em>predefined</em> and <em>modeled exception classes</em>, how a field is resolved (JVMS 5.4.3.2) and whether one class is
 * assignable to another. Every answer is read from class files: the run's class path for every class that is not the JDK's, and
 * the runtime image of the JDK that runs the tool for the JDK's own ("the superclasses of a platform class are the JDK's own").
 * Class-file inspection loads and initializes no class. The JVM verifier uses its separate scratch loader.
 *
 * <p>A {@link World} made with {@code objects == false} is the world of M3: no class is an object class, so nothing of this
 * class changes what the lifter writes for a method that M3 lifts or refuses. The reading of the class path is shared by both.
 *
 * <p>A question that a missing class file leaves open is answered {@link Tri#UNKNOWN}, and the lifter takes it as the sound
 * direction: it lifts only on {@link Tri#YES} (or refuses on {@link Tri#NO} and {@link Tri#UNKNOWN} alike).
 */
final class World {
    /** The answer to a question that a class file may leave open. */
    enum Tri {
        YES,
        NO,
        UNKNOWN
    }

    /** Where a class file was read from. */
    enum Origin {
        /** The runtime image of the JDK that runs the tool: a platform class. */
        JDK,
        /** An element of the class path that is the pinned Kotlin standard library: a platform class. */
        LIBRARY,
        /** Any other element of the class path, whether its record can be written or not. */
        ANALYSED
    }

    /** A class file that was read, its parsed form, and where it came from. */
    record Known(ClassNode node, byte[] bytes, Origin origin) {}

    /** The twelve exception classes of PLAN D11 ({@code docs/naming.md}, "Exceptions"; 2.6: <em>predefined</em>). */
    static final Set<String> PREDEFINED = Set.of(
            "java/lang/Throwable",
            "java/lang/Exception",
            "java/lang/RuntimeException",
            "java/lang/NullPointerException",
            "java/lang/ArithmeticException",
            "java/lang/IndexOutOfBoundsException",
            "java/lang/ArrayIndexOutOfBoundsException",
            "java/lang/NegativeArraySizeException",
            "java/lang/ArrayStoreException",
            "java/lang/IllegalArgumentException",
            "java/lang/IllegalStateException",
            "java/lang/UnsupportedOperationException");

    static final String OBJECT = "java/lang/Object";
    static final String THROWABLE = "java/lang/Throwable";
    static final String RECORD = "java/lang/Record";

    private final ClassPath classPath;
    private final boolean objects;
    final ExtractedConstants constants = new ExtractedConstants(this);
    /** Class path reads by internal name; {@code null} for a class that no element has. */
    private final Map<String, Known> read = new HashMap<>();
    private final Set<String> absent = new HashSet<>();
    private final Map<String, Optional<Known>> jdk = new HashMap<>();
    private final Map<String, Optional<URI>> jdkResources = new HashMap<>();
    private final Map<String, Walked<Tri>> throwable = new HashMap<>();
    private final Map<String, Walked<Boolean>> modeled = new HashMap<>();
    private ClosedTrees closedTrees;
    private Delegations delegations;

    Delegations delegations() {
        if (delegations == null) delegations = new Delegations(this);
        return delegations;
    }

    ClosedTrees trees() throws LiftFailure {
        if (closedTrees == null) closedTrees = new ClosedTrees(this);
        return closedTrees;
    }

    /** A memoized walk's answer and the classes the walk visited, which J7's H counts at every question, the memo's answers included. */
    private record Walked<T>(T answer, int visited) {}
    private boolean indexed;
    private final Set<String> unwritable = new HashSet<>();
    private final Map<String, List<String>> subclasses = new HashMap<>();

    /** L18: carry a crash across ClassPath's checked-I/O interface without making it an IOException. */
    static final class IndexFailure extends RuntimeException {
        @java.io.Serial private static final long serialVersionUID = 1L;
        final LiftFailure failure;
        IndexFailure(LiftFailure failure) { super(failure); this.failure = failure; }
    }

    /**
     * L18: the index's decided stop (2.6, "Stops and their order": a class file that the shared reader refuses, or CP1 to CP4 and P2k)
     * as ClassPath's checked I/O; every lookup of a stopped index raises it. The lifter's readers throw the {@link LiftFailure} (CF3).
     */
    static final class IndexStop extends IOException {
        @java.io.Serial private static final long serialVersionUID = 1L;
        final LiftFailure failure;
        IndexStop(LiftFailure failure) { super(failure.getMessage(), failure); this.failure = failure; }
    }

    /** The index's stop, decided or internal, as the checked or unchecked carrier of L18. */
    static IOException carry(LiftFailure failure) {
        if (failure.internal()) {
            throw new IndexFailure(failure);
        }
        return new IndexStop(failure);
    }

    /** {@link ClassPath#find}, with the index's stop thrown as its {@link LiftFailure} (CF3's form). */
    static Optional<byte[]> find(ClassPath classPath, String binaryName) throws IOException, LiftFailure {
        try {
            return classPath.find(binaryName);
        } catch (IndexFailure e) {
            throw e.failure;
        } catch (IndexStop e) {
            throw e.failure;
        }
    }

    /** Read all analysed class files, independently of entries and closure (2.6, L34). Never initialize a class. */
    void index() throws LiftFailure {
        if (indexed) {
            return;
        }
        Set<String> names;
        try {
            names = classPath.classes();
        } catch (IndexFailure e) {
            throw e.failure;
        } catch (IndexStop e) {
            throw e.failure;
        } catch (IOException | java.io.UncheckedIOException e) {
            throw new LiftFailure("class path", "the class path cannot be read: " + e.getMessage(), e);
        }
        for (String name : names.stream().sorted(MethodIds::compareUtf8).toList()) {
            String c = internal(name);
            if (jdkClass(c)) {
                continue;
            }
            Known k = classFile(c);
            if (k == null) {
                throw new LiftFailure(name, "an enumerated class file cannot be read");
            }
            if (!objects || k.origin() != Origin.ANALYSED
                    || ((k.node().version & 0xffff) >= Opcodes.V9 && (k.node().access & Opcodes.ACC_MODULE) != 0)) {
                continue;
            }
            if (!writable(k.node())) {
                unwritable.add(c);
            }
            if (k.node().superName != null) {
                subclasses.computeIfAbsent(k.node().superName, x -> new ArrayList<>()).add(c);
            }
        }
        // A missing subclass record must not make any analysed superclass look like a leaf.
        Deque<String> todo = new ArrayDeque<>(unwritable);
        while (!todo.isEmpty()) {
            Known k = read.get(todo.poll());
            if (k == null || k.node().superName == null) {
                continue;
            }
            Known sup = read.get(k.node().superName);
            if (sup != null && sup.origin() == Origin.ANALYSED && unwritable.add(sup.node().name)) {
                todo.add(sup.node().name);
            }
        }
        indexed = true;
    }

    List<Known> analysedClasses() throws LiftFailure {
        index();
        return read.values().stream().filter(k -> k.origin() == Origin.ANALYSED
                        && ((k.node().version & 0xffff) < Opcodes.V9 || (k.node().access & Opcodes.ACC_MODULE) == 0))
                .sorted(java.util.Comparator.comparing(k -> binary(k.node().name), MethodIds::compareUtf8)).toList();
    }

    List<String> subclasses(String internalName) throws LiftFailure {
        index();
        return List.copyOf(subclasses.getOrDefault(internalName, List.of()));
    }

    boolean canWrite(String internalName) throws LiftFailure {
        index();
        Known k = known(internalName);
        return k != null && writable(k.node()) && !unwritable.contains(internalName);
    }

    /**
     * @param objects false for the world of M3: no class is an object class, no exception class is modeled
     */
    World(ClassPath classPath, boolean objects) {
        this.classPath = classPath;
        this.objects = objects;
    }

    private static final World M3 = new World(name -> Optional.empty(), false);

    /** The world of M3: nothing is read, and no class is an object class. It is shared: with no object class no question reads a class file, so it holds no state. */
    static World m3() {
        return M3;
    }

    /** True for the world of M4, in which an object class is an IR type. */
    boolean objects() {
        return objects;
    }

    /** {@code p.A$B} for {@code p/A$B}. */
    static String binary(String internalName) {
        return internalName.replace('/', '.');
    }

    /** {@code p/A$B} for {@code p.A$B}. */
    static String internal(String binaryName) {
        return binaryName.replace('.', '/');
    }

    // ---- reading ----

    /**
     * Seeds the world with a class file that the lifter has read already (an entry's class), so that every question about it is
     * answered from the bytes that are translated.
     */
    void adopt(String internalName, byte[] bytes, ClassNode node) throws LiftFailure {
        if (!read.containsKey(internalName)) {
            read.put(internalName, new Known(node, bytes, platformElement(internalName) ? Origin.LIBRARY : Origin.ANALYSED));
        }
    }

    private boolean platformElement(String internalName) throws LiftFailure {
        try {
            return classPath.platform(binary(internalName));
        } catch (IndexFailure e) {
            throw e.failure;
        } catch (IndexStop e) {
            throw e.failure;
        } catch (IOException e) {
            throw new LiftFailure(binary(internalName), "the class path cannot be read: " + e.getMessage(), e);
        }
    }

    /**
     * The class file of {@code internalName} on the class path, read once ({@link LiftFailure} when it cannot be read or says it is
     * another class); null when no element has it. The JDK's classes are not here: the platform loader has them first, and
     * {@code java.*} is never read from the class path (L12, A6). The origin is {@link Origin#LIBRARY} or {@link Origin#ANALYSED}.
     */
    Known classFile(String internalName) throws LiftFailure {
        return classFile(internalName, binary(internalName));
    }

    /** {@link #classFile(String)}, naming {@code what} (a method id, say) in the message of a failure. */
    Known classFile(String internalName, String what) throws LiftFailure {
        Known have = read.get(internalName);
        if (have != null) {
            return have;
        }
        if (absent.contains(internalName)) {
            return null;
        }
        Optional<byte[]> found;
        try {
            found = find(classPath, binary(internalName));
        } catch (IOException e) {
            throw new LiftFailure(what, "the class path cannot be read: " + e.getMessage(), e);
        }
        if (found.isEmpty()) {
            absent.add(internalName);
            return null;
        }
        ClassNode node = ClassFiles.parse(binary(internalName), found.get());
        if (!node.name.equals(internalName)) {
            throw new LiftFailure(what, "the class file says it is " + binary(node.name) + ", not " + binary(internalName));
        }
        Known k = new Known(node, found.get(), platformElement(internalName) ? Origin.LIBRARY : Origin.ANALYSED);
        read.put(internalName, k);
        return k;
    }

    /**
     * Whether a system module in the program's default boot layer has the class (2.6, platform; L12, G2, KS4).
     * Compute that layer from the image, independently of the tool's module options (O7). An unresolved module leaves its names
     * to the class path. A package match alone is insufficient: the exact class resource must exist.
     * {@code module-info.class} is a module descriptor (JVMS 4.1), never a JDK class. No class is loaded or initialized.
     */
    boolean jdkClass(String internalName) throws LiftFailure {
        return jdkResource(internalName).isPresent();
    }

    private Optional<URI> jdkResource(String internalName) throws LiftFailure {
        if (internalName.equals("module-info")) return Optional.empty();
        Optional<URI> cached = jdkResources.get(internalName);
        if (cached != null) return cached;
        int slash = internalName.lastIndexOf('/');
        String pkg = slash < 0 ? "" : internalName.substring(0, slash).replace('/', '.');
        Optional<URI> result = Optional.empty();
        try {
            for (ModuleReference module : JdkModules.byPackage().getOrDefault(pkg, List.of())) {
                try (ModuleReader reader = module.open()) {
                    result = reader.find(internalName + ".class");
                }
                if (result.isPresent()) break;
            }
        } catch (IOException e) {
            throw new LiftFailure(binary(internalName), "the JDK image cannot be inspected: " + e.getMessage(), e);
        }
        jdkResources.put(internalName, result);
        return result;
    }

    /** The class file of a class of the JDK, read when a question about its superclasses or its fields needs it (not to say that it is the JDK's). */
    private Optional<Known> jdkFile(String internalName) throws LiftFailure {
        Optional<Known> cached = jdk.get(internalName);
        if (cached != null) {
            return cached;
        }
        Optional<Known> result = Optional.empty();
        Optional<URI> resource = jdkResource(internalName);
        if (resource.isPresent()) {
            try (InputStream in = resource.get().toURL().openStream()) {
                byte[] bytes = in.readAllBytes();
                result = Optional.of(new Known(ClassFiles.parse(binary(internalName), bytes), bytes, Origin.JDK));
            } catch (LiftFailure e) {
                if (e.internal() || ClassFiles.runStop(e)) { throw e; }
                result = Optional.empty(); // CF3: CF1, CF2 and CF4 in a lazy image read give no answer
            } catch (IOException e) {
                result = Optional.empty(); // an unreadable image gives no answer, never a class-path replacement
            }
        }
        jdk.put(internalName, result);
        return result;
    }

    /**
     * The class file that stands for {@code internalName} in every question about the classes of a run: the JDK's, else the
     * class path's, including classes that the IR cannot write (2.6). Null when no class file is found.
     */
    Known known(String internalName) throws LiftFailure {
        if (jdkClass(internalName)) {
            return jdkFile(internalName).orElse(null); // image origin holds even when its content gives no answer
        }
        return classFile(internalName);
    }

    /** A platform class (2.6): a class of the JDK, or one read from the pinned Kotlin standard library. */
    boolean platform(String internalName) throws LiftFailure {
        if (jdkClass(internalName)) {
            return true;
        }
        Known k = known(internalName);
        return k != null && k.origin() != Origin.ANALYSED;
    }

    /**
     * An analysed class (2.6): its class file was read from an element of the class path that is not the pinned Kotlin standard
     * library. A class that cannot be written still counts as analysed.
     */
    boolean analysed(String internalName) throws LiftFailure {
        if (!objects || jdkClass(internalName)) {
            return false; // the JDK's classes are platform classes, and are not parsed to say so
        }
        Known k = known(internalName);
        return k != null && k.origin() == Origin.ANALYSED
                && ((k.node().version & 0xffff) < Opcodes.V9 || (k.node().access & Opcodes.ACC_MODULE) == 0);
    }

    /** Whether the IR can write the class: 2.2's rule for its name, its superclass's and the fields' names and descriptors. */
    static boolean writable(ClassNode cn) {
        if (!className(cn.name)) {
            return false;
        }
        if (cn.superName != null && !className(cn.superName)) {
            return false;
        }
        Set<String> instanceNames = new HashSet<>();
        for (FieldNode f : cn.fields) {
            if (!MethodIds.validPart(f.name) || !fieldDescriptor(f.desc)) {
                return false;
            }
            if ((f.access & Opcodes.ACC_STATIC) == 0 && !instanceNames.add(f.name)) {
                return false; // The IR addresses a field by declaring class and name, not descriptor (V-CLS-1).
            }
        }
        return true;
    }

    /** An internal class name whose every part between {@code /} is a valid part of 2.2. */
    static boolean className(String internalName) {
        if (internalName.isEmpty()) {
            return false;
        }
        for (String part : internalName.split("/", -1)) {
            if (!MethodIds.validPart(part)) {
                return false;
            }
        }
        return true;
    }

    /** A field descriptor whose class names follow 2.2 ({@code F} and {@code Ljava/lang/String;} are fine: any descriptor is). */
    static boolean fieldDescriptor(String desc) {
        int i = 0;
        while (i < desc.length() && desc.charAt(i) == '[') {
            i++;
        }
        if (i >= desc.length()) {
            return false;
        }
        char c = desc.charAt(i);
        if (c == 'L') {
            return desc.endsWith(";") && desc.length() > i + 2 && className(desc.substring(i + 1, desc.length() - 1));
        }
        return i + 1 == desc.length() && "ZBCSIJFD".indexOf(c) >= 0;
    }

    // ---- throwable, object, predefined and modeled classes (2.6) ----

    /**
     * Whether {@code java.lang.Throwable} is among the superclasses of the class (2.6: the superclasses of a class come from its
     * class file, and from the first platform class on from the JDK, which here is the same file). A class that no class file
     * is found for, or whose chain is cut or loops, is {@link Tri#UNKNOWN}.
     */
    Tri throwable(String internalName) throws LiftFailure {
        Walked<Tri> have = throwable.get(internalName);
        if (have != null) {
            Meter.visited(have.visited());
            return have.answer();
        }
        Tri result = Tri.NO;
        Set<String> seen = new HashSet<>();
        String c = internalName;
        int visited = 0;
        while (true) {
            visited++;
            if (c.equals(THROWABLE)) {
                result = Tri.YES;
                break;
            }
            if (c.equals(OBJECT)) {
                break;
            }
            Known k = known(c);
            if (k == null || k.node().superName == null || !seen.add(c)) {
                result = Tri.UNKNOWN;
                break;
            }
            c = k.node().superName;
        }
        throwable.put(internalName, new Walked<>(result, visited));
        Meter.visited(visited);
        return result;
    }

    /**
     * An object class (2.6): an analysed class that is not a throwable class. Its type is an IR type. It can be final, a class that
     * is not final, abstract or an interface; which of them the checker accepts is its own rule. The world of M3 has none.
     */
    boolean objectClass(String internalName) throws LiftFailure {
        return objects && analysed(internalName) && canWrite(internalName) && throwable(internalName) == Tri.NO;
    }

    /** An object class of kind {@code final} or {@code class}: the classes that {@code new} can make (V-NEW-2). */
    boolean instantiable(String internalName) throws LiftFailure {
        if (!objectClass(internalName)) {
            return false;
        }
        int access = known(internalName).node().access;
        return (access & (Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT)) == 0;
    }

    /** A predefined class (2.6): one of the twelve exception classes of D11. */
    static boolean predefined(String internalName) {
        return PREDEFINED.contains(internalName);
    }

    /**
     * Whether the class is an interface, or its class file was not read (the answer is open, and the sound direction is the same). The verifier
     * takes a value of any class where an interface is expected (JVMS 4.10.1.2, assumption A12), so nothing is known of the class of an object
     * that the analysis types with one (L36).
     */
    boolean mayBeInterface(String internalName) throws LiftFailure {
        Known k = known(internalName);
        return k == null || (k.node().access & Opcodes.ACC_INTERFACE) != 0;
    }

    /** An analysed throwable class: the classes that a {@code new} refuses with {@code UNSUPPORTED_TYPE} unless they are modeled. */
    boolean analysedThrowable(String internalName) throws LiftFailure {
        return analysed(internalName) && canWrite(internalName) && throwable(internalName) == Tri.YES;
    }

    /**
     * A modeled exception class (2.6): a predefined class, or an analysed throwable class whose superclass chain, followed through
     * analysed classes, reaches a predefined class, whose own name the value format can spell (docs/value-format.md 7), whose constructors are
     * trivial (L35), that declares no {@code fillInStackTrace()}
     * (every constructor of {@code Throwable} calls it, so an override of it would run when the model says nothing runs) and whose chain
     * links: each constructor calls a constructor that its superclass declares and that it can call, and the superclass is not final and is
     * accessible to its subclass (a class that the JVM could not load, or whose constructor would throw a linkage error, is no exception that
     * a model can say). No class whose chain passes a class that is neither analysed nor predefined is modeled, so no {@code java.lang.Error}
     * and no subclass of it is: no model throws an {@code Error}. The world of M3 has none.
     */
    boolean modeledException(String internalName) throws LiftFailure {
        if (!objects) {
            return false;
        }
        if (predefined(internalName)) {
            return true;
        }
        Known library = known(internalName);
        if (library != null && library.origin() == Origin.LIBRARY) return libraryException(internalName);
        if (!canWrite(internalName) || !exceptionNameCodable(internalName)) {
            return false;
        }
        Walked<Boolean> have = modeled.get(internalName);
        if (have != null) {
            Meter.visited(have.visited());
            return have.answer();
        }
        boolean result = false;
        Set<String> seen = new HashSet<>();
        String c = internalName;
        boolean ok = true;
        int visited = 0;
        while (ok) {
            visited++;
            if (predefined(c)) {
                result = true;
                break;
            }
            if (!seen.add(c) || !analysedThrowable(c) || !chainLinks(known(c).node())) {
                break;
            }
            c = known(c).node().superName;
            ok = c != null;
        }
        modeled.put(internalName, new Walked<>(result, visited));
        Meter.visited(visited);
        return result;
    }

    /** KS4's single predicate, also exposed to the closure listing by LibraryExceptions. */
    boolean libraryException(String name) throws LiftFailure {
        if (!objects || !exceptionNameCodable(name)) return false;
        Set<String> seen = new HashSet<>();
        String current = name;
        while (current != null && seen.add(current)) {
            Meter.visited(1);
            if (predefined(current)) return !current.equals(name);
            Known k = known(current);
            if (k == null || k.origin() != Origin.LIBRARY || !canWrite(current)
                    || throwable(current) != Tri.YES || !chainLinks(k.node(), true)) return false;
            current = k.node().superName;
        }
        return false;
    }

    /** ASCII identifier segments, separated by slashes in an internal name (dots in the value format's binary name). */
    private static boolean exceptionNameCodable(String internalName) {
        boolean start = true;
        for (int i = 0; i < internalName.length(); i++) {
            char c = internalName.charAt(i);
            boolean letter = c >= 'A' && c <= 'Z' || c >= 'a' && c <= 'z' || c == '_' || c == '$';
            if (start ? !letter : !(letter || c >= '0' && c <= '9' || c == '/')) {
                return false;
            }
            start = c == '/';
        }
        return !start;
    }

    /** The descriptor of the method that {@code Throwable}'s constructors call on the object that they build (L35). */
    private static final String FILL_IN_STACK_TRACE = "()Ljava/lang/Throwable;";

    /**
     * L35, for one analysed throwable class {@code cn} of a chain: its constructors are trivial, it does not declare {@code fillInStackTrace}, and
     * each constructor links to the constructor of the superclass that it calls (the superclass declares it and it is not private; the superclass
     * is accessible to {@code cn} and is neither final nor an interface). The superclass is predefined or an analysed class; that it is modeled
     * too is {@link #modeledException}'s.
     */
    private boolean chainLinks(ClassNode cn) throws LiftFailure {
        return chainLinks(cn, false);
    }

    private boolean chainLinks(ClassNode cn, boolean library) throws LiftFailure {
        for (MethodNode mn : cn.methods) {
            if (mn.name.equals("fillInStackTrace") && mn.desc.equals(FILL_IN_STACK_TRACE)) {
                return false; // any access, static or not: the sound direction
            }
        }
        Set<String> called = trivialConstructors(cn, library);
        if (called == null) {
            return false;
        }
        String superName = cn.superName;
        if (predefined(superName)) {
            return true; // the twelve classes declare both constructors, public, in public classes
        }
        Known sk = known(superName);
        if (sk == null || (sk.node().access & (Opcodes.ACC_FINAL | Opcodes.ACC_INTERFACE)) != 0) {
            return false;
        }
        if ((sk.node().access & Opcodes.ACC_PUBLIC) == 0 && !Linking.packageOf(cn.name).equals(Linking.packageOf(superName))) {
            return false;
        }
        for (String desc : called) {
            MethodNode ctor = null;
            for (MethodNode mn : sk.node().methods) {
                if (mn.name.equals("<init>") && mn.desc.equals(desc)) {
                    ctor = mn;
                }
            }
            if (ctor == null || (ctor.access & (Opcodes.ACC_PRIVATE | Opcodes.ACC_STATIC)) != 0) {
                return false;
            }
            if ((ctor.access & (Opcodes.ACC_PUBLIC | Opcodes.ACC_PROTECTED)) == 0 && !Linking.packageOf(cn.name).equals(Linking.packageOf(superName))) {
                return false;
            }
        }
        return true;
    }

    /**
     * L35: every constructor that the class declares has the descriptor {@code ()V} or {@code (Ljava/lang/String;)V} and the code, up
     * to labels, line numbers and frames: {@code aload_0}; then {@code aload_1} when the descriptor has the {@code String}, or an
     * {@code ldc} of a {@code String}, or nothing; then one {@code invokespecial} of a constructor of the direct superclass with the
     * descriptor {@code ()V} or {@code (Ljava/lang/String;)V} according to what was pushed, the instruction naming a {@code Methodref} (L19 (a));
     * then {@code return}. The result is the
     * descriptors of the superclass's constructors that they call, or null when a constructor is not trivial or there is none. (That the
     * superclass declares them, and is predefined or has trivial constructors too, is {@link #chainLinks}'s and {@link #modeledException}'s.)
     */
    private static Set<String> trivialConstructors(ClassNode cn, boolean library) {
        Set<String> called = new HashSet<>();
        for (MethodNode mn : cn.methods) {
            if (!mn.name.equals("<init>")) {
                continue;
            }
            if (!mn.desc.equals("()V") && !mn.desc.equals("(Ljava/lang/String;)V")) {
                if (library) continue; // Calls of these descriptors still have no model (L35).
                return null;
            }
            String desc = trivialBody(cn, mn);
            if (desc == null) {
                return null;
            }
            called.add(desc);
        }
        return called.isEmpty() ? null : called;
    }

    /** The descriptor of the superclass constructor that a trivial constructor calls; null when the constructor is not trivial. */
    private static String trivialBody(ClassNode cn, MethodNode mn) {
        List<AbstractInsnNode> code = new ArrayList<>();
        for (AbstractInsnNode n : mn.instructions) {
            if (n.getOpcode() >= 0) {
                code.add(n);
            }
        }
        if (mn.tryCatchBlocks != null && !mn.tryCatchBlocks.isEmpty()) {
            return null;
        }
        int k = 0;
        if (k >= code.size() || !isAload(code.get(k), 0)) {
            return null;
        }
        k++;
        boolean string = mn.desc.equals("(Ljava/lang/String;)V");
        int pushed = 0;
        if (k < code.size() && isAload(code.get(k), 1) && string) {
            pushed = 1;
            k++;
        } else if (k < code.size() && code.get(k) instanceof LdcInsnNode ldc && ldc.cst instanceof String) {
            pushed = 1;
            k++;
        }
        if (k >= code.size() || !(code.get(k) instanceof MethodInsnNode call) || call.getOpcode() != Opcodes.INVOKESPECIAL
                || !call.name.equals("<init>") || call.itf || !call.owner.equals(cn.superName)) {
            return null; // an InterfaceMethodref names a class: the JVM throws IncompatibleClassChangeError (L19 (a))
        }
        String desc = pushed == 1 ? "(Ljava/lang/String;)V" : "()V";
        if (!call.desc.equals(desc)) {
            return null;
        }
        k++;
        return k + 1 == code.size() && code.get(k) instanceof InsnNode r && r.getOpcode() == Opcodes.RETURN ? desc : null;
    }

    private static boolean isAload(AbstractInsnNode n, int slot) {
        return n.getOpcode() == Opcodes.ALOAD && n instanceof VarInsnNode v && v.var == slot;
    }

    /**
     * L31, L35: whether a {@code new} of {@code c} in a method of the class {@code caller} makes an exception entry: {@code c} is a modeled exception
     * class that is not abstract (the JVM throws {@code InstantiationError} at the {@code new} of one) and is accessible to the caller (it
     * throws {@code IllegalAccessError}, JVMS 5.4.3.1).
     */
    boolean newException(String caller, String c) throws LiftFailure {
        if (!modeledException(c)) {
            return false;
        }
        return predefined(c) || ((known(c).node().access & (Opcodes.ACC_ABSTRACT | Opcodes.ACC_INTERFACE)) == 0 && accessible(caller, c));
    }

    /**
     * JVMS 5.4.3.1 for a class that a method of the class {@code caller} names: the class is public, or in the caller's package (all the classes
     * of a run are defined by one loader). False when the class was not read: the sound direction.
     */
    boolean accessible(String caller, String c) throws LiftFailure {
        Known k = known(c);
        return k != null && ((k.node().access & Opcodes.ACC_PUBLIC) != 0 || Linking.packageOf(caller).equals(Linking.packageOf(c)));
    }

    // ---- assignability and resolution ----

    /**
     * Whether a value of the class {@code from} is assignable to {@code to} as JVMS 6.5 {@code checkcast} says for a class: {@code to}
     * is {@code from}, or a superclass of it, or an interface that it or one of its superclasses implements, directly or through
     * superinterfaces, in the class files of the run (and the JDK's). {@link Tri#UNKNOWN} when a class file that the walk needs is
     * missing and {@code to} was not found before it.
     */
    Tri assignable(String from, String to) throws LiftFailure {
        if (from.equals(to) || to.equals(OBJECT)) {
            return Tri.YES;
        }
        Set<String> seen = new HashSet<>();
        Deque<String> todo = new ArrayDeque<>();
        todo.add(from);
        seen.add(from);
        boolean unknown = false;
        while (!todo.isEmpty()) {
            String c = todo.poll();
            Meter.visited(1); // J7: no memo, so each class taken from the work list counts as it is visited
            if (c.equals(to)) {
                return Tri.YES;
            }
            Known k = known(c);
            if (k == null) {
                unknown = true;
                continue;
            }
            List<String> next = new ArrayList<>();
            if (k.node().superName != null) {
                next.add(k.node().superName);
            }
            next.addAll(k.node().interfaces);
            for (String n : next) {
                if (seen.add(n)) {
                    todo.add(n);
                }
            }
        }
        return unknown ? Tri.UNKNOWN : Tri.NO;
    }

    /** A field found by resolution: the class that declares it and its node. */
    record FieldRef(ClassNode declaring, FieldNode field) {}

    /** The result of {@link #resolveField}: the field, or none; {@code unknown} when a class file that the search needs was missing and no field was found. */
    record Resolution(Optional<FieldRef> found, boolean unknown) {}

    /**
     * JVMS 5.4.3.2 over the class files of the run: the field {@code name} of descriptor {@code desc} looked up in {@code owner}, then
     * in its direct superinterfaces (recursively, in order), then in its superclass (recursively). A field found before a missing
     * class file is the answer; otherwise a missing class file leaves the question open ({@link Resolution#unknown}).
     */
    Resolution resolveField(String owner, String name, String desc) throws LiftFailure {
        boolean[] cut = new boolean[1];
        Optional<FieldRef> found = lookup(owner, name, desc, new HashSet<>(), cut);
        return new Resolution(found, found.isEmpty() && cut[0]);
    }

    private Optional<FieldRef> lookup(String c, String name, String desc, Set<String> seen, boolean[] cut) throws LiftFailure {
        Deque<String> todo = new ArrayDeque<>();
        todo.push(c);
        while (!todo.isEmpty()) {
            String next = todo.pop();
            if (!seen.add(next)) { continue; }
            Known k = known(next);
            if (k == null) { cut[0] = true; continue; }
            for (FieldNode f : k.node().fields) {
                if (f.name.equals(name) && f.desc.equals(desc)) {
                    return Optional.of(new FieldRef(k.node(), f));
                }
            }
            // LIFO: each interface's entire search precedes its next sibling and the superclass.
            if (k.node().superName != null) { todo.push(k.node().superName); }
            for (int i = k.node().interfaces.size() - 1; i >= 0; i--) { todo.push(k.node().interfaces.get(i)); }
        }
        return Optional.empty();
    }

    // ---- IR types ----

    /**
     * The IR type of a field or parameter type {@code t} when the IR has one (section 1): {@code Z}, {@code B}, {@code S}, {@code C},
     * {@code I}, {@code J}, an array of a primitive leaf, or the class type of an object class; empty for {@code float}, {@code
     * double}, any other class and an array of classes.
     */
    Optional<Ir.Type> irType(Type t) throws LiftFailure {
        return switch (t.getSort()) {
            case Type.BOOLEAN -> Optional.of(Ir.Type.Z);
            case Type.BYTE -> Optional.of(Ir.Type.B);
            case Type.SHORT -> Optional.of(Ir.Type.S);
            case Type.CHAR -> Optional.of(Ir.Type.C);
            case Type.INT -> Optional.of(Ir.Type.I);
            case Type.LONG -> Optional.of(Ir.Type.J);
            case Type.ARRAY -> Ir.Type.of(t.getDescriptor());
            case Type.OBJECT -> objectClass(t.getInternalName()) ? Optional.of(new Ir.ClassType(binary(t.getInternalName()))) : Optional.empty();
            default -> Optional.empty();
        };
    }

    // ---- the records of a document (2.6) ----

    /** The record of an analysed class (2.6): its name, kind, superclass and the instance fields that it declares itself, in class-file order. */
    Ir.ClassRecord record(String internalName) throws LiftFailure {
        Known k = known(internalName);
        if (k == null || k.origin() != Origin.ANALYSED && !libraryException(internalName)) {
            throw new LiftFailure(binary(internalName), "a class record is asked for a class that is not an analysed class");
        }
        ClassNode cn = k.node();
        Ir.ClassKind kind = (cn.access & Opcodes.ACC_INTERFACE) != 0 ? Ir.ClassKind.INTERFACE
                : (cn.access & Opcodes.ACC_ABSTRACT) != 0 ? Ir.ClassKind.ABSTRACT
                : (cn.access & Opcodes.ACC_FINAL) != 0 ? Ir.ClassKind.FINAL : Ir.ClassKind.CLASS;
        List<Ir.FieldRecord> fields = new ArrayList<>();
        for (FieldNode f : cn.fields) {
            if ((f.access & Opcodes.ACC_STATIC) == 0) {
                fields.add(new Ir.FieldRecord(f.name, f.desc, (f.access & Opcodes.ACC_FINAL) != 0, false, false));
            }
        }
        boolean node = objects && trees().node(internalName);
        return new Ir.ClassRecord(binary(cn.name), kind, binary(cn.superName == null ? OBJECT : cn.superName), fields,
                node, node ? trees().permitted(internalName).stream().map(World::binary).toList() : List.of());
    }
}
