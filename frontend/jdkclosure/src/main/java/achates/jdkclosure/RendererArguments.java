package achates.jdkclosure;

import java.io.IOException;
import java.lang.management.ManagementFactory;
import java.util.List;
import java.util.Set;
import java.util.regex.Pattern;

/**
 * F3 (M6-T2d-f1, round 4): the arguments of the JVM that renders.
 *
 * <p>The link runs in {@link LinkProcess}' separate JVM, not in this one: {@link JarLinker#link} defines a jar class in the JVM it runs in, so
 * what a link reads (the packages that a boot-layer module exports to an unnamed module, the classes of the boot layer's modules, the final
 * and access checks) is that JVM's, while KU3 asks for what the pinned JVM's class-path run does. That run has the arguments
 * {@code ConstantExtraction.permitted} allows and nothing else. The child is started with the arguments on {@link LinkProcess#JVM_ARGUMENTS},
 * all on this list, and this JVM is held to the same list: the render happens only in a JVM whose input arguments, as the JVM received
 * them from every source (the command line, an argfile,
 * {@code JAVA_TOOL_OPTIONS}, {@code JDK_JAVA_OPTIONS}, {@code _JAVA_OPTIONS}, the start script's {@code JAVA_OPTS} and
 * {@code ACHATES_OPTS}, a {@code -XX:VMOptionsFile}), are each on an allow-list of the form the lifter has. Any other argument stops the
 * render with a reason that names it. There is no list of options to refuse: {@code --add-exports}, {@code --add-opens},
 * {@code --patch-module}, {@code --upgrade-module-path} and every option nobody has thought of stop because they are not on the list.
 *
 * <p>The list is the lifter's ({@code ConstantExtraction.permitted}: the exact flags, the sized flags, the properties by name) with the
 * one property that this module's tests pass ({@code achates.closure.listing}), plus the two module options that {@link ProgramBootLayer}
 * makes inert: {@code --add-modules} and {@code --limit-modules}. They change only this JVM's own layer. Every reader of "the boot
 * layer" reads the program's default layer instead, and the linker sends a name outside it to the jar alone, so a module added here is
 * never read and a module left out only makes a link fail, a stop. The JVM reports either spelling (the launcher's
 * {@code --add-modules X} and {@code --add-modules=X}) as {@code --add-modules=X}; the pair is read too, for a list that was not
 * normalized.
 *
 * <p>The lifter's method is package-private in a trusted module, so the list is written again here, in the same form; a module test
 * ({@code RendererArgumentsTest}) pins that nothing is on it that the lifter refuses, apart from the one property.
 */
final class RendererArguments {
    private RendererArguments() {}

    static final Set<String> EXACT = Set.of("-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC", "-XX:-UsePerfData", "-Xint",
            "-ea", "-enableassertions", "-da", "-disableassertions", "-Dachates.emit.regenerate=false", "-Dachates.emit.regenerate=true",
            "-Dfile.encoding=UTF-8", "-Duser.country=US", "-Duser.language=en", "-Duser.variant", "-Duser.variant=");
    static final Set<String> PROPERTIES = Set.of("achates.spec", "achates.lift.reviewed", "achates.lift.reviewed.m2",
            "org.gradle.internal.worker.tmpdir", "achates.lean.dir", "achates.emit.m2", "achates.structure.reviewed.m2",
            "achates.structure.reviewed.m3", "achates.repo", "achates.ownership", "achates.emit.reserved", "achates.golden.ir", "inputs", "steps",
            "achates.closure.listing");
    /** A module list: not an option, no space. The value is the JVM's to check; whatever it is, it changes only this JVM's own layer. */
    private static final String MODULES = "[^\\s-]\\S*";
    private static final Pattern MODULE_OPTION = Pattern.compile("--(?:add|limit)-modules=" + MODULES);
    private static final Pattern MODULE_OPTION_NAME = Pattern.compile("--(?:add|limit)-modules");
    private static final Pattern MODULE_VALUE = Pattern.compile(MODULES);

    /** The lifter's form: an exact flag, a sized flag, the class-loading log of the gate's loaded worlds, a property by name. */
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

    /** The first argument that is neither on the list nor one of the two inert module options, or null when every one is. */
    static String refused(List<String> arguments) {
        for (int i = 0; i < arguments.size(); i++) {
            String arg = arguments.get(i);
            if (permitted(arg) || MODULE_OPTION.matcher(arg).matches()) continue;
            if (MODULE_OPTION_NAME.matcher(arg).matches() && i + 1 < arguments.size() && MODULE_VALUE.matcher(arguments.get(i + 1)).matches()) {
                i++;
                continue;
            }
            return arg;
        }
        return null;
    }

    /** Stops unless every input argument of this JVM is allowed; the reason names the first that is not. */
    static void require() throws IOException {
        List<String> arguments;
        try {
            arguments = ManagementFactory.getRuntimeMXBean().getInputArguments();
        } catch (LinkageError | RuntimeException e) {
            // A JVM without java.management (--limit-modules=java.base) cannot say what it was started with: a stop, not a guess.
            throw new IOException("jdk-closure renders only in a JVM whose input arguments it can read and find allowed; this JVM's could not be read: " + e, e);
        }
        String refused = refused(arguments);
        if (refused != null) {
            throw new IOException("jdk-closure renders only in a JVM whose input arguments are all on its allow-list; this JVM was started with "
                    + refused + ", which is not (a JVM option can change what a link of a jar class reads here, where the pinned JVM's class-path run has none)");
        }
    }
}
