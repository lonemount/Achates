package achates.jdkclosure;

import java.lang.management.ManagementFactory;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Map;
import java.util.Set;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Opcodes;

/**
 * Review M6-T2d-f1, round 5 (Probe2df1's section 9): the branch's link child as it really runs, in a JVM that the probe starts with
 * the environment, working directory and launch of its choosing. "form": links one plain class of the jar's packages through a
 * LinkProcess, prints the running child's executable, command line, option variables and working directory as /proc shows them,
 * then closes it and prints its status and whether its directory is gone. "home": prints this JVM's java.home and input arguments.
 */
public final class Form2df1 {
    public static void main(String[] args) throws Exception {
        if (args[0].equals("home")) {
            System.out.println("home " + Path.of(System.getProperty("java.home")).toRealPath());
            System.out.println("input " + String.join("\u0001", ManagementFactory.getRuntimeMXBean().getInputArguments()));
            return;
        }
        ClassWriter w = new ClassWriter(0);
        w.visit(Opcodes.V1_8, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "kotlin/review/Plain", null, "java/lang/Object", null);
        w.visitEnd();
        LinkProcess links = new LinkProcess(Map.of("kotlin/review/Plain", w.toByteArray()));
        links.link("kotlin/review/Plain");
        Process child = links.process();
        Path proc = Path.of("/proc", Long.toString(child.pid()));
        System.out.println("javahome " + Path.of(System.getProperty("java.home")).toRealPath());
        System.out.println("exe " + proc.resolve("exe").toRealPath());
        for (String a : new String(Files.readAllBytes(proc.resolve("cmdline")), StandardCharsets.UTF_8).split("\0")) System.out.println("arg " + a);
        // The names only: the three variables a JVM or its launcher reads for options, and PATH as the control that the rest is kept.
        Set<String> watched = Set.of("JAVA_TOOL_OPTIONS", "JDK_JAVA_OPTIONS", "_JAVA_OPTIONS", "PATH");
        for (String e : new String(Files.readAllBytes(proc.resolve("environ")), StandardCharsets.UTF_8).split("\0")) {
            int eq = e.indexOf('=');
            if (eq > 0 && watched.contains(e.substring(0, eq))) System.out.println("env " + e.substring(0, eq));
        }
        Path cwd = proc.resolve("cwd").toRealPath();
        long entries;
        try (var list = Files.list(cwd)) { entries = list.count(); }
        System.out.println("cwd " + cwd + "\u0001" + entries + "\u0001" + Path.of("").toAbsolutePath().toRealPath());
        links.close();
        System.out.println("closed " + child.exitValue() + " " + !Files.exists(cwd));
    }
}
