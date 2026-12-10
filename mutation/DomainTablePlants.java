import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.TimeUnit;
import java.util.jar.*;
import javax.tools.ToolProvider;

/** M6-S1-f3: deterministic, untraced copies of the helper; never part of the installed CLI. */
public final class DomainTablePlants {
    private static final String SCAFFOLD = """
        static String plantMode;
        static long plantAddress;
        static final java.util.concurrent.CountDownLatch plantGo = new java.util.concurrent.CountDownLatch(1);
        static final java.util.concurrent.CountDownLatch plantDone = new java.util.concurrent.CountDownLatch(1);
        static volatile Throwable plantFailure;
        static void plantInit() throws Exception {
            plantMode = System.getenv("TABLE_PLANT");
            plantAddress = string(System.getenv("TABLE_FILE")).address();
            if (java.util.Set.of("p1", "p2a", "p2b").contains(plantMode)) plantStart();
        }
        static void plantStart() {
            Thread thread = new Thread(() -> {
                try {
                    plantGo.await();
                    long flags = java.util.Set.of("p2a", "p2b").contains(plantMode) ? 1 : 0;
                    long fd = require(call(257, -100, plantAddress, flags, 0), "plant open");
                    try { require(call(33, fd, flags == 1 ? 1 : plantMode.equals("p1") ? 200 : 201), "plant dup2"); }
                    finally { close(fd); }
                } catch (Throwable failure) { plantFailure = failure; }
                finally { plantDone.countDown(); }
            }, "descriptor-plant");
            thread.setDaemon(true); thread.start();
        }
        static void plantAct() throws Throwable {
            plantGo.countDown(); plantDone.await();
            if (plantFailure != null) {
                if (plantMode.equals("p8-denied") && plantFailure.toString().contains("plant open: errno 13")) {
                    System.err.println("plant: inherited domain refused open: errno 13"); return;
                }
                throw plantFailure;
            }
            System.err.println("plant: acted " + plantMode);
        }
        static void plantOwn() throws Throwable {
            long fd = require(call(257, -100, plantAddress, 0, 0), "own open");
            try { require(call(33, fd, 202), "own dup2"); } finally { close(fd); }
        }
        static void plantCensus() throws Exception {
            // Assert the invariant, not a descriptor or thread count: every entry above 2 is close-on-exec.
            // Close the census directory streams before checking: their own dup can be unmarked.
            java.util.List<String> entries = new java.util.ArrayList<>();
            java.util.List<Path> descriptors;
            try (var files = Files.list(Path.of("/proc/thread-self/fd"))) {
                descriptors = files.sorted().toList();
            }
            for (Path descriptor : descriptors) {
                Path target;
                try { target = Files.readSymbolicLink(descriptor); }
                catch (java.nio.file.NoSuchFileException closedCensusStream) { continue; }
                int fd = Integer.parseInt(descriptor.getFileName().toString());
                String info = Files.readString(Path.of("/proc/thread-self/fdinfo/" + fd));
                String flags = info.lines().filter(line -> line.startsWith("flags:")).findFirst().orElseThrow().substring(6).trim();
                if (fd > 2 && (Long.parseLong(flags, 8) & 02000000) == 0)
                    throw new IOException("census: unmarked descriptor " + fd);
                entries.add(fd + "=" + target + ":" + flags);
            }
            System.err.println("census: clean " + entries);
        }
        """;

    private static String insert(String source, String label, String code, boolean after) {
        int hit = source.indexOf(label);
        if (hit < 0 || source.indexOf(label, hit + label.length()) >= 0)
            throw new IllegalArgumentException("label must occur once: " + label);
        int position = after ? source.indexOf('\n', hit) + 1 : source.lastIndexOf('\n', hit) + 1;
        return source.substring(0, position) + "        " + code + "\n" + source.substring(position);
    }
    static String planted(String source) {
        boolean step3 = source.contains("\"close before execve\"");
        String last = step3 ? "\"close before execve\"" : "\"close inherited descriptors\"";
        source = insert(source, "    static void run(String[] args)", SCAFFOLD, false);
        String original = "try { run(args); }";
        if (!source.contains(original)) throw new IllegalArgumentException("main entry missing");
        source = source.replace(original, "try { plantInit(); run(args); }");
        source = insert(source, "\"restrict self\"", "if (plantMode.equals(\"p2a\")) plantAct();", true);
        source = insert(source, step3 ? "\"close before execve\"" : "\"close inherited descriptors\"",
                "if (plantMode.equals(\"p3-before\")) plantOwn();", false);
        source = insert(source, last, """
                if (java.util.Set.of("p1", "p2b", "p8", "p8-denied").contains(plantMode)) plantAct();
                if (plantMode.equals("p3-after")) plantOwn();
                if (plantMode.equals("p7")) { Class.forName("java.util.concurrent.Exchanger"); System.err.println("plant: loaded Exchanger"); }
                if (plantMode.equals("census")) plantCensus();
                """, true);
        // Insert this last, so p8 starts before its release even when main has only one step.
        source = insert(source, "\"close inherited descriptors\"", """
                if (plantMode.equals("p5")) throw new IOException("planted stop after step 1");
                if (plantMode.equals("p8") || plantMode.equals("p8-denied")) plantStart();
                """, true);
        return source;
    }
    private static void compile(Path classes, Path... sources) throws IOException {
        Files.createDirectories(classes);
        var arguments = new ArrayList<>(List.of("--release", "21", "--enable-preview", "--source-path", classes.toString(), "-d", classes.toString()));
        for (Path source : sources) arguments.add(source.toString());
        var diagnostics = new ByteArrayOutputStream();
        if (ToolProvider.getSystemJavaCompiler().run(null, diagnostics, diagnostics, arguments.toArray(String[]::new)) != 0)
            throw new IOException("plant compilation: " + diagnostics.toString(StandardCharsets.UTF_8));
    }
    private static Path jar(Path classes, Path file) throws IOException {
        try (var output = new JarOutputStream(Files.newOutputStream(file)); var files = Files.walk(classes)) {
            for (Path path : files.filter(Files::isRegularFile).sorted().toList()) {
                output.putNextEntry(new JarEntry(classes.relativize(path).toString()));
                Files.copy(path, output); output.closeEntry();
            }
        }
        return file;
    }
    private record Result(int exit, String out, String err, String outside) {}
    private static Result run(Path cp, Path work, String mode) throws Exception {
        Path owner = Files.createDirectories(work.resolve("owner"));
        Path store = Files.createDirectories(work.resolve("store"));
        Path outside = work.resolve("outside"); Files.writeString(outside, "");
        Path secret = store.resolve("secret"); Files.writeString(secret, "DENIED BYTES\n");
        Path own = owner.resolve("own-file"); Files.writeString(own, "own bytes\n");
        // p6 uses a real helper and a real ELF file whose execution Landlock denies.
        Path denied = store.resolve("true"); Files.copy(Path.of("/usr/bin/true"), denied, StandardCopyOption.REPLACE_EXISTING);
        var command = new ArrayList<>(List.of(Path.of(System.getProperty("java.home"), "bin/java").toString(),
                "--enable-preview", "--enable-native-access=ALL-UNNAMED", "-XX:-UsePerfData",
                "-XX:ErrorFile=" + owner.resolve("hs_err_%p.log"), "--class-path", cp.toString(),
                "NativeDomain", "--scratch", owner.toString(), "--store", store.toString(), "--deny-read", store.toString(), "--"));
        switch (mode) {
            case "p1" -> command.addAll(List.of("/usr/bin/bash", "-c", "cat <&200 && echo READ-200 || echo NO-200"));
            case "p3-before", "p3-after" -> command.addAll(List.of("/usr/bin/bash", "-c", "cat <&202 && echo READ-202 || echo NO-202"));
            case "p8", "p8-denied" -> command.addAll(List.of("/usr/bin/bash", "-c", "cat <&201 && echo READ-201 || echo NO-201"));
            case "p6" -> command.add(denied.toString());
            default -> command.addAll(List.of("/usr/bin/bash", "-c", "echo reached"));
        }
        var builder = new ProcessBuilder(command).directory(owner.toFile()).redirectInput(ProcessBuilder.Redirect.from(Path.of("/dev/null").toFile()))
                .redirectOutput(owner.resolve("stdout").toFile()).redirectError(owner.resolve("stderr").toFile());
        builder.environment().put("TABLE_PLANT", mode);
        builder.environment().put("TABLE_FILE", (mode.equals("p1") || mode.equals("p8-denied") ? secret
                : mode.startsWith("p2") ? outside : own).toString());
        Process process = builder.start();
        try {
            if (!process.waitFor(30, TimeUnit.SECONDS)) throw new IOException("plant stopped making progress: " + mode);
            return new Result(process.exitValue(), Files.readString(owner.resolve("stdout")), Files.readString(owner.resolve("stderr")), Files.readString(outside));
        } finally {
            process.descendants().forEach(ProcessHandle::destroyForcibly); process.destroyForcibly(); process.waitFor();
        }
    }
    private static void check(boolean ok, String message, Result result) {
        if (!ok) throw new AssertionError(message + ": " + result);
    }
    private static void branchOutcome(String mode, Result result, boolean jar) {
        switch (mode) {
            case "p1" -> check(result.exit == 0 && result.out.equals("NO-200\n") && result.err.contains("plant: acted p1")
                    && result.err.contains("200: Bad file descriptor"), mode, result);
            case "p2a" -> check(result.exit == 2 && result.err.contains("STOP: domain helper failed: java.io.IOException: descriptor 1 is outside")
                    && result.out.isEmpty() && result.outside.isEmpty(), mode, result);
            case "p2b" -> check(result.exit == 0 && result.out.equals("reached\n") && result.outside.isEmpty(), mode, result);
            case "p3-before" -> check(result.exit == 0 && result.out.equals("NO-202\n"), mode, result);
            case "p3-after" -> check(result.exit == 0 && result.out.equals("own bytes\nREAD-202\n"), mode, result);
            case "p5" -> check(result.exit == 2 && result.err.contains("STOP: domain helper failed: java.io.IOException: planted stop after step 1"), mode, result);
            case "p6" -> check(result.exit == 2 && result.err.contains("STOP: domain helper failed: java.io.IOException: execve: errno 13"), mode, result);
            case "p7" -> check(result.exit == 0 && result.err.contains("plant: loaded Exchanger"), mode, result);
            case "p8", "p8-denied" -> {
                check(result.exit == 0 && result.out.equals("NO-201\n"), mode, result);
                check(result.err.contains(mode.equals("p8") ? "plant: acted p8" : "plant: inherited domain refused open: errno 13"), mode, result);
            }
            case "census" -> check(result.exit == 0 && result.err.contains("census: clean ") && (!jar || result.err.contains("helper.jar:")), mode, result);
            default -> throw new IllegalArgumentException(mode);
        }
    }
    private static void helper(Path source, Path work, boolean module, boolean branch) throws Exception {
        String text = Files.readString(source);
        Path plain = Files.createDirectories(work.resolve("plain"));
        Path plainSource = Files.createDirectories(work.resolve("plain-src")).resolve("NativeDomain.java"); Files.writeString(plainSource, text);
        compile(plain, plainSource);
        Path copy = Files.createDirectories(work.resolve("plant-src")).resolve("NativeDomain.java"); Files.writeString(copy, planted(text));
        Path classes = work.resolve("plant"); compile(classes, copy);
        Path jar = jar(classes, work.resolve("helper.jar"));
        Path plainJar = jar(plain, work.resolve("real-helper.jar"));
        List<String> modes = module ? List.of("p1", "p2a", "p6", "census")
                : List.of("p1", "p2a", "p2b", "p3-before", "p3-after", "p5", "p6", "p7", "p8", "p8-denied", "census");
        for (boolean packed : module ? List.of(false, true) : List.of(false)) {
            for (String mode : modes) {
                Path cp = mode.equals("p6") ? packed ? plainJar : plain : packed ? jar : classes;
                Result result = run(cp, work.resolve((packed ? "jar-" : "dir-") + mode), mode);
                System.out.println("-- " + (branch ? "branch" : "main") + " " + (packed ? "jar" : "directory") + " " + mode + ": exit " + result.exit);
                System.out.print(result.out); System.out.print(result.err); System.out.println("outside=" + result.outside.replace("\n", "\\n"));
                if (branch) branchOutcome(mode, result, packed);
                else if (mode.equals("p1")) check(result.exit == 0 && result.out.equals("DENIED BYTES\nREAD-200\n"), "main control: plant must reach command", result);
            }
        }
    }
    public static void main(String[] args) throws Exception {
        long start = System.nanoTime();
        if (args[0].equals("module")) helper(Path.of(args[1]), Path.of(args[2]), true, true);
        else if (args[0].equals("record")) {
            helper(Path.of(args[1]), Path.of(args[3]).resolve("main"), false, false);
            helper(Path.of(args[2]), Path.of(args[3]).resolve("branch"), false, true);
        } else throw new IllegalArgumentException("module SOURCE WORK | record MAIN_SOURCE BRANCH_SOURCE WORK");
        System.out.printf(java.util.Locale.ROOT, "domain table plants: ok, wall %.3f s%n", (System.nanoTime() - start) / 1e9);
    }
}
