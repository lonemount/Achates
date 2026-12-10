package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import java.io.*;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.TimeUnit;
import org.junit.jupiter.api.*;

@Tag("fast")
class MutationDomainTest {
    private Path scratch;
    private Path cp;
    private List<String> java(String main, String... args) {
        var command = new ArrayList<>(List.of(Path.of(System.getProperty("java.home"), "bin/java").toString(), "--enable-preview",
                "--enable-native-access=ALL-UNNAMED", "-XX:-UsePerfData", "--class-path", cp.toString(), main));
        command.addAll(List.of(args)); return command;
    }
    @BeforeEach void compileDomain() throws Exception {
        Path repo = FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        scratch = Files.createTempDirectory(Path.of("/var/tmp"), "domain-module-");
        cp = Files.createDirectory(scratch.resolve("classes"));
        var diagnostics = new ByteArrayOutputStream();
        int exit = javax.tools.ToolProvider.getSystemJavaCompiler().run(null, diagnostics, diagnostics, "--release", "21", "--enable-preview", "-d", cp.toString(),
                repo.resolve("mutation/NativeDomain.java").toString(), repo.resolve("mutation/DomainProbe.java").toString(), repo.resolve("mutation/DomainLines.java").toString(),
                repo.resolve("mutation/DomainPlatform.java").toString());
        assertEquals(0, exit, diagnostics.toString());
    }
    @AfterEach void cleanup() throws IOException {
        if (scratch == null) return;
        try (var files = Files.walk(scratch)) {
            for (Path file : files.sorted(Comparator.reverseOrder()).toList()) Files.delete(file);
        }
    }
    private record Result(int exit, String output) {}
    private Result run(List<String> command, Path cwd, Path input) throws Exception {
        var builder = new ProcessBuilder(command).directory(cwd.toFile()).redirectErrorStream(true);
        if (input != null) builder.redirectInput(input.toFile());
        Process process = builder.start();
        var bytes = new ByteArrayOutputStream(); Thread capture = Thread.startVirtualThread(() -> {
            try { process.getInputStream().transferTo(bytes); } catch (IOException e) { throw new UncheckedIOException(e); }
        });
        if (!process.waitFor(60,TimeUnit.SECONDS)) {
            process.descendants().forEach(ProcessHandle::destroyForcibly); process.destroyForcibly(); process.waitFor(); capture.join();
            throw new IOException("domain check stopped making progress");
        }
        capture.join();
        return new Result(process.exitValue(), bytes.toString(java.nio.charset.StandardCharsets.UTF_8));
    }
    private List<String> domain(Path owner, Path store, boolean tmp, String... command) {
        var args = java("NativeDomain", "--scratch", owner.toString(), "--store", store.toString(), "--deny-read", store.toString());
        if (tmp) args.add("--tmp"); args.add("--"); args.addAll(List.of(command)); return args;
    }

    @Test void thirtyEightAttemptsMatchTheApprovedKernelOutcomesAndIpcIsCleaned() throws Exception {
        checkThirtyEightAttempts("directory");
        Path jar = scratch.resolve("probe.jar");
        try (var output = new java.util.jar.JarOutputStream(Files.newOutputStream(jar)); var files = Files.walk(cp)) {
            for (Path file : files.filter(Files::isRegularFile).sorted().toList()) {
                output.putNextEntry(new java.util.jar.JarEntry(cp.relativize(file).toString()));
                Files.copy(file, output); output.closeEntry();
            }
        }
        cp = jar;
        checkThirtyEightAttempts("jar");
    }

    private void checkThirtyEightAttempts(String classpathKind) throws Exception {
        Path probe = Files.createDirectory(scratch.resolve("probe-" + classpathKind));
        Result result = run(java("DomainProbe", "driver", probe.toString()), scratch, null);
        assertEquals(0, result.exit(), result.output());
        assertEquals(Files.getFileStore(probe.resolve("owner")), Files.getFileStore(probe.resolve("denied")));
        assertTrue(result.output().contains("domain probe: 38 attempts match"), result.output());
        var abi = java.util.regex.Pattern.compile("domain: abi ([0-9]+)").matcher(result.output());
        assertTrue(abi.find(), result.output()); assertTrue(Integer.parseInt(abi.group(1)) >= 6);
        assertTrue(result.output().contains("refused mq_open created its queue, removed outside the domain"));
    }

    @Test void tempGrantAndReadableLowerCannotBeWrittenRenamedLinkedOrTruncated() throws Exception {
        Path owner = Files.createDirectory(scratch.resolve("owner")), store = Files.createDirectory(scratch.resolve("store")), lower = Files.createDirectory(scratch.resolve("lower"));
        assertEquals(Files.getFileStore(owner), Files.getFileStore(store));
        Files.createDirectory(store.resolve("ab")); Files.writeString(store.resolve("ab/ab" + "0".repeat(62)), "denied bytes");
        Files.writeString(lower.resolve("f"), "lower bytes");
        var target = java("DomainLines", "tmp");
        var denied = run(domain(owner,store,false,target.toArray(String[]::new)), owner, null);
        assertEquals(0, denied.exit(), denied.output()); assertTrue(denied.output().endsWith("refused\n"), denied.output());
        var allowed = run(domain(owner,store,true,target.toArray(String[]::new)), owner, null);
        assertEquals(0, allowed.exit(), allowed.output()); assertTrue(allowed.output().endsWith("made\n"), allowed.output());
        var transfer = java("DomainLines", "transfer", owner.toString(), lower.toString(), store.toString());
        var checked = run(domain(owner,store,false,transfer.toArray(String[]::new)), owner, null);
        assertEquals(0, checked.exit(), checked.output()); assertTrue(checked.output().contains("14 refused, 0 allowed"), checked.output());
        assertEquals("lower bytes", Files.readString(lower.resolve("f")));
        assertEquals("denied bytes", Files.readString(store.resolve("ab/ab" + "0".repeat(62))));
    }

    @Test void aDescriptorOutsideGrantsAndScratchInsideStoreOrTmpStopBeforeTheCommand() throws Exception {
        Path owner = Files.createDirectory(scratch.resolve("owner")), store = Files.createDirectory(scratch.resolve("store"));
        assertEquals(Files.getFileStore(owner), Files.getFileStore(store));
        Path external = scratch.resolve("external"); Files.writeString(external, "input");
        Result descriptor = run(domain(owner,store,false,"/usr/bin/true"), owner, external);
        assertEquals(2, descriptor.exit(), descriptor.output()); assertTrue(descriptor.output().contains("descriptor 0"));
        Result inStore = run(domain(store,store,false,"/usr/bin/true"), owner, null);
        assertEquals(2, inStore.exit(), inStore.output()); assertTrue(inStore.output().contains("scratch beneath /tmp or S2"));
        var tmp = java("NativeDomain", "--scratch", "/tmp", "--store", store.toString(), "--", "/usr/bin/true");
        Result inTmp = run(tmp,owner,null);
        assertEquals(2, inTmp.exit(), inTmp.output());
    }

    @Test void eachDeniedPathKeepsItsUnixSpellingAndSymlinksCannotBypassIt() throws Exception {
        Path owner = Files.createDirectory(scratch.resolve("owner")), store = Files.createDirectory(scratch.resolve("store:colon"));
        Path other = Files.createDirectory(scratch.resolve("other:colon"));
        assertTrue(Files.getFileStore(owner).equals(Files.getFileStore(store)) && Files.getFileStore(owner).equals(Files.getFileStore(other)));
        Files.writeString(store.resolve("f"), "first"); Files.writeString(other.resolve("f"), "second");
        Files.createSymbolicLink(owner.resolve("alias"), store);
        var args = java("NativeDomain", "--scratch", owner.toString(), "--store", store.toString(),
                "--deny-read", store.toString(), "--deny-read", other.toString(), "--");
        args.addAll(java("DomainLines", "read", store.resolve("f").toString(), other.resolve("f").toString(), owner.resolve("alias/f").toString()));
        Result result = run(args, owner, null);
        assertEquals(0, result.exit(), result.output());
        assertEquals(3, result.output().lines().filter(l -> l.startsWith("refused\t")).count(), result.output());
    }
    @Test void danglingAndLoopingEntriesGrantNothingAndAreCountedUnresolved() throws Exception {
        Path owner=Files.createDirectory(scratch.resolve("owner")),store=Files.createDirectory(scratch.resolve("store"));
        Files.createSymbolicLink(scratch.resolve("dangling"),Path.of("absent"));
        Files.createSymbolicLink(scratch.resolve("loop"),Path.of("loop"));
        Result result=run(domain(owner,store,false,"/usr/bin/true"),owner,null);
        assertEquals(0,result.exit(),result.output());
        assertTrue(result.output().contains("unresolved=2"),result.output());
    }
}
