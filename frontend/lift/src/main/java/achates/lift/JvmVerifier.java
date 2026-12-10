package achates.lift;

import java.lang.invoke.MethodHandles;
import java.lang.invoke.MethodType;
import java.lang.management.ManagementFactory;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Deque;
import java.util.HashMap;
import java.util.HashSet;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/** G0–G7 of M5-T1-f1: a link is a function of its target, World's bytes and the pinned image. */
final class JvmVerifier {
    static final long STACK_BYTES = 8L * 1024 * 1024;
    static final int W_LIMIT = 65_536;
    // JVMS 4.2.2: no defined class or class of the pinned image declares this name.
    static final String LINK_NAME = "achates;link";
    private static final int MESSAGE_LIMIT = 1_500;

    enum Outcome { CHOICE, LINKED, NOT_LINKED, TOOL }
    enum Phase { LOAD, LINK }
    record Result(Outcome outcome, Throwable failure, int work, int definitions) {
        Result(Outcome outcome, Throwable failure) { this(outcome, failure, 0, 0); }
    }

    private final World world;
    private final Map<String, Result> links = new HashMap<>();
    private record NestPair(String caller, String target) {}
    private final Map<NestPair, Boolean> nests = new HashMap<>();

    private final Map<String, Boolean> choices = new HashMap<>();
    // Saturated at W_LIMIT + 1: larger path counts cannot contribute to an admitted definition.
    private final Map<String, Integer> paths = new HashMap<>();

    JvmVerifier(World world) { this.world = world; }

    /** Compatibility for direct module probes; production shares the reader's World. */
    JvmVerifier(ClassPath classPath, Map<String, byte[]> classFiles) throws LiftFailure {
        this(new World(classPath, false));
        for (var e : classFiles.entrySet()) {
            world.adopt(World.internal(e.getKey()), e.getValue(), ClassFiles.parse(e.getKey(), e.getValue()));
        }
    }

    /** V(T), before any JVM measurement or definition. Missing names and image names terminate a branch. */
    boolean verifierChoice(String binary) throws LiftFailure {
        String target = World.internal(binary);
        Boolean cached = choices.get(target);
        if (cached != null) { return cached; }
        Set<String> seen = new HashSet<>();
        Deque<String> todo = new ArrayDeque<>();
        todo.push(target);
        while (!todo.isEmpty()) {
            String n = todo.pop();
            if (!seen.add(n)) { continue; }
            World.Known k = own(n);
            if (k == null) { continue; }
            if ((k.node().version & 0xffff) == 50) {
                choices.put(target, true);
                return true;
            }
            for (String s : supertypes(k)) { todo.push(s); }
        }
        choices.put(target, false);
        return false;
    }

    private World.Known own(String internal) throws LiftFailure {
        return internal.startsWith("java/") || world.jdkClass(internal) ? null : world.classFile(internal);
    }

    private static List<String> supertypes(World.Known k) {
        List<String> names = new ArrayList<>();
        if (k.node().superName != null) { names.add(k.node().superName); }
        names.addAll(k.node().interfaces);
        return names;
    }

    /** P(X), by iterative postorder, including image supertypes and an interface's Object edge. */
    int paths(String internal) throws LiftFailure {
        record Frame(String name, List<String> supers, int next, int sum) {}
        Deque<Frame> todo = new ArrayDeque<>();
        Set<String> active = new HashSet<>();
        String next = internal;
        while (true) {
            if (!paths.containsKey(next)) {
                if (!active.add(next)) { throw new ClassCircularityError(World.binary(next)); }
                World.Known k = world.known(next);
                if (world.jdkClass(next) && (k == null || k.origin() != World.Origin.JDK)) {
                    throw new LiftFailure(World.binary(next), "the image class cannot be read for P");
                }
                todo.push(new Frame(next, k == null ? List.of() : supertypes(k), 0, 1));
            }
            Frame f = todo.peek();
            if (f == null) { return paths.get(internal); }
            if (f.next() == f.supers().size()) {
                paths.put(f.name(), f.sum());
                active.remove(f.name());
                todo.pop();
                next = f.name();
            } else {
                String s = f.supers().get(f.next());
                Integer p = paths.get(s);
                if (p == null) { next = s; continue; }
                todo.pop();
                todo.push(new Frame(f.name(), f.supers(), f.next() + 1, Math.min(W_LIMIT + 1, f.sum() + p)));
                next = s;
            }
        }
    }

    /** Link(T); even failed links carry no loader state into another target's link. */
    Result link(String binary) throws LiftFailure {
        Result cached = links.get(binary);
        if (cached != null) { return cached; }
        Result result;
        try {
            if (verifierChoice(binary)) {
                result = new Result(Outcome.CHOICE, null);
            } else if (measurementProblem() != null) {
                result = new Result(Outcome.TOOL, new MeasurementFailure(measurementProblem()));
            } else {
                result = execute(binary);
            }
        } catch (Throwable failure) {
            result = new Result(Outcome.TOOL, failure);
        }
        links.put(binary, result);
        return result;
    }

    void require(String id, String className, String method, String descriptor, boolean isStatic) throws LiftFailure {
        if (world.jdkClass(World.internal(className))) {
            throw new LiftFailure(id, "the image has the class " + className + "; its bytes are not the class path's");
        }
        Result result = link(className); // never resolve the method or its descriptor
        if (result.outcome() != Outcome.LINKED) {
            fail(id, className, result);
        }
    }

    boolean loadable(String id, String className) throws LiftFailure {
        Result result = link(className);
        if (result.outcome() == Outcome.TOOL || result.outcome() == Outcome.CHOICE) {
            fail(id, className, result); // callers give CHOICE its true reason before asking for a boolean
        }
        return result.outcome() == Outcome.LINKED;
    }

    private static final class MeasurementFailure extends RuntimeException {
        @java.io.Serial private static final long serialVersionUID = 1L;
        final boolean internal;
        MeasurementFailure(Problem problem) { super(problem.message(), problem.cause()); this.internal = problem.internal(); }
    }

    private static void fail(String id, String binary, Result result) throws LiftFailure {
        if (result.failure() instanceof MeasurementFailure failure) {
            throw failure.internal ? LiftFailure.internal(id, failure.getMessage(), failure)
                    : new LiftFailure(id, failure.getMessage(), failure);
        }
        if (result.outcome() == Outcome.CHOICE) {
            throw new LiftFailure(id, "the class " + binary + " reached L12 despite VERIFIER_CHOICE");
        }
        String message = describe(binary, result.failure());
        throw result.outcome() == Outcome.TOOL ? LiftFailure.internal(id, message, result.failure())
                : new LiftFailure(id, message, result.failure());
    }

    /** The worker publishes a classified result through join, with no clock or inherited thread locals. */
    private Result execute(String binary) {
        Result[] result = new Result[1];
        try {
            if (Thread.currentThread().isInterrupted()) { throw new InterruptedException("link wait interrupted"); }
            Thread worker = new Thread(null, () -> {
                Phase phase = Phase.LOAD;
                Scratch loader = null;
                try {
                    loader = new Scratch();
                    Class<?> c = Class.forName(binary, false, loader);
                    phase = Phase.LINK;
                    MethodHandles.Lookup lookup = c.getClassLoader() == loader
                            ? MethodHandles.privateLookupIn(c, MethodHandles.lookup()) : MethodHandles.publicLookup();
                    lookup.findStatic(c, LINK_NAME, MethodType.methodType(void.class));
                    result[0] = new Result(classify(phase, null), null, loader.work, loader.definitions);
                } catch (Throwable failure) {
                    result[0] = new Result(classify(phase, failure), failure, loader == null ? 0 : loader.work, loader == null ? 0 : loader.definitions);
                }
            }, "achates-jvm-link", STACK_BYTES, false);
            worker.setContextClassLoader(ClassLoader.getPlatformClassLoader());
            worker.start();
            worker.join();
            return result[0];
        } catch (Throwable failure) {
            if (failure instanceof InterruptedException) { Thread.currentThread().interrupt(); }
            return new Result(Outcome.TOOL, failure);
        }
    }

    /** KS2.5: the JVM determines both hosts, in caller-then-target order, in a fresh bounded Link loader. */
    boolean nest(String id, String caller, String target) throws LiftFailure {
        NestPair pair = new NestPair(caller, target);
        Boolean cached = nests.get(pair);
        if (cached != null) return cached;
        boolean[] answer = new boolean[1];
        Throwable[] failed = new Throwable[1];
        try {
            if (Thread.currentThread().isInterrupted()) throw new InterruptedException("nest wait interrupted");
            Thread worker = new Thread(null, () -> {
                try {
                    Scratch loader = new Scratch();
                    Class<?> c = Class.forName(World.binary(caller), false, loader);
                    Class<?> d = Class.forName(World.binary(target), false, loader);
                    Class<?> ch = c.getNestHost();
                    Class<?> dh = d.getNestHost();
                    answer[0] = ch == dh;
                } catch (Throwable failure) { failed[0] = failure; }
            }, "achates-jvm-nest", STACK_BYTES, false);
            worker.setContextClassLoader(ClassLoader.getPlatformClassLoader());
            worker.start();
            worker.join();
        } catch (Throwable failure) {
            if (failure instanceof InterruptedException) Thread.currentThread().interrupt();
            throw LiftFailure.internal(id, "the JVM nest test stopped", failure);
        }
        if (failed[0] != null) throw LiftFailure.internal(id, "the JVM nest test stopped", failed[0]);
        nests.put(pair, answer[0]);
        return answer[0];
    }
    /** G5's two API answers; a VM error anywhere, including suppressed exceptions, overrides either. */
    static Outcome classify(Phase phase, Throwable failure) {
        if (failure == null || hasVmFailure(failure)) { return Outcome.TOOL; }
        if (phase == Phase.LOAD) {
            return failure instanceof ClassNotFoundException || failure instanceof LinkageError ? Outcome.NOT_LINKED : Outcome.TOOL;
        }
        if (failure instanceof NoSuchMethodException && failure.getCause() instanceof NoSuchMethodError) {
            return Outcome.LINKED;
        }
        return failure instanceof IllegalAccessException && failure.getCause() instanceof LinkageError ? Outcome.NOT_LINKED : Outcome.TOOL;
    }

    static boolean hasVmFailure(Throwable failure) {
        Set<Throwable> seen = Collections.newSetFromMap(new IdentityHashMap<>());
        Deque<Throwable> todo = new ArrayDeque<>();
        todo.push(failure);
        while (!todo.isEmpty()) {
            Throwable t = todo.pop();
            if (!seen.add(t)) { continue; }
            if (t instanceof VirtualMachineError) { return true; }
            if (t.getCause() != null) { todo.push(t.getCause()); }
            for (Throwable s : t.getSuppressed()) { todo.push(s); }
        }
        return false;
    }

    record Problem(String message, boolean internal, Throwable cause) {
        static Problem decided(String message) { return message == null ? null : new Problem(message, false, null); }
        static Problem crash(String message, Throwable cause) { return new Problem(message, true, cause); }
    }

    static String problem() { return Self.problem(); }
    static Problem measurementProblem() { return Self.measurementProblem(); }

    /** M12-T2, R1 then R2: read the launch's state after its input arguments have passed. */
    static Problem measureLaunchFrameProblem() {
        String reading = "exports and opens against the boot layer's descriptors";
        try {
            Module unnamed = JvmVerifier.class.getModule();
            List<String> items = new ArrayList<>();
            for (Module module : ModuleLayer.boot().modules().stream().sorted(Comparator.comparing(Module::getName)).toList()) {
                var descriptor = Objects.requireNonNull(module.getDescriptor(), "a boot-layer module has no descriptor");
                boolean all = descriptor.isOpen() || descriptor.isAutomatic();
                Set<String> exports = new HashSet<>();
                Set<String> opens = new HashSet<>();
                for (var e : descriptor.exports()) { if (!e.isQualified()) { exports.add(e.source()); } }
                for (var o : descriptor.opens()) { if (!o.isQualified()) { opens.add(o.source()); } }
                for (String pkg : descriptor.packages().stream().sorted().toList()) {
                    boolean declaredOpen = all || opens.contains(pkg);
                    // Module.isExported also reports an open package as exported at run time.
                    boolean declaredExport = all || exports.contains(pkg) || declaredOpen;
                    boolean actualExport = module.isExported(pkg, unnamed);
                    boolean actualOpen = module.isOpen(pkg, unnamed);
                    String item = module.getName() + "/" + pkg;
                    if (actualExport != declaredExport) {
                        items.add(item + " exported to the unnamed module: actual=" + actualExport + " declared=" + declaredExport);
                    }
                    if (actualOpen != declaredOpen) {
                        items.add(item + " opened to the unnamed module: actual=" + actualOpen + " declared=" + declaredOpen);
                    }
                }
            }
            if (!items.isEmpty()) {
                return Problem.decided("the JVM's launch frame: exports and opens differ from the boot layer's descriptors: "
                        + String.join("; ", items) + " (a main jar's Add-Exports or Add-Opens, or an agent)");
            }
            reading = "the process maps for the JDK's instrumentation library";
            return instrumentationProblem(new String(Files.readAllBytes(Path.of("/proc/self/maps")), StandardCharsets.ISO_8859_1)
                    .lines().toList());
        } catch (Throwable failure) {
            return Problem.crash("the JVM's launch frame: the reading of " + reading + " failed: " + failure, failure);
        }
    }

    /** R2's byte-preserving decoded maps lines; paths may contain spaces and one deleted suffix. */
    static Problem instrumentationProblem(List<String> lines) {
        String least = null;
        for (String line : lines) {
            String[] fields = line.trim().split("\\s+", 6);
            if (fields.length < 6) { continue; }
            String path = fields[5];
            String deleted = " (deleted)";
            if (path.endsWith(deleted)) { path = path.substring(0, path.length() - deleted.length()); }
            if (path.substring(path.lastIndexOf('/') + 1).equals("libinstrument.so")
                    && (least == null || path.compareTo(least) < 0)) { least = path; }
        }
        return Problem.decided(least == null ? null : "the JVM's launch frame: the process maps " + least
                + ", the JDK's instrumentation library, so an agent ran before main");
    }

    /** G0's fourth check passes only on the format checker rejecting the forbidden declaration. */
    static String linkNameProblem(Throwable failure) {
        if (failure instanceof ClassFormatError && !hasVmFailure(failure)) { return null; }
        return failure == null
                ? "the JVM defines a class that declares a method named " + LINK_NAME + ", so G5's link could resolve a member"
                : "the JVM's check of the forbidden method name failed for another reason than ClassFormatError: " + failure;
    }

    static String measureLinkName() {
        Problem problem = measureLinkNameProblem();
        return problem == null ? null : problem.message();
    }

    static Problem linkNameMeasurement(Throwable failure) {
        String message = linkNameProblem(failure);
        return message == null ? null : failure == null ? Problem.decided(message) : Problem.crash(message, failure);
    }

    static Problem measureLinkNameProblem() {
        try {
            String binary = "achates.lift.canary.ForbiddenName";
            ClassWriter cw = new ClassWriter(0);
            cw.visit(Opcodes.V21, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, binary.replace('.', '/'), null, "java/lang/Object", null);
            MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, LINK_NAME, "()V", null, null);
            mv.visitCode();
            mv.visitInsn(Opcodes.RETURN);
            mv.visitMaxs(0, 0);
            mv.visitEnd();
            cw.visitEnd();
            byte[] bytes = cw.toByteArray();
            new ClassLoader(ClassLoader.getPlatformClassLoader()) {
                Class<?> define() { return defineClass(binary, bytes, 0, bytes.length); }
            }.define();
            return linkNameMeasurement(null);
        } catch (Throwable failure) {
            return linkNameMeasurement(failure);
        }
    }

    private static String describe(String binary, Throwable failure) {
        Throwable cause = failure;
        Set<Throwable> seen = Collections.newSetFromMap(new IdentityHashMap<>());
        for (Throwable t = failure; t != null && seen.add(t); t = t.getCause()) {
            if (t instanceof LinkageError) { cause = t; break; }
        }
        String text = String.valueOf(cause);
        if (text.length() > MESSAGE_LIMIT) { text = text.substring(0, MESSAGE_LIMIT) + "..."; }
        return "the class " + binary + (cause instanceof VerifyError ? " does not verify" : " cannot be linked")
                + " on this JVM (" + Runtime.version() + "; linked in a scratch class loader, not initialized): " + text;
    }

    /** Defines an explicit postorder of supertypes, so defineClass never nests by hierarchy depth. */
    private final class Scratch extends ClassLoader {
        private int work;
        private int definitions;
        Scratch() { super("achates-scratch", ClassLoader.getPlatformClassLoader()); }

        @Override
        protected Class<?> loadClass(String name, boolean resolve) throws ClassNotFoundException {
            synchronized (getClassLoadingLock(name)) {
                Class<?> c = findLoadedClass(name);
                if (c != null) { if (resolve) { resolveClass(c); } return c; }
                String target = World.internal(name);
                try {
                    if (world.jdkClass(target)) { return getParent().loadClass(name); }
                    if (own(target) == null) { throw new ClassNotFoundException(name); }
                    record Frame(String name, boolean done) {}
                    Set<String> active = new HashSet<>();
                    Deque<Frame> todo = new ArrayDeque<>();
                    todo.push(new Frame(target, false));
                    while (!todo.isEmpty()) {
                        Frame f = todo.pop();
                        String binary = World.binary(f.name());
                        if (findLoadedClass(binary) != null) { continue; }
                        World.Known k = own(f.name());
                        if (k == null) { continue; } // defineClass asks for image or missing supertypes itself
                        if (f.done()) {
                            active.remove(f.name());
                            int p = paths(f.name());
                            if (p > W_LIMIT - work) {
                                if (f.name().equals(target)) { throw new ClassNotFoundException(binary + " (W exceeds " + W_LIMIT + ")"); }
                                throw new NoClassDefFoundError(binary + " (W exceeds " + W_LIMIT + ")");
                            }
                            work += p;
                            byte[] bytes = k.bytes();
                            defineClass(binary, bytes, 0, bytes.length);
                            definitions++;
                        } else {
                            if (!active.add(f.name())) { throw new ClassCircularityError(binary); }
                            todo.push(new Frame(f.name(), true));
                            List<String> supers = supertypes(k);
                            for (int i = supers.size() - 1; i >= 0; i--) {
                                if (own(supers.get(i)) != null) { todo.push(new Frame(supers.get(i), false)); }
                            }
                        }
                    }
                    c = findLoadedClass(name);
                    if (c == null) { throw new ClassNotFoundException(name); }
                    if (resolve) { resolveClass(c); }
                    return c;
                } catch (LiftFailure failure) {
                    // A reader failure is the tool's, never ClassNotFoundException's "no".
                    throw new IllegalStateException("the reader failed during a link", failure);
                }
            }
        }
    }

    /** Lazily measured once; a VM failure is retained as a tool problem, never hidden by class initialization. */
    private static final class Self {
        private static boolean measured;
        private static Problem problem;
        static synchronized String problem() {
            Problem result = measurementProblem();
            return result == null ? null : result.message();
        }
        static synchronized Problem measurementProblem() {
            if (!measured) {
                try { problem = measureProblem(); }
                catch (Throwable failure) { problem = Problem.crash("the check of the JVM's verifier could not run: " + failure, failure); }
                measured = true;
            }
            return problem;
        }
        private static String measure() throws LiftFailure {
            Problem result = measureProblem();
            return result == null ? null : result.message();
        }
        private static Problem measureProblem() throws LiftFailure {
            String key = "achates.lift.canary." + Long.toHexString(System.nanoTime());
            String broken = "achates.lift.canary.Broken";
            String sound = "achates.lift.canary.Sound";
            Map<String, byte[]> classes = Map.of(broken, canary(broken, key + ".broken", true), sound, canary(sound, key + ".sound", false));
            JvmVerifier verifier = new JvmVerifier(ClassPath.ofClasses(classes), classes);
            try {
                Result bad = verifier.execute(broken);
                if (bad.outcome() == Outcome.LINKED) {
                    return Problem.decided("the JVM links a class that does not verify (is it run with -Xverify:none, or with"
                            + " -XX:-BytecodeVerificationRemote?), so it cannot stand for the pinned JVM's verifier");
                }
                if (bad.outcome() != Outcome.NOT_LINKED || !(bad.failure() instanceof IllegalAccessException)
                        || !(bad.failure().getCause() instanceof VerifyError)) {
                    String message = "the JVM's check class failed for another reason than the verifier: " + bad.failure();
                    return bad.outcome() == Outcome.TOOL ? Problem.crash(message, bad.failure()) : Problem.decided(message);
                }
                Result good = verifier.execute(sound);
                if (good.outcome() != Outcome.LINKED) {
                    String message = "the JVM's sound check class failed to link: " + good.failure();
                    return good.outcome() == Outcome.TOOL ? Problem.crash(message, good.failure()) : Problem.decided(message);
                }
                if (System.getProperty(key + ".broken") != null || System.getProperty(key + ".sound") != null) {
                    return Problem.decided("linking a class ran its static initializer on this JVM");
                }
                for (String arg : ManagementFactory.getRuntimeMXBean().getInputArguments()) {
                    if (!ConstantExtraction.permitted(arg)) { return Problem.decided("the JVM's verifier refuses this JVM input argument: " + arg); }
                }
                Problem frame = measureLaunchFrameProblem();
                if (frame != null) { return frame; }
                return measureLinkNameProblem();
            } finally {
                System.clearProperty(key + ".broken");
                System.clearProperty(key + ".sound");
            }
        }
        private static byte[] canary(String binaryName, String property, boolean withBadMethod) {
            ClassWriter cw = new ClassWriter(0);
            cw.visit(Opcodes.V21, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, binaryName.replace('.', '/'), null, "java/lang/Object", null);
            MethodVisitor mv = cw.visitMethod(Opcodes.ACC_STATIC, "<clinit>", "()V", null, null);
            mv.visitCode();
            mv.visitLdcInsn(property);
            mv.visitLdcInsn("ran");
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "java/lang/System", "setProperty", "(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;", false);
            mv.visitInsn(Opcodes.POP);
            mv.visitInsn(Opcodes.RETURN);
            mv.visitMaxs(2, 0);
            mv.visitEnd();
            mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "ok", "(I)I", null, null);
            mv.visitCode();
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitMaxs(1, 1);
            mv.visitEnd();
            mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "()V", null, null);
            mv.visitCode();
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
            mv.visitInsn(Opcodes.RETURN);
            mv.visitMaxs(1, 1);
            mv.visitEnd();
            mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "inst", "()I", null, null);
            mv.visitCode();
            mv.visitInsn(Opcodes.ICONST_1);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitMaxs(1, 1);
            mv.visitEnd();
            if (withBadMethod) {
                mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "bad", "()I", null, null);
                mv.visitCode();
                mv.visitVarInsn(Opcodes.ILOAD, 0);
                mv.visitInsn(Opcodes.IRETURN);
                mv.visitMaxs(1, 0); // max_locals 0: "Local variable table overflow"
                mv.visitEnd();
            }
            cw.visitEnd();
            return cw.toByteArray();
        }
    }
}
