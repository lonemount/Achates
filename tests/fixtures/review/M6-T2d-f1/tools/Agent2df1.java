import java.lang.instrument.ClassFileTransformer;
import java.lang.instrument.Instrumentation;
import java.security.ProtectionDomain;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;

/**
 * Review M6-T2d-f1, section 8 (F4, round 4): a main jar's Launcher-Agent-Class (Probe2df1.launcherManifest). The launcher starts it
 * before the main class, from the manifest of the jar given to -jar, and no input argument of the JVM names it. When a class loader
 * other than the JDK's own defines a class, it exports java.base's sun.security.util to that loader's unnamed module
 * (Instrumentation.redefineModule): what --add-exports=java.base/sun.security.util=ALL-UNNAMED gives such a loader.
 */
public final class Agent2df1 implements ClassFileTransformer {
    private final Instrumentation inst;
    private final Set<ClassLoader> exported = new HashSet<>();

    private Agent2df1(Instrumentation inst) { this.inst = inst; }

    public static void agentmain(String args, Instrumentation inst) { inst.addTransformer(new Agent2df1(inst)); }

    @Override public synchronized byte[] transform(Module module, ClassLoader loader, String name, Class<?> redefined, ProtectionDomain domain,
            byte[] bytes) {
        if (loader != null && loader != ClassLoader.getSystemClassLoader() && loader != ClassLoader.getPlatformClassLoader() && exported.add(loader)) {
            inst.redefineModule(Object.class.getModule(), Set.of(), Map.of("sun.security.util", Set.of(loader.getUnnamedModule())), Map.of(),
                    Set.of(), Map.of());
        }
        return null; // the class's bytes unchanged
    }
}
