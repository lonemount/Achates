package achates.jdkclosure;

import java.lang.instrument.ClassFileTransformer;
import java.lang.instrument.Instrumentation;
import java.security.ProtectionDomain;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;

/**
 * A main jar's {@code Launcher-Agent-Class} for {@link LinkProcessTest}: started by the launcher before the main class, from the manifest of
 * the jar given to {@code -jar}, and no input argument of the JVM names it. When a class loader other than the JDK's own defines a class
 * it exports {@code java.base}'s {@code sun.security.util} to that loader's unnamed module ({@link Instrumentation#redefineModule}): what
 * {@code --add-exports=java.base/sun.security.util=ALL-UNNAMED} gives such a loader, made while the class is being defined.
 */
public final class ExportAgent implements ClassFileTransformer {
    private final Instrumentation instrumentation;
    private final Set<ClassLoader> exported = new HashSet<>();

    private ExportAgent(Instrumentation instrumentation) { this.instrumentation = instrumentation; }

    public static void agentmain(String args, Instrumentation instrumentation) { instrumentation.addTransformer(new ExportAgent(instrumentation)); }

    @Override public synchronized byte[] transform(Module module, ClassLoader loader, String name, Class<?> redefined, ProtectionDomain domain,
            byte[] bytes) {
        if (loader != null && loader != ClassLoader.getSystemClassLoader() && loader != ClassLoader.getPlatformClassLoader() && exported.add(loader)) {
            instrumentation.redefineModule(Object.class.getModule(), Set.of(), Map.of("sun.security.util", Set.of(loader.getUnnamedModule())),
                    Map.of(), Set.of(), Map.of());
        }
        return null; // the class's bytes unchanged
    }
}
