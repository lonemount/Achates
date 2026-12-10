package achates.jdkclosure;

import java.nio.charset.StandardCharsets;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import java.util.TreeSet;
import java.util.stream.Collectors;

/**
 * The child JVM of {@link ProgramBootLayerTest}, started with whatever module options the test gives it. It prints three sections:
 * what this JVM's own {@code ModuleLayer.boot()} is, what {@link ProgramBootLayer} computes (the two are the same text in a JVM with no
 * module option), and the outcome of each scenario given as {@code name=kind:jar[:class]}, where kind is {@code reach} (the listing's
 * roots), {@code row46} (a render of the one root {@code kotlin/UnsignedKt.uintCompare(II)I}) or {@code link} (the jar linker on a class).
 */
public final class BootLayerProbe {
    private BootLayerProbe() {}

    /** One reading of a boot layer, from which {@link #describe} writes the text that the test compares. */
    interface View {
        Set<String> modules();
        Set<String> packages(String module);
        boolean canRead(String source, String destination);
        boolean exportedToAll(String module, String pkg);
        boolean exportedTo(String module, String pkg, String to);
    }

    static View real() {
        ModuleLayer boot = ModuleLayer.boot();
        return new View() {
            private Module module(String name) { return boot.findModule(name).orElseThrow(); }
            public Set<String> modules() { return boot.modules().stream().map(Module::getName).collect(Collectors.toCollection(TreeSet::new)); }
            public Set<String> packages(String module) { return module(module).getPackages(); }
            public boolean canRead(String source, String destination) { return module(source).canRead(module(destination)); }
            public boolean exportedToAll(String module, String pkg) { return module(module).isExported(pkg); }
            public boolean exportedTo(String module, String pkg, String to) { return module(module).isExported(pkg, module(to)); }
        };
    }

    static View computed(ProgramBootLayer layer) {
        return new View() {
            public Set<String> modules() { return layer.moduleNames(); }
            public Set<String> packages(String module) { return layer.packages(module); }
            public boolean canRead(String source, String destination) { return layer.canRead(source, destination); }
            public boolean exportedToAll(String module, String pkg) { return layer.isExported(module, pkg); }
            public boolean exportedTo(String module, String pkg, String to) { return layer.isExported(module, pkg, to); }
        };
    }

    /** Every module, its packages with who they are exported to, and who it reads: one line each, sorted. */
    static String describe(View view) {
        StringBuilder out = new StringBuilder();
        List<String> names = new ArrayList<>(new TreeSet<>(view.modules()));
        for (String module : names) {
            out.append("module ").append(module).append('\n');
            for (String pkg : new TreeSet<>(view.packages(module))) {
                out.append("  package ").append(pkg);
                if (view.exportedToAll(module, pkg)) out.append(" exported");
                else {
                    String to = names.stream().filter(other -> !other.equals(module) && view.exportedTo(module, pkg, other))
                            .collect(Collectors.joining(","));
                    if (!to.isEmpty()) out.append(" exported-to ").append(to);
                }
                out.append('\n');
            }
            out.append("  reads ").append(names.stream().filter(other -> !other.equals(module) && view.canRead(module, other))
                    .collect(Collectors.joining(","))).append('\n');
        }
        return out.toString();
    }

    public static void main(String[] args) throws Exception {
        StringBuilder out = new StringBuilder();
        out.append("== real\n").append(describe(real()));
        out.append("== computed\n").append(describe(computed(ProgramBootLayer.get())));
        out.append("== outcomes\n");
        JdkImage base = new JdkImage();
        for (String arg : args) {
            int eq = arg.indexOf('=');
            String[] parts = arg.substring(eq + 1).split(":", 3);
            out.append(arg, 0, eq).append(' ').append(outcome(base, parts)).append('\n');
        }
        System.out.write(out.toString().getBytes(StandardCharsets.UTF_8));
        System.out.flush();
    }

    private static String outcome(JdkImage base, String[] parts) {
        try {
            JdkImage image = JdkImage.withKotlin(Path.of(parts[1]), base);
            switch (parts[0]) {
                case "reach" -> {
                    return "ok " + ModelRoots.reach(image).stream().map(MethodId::toString).collect(Collectors.joining(","));
                }
                case "row46" -> {
                    byte[] listing = new ClosureListing(image).render(List.of(new MethodId("kotlin/UnsignedKt", "uintCompare", "(II)I")));
                    return "ok " + new String(listing, StandardCharsets.UTF_8).lines().filter(l -> l.startsWith("verdict "))
                            .collect(Collectors.joining(";"));
                }
                case "link" -> {
                    image.linkJarClass(parts[2]);
                    return "ok";
                }
                default -> throw new IllegalArgumentException(parts[0]);
            }
        } catch (java.io.IOException stop) {
            return "stop " + stop.getMessage();
        } catch (Exception | Error crash) {
            return "crash " + crash;
        }
    }
}
