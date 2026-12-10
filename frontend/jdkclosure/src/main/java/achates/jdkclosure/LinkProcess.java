package achates.jdkclosure;

import java.io.BufferedOutputStream;
import java.io.BufferedReader;
import java.io.DataOutputStream;
import java.io.File;
import java.io.IOException;
import java.io.InputStreamReader;
import java.net.URISyntaxException;
import java.nio.charset.StandardCharsets;
import java.nio.file.FileSystemNotFoundException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.CodeSource;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.TimeUnit;
import java.util.stream.Stream;

/**
 * F4 (M6-T2d-f1, round 5): the link of G's jar classes happens in a JVM of the program's run's form, never in the renderer's own.
 *
 * <p>KU3 asks for what the pinned JVM's run of the program does with a jar class: derive it and link it, with verification. That run is a
 * main class on a class path, started with the tool's permitted arguments and nothing else. The renderer's JVM is that only when every
 * source of its configuration is the program's, and a reading of its launch cannot tell: its input arguments miss a main jar's manifest
 * ({@code Add-Exports}, {@code Add-Opens}, {@code Launcher-Agent-Class} of {@code java -jar}), and the launch's own words (the process's
 * command line, {@code sun.java.command}, {@code java.class.path}) can be hidden by an argfile or by {@code _JAVA_OPTIONS}. So the link no
 * longer runs there. It runs in a child JVM that this class starts, by class and not by reading the launch:
 * <ul>
 *   <li>the pinned JVM's own {@code java} (this JVM's {@code java.home}). The hash of the whole {@code java.home} decides whether the link JVM
 *       stands for the pinned one: {@code JdkImage.checkedTool} requires {@code /proc/self/exe}, the mapped {@code libjvm.so} and
 *       {@code java.home} to share one home and hashes that whole home against the pin. The version check is a first check only;
 *   <li>a main class ({@link LinkChild}) on a class path, never {@code -jar}, never an argfile;
 *   <li>only arguments that are on {@link RendererArguments}' allow-list ({@link #JVM_ARGUMENTS}), none of them a module option;
 *   <li>the environment variables that a JVM or its launcher reads for options removed from its environment
 *       ({@link #OPTION_VARIABLES});
 *   <li>a fresh empty working directory.
 * </ul>
 * The child defines and links the classes as {@link JarLinker} does (the program layer's delegation, verification included) and reports each
 * outcome. A failed link is the {@link IOException} that {@link JarLinker#link} gave in the child, with its cause rebuilt here; a child that
 * does not start, ends before reporting, reports something else, or ends abnormally when it is closed, stops the render too.
 *
 * <p>One child serves all the links of one {@link KotlinJar}, started at the first link and ended by {@link #close} (the end of a render).
 * A child whose parent never closes it ends with its parent: its standard input closes.
 */
final class LinkProcess {
    /** The variables that a JVM ({@code JAVA_TOOL_OPTIONS}, {@code _JAVA_OPTIONS}) or the java launcher ({@code JDK_JAVA_OPTIONS}) reads for options. */
    static final Set<String> OPTION_VARIABLES = Set.of("JAVA_TOOL_OPTIONS", "JDK_JAVA_OPTIONS", "_JAVA_OPTIONS");
    /** All on {@link RendererArguments}' list (a test pins it); the program's run has these or more of the same kind, never a module option. */
    static final List<String> JVM_ARGUMENTS = List.of("-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC", "-XX:-UsePerfData");
    private static final int WAIT_SECONDS = 10;

    /** How the child is started: its command line (module tests give another, to show what a bad child does). */
    interface Launch { List<String> command() throws IOException; }


    private final Map<String, byte[]> entries;
    private final Set<String> linked = new HashSet<>();
    private Process process;
    private DataOutputStream requests;
    private BufferedReader replies;
    private Path directory, errors;
    private long sequence;

    private final Launch launch;
    private final int waitSeconds;

    LinkProcess(Map<String, byte[]> entries) { this(entries, () -> command(classPath()), WAIT_SECONDS); }

    /** Module tests only: another command line and another wait. */
    LinkProcess(Map<String, byte[]> entries, Launch launch, int waitSeconds) {
        this.entries = Map.copyOf(entries);
        this.launch = launch;
        this.waitSeconds = waitSeconds;
    }

    /** The child's command line: the pinned JVM's {@code java}, the allowed arguments, a class path, a main class. */
    static List<String> command(String classPath) {
        List<String> command = new ArrayList<>();
        command.add(Path.of(System.getProperty("java.home"), "bin", "java").toString());
        command.addAll(JVM_ARGUMENTS);
        command.addAll(List.of("-cp", classPath, LinkChild.class.getName()));
        return command;
    }

    /** Where this JVM read the child's main class and ASM (which {@link ProgramBootLayer} uses) from; nothing of this JVM's launch is read. */
    static String classPath() throws IOException {
        Set<String> elements = new LinkedHashSet<>();
        for (Class<?> type : List.of(LinkChild.class, org.objectweb.asm.ClassReader.class)) {
            CodeSource source = type.getProtectionDomain().getCodeSource();
            if (source == null || source.getLocation() == null) {
                throw new IOException("the JVM that links the jar's classes needs " + type.getName() + " on its class path, and this JVM cannot say where it was read from");
            }
            try {
                elements.add(Path.of(source.getLocation().toURI()).toString());
            } catch (URISyntaxException | IllegalArgumentException | FileSystemNotFoundException e) {
                throw new IOException("the JVM that links the jar's classes needs " + type.getName() + " on its class path, and " + source.getLocation() + " is no path", e);
            }
        }
        return String.join(File.pathSeparator, elements);
    }

    /** The child, once started (module tests read its command line, environment and working directory). */
    synchronized Process process() { return process; }

    /** Derives and links one jar class in the child, without running its code; a failed link is the {@link IOException} of {@link JarLinker#link}. */
    synchronized void link(String internalName) throws IOException {
        if (linked.contains(internalName)) return;
        // The renderer's own arguments no longer reach a link, but the render happens only in a JVM with the allowed ones (F3, the person's rule).
        RendererArguments.require();
        start();
        String reply;
        try {
            requests.writeUTF(internalName);
            requests.flush();
            reply = reply(sequence);
        } catch (IOException e) {
            throw lost("did not take the request for " + internalName + " or ended before reporting its outcome", e);
        }
        if (reply == null) throw lost("reported no outcome for " + internalName, null);
        sequence++;
        if (reply.equals("ok")) {
            linked.add(internalName);
            return;
        }
        String[] fields = reply.split("\t", -1);
        if (fields.length != 4 || !fields[0].equals("fail")) throw lost("sent a reply that is neither ok nor fail for " + internalName + ": " + reply, null);
        throw new IOException(LinkChild.unescape(fields[1]), cause(LinkChild.unescape(fields[2]), LinkChild.unescape(fields[3])));
    }

    /**
     * Ends the child: its input closes and it ends with status 0. Stops the render when it did not (it had to be destroyed, or its status is
     * not 0). A child never started needs nothing; a closed one is started again by the next link.
     */
    synchronized void close() throws IOException {
        if (process == null) return;
        Process child = process;
        try { requests.close(); } catch (IOException brokenPipe) { /* the child's status says what happened */ }
        boolean ended = false;
        try {
            ended = child.waitFor(waitSeconds, TimeUnit.SECONDS);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
        if (!ended) {
            child.destroyForcibly();
            try { child.waitFor(); } catch (InterruptedException e) { Thread.currentThread().interrupt(); }
        }
        int exit = child.isAlive() ? -1 : child.exitValue();
        String detail = stderr();
        forget();
        if (!ended || exit != 0) {
            throw new IOException("the JVM that links the jar's classes ended abnormally ("
                    + (ended ? "exit " + exit : "it did not end within " + waitSeconds + " s of its input closing") + ")" + detail);
        }
    }

    private void start() throws IOException {
        if (process != null) return;
        directory = Files.createTempDirectory("achates-link-");
        errors = Files.createTempFile("achates-link-", ".err");
        List<String> command;
        try {
            command = launch.command();
        } catch (IOException e) {
            forget();
            throw e;
        }
        ProcessBuilder builder = new ProcessBuilder(command).directory(directory.toFile()).redirectError(errors.toFile());
        builder.environment().keySet().removeAll(OPTION_VARIABLES);
        try {
            process = builder.start();
        } catch (IOException e) {
            forget();
            throw new IOException("the JVM that links the jar's classes did not start: " + e.getMessage(), e);
        }
        requests = new DataOutputStream(new BufferedOutputStream(process.getOutputStream(), 1 << 16));
        replies = new BufferedReader(new InputStreamReader(process.getInputStream(), StandardCharsets.UTF_8));
        sequence = 0;
        try {
            requests.writeInt(entries.size());
            for (Map.Entry<String, byte[]> entry : entries.entrySet()) {
                requests.writeUTF(entry.getKey());
                requests.writeInt(entry.getValue().length);
                requests.write(entry.getValue());
            }
            requests.flush();
        } catch (IOException e) {
            throw lost("did not take the jar's entries", e);
        }
    }

    /** The reply to request {@code seq} (what follows its mark), or null when the child's output ends first. Lines without the mark are skipped. */
    private String reply(long seq) throws IOException {
        String prefix = LinkChild.MARK + Long.toString(seq) + "\t";
        for (String line; (line = replies.readLine()) != null; ) {
            if (line.startsWith(prefix)) return line.substring(prefix.length());
        }
        return null;
    }

    /** The child is gone or cannot be trusted: end it, and say what it left. */
    private IOException lost(String what, Throwable cause) {
        Process child = process;
        String detail = "";
        String status = "";
        if (child != null) {
            // Its input closes first: a child that is only waiting for the next request ends by itself.
            try { requests.close(); } catch (IOException | RuntimeException gone) { /* the status says what happened */ }
            try {
                boolean ended = child.waitFor(waitSeconds, TimeUnit.SECONDS);
                if (!ended) child.destroyForcibly();
                child.waitFor();
                status = ended ? " (exit " + child.exitValue() + ")" : " (it did not end within " + waitSeconds + " s of its input closing, and was destroyed)";
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                child.destroyForcibly();
            }
            detail = stderr();
        }
        forget();
        return new IOException("the JVM that links the jar's classes " + what + status + detail, cause);
    }

    private String stderr() {
        if (errors == null) return "";
        try {
            String text = new String(Files.readAllBytes(errors), StandardCharsets.UTF_8).strip();
            return text.isEmpty() ? "" : ": " + (text.length() > 2000 ? text.substring(0, 2000) + "..." : text);
        } catch (IOException e) {
            return "";
        }
    }

    /** Drops the child's files and handles; the child itself is already ended or being destroyed. */
    private void forget() {
        if (process != null && process.isAlive()) process.destroyForcibly();
        process = null;
        requests = null;
        replies = null;
        if (directory != null) {
            try (Stream<Path> files = Files.walk(directory)) {
                files.sorted(Comparator.reverseOrder()).forEach(p -> p.toFile().delete());
            } catch (IOException | RuntimeException e) { /* a temporary directory left behind is no result */ }
            directory = null;
        }
        if (errors != null) {
            errors.toFile().delete();
            errors = null;
        }
    }

    /**
     * The child's cause, as an instance of the same JDK class for the errors and exceptions that a derive-and-link gives (no reflection: the
     * tool's reflective call sites are a declared list, {@code mutation/reflective-sites.tsv}); any other is a {@link LinkageError} that
     * carries its name and message. The type is a diagnostic: the outcome is the stop.
     */
    private static Throwable cause(String className, String message) {
        return switch (className) {
            case "" -> null;
            case "java.lang.ClassNotFoundException" -> new ClassNotFoundException(message);
            case "java.lang.SecurityException" -> new SecurityException(message);
            case "java.lang.NoClassDefFoundError" -> new NoClassDefFoundError(message);
            case "java.lang.ClassFormatError" -> new ClassFormatError(message);
            case "java.lang.UnsupportedClassVersionError" -> new UnsupportedClassVersionError(message);
            case "java.lang.ClassCircularityError" -> new ClassCircularityError(message);
            case "java.lang.VerifyError" -> new VerifyError(message);
            case "java.lang.IncompatibleClassChangeError" -> new IncompatibleClassChangeError(message);
            case "java.lang.IllegalAccessError" -> new IllegalAccessError(message);
            case "java.lang.AbstractMethodError" -> new AbstractMethodError(message);
            case "java.lang.InstantiationError" -> new InstantiationError(message);
            case "java.lang.NoSuchFieldError" -> new NoSuchFieldError(message);
            case "java.lang.NoSuchMethodError" -> new NoSuchMethodError(message);
            default -> new LinkageError(className + ": " + message);
        };
    }
}
