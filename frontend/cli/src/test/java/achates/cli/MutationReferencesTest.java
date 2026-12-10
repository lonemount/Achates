package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import java.io.*;
import java.lang.reflect.*;
import java.net.*;
import java.nio.file.*;
import java.util.*;
import java.util.jar.*;
import org.junit.jupiter.api.*;
import org.junit.jupiter.api.io.TempDir;
import org.objectweb.asm.*;

@Tag("fast")
class MutationReferencesTest {
    @TempDir Path scratch;
    private Path repo, lib;
    private Class<?> refs, declarationType;
    private Object declaration;
    private URLClassLoader loader;
    private List<Path> jars;
    private final Set<String> nests = Set.of("DocumentDerivation", "DocumentInput", "ExtractionMemo", "GoldenIr", "Lifting", "NearMissCommand", "NodeFailures", "PackagePlan");

    @BeforeEach void compileChecks() throws Exception {
        repo = FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        lib = repo.resolve("frontend/cli/build/install/achates/lib");
        Path out = Files.createDirectory(scratch.resolve("checks"));
        assertEquals(0, javax.tools.ToolProvider.getSystemJavaCompiler().run(null, null, null, "--release", "21", "-d", out.toString(),
                repo.resolve("mutation/ClassFiles.java").toString(), repo.resolve("mutation/References.java").toString()));
        loader = new URLClassLoader(new URL[]{out.toUri().toURL()}, ClassLoader.getPlatformClassLoader());
        refs = loader.loadClass("References"); declarationType = loader.loadClass("References$Declaration");
        declaration = call("declaration", new Class<?>[]{Path.class}, repo.resolve("mutation/brackets.tsv"));
        try (var files = Files.list(lib)) { jars = files.filter(f -> f.toString().endsWith(".jar")).sorted().toList(); }
    }
    @AfterEach void closeChecks() throws Exception { if (loader != null) loader.close(); }
    private Object call(String method, Class<?>[] types, Object... args) throws Exception {
        try { return refs.getMethod(method, types).invoke(null, args); }
        catch (InvocationTargetException e) { if (e.getCause() instanceof Exception cause) throw cause; throw e; }
    }
    private record Verdict(int exit, String output) {}
    private Verdict check(Path cli, Object declaration, boolean reflective) throws Exception {
        var output = new ByteArrayOutputStream();
        List<Path> inputs = new ArrayList<>();
        for (Path jar : jars) inputs.add(jar.getFileName().toString().matches("cli-.*\\.jar") ? cli : jar);
        int exit = (int)call("check", new Class<?>[]{Path.class, Set.class, declarationType, List.class, PrintStream.class, boolean.class},
                lib.resolve("cli-0.1.0.jar"), nests, declaration, inputs, new PrintStream(output), reflective);
        return new Verdict(exit, output.toString(java.nio.charset.StandardCharsets.UTF_8));
    }
    private Path jar(java.util.function.UnaryOperator<byte[]> transform, String replace, byte[] extra) throws Exception {
        Path dir = Files.createDirectory(scratch.resolve("install-" + UUID.randomUUID()));
        Path result = dir.resolve("cli-0.1.0.jar");
        try (var original = new JarFile(lib.resolve("cli-0.1.0.jar").toFile()); var out = new JarOutputStream(Files.newOutputStream(result))) {
            var entries = original.entries();
            while (entries.hasMoreElements()) {
                var e = entries.nextElement(); byte[] bytes;
                try (var in = original.getInputStream(e)) { bytes = in.readAllBytes(); }
                out.putNextEntry(new JarEntry(e.getName())); out.write(e.getName().equals(replace) ? transform.apply(bytes) : bytes); out.closeEntry();
            }
            if (extra != null) { out.putNextEntry(new JarEntry("achates/cli/Plant.class")); out.write(extra); out.closeEntry(); }
        }
        return result;
    }
    private byte[] plant(String kind) {
        ClassWriter writer = new ClassWriter(0); writer.visit(Opcodes.V21, Opcodes.ACC_FINAL, "achates/cli/Plant", null, "java/lang/Object", null);
        var method = writer.visitMethod(Opcodes.ACC_STATIC, "plant", "()V", null, null); method.visitCode();
        var result = new Handle(Opcodes.H_INVOKEVIRTUAL, "achates/conformance/Harness", "runOperation", "(Ljava/lang/String;)Lachates/conformance/OpResult;", false);
        switch (kind) {
            case "invoke" -> { method.visitInsn(Opcodes.ACONST_NULL); method.visitLdcInsn("iadd"); method.visitMethodInsn(Opcodes.INVOKEVIRTUAL, result.getOwner(), result.getName(), result.getDesc(), false); method.visitInsn(Opcodes.POP); }
            case "handle" -> { method.visitLdcInsn(result); method.visitInsn(Opcodes.POP); }
            case "indy" -> {
                var bootstrap = new Handle(Opcodes.H_INVOKESTATIC, "java/lang/invoke/LambdaMetafactory", "metafactory",
                        "(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite;", false);
                method.visitInvokeDynamicInsn("apply", "()Ljava/util/function/Function;", bootstrap, org.objectweb.asm.Type.getType("(Ljava/lang/String;)Lachates/conformance/OpResult;"), result,
                        org.objectweb.asm.Type.getType("(Ljava/lang/String;)Lachates/conformance/OpResult;")); method.visitInsn(Opcodes.POP);
            }
            case "condy" -> { method.visitLdcInsn(new ConstantDynamic("value", "Ljava/lang/Object;", new Handle(Opcodes.H_INVOKESTATIC, "achates/cli/Plant", "bootstrap",
                    "(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;", false), result)); method.visitInsn(Opcodes.POP); }
            case "unreached" -> writer.newMethod(result.getOwner(), result.getName(), result.getDesc(), false);
            case "string" -> { method.visitLdcInsn("runOperation"); method.visitInsn(Opcodes.POP); }
            case "wrong-desc" -> { method.visitInsn(Opcodes.ACONST_NULL); method.visitMethodInsn(Opcodes.INVOKEVIRTUAL, "achates/conformance/Harness", "runVectors", "()Ljava/lang/Object;", false); method.visitInsn(Opcodes.POP); }
            case "R" -> { method.visitInsn(Opcodes.ACONST_NULL); method.visitInsn(Opcodes.ACONST_NULL); method.visitInsn(Opcodes.ICONST_0);
                method.visitMethodInsn(Opcodes.INVOKEVIRTUAL, "achates/conformance/Harness", "run", "(Ljava/util/List;Z)Ljava/util/List;", false); method.visitInsn(Opcodes.POP); }
            case "flag" -> { method.visitInsn(Opcodes.ACONST_NULL); method.visitInsn(Opcodes.ICONST_1); method.visitMethodInsn(Opcodes.INVOKEVIRTUAL,
                    "achates/conformance/OpResult", "withCached", "(Z)Lachates/conformance/OpResult;", false); method.visitInsn(Opcodes.POP); }
            case "flag-handle" -> { method.visitLdcInsn(new Handle(Opcodes.H_INVOKEVIRTUAL, "achates/diff/MethodResult", "asCached", "()Lachates/diff/MethodResult;", false)); method.visitInsn(Opcodes.POP); }
            case "flag-string" -> { method.visitLdcInsn("asCached"); method.visitInsn(Opcodes.POP); }
            default -> throw new AssertionError(kind);
        }
        method.visitInsn(Opcodes.RETURN); method.visitMaxs(3, 0); method.visitEnd(); writer.visitEnd(); return writer.toByteArray();
    }

    @Test void installedCallSitesPassAndAllReferenceFormsAreRefusedOnTheCallerSide() throws Exception {
        var installed = check(lib.resolve("cli-0.1.0.jar"), declaration, false);
        assertEquals(0, installed.exit(), installed.output());
        assertTrue(installed.output().contains("allowed caller=4"));
        for (String kind : List.of("invoke", "handle", "indy", "condy", "unreached", "string", "wrong-desc", "R", "flag", "flag-handle", "flag-string")) {
            Path planted = jar(x -> x, "", plant(kind));
            var verdict = check(planted, declaration, false);
            assertEquals(1, verdict.exit(), kind + "\n" + verdict.output());
            assertTrue(verdict.output().contains("refused"), kind);
        }
    }

    private byte[] edit(byte[] bytes, String kind) {
        ClassWriter writer = new ClassWriter(0);
        var visitor = new ClassVisitor(Opcodes.ASM9, writer) {
            public void visit(int version, int access, String name, String signature, String parent, String[] interfaces) {
                super.visit(version, kind.equals("not-final") ? access & ~Opcodes.ACC_FINAL : access, name, signature, parent, interfaces);
            }
            public MethodVisitor visitMethod(int access, String name, String desc, String signature, String[] exceptions) {
                var method = super.visitMethod(name.equals("operation") && kind.equals("bridge") ? access | Opcodes.ACC_BRIDGE : access, name, desc, signature, exceptions);
                if (!name.equals("operation")) return method;
                return new MethodVisitor(Opcodes.ASM9, method) {
                    private String openOwner, openName, openDesc;
                    public void visitMethodInsn(int opcode, String owner, String name, String desc, boolean itf) {
                        boolean open = owner.equals("achates/cli/MutationHits") && name.equals("open");
                        boolean target = owner.equals("achates/conformance/Harness") && name.equals("runOperation");
                        if (open && kind.equals("late-open")) { openOwner = owner; openName = name; openDesc = desc; return; }
                        super.visitMethodInsn(opcode, owner, open && kind.equals("no-open") ? "notOpen" : name, desc, itf);
                        if (target && kind.equals("late-open")) super.visitMethodInsn(Opcodes.INVOKESTATIC, openOwner, openName, openDesc, false);
                        if (target && kind.equals("second-target")) super.visitMethodInsn(Opcodes.INVOKEVIRTUAL, "achates/conformance/Harness", "runVectors", "()Lachates/conformance/OpResult;", false);
                        if (target && kind.equals("second-own")) super.visitMethodInsn(opcode, owner, name, desc, itf);
                    }
                };
            }
        };
        new ClassReader(bytes).accept(visitor, 0); return writer.toByteArray();
    }

    @Test void declarationApiOrderIdentityAndTargetOwnerShapesFailClosed() throws Exception {
        for (String kind : List.of("no-open", "late-open", "second-target", "second-own", "bridge")) {
            Path planted = jar(bytes -> edit(bytes, kind), "achates/cli/MutationCalls.class", null);
            if (kind.equals("second-target")) assertEquals(1, check(planted, declaration, false).exit());
            else assertThrows(IOException.class, () -> check(planted, declaration, false), kind);
        }
        Path subclass = jar(bytes -> edit(bytes, "not-final"), "achates/cli/EvidenceJudge.class", null);
        assertThrows(IOException.class, () -> check(subclass, declaration, false));
        String text = Files.readString(repo.resolve("mutation/brackets.tsv"));
        for (String invalid : List.of(text.replace("achates/diff/Diff.run\t", "achates/conformance/Harness.run\t"),
                text.replace("MutationCalls.operation(", "other/MutationCalls.operation("),
                text.replace("MutationCalls.operation(", "MutationCalls$Nested.operation("))) {
            Path wrong = scratch.resolve("wrong-" + UUID.randomUUID()); Files.writeString(wrong, invalid);
            try {
                Object changed = call("declaration", new Class<?>[]{Path.class}, wrong);
                assertThrows(IOException.class, () -> check(lib.resolve("cli-0.1.0.jar"), changed, false));
            } catch (IOException expected) { }
        }
    }

    @Test void reflectiveSitesAreAnOrderedTypedListingAndMissingInputsStop() throws Exception {
        var installed = check(lib.resolve("cli-0.1.0.jar"), declaration, true);
        assertEquals(0, installed.exit());
        assertTrue(installed.output().contains("java/lang/reflect/Method.invoke"));
        assertEquals(installed.output(), check(lib.resolve("cli-0.1.0.jar"), declaration, true).output());
        assertThrows(IOException.class, () -> check(scratch.resolve("missing.jar"), declaration, false));
        assertThrows(IOException.class, () -> call("declaration", new Class<?>[]{Path.class}, scratch.resolve("missing")));
    }
}
