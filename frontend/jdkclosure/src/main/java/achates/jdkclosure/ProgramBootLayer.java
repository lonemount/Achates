package achates.jdkclosure;

import java.io.IOException;
import java.lang.module.Configuration;
import java.lang.module.ModuleDescriptor;
import java.lang.module.ModuleFinder;
import java.lang.module.ModuleReference;
import java.lang.module.ResolvedModule;
import java.net.URI;
import java.nio.file.FileSystems;
import java.nio.file.Files;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import org.objectweb.asm.Attribute;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassVisitor;
import org.objectweb.asm.Label;
import org.objectweb.asm.Opcodes;

/**
 * The boot layer of the program's run (M6-T2d-f1, F2), computed from the image alone.
 *
 * <p>The program is a class-path application on the pinned JVM with the tool's permitted arguments, which hold no module option
 * ({@code ConstantExtraction.permitted}), so its boot layer is the default one (JEP 261): the system modules that export a package
 * without qualification and whose {@code ModuleResolution} attribute does not say "do not resolve by default", resolved with service
 * binding. The renderer's own JVM may be started with module options ({@code --add-modules}, {@code --limit-modules}, in
 * {@code JAVA_OPTS} or {@code ACHATES_OPTS}) and then holds another {@code ModuleLayer.boot()}; nothing here reads that. This is the one
 * reading of the program's boot layer that the listing uses: where a class-path name is the image's and where it is the jar's
 * ({@link JarLinker#allowsJarClass}, {@link JdkImage#header}), what the linker delegates ({@link JarLinker}), and a module's access to a
 * callee ({@link ClosureListing}, N10).
 */
final class ProgramBootLayer {
    private record Member(Set<String> packages, boolean open, Set<String> reads,
                          Map<String, Set<String>> exportedTo, Set<String> exportedToAll) {}

    private static ProgramBootLayer layer;

    private final Map<String, Member> modules;
    private final Set<String> packages;

    private ProgramBootLayer(Map<String, Member> modules) {
        this.modules = modules;
        Set<String> all = new TreeSet<>();
        modules.values().forEach(m -> all.addAll(m.packages()));
        packages = Set.copyOf(all);
    }

    /**
     * Computed once per JVM; the same value under the module options that a render admits ({@link RendererArguments}: {@code --add-modules},
     * {@code --limit-modules}), which do not change {@code ModuleFinder.ofSystem()}. {@code --patch-module} would (it adds packages to a
     * system module), and no render is admitted under it.
     */
    static synchronized ProgramBootLayer get() throws IOException {
        if (layer == null) layer = compute();
        return layer;
    }

    /** The names of the layer's modules. */
    Set<String> moduleNames() { return new TreeSet<>(modules.keySet()); }

    boolean hasModule(String module) { return modules.containsKey(module); }

    /** The packages of one module of the layer. */
    Set<String> packages(String module) { return new TreeSet<>(modules.get(module).packages()); }

    /** Whether a module of the layer holds this package (dotted name). */
    boolean hasPackage(String dottedPackage) { return packages.contains(dottedPackage); }

    /** {@code Module.canRead}: a module reads itself and the modules its resolution says it reads. Both must be in the layer. */
    boolean canRead(String source, String destination) {
        Member from = modules.get(source);
        return from != null && modules.containsKey(destination) && (source.equals(destination) || from.reads().contains(destination));
    }

    /** {@code Module.isExported(pn)}: exported or opened to every module. */
    boolean isExported(String destination, String dottedPackage) {
        Member to = modules.get(destination);
        if (to == null || !to.packages().contains(dottedPackage)) return false;
        return to.open() || to.exportedToAll().contains(dottedPackage);
    }

    /** {@code Module.isExported(pn, other)} for a named {@code other} of the layer: to itself, to every module, or to {@code other}. */
    boolean isExported(String destination, String dottedPackage, String source) {
        Member to = modules.get(destination);
        if (to == null || !modules.containsKey(source) || !to.packages().contains(dottedPackage)) return false;
        return source.equals(destination) || to.open() || to.exportedToAll().contains(dottedPackage)
                || to.exportedTo().getOrDefault(dottedPackage, Set.of()).contains(source);
    }

    private static ProgramBootLayer compute() throws IOException {
        ModuleFinder system = ModuleFinder.ofSystem();
        Set<String> roots = new TreeSet<>();
        for (ModuleReference reference : system.findAll()) {
            ModuleDescriptor descriptor = reference.descriptor();
            if (descriptor.exports().stream().anyMatch(e -> !e.isQualified()) && !doNotResolveByDefault(descriptor.name())) {
                roots.add(descriptor.name());
            }
        }
        Configuration configuration;
        try {
            configuration = Configuration.empty().resolveAndBind(system, ModuleFinder.of(), roots);
        } catch (RuntimeException unresolved) { // FindException, ResolutionException: an image whose modules do not resolve
            throw new IOException("the image's default boot layer does not resolve: " + unresolved.getMessage(), unresolved);
        }
        Map<String, Member> modules = new TreeMap<>();
        for (ResolvedModule resolved : configuration.modules()) {
            ModuleDescriptor descriptor = resolved.reference().descriptor();
            Set<String> reads = new HashSet<>();
            resolved.reads().forEach(other -> reads.add(other.name()));
            Map<String, Set<String>> exportedTo = new HashMap<>();
            Set<String> exportedToAll = new HashSet<>();
            for (ModuleDescriptor.Exports exports : descriptor.exports()) addAccess(exports.source(), exports.targets(), exportedTo, exportedToAll);
            for (ModuleDescriptor.Opens opens : descriptor.opens()) addAccess(opens.source(), opens.targets(), exportedTo, exportedToAll);
            modules.put(descriptor.name(), new Member(Set.copyOf(descriptor.packages()), descriptor.isOpen() || descriptor.isAutomatic(),
                    Set.copyOf(reads), exportedTo, exportedToAll));
        }
        return new ProgramBootLayer(modules);
    }

    private static void addAccess(String pkg, Set<String> targets, Map<String, Set<String>> exportedTo, Set<String> exportedToAll) {
        if (targets.isEmpty()) exportedToAll.add(pkg);
        else exportedTo.computeIfAbsent(pkg, p -> new HashSet<>()).addAll(targets);
    }

    /** The {@code ModuleResolution} attribute of the module's descriptor in the image: bit 0x1 is DO_NOT_RESOLVE_BY_DEFAULT. */
    private static boolean doNotResolveByDefault(String module) throws IOException {
        var jrt = FileSystems.getFileSystem(URI.create("jrt:/"));
        byte[] descriptor = Files.readAllBytes(jrt.getPath("/modules", module, "module-info.class"));
        int[] flags = {0};
        new ClassReader(descriptor).accept(new ClassVisitor(Opcodes.ASM9) {
            @Override public void visitAttribute(Attribute attribute) {
                if (attribute instanceof Resolution resolution) flags[0] = resolution.flags;
            }
        }, new Attribute[]{new Resolution(0)}, ClassReader.SKIP_CODE | ClassReader.SKIP_DEBUG);
        return (flags[0] & 0x1) != 0;
    }

    private static final class Resolution extends Attribute {
        final int flags;

        Resolution(int flags) {
            super("ModuleResolution");
            this.flags = flags;
        }

        @Override protected Attribute read(ClassReader reader, int offset, int length, char[] buffer, int codeOffset, Label[] labels) {
            return new Resolution(reader.readUnsignedShort(offset));
        }
    }
}
