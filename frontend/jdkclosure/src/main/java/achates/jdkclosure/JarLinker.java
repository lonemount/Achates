package achates.jdkclosure;

import java.io.IOException;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;

/**
 * Derives and links captured root entries without running their code. "The boot layer" is the program's ({@link ProgramBootLayer}),
 * never this JVM's own {@code ModuleLayer.boot()}, which module options of the renderer change.
 *
 * <p>This class runs only in the link child ({@link LinkChild}, started by {@link LinkProcess}): the link itself reads the JVM it runs in
 * (the exports to an unnamed module, the classes of the boot layer's modules, the superclass access and final checks), so it is the pinned
 * JVM's only in a JVM of the program's run's form. The renderer's own JVM is not known to be one (F4: a main jar's manifest is no input
 * argument), and the child is one by construction. Its arguments are checked here all the same ({@link RendererArguments}).
 */
final class JarLinker extends ClassLoader {
    private final Map<String, byte[]> entries;
    private final Set<String> linked = new HashSet<>();

    JarLinker(Map<String, byte[]> entries) {
        // Do not delegate to the CLI's application loader: it holds the original Kotlin jar.
        super("achates-closure-jar", ClassLoader.getPlatformClassLoader());
        this.entries = Map.copyOf(entries);
    }

    /** Whether a module of the program's boot layer holds this package (of a binary name). */
    static boolean bootPackage(String binaryName) throws IOException {
        int dot = binaryName.lastIndexOf('.');
        return ProgramBootLayer.get().hasPackage(dot < 0 ? "" : binaryName.substring(0, dot));
    }

    static boolean allowsJarClass(String internalName) throws IOException {
        return !internalName.startsWith("java/") && !bootPackage(internalName.replace('/', '.'));
    }

    @Override protected Class<?> loadClass(String name, boolean resolve) throws ClassNotFoundException {
        synchronized (getClassLoadingLock(name)) {
            Class<?> loaded = findLoadedClass(name);
            if (loaded == null) {
                boolean boot;
                try { boot = bootPackage(name); }
                catch (IOException e) { throw new ClassNotFoundException(name, e); }
                // A boot-layer module owns its packages even when it has no class of this name.
                if (boot) return getParent().loadClass(name);
                // Any other name is the class path's, the jar's: a module of this JVM outside the program's boot layer (a renderer
                // started with --add-modules) holds no class that the program's application loader would read.
                byte[] bytes = entries.get(name.replace('.', '/'));
                if (bytes == null) throw new ClassNotFoundException(name);
                loaded = defineClass(name, bytes, 0, bytes.length);
            }
            if (resolve) resolveClass(loaded);
            return loaded;
        }
    }

    void link(String internalName) throws IOException {
        if (linked.contains(internalName)) return;
        // F3 (round 4): the one place a jar class is defined; its superclass access, final and verifier checks read this JVM's layer, exports
        // and classes, which are the pinned JVM's only when the JVM was started with the allowed arguments (F4, round 5: the link child is).
        RendererArguments.require();
        try {
            // HotSpot verifies before exposing declared methods. initialize=false keeps <clinit>,
            // method bodies and constant bootstraps from executing, including for dependencies.
            Class.forName(internalName.replace('/', '.'), false, this).getDeclaredMethods();
            linked.add(internalName);
        } catch (ClassNotFoundException | LinkageError | SecurityException failure) {
            throw new IOException("pinned JVM cannot derive or link jar class: " + internalName, failure);
        }
    }
}
