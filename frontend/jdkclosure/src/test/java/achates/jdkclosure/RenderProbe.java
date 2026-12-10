package achates.jdkclosure;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.InsnNode;
import org.objectweb.asm.tree.MethodNode;

/**
 * The child JVM of {@link RendererArgumentsTest} and {@link LinkProcessTest}, started with whatever arguments, environment, argfile and main
 * jar the test gives it. It renders as the CLI does, or less, and prints {@code ok} or {@code stop <message>} on the first line (a stop
 * names its cause, if any, after {@code " <- "}), then the rest of what the mode prints.
 *
 * <ul>
 *   <li>{@code synthetic}: a one-class synthetic image and its one root, no jar and no hashing of the image: the render's own gate.
 *   <li>{@code row46 <jar>}: the pinned jar and the one root {@code kotlin/UnsignedKt.uintCompare(II)I} (a real link of a jar class).
 *   <li>{@code full <jar>}: the CLI's 49 roots over the jar.
 *   <li>{@code link <jar> <class>}: the jar linker on one class, with no render around it.
 *   <li>{@code both <jar>}: the {@code row46} render, whose links run in the link child, then (second line) {@code in-process:} the same
 *       jar's {@code kotlin/review/ExportSub}, defined and linked by a {@link JarLinker} in <i>this</i> JVM: what a link here would have
 *       decided, which is how a test shows that a launch really gave this JVM what the link child lacks.
 *   <li>{@code inspect <jar> <class>}: links one class (so the child starts) and prints what the child was started with: its command
 *       line, its working directory's entry count and which option variables its environment and this JVM's hold.
 * </ul>
 */
public final class RenderProbe {
    private RenderProbe() {}

    public static void main(String[] args) throws Exception {
        String first;
        String rest = "";
        try {
            switch (args[0]) {
                case "synthetic" -> {
                    Map<String, ClassNode> classes = new HashMap<>();
                    classes.put("java/lang/Object", type("java/lang/Object", null));
                    ClassNode root = type("p/Root", "java/lang/Object");
                    MethodNode run = new MethodNode(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "run", "()V", null, null);
                    run.instructions.add(new InsnNode(Opcodes.RETURN));
                    root.methods.add(run);
                    classes.put("p/Root", root);
                    rest = new String(new ClosureListing(new JdkImage(classes)).render(List.of(new MethodId("p/Root", "run", "()V"))),
                            StandardCharsets.UTF_8);
                }
                case "row46" -> rest = new String(new ClosureListing(JdkImage.withKotlin(Path.of(args[1])))
                        .render(List.of(new MethodId("kotlin/UnsignedKt", "uintCompare", "(II)I"))), StandardCharsets.UTF_8);
                case "full" -> {
                    List<MethodId> roots = new ArrayList<>(ModelRoots.all());
                    roots.addAll(ModelRoots.kotlin());
                    rest = new String(new ClosureListing(JdkImage.withKotlin(Path.of(args[1]))).render(roots), StandardCharsets.UTF_8);
                }
                case "link" -> JdkImage.withKotlin(Path.of(args[1])).linkJarClass(args[2]);
                case "both" -> {
                    String render;
                    try {
                        new ClosureListing(JdkImage.withKotlin(Path.of(args[1])))
                                .render(List.of(new MethodId("kotlin/UnsignedKt", "uintCompare", "(II)I")));
                        render = "ok";
                    } catch (IOException stop) {
                        render = stop(stop);
                    }
                    String inProcess;
                    try {
                        new JarLinker(new KotlinJar(Path.of(args[1])).bytes).link("kotlin/review/ExportSub");
                        inProcess = "ok";
                    } catch (IOException stop) {
                        inProcess = stop(stop);
                    }
                    System.out.write((render + "\nin-process: " + inProcess + "\n").getBytes(StandardCharsets.UTF_8));
                    System.out.flush();
                    return;
                }
                case "inspect" -> {
                    JdkImage image = JdkImage.withKotlin(Path.of(args[1]));
                    image.linkJarClass(args[2]);
                    Process child = image.kotlin().linkProcess().process();
                    long pid = child.pid();
                    Path proc = Path.of("/proc", Long.toString(pid));
                    String[] command = new String(Files.readAllBytes(proc.resolve("cmdline")), StandardCharsets.UTF_8).split("\0");
                    String[] environment = new String(Files.readAllBytes(proc.resolve("environ")), StandardCharsets.UTF_8).split("\0");
                    Path cwd = Files.readSymbolicLink(proc.resolve("cwd"));
                    long entries;
                    try (var files = Files.list(cwd)) { entries = files.count(); }
                    List<String> childOptions = new ArrayList<>();
                    for (String entry : environment) {
                        String name = entry.substring(0, Math.max(0, entry.indexOf('=')));
                        if (LinkProcess.OPTION_VARIABLES.contains(name)) childOptions.add(name);
                    }
                    List<String> ownOptions = LinkProcess.OPTION_VARIABLES.stream().filter(n -> System.getenv(n) != null).sorted().toList();
                    boolean path = java.util.Arrays.stream(environment).anyMatch(e -> e.startsWith("PATH="));
                    rest = "command " + String.join(" ", command) + "\n"
                            + "cwd-entries " + entries + "\n"
                            + "cwd-is-ours " + cwd.equals(Path.of("").toAbsolutePath()) + "\n"
                            + "child-option-variables " + childOptions.stream().sorted().collect(Collectors.joining(",")) + "\n"
                            + "own-option-variables " + String.join(",", ownOptions) + "\n"
                            + "child-has-path " + path + "\n";
                    image.endLinks();
                }
                default -> throw new IllegalArgumentException(args[0]);
            }
            first = "ok";
        } catch (IOException stop) {
            first = stop(stop);
        }
        System.out.write((first + "\n" + rest).getBytes(StandardCharsets.UTF_8));
        System.out.flush();
    }

    private static String stop(IOException stop) {
        String cause = stop.getCause() == null ? "" : " <- " + stop.getCause().getClass().getName() + ": " + stop.getCause().getMessage();
        return ("stop " + stop.getMessage() + cause).replace('\n', ' ');
    }

    private static ClassNode type(String name, String parent) {
        ClassNode c = new ClassNode();
        c.version = Opcodes.V21;
        c.name = name;
        c.superName = parent;
        c.access = Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER;
        return c;
    }
}
