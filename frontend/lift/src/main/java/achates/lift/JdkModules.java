package achates.lift;

import java.io.IOException;
import java.io.InputStream;
import java.lang.module.Configuration;
import java.lang.module.FindException;
import java.lang.module.ModuleFinder;
import java.lang.module.ModuleReference;
import java.lang.module.ResolutionException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import org.objectweb.asm.Attribute;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassVisitor;
import org.objectweb.asm.Label;
import org.objectweb.asm.Opcodes;

/** The class-path program's default boot modules, computed from the image, never the tool's module options (O7, G2). */
final class JdkModules {
    private JdkModules() {}
    private static Map<String, List<ModuleReference>> packages;

    /** JDK 21 DefaultRoots: unqualified exports, no DO_NOT_RESOLVE_BY_DEFAULT, then resolution with service binding. */
    static synchronized Map<String, List<ModuleReference>> byPackage() throws IOException, LiftFailure {
        if (packages != null) return packages;
        ModuleFinder system = ModuleFinder.ofSystem();
        Set<String> roots = new TreeSet<>();
        for (ModuleReference module : system.findAll().stream()
                .sorted(java.util.Comparator.comparing(m -> m.descriptor().name())).toList()) {
            if (module.descriptor().exports().stream().anyMatch(e -> !e.isQualified()) && !doNotResolveByDefault(module)) {
                roots.add(module.descriptor().name());
            }
        }
        Configuration configuration;
        try {
            configuration = Configuration.empty().resolveAndBind(system, ModuleFinder.of(), roots);
        } catch (FindException | ResolutionException e) {
            throw new IOException("the image's default boot layer does not resolve: " + e.getMessage(), e);
        }
        Map<String, List<ModuleReference>> result = new HashMap<>();
        for (var resolved : configuration.modules().stream().sorted(java.util.Comparator.comparing(m -> m.name())).toList()) {
            ModuleReference module = resolved.reference();
            for (String name : module.descriptor().packages()) {
                result.computeIfAbsent(name, ignored -> new ArrayList<>()).add(module);
            }
        }
        result.replaceAll((name, modules) -> List.copyOf(modules));
        packages = Map.copyOf(result);
        return packages;
    }

    private static boolean doNotResolveByDefault(ModuleReference module) throws IOException, LiftFailure {
        byte[] bytes;
        try (var reader = module.open();
             InputStream in = reader.open("module-info.class").orElseThrow(() -> new IOException("missing module-info for " + module.descriptor().name()))) {
            bytes = in.readAllBytes();
        }
        ClassReader reader = ClassFiles.reader(module.descriptor().name() + "/module-info", bytes);
        int[] flags = {-1};
        reader.accept(new ClassVisitor(Opcodes.ASM9) {
            @Override public void visitAttribute(Attribute attribute) {
                if (attribute instanceof Resolution resolution) {
                    if (flags[0] != -1) throw new IllegalArgumentException("duplicate ModuleResolution");
                    flags[0] = resolution.flags;
                }
            }
        }, new Attribute[]{new Resolution(0)}, ClassReader.SKIP_CODE | ClassReader.SKIP_DEBUG);
        return flags[0] != -1 && (flags[0] & 0x1) != 0;
    }

    /** JDK's ModuleResolution attribute is a u2; bit 0x1 is DO_NOT_RESOLVE_BY_DEFAULT. */
    private static final class Resolution extends Attribute {
        final int flags;
        Resolution(int flags) { super("ModuleResolution"); this.flags = flags; }
        @Override protected Attribute read(ClassReader reader, int offset, int length, char[] buffer, int codeOffset, Label[] labels) {
            if (length != 2) throw new IllegalArgumentException("bad ModuleResolution length");
            return new Resolution(reader.readUnsignedShort(offset));
        }
    }
}
