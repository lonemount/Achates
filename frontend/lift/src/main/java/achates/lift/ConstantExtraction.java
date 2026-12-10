package achates.lift;

import achates.ir.Ir;
import java.lang.invoke.MethodHandle;
import java.lang.invoke.MethodHandles;
import java.lang.invoke.MethodType;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/** L38.4: initialize D with only its identified companion available in a fresh platform-parent loader and an 8 MiB thread, without a clock limit. */
final class ConstantExtraction {
    static final long STACK_BYTES = 8L * 1024 * 1024;
    private ConstantExtraction() {}

    private static final Set<String> EXACT = Set.of("-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC", "-XX:-UsePerfData", "-Xint",
            "-ea", "-enableassertions", "-da", "-disableassertions", "-Dachates.emit.regenerate=false", "-Dachates.emit.regenerate=true",
            "-Dfile.encoding=UTF-8", "-Duser.country=US", "-Duser.language=en", "-Duser.variant", "-Duser.variant=");
    private static final Set<String> PROPERTIES = Set.of("achates.spec", "achates.lift.reviewed", "achates.lift.reviewed.m2",
            "org.gradle.internal.worker.tmpdir", "achates.lean.dir", "achates.emit.m2", "achates.structure.reviewed.m2",
            "achates.structure.reviewed.m3", "achates.repo", "achates.ownership", "achates.emit.reserved", "achates.golden.ir", "inputs", "steps");

    static boolean permitted(String arg) {
        if (EXACT.contains(arg) || arg.matches("-Xm[xs][0-9]+[kKmMgG]?") && positiveQuantity(arg.substring(4))
                || arg.matches("-Xss[0-9]+[kKmMgG]?") && positiveQuantity(arg.substring(4))
                || arg.matches("-XX:ActiveProcessorCount=[0-9]+") && positiveQuantity(arg.substring(25))
                || arg.matches("-Xlog:class\\+load=info:file=/(?:[A-Za-z0-9._/-]|%p)+:uptime,level,tags:filecount=0")) {
            return true;
        }
        if (arg.startsWith("-D")) {
            int equals = arg.indexOf('=');
            return equals > 2 && PROPERTIES.contains(arg.substring(2, equals));
        }
        return false;
    }

    private static boolean positiveQuantity(String quantity) {
        return quantity.chars().anyMatch(c -> c >= '1' && c <= '9');
    }

    private static boolean measured;
    private static JvmVerifier.Problem problem;

    private static final class MeasurementMismatch extends IllegalStateException {
        @java.io.Serial private static final long serialVersionUID = 1L;
        MeasurementMismatch(String message) { super(message); }
        @Override public String toString() { return IllegalStateException.class.getName() + ": " + getMessage(); }
    }

    /** No heavy static initializer: failures of the measurement stay tool failures, including VM errors. */
    static synchronized void requireMeasurements(String id) throws LiftFailure {
        if (!measured) {
            try {
                problem = JvmVerifier.measurementProblem();
                if (problem == null) {
                    byte[] bytes = maximumFrame();
                    Throwable failed = thread(id, () -> {
                        OnlyD loader = new OnlyD("achates.constants.MaximumFrame", bytes);
                        loader.define();
                        Class<?> c = Class.forName("achates.constants.MaximumFrame", true, loader);
                        Object result = MethodHandles.privateLookupIn(c, MethodHandles.lookup()).findStaticGetter(c, "F", int.class).invoke();
                        if (!Integer.valueOf(0).equals(result)) {
                            throw new MeasurementMismatch("maximum-frame measurement returned " + result);
                        }
                    });
                    if (failed != null) {
                        vmFailure(id, failed);
                        String message = "constant extraction's 65535-local/stack measurement failed: " + failed;
                        problem = failed instanceof MeasurementMismatch || failed instanceof LinkageError
                                ? JvmVerifier.Problem.decided(message) : JvmVerifier.Problem.crash(message, failed);
                    }
                }
                measured = true;
            } catch (Throwable failure) {
                vmFailure(id, failure);
                if (failure instanceof LiftFailure lift) {
                    throw lift;
                }
                throw LiftFailure.internal(id, "constant extraction's measurements failed: " + failure, failure);
            }
        }
        if (problem != null) {
            throw problem.internal() ? LiftFailure.internal(id, problem.message(), problem.cause())
                    : new LiftFailure(id, problem.message());
        }
    }

    static Map<Ir.FieldKey, ConstantValues.Result> read(String id, String binary, byte[] bytes, List<Ir.FieldKey> keys) throws LiftFailure {
        return read(id, binary, bytes, keys, ConstantValues::walk);
    }

    /** Small worker seam: tests inject a failure of the tool's walk, outside the JVM/JDK answers. */
    static Map<Ir.FieldKey, ConstantValues.Result> read(String id, String binary, byte[] bytes, List<Ir.FieldKey> keys,
            java.util.function.Function<List<ConstantValues.Value>, Map<Ir.FieldKey, ConstantValues.Result>> walk) throws LiftFailure {
        return read(id, binary, java.util.Collections.singletonMap(binary, bytes), keys, walk);
    }

    static Map<Ir.FieldKey, ConstantValues.Result> read(String id, String binary, Map<String, byte[]> definitions,
            List<Ir.FieldKey> keys) throws LiftFailure {
        return read(id, binary, definitions, keys, ConstantValues::walk);
    }

    private static Map<Ir.FieldKey, ConstantValues.Result> read(String id, String binary, Map<String, byte[]> definitions,
            List<Ir.FieldKey> keys, java.util.function.Function<List<ConstantValues.Value>, Map<Ir.FieldKey, ConstantValues.Result>> walk) throws LiftFailure {
        requireMeasurements(id);
        List<ConstantValues.Value> values = new ArrayList<>();
        Map<Ir.FieldKey, ConstantValues.Result>[] result = resultCell();
        Throwable[] answer = new Throwable[1];
        Throwable failed = thread(id, () -> {
            OnlyD loader = Objects.requireNonNull(new OnlyD(binary, definitions));
            try {
                loader.define();
            } catch (Throwable failure) {
                answer[0] = failure;
                throw failure;
            }
            Objects.requireNonNull(binary);
            Class<?> c;
            try {
                c = Class.forName(binary, true, loader);
            } catch (Throwable failure) {
                answer[0] = failure;
                throw failure;
            }
            Objects.requireNonNull(c);
            MethodHandles.Lookup caller = Objects.requireNonNull(MethodHandles.lookup());
            MethodHandles.Lookup lookup;
            try {
                lookup = MethodHandles.privateLookupIn(c, caller);
            } catch (Throwable failure) {
                answer[0] = failure;
                throw failure;
            }
            Objects.requireNonNull(lookup);
            for (Ir.FieldKey key : keys) {
                String name = Objects.requireNonNull(key.name());
                Class<?> type = Objects.requireNonNull(MethodType.fromMethodDescriptorString("()" + key.type().descriptor(), loader).returnType());
                MethodHandle getter;
                try {
                    getter = lookup.findStaticGetter(c, name, type);
                } catch (Throwable failure) {
                    answer[0] = failure;
                    throw failure;
                }
                Objects.requireNonNull(getter);
                Object value;
                try {
                    value = getter.invoke();
                } catch (Throwable failure) {
                    answer[0] = failure;
                    throw failure;
                }
                values.add(new ConstantValues.Value(key, value));
            }
            try {
                result[0] = walk.apply(values);
            } catch (Throwable failure) {
                throw LiftFailure.internal(id, "internal error: " + failure, failure);
            }
        });
        if (failed != null) {
            vmFailure(id, failed);
            // Only a failure caught at one of the named API calls is its answer. Bookkeeping is the tool's.
            if (failed != answer[0]) {
                if (failed instanceof LiftFailure lift && lift.internal()) { throw lift; }
                throw LiftFailure.internal(id, "internal error: " + failed, failed);
            }
            // One failed getter invalidates the whole fixed batch, including fields already inspected.
            return ConstantValues.failed(keys.stream().map(k -> new ConstantValues.Value(k, null)).toList(), "CLINIT_SIDE_EFFECT");
        }
        return result[0];
    }

    @SuppressWarnings("unchecked")
    private static Map<Ir.FieldKey, ConstantValues.Result>[] resultCell() {
        return (Map<Ir.FieldKey, ConstantValues.Result>[]) new Map<?, ?>[1];
    }

    @FunctionalInterface
    interface Action {
        void run() throws Throwable;
    }

    /** Join publishes the worker's values and failure. Interrupted waiting is a tool failure, never a refusal. */
    static Throwable thread(String id, Action action) throws LiftFailure {
        Throwable[] thrown = new Throwable[1];
        try {
            Thread worker = new Thread(null, () -> {
                try {
                    action.run();
                } catch (Throwable failure) {
                    thrown[0] = failure;
                }
            }, "achates-constant-extraction", STACK_BYTES, false);
            worker.setContextClassLoader(ClassLoader.getPlatformClassLoader());
            worker.start();
            worker.join();
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw LiftFailure.internal(id, "interrupted while waiting for constant extraction", e);
        } catch (VirtualMachineError e) {
            throw LiftFailure.internal(id, "VM failure starting or waiting for constant extraction: " + e, e);
        }
        return thrown[0];
    }

    /** Search wrappers too: in particular ExceptionInInitializerError and reflective wrappers cannot conceal a VM failure. */
    static void vmFailure(String id, Throwable failure) throws LiftFailure {
        if (failure == null) { return; }
        Set<Throwable> seen = java.util.Collections.newSetFromMap(new java.util.IdentityHashMap<>());
        java.util.Deque<Throwable> todo = new java.util.ArrayDeque<>();
        todo.push(failure);
        while (!todo.isEmpty()) {
            Throwable t = todo.pop();
            if (!seen.add(t)) { continue; }
            if (t instanceof VirtualMachineError) {
                throw LiftFailure.internal(id, "VM failure during constant extraction: " + t, t);
            }
            for (Throwable suppressed : t.getSuppressed()) { todo.push(suppressed); }
            if (t.getCause() != null) { todo.push(t.getCause()); }
        }
    }

    /** No class-path provider, URL loader or L12 scratch loader is reachable from here. */
    static final class OnlyD extends ClassLoader {
        private final String binary;
        private final byte[] bytes;
        private final Map<String, byte[]> definitions;

        OnlyD(String binary, byte[] bytes) {
            super("achates-constant-holder", ClassLoader.getPlatformClassLoader());
            this.binary = Objects.requireNonNull(binary);
            this.bytes = Objects.requireNonNull(bytes);
            this.definitions = Map.of(binary, bytes);
        }

        OnlyD(String binary, Map<String, byte[]> definitions) {
            super("achates-constant-holder", ClassLoader.getPlatformClassLoader());
            this.binary = Objects.requireNonNull(binary);
            this.definitions = Map.copyOf(definitions);
            this.bytes = Objects.requireNonNull(this.definitions.get(binary));
        }

        Class<?> define() {
            return defineClass(binary, bytes, 0, bytes.length);
        }

        @Override protected Class<?> loadClass(String name, boolean resolve) throws ClassNotFoundException {
            synchronized (getClassLoadingLock(name)) {
                if (!definitions.containsKey(name)) return super.loadClass(name, resolve);
                Class<?> c = findLoadedClass(name);
                if (c == null) {
                    byte[] bytes = definitions.get(name);
                    c = defineClass(name, bytes, 0, bytes.length);
                }
                if (resolve) resolveClass(c);
                return c;
            }
        }
    }

    private static byte[] maximumFrame() {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(Opcodes.V21, Opcodes.ACC_PUBLIC, "achates/constants/MaximumFrame", null, "java/lang/Object", null);
        cw.visitField(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC | Opcodes.ACC_FINAL, "F", "I", null, null).visitEnd();
        MethodVisitor m = cw.visitMethod(Opcodes.ACC_STATIC, "<clinit>", "()V", null, null);
        m.visitCode();
        m.visitInsn(Opcodes.RETURN);
        m.visitMaxs(65535, 65535);
        m.visitEnd();
        cw.visitEnd();
        return cw.toByteArray();
    }
}
