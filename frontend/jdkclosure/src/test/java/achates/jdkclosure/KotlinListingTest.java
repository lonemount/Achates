package achates.jdkclosure;

import static org.junit.jupiter.api.Assertions.*;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.jar.Attributes;
import java.util.jar.JarEntry;
import java.util.jar.JarOutputStream;
import java.util.jar.Manifest;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import org.objectweb.asm.*;
import org.objectweb.asm.tree.*;

/** Renders in the Gradle test JVM: its own arguments are all on the renderer's allow-list as they are, with no module option (round 4, F3; RendererArgumentsTest.theGradleTestJvmsOwnArgumentsPassTheListAsTheyAre says which and why). */
@Tag("fast")
class KotlinListingTest {
    @TempDir Path tmp;

    private static Path pinnedJar() throws Exception {
        return Path.of(kotlin.Unit.class.getProtectionDomain().getCodeSource().getLocation().toURI());
    }

    @Test void pinnedKRowsAndTheirReviewFactsHaveTheMeasuredShape() throws Exception {
        JdkImage image = JdkImage.withKotlin(pinnedJar());
        List<MethodId> roots = new ArrayList<>(ModelRoots.all());
        roots.addAll(ModelRoots.kotlin());
        String listing = new String(new ClosureListing(image).render(roots), StandardCharsets.UTF_8);
        assertEquals(49, listing.lines().filter(l -> l.startsWith("root ")).count());
        assertEquals(43, listing.lines().filter(l -> l.matches("verdict [0-9]+ admitted")).count());
        assertEquals(6, listing.lines().filter(l -> l.matches("verdict [0-9]+ blocked")).count());
        for (MethodId root : ModelRoots.kotlin()) {
            assertEquals(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC,
                    image.method(root).access & (Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC));
            assertTrue(listing.contains(root + " in-G"), root.toString());
        }
        assertTrue(listing.contains("kotlin-jar-counts classes=994 packages=47 versioned=1 duplicate-names=0 wrong-names=0"));
        assertTrue(listing.contains("kotlin-versioned \"META-INF/versions/9/module-info.class\" module-descriptor"));
        assertTrue(listing.contains("kotlin-manifest Class-Path absent\n"));
        assertTrue(listing.contains("kotlin-manifest Multi-Release present \"true\"\n"));
        assertEquals(47, listing.lines().filter(l -> l.startsWith("kotlin-package ")).count());
        assertTrue(listing.contains("reach counts roots=20 methods=104 classes=24 initialized=23 image-targets=32 image-overrides=26 constants=17 invokedynamic=0 reflective-loaders=0\n"));
        assertEquals(20, listing.lines().filter(l -> l.startsWith("reach root ")).count());
        assertEquals(104, listing.lines().filter(l -> l.startsWith("reach method ")).count());
        assertEquals(24, listing.lines().filter(l -> l.startsWith("reach class ")).count());
        assertTrue(listing.lines().anyMatch(l -> l.startsWith("method ")
                && l.contains("kotlin/jvm/internal/Intrinsics#compare(JJ)I in-G")));
        assertTrue(listing.contains("reach method kotlin/UInt#<clinit>()V\n"));
        assertTrue(listing.lines().anyMatch(l -> l.startsWith("kotlin-initializer ")
                && l.contains("kotlin/UInt$Companion present=false")));
        assertFalse(listing.lines().filter(l -> l.startsWith("method ")).anyMatch(l -> l.contains("<clinit>")));
        assertTrue(listing.lines().filter(l -> l.startsWith("kotlin-initializer "))
                .allMatch(l -> l.endsWith("ldc-string=0 ldc-class=0 invokedynamic=0")));
    }

    private ClassNode type(String name, String parent) {
        ClassNode node = new ClassNode();
        node.version = Opcodes.V21;
        node.access = Opcodes.ACC_PUBLIC;
        node.name = name;
        node.superName = parent;
        return node;
    }

    private MethodNode method(ClassNode node, String name, String desc, int access, AbstractInsnNode... instructions) {
        MethodNode method = new MethodNode(access, name, desc, null, null);
        for (AbstractInsnNode instruction : instructions) method.instructions.add(instruction);
        node.methods.add(method);
        return method;
    }

    private byte[] bytes(ClassNode node) {
        ClassWriter writer = new ClassWriter(0);
        node.accept(writer);
        return writer.toByteArray();
    }

    private Path jar(String name, Map<String, byte[]> entries, String... attributes) throws IOException {
        Manifest manifest = new Manifest();
        manifest.getMainAttributes().put(Attributes.Name.MANIFEST_VERSION, "1.0");
        for (int i = 0; i < attributes.length; i += 2) manifest.getMainAttributes().putValue(attributes[i], attributes[i + 1]);
        Path path = tmp.resolve(name);
        try (JarOutputStream out = new JarOutputStream(Files.newOutputStream(path), manifest)) {
            for (var entry : new TreeMap<>(entries).entrySet()) {
                out.putNextEntry(new JarEntry(entry.getKey()));
                out.write(entry.getValue());
                out.closeEntry();
            }
        }
        return path;
    }

    @Test void jarFactsShowVersionedClassesManifestsAndPackagesOutsideKotlin() throws Exception {
        ClassNode root = type("odd/Root", "java/lang/Object");
        Path jar = jar("facts.jar", Map.of("odd/Root.class", bytes(root),
                "META-INF/versions/21/odd/Root.class", bytes(root)), "Class-Path", "hidden.jar", "Multi-Release", "false");
        KotlinJar parsed = new KotlinJar(jar);
        assertTrue(parsed.facts.contains("kotlin-package odd"));
        assertTrue(parsed.facts.contains("kotlin-manifest Class-Path present \"hidden.jar\""));
        assertTrue(parsed.facts.contains("kotlin-manifest Multi-Release present \"false\""));
        assertTrue(parsed.facts.contains("kotlin-versioned \"META-INF/versions/21/odd/Root.class\" class odd/Root"));
        assertEquals(1, parsed.classes.size());
        Path changed = jar("changed.jar", Map.of("odd/Root.class", bytes(root)), "Class-Path", "different.jar");
        assertNotEquals(parsed.facts.stream().filter(l -> l.startsWith("kotlin-sha256 ")).findFirst(),
                new KotlinJar(changed).facts.stream().filter(l -> l.startsWith("kotlin-sha256 ")).findFirst());
    }

    @Test void wrongNamesMalformedClassesAndDuplicateEntriesStopRatherThanHideAnEdge() throws Exception {
        ClassNode root = type("p/Root", "java/lang/Object");
        Path wrong = jar("wrong.jar", Map.of("p/Wrong.class", bytes(root)));
        assertTrue(assertThrows(IOException.class, () -> new KotlinJar(wrong)).getMessage().contains("CP3/CP4"));
        Path broken = jar("broken.jar", Map.of("p/Root.class", new byte[]{(byte) 0xca, (byte) 0xfe, (byte) 0xba, (byte) 0xbe}));
        assertTrue(assertThrows(IOException.class, () -> new KotlinJar(broken)).getMessage().contains("unreadable class entry"));
        Path duplicate = jar("duplicate.jar", Map.of("p/Root.class", bytes(root), "p/Roos.class", bytes(root)));
        // Change the equal-length second central/local entry name to the first; JarOutputStream itself refuses duplicates.
        byte[] raw = Files.readAllBytes(duplicate);
        byte[] before = "p/Roos.class".getBytes(StandardCharsets.US_ASCII);
        byte[] after = "p/Root.class".getBytes(StandardCharsets.US_ASCII);
        for (int i = 0; i <= raw.length - before.length; i++) {
            if (java.util.Arrays.equals(raw, i, i + before.length, before, 0, before.length)) System.arraycopy(after, 0, raw, i, after.length);
        }
        Files.write(duplicate, raw);
        assertTrue(assertThrows(IOException.class, () -> new KotlinJar(duplicate)).getMessage().contains("duplicate"));
    }

    @Test void imageWinsOverAJarClassWithTheSameName() throws Exception {
        ClassNode shadow = type("java/lang/Integer", "java/lang/Object");
        method(shadow, "onlyInJar", "()V", Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, new InsnNode(Opcodes.RETURN));
        JdkImage image = JdkImage.withKotlin(jar("shadow.jar", Map.of("java/lang/Integer.class", bytes(shadow))));
        assertEquals("java.base", image.header("java/lang/Integer").module());
        assertThrows(IOException.class, () -> image.method(new MethodId("java/lang/Integer", "onlyInJar", "()V")));
    }

    @Test void missingImageClassesCannotFallBackToJarClassesInReservedPackages() throws Exception {
        Map<String, byte[]> entries = new TreeMap<>();
        for (String name : List.of("javax/swing/ClosureOnly", "java/lang/ClosureOnly", "java/closure/Only",
                "jdk/incubator/vector/ClosureOnly", "odd/ClosureOnly")) {
            entries.put(name + ".class", bytes(type(name, "java/lang/Object")));
        }
        JdkImage image = JdkImage.withKotlin(jar("packages.jar", entries));
        for (String name : List.of("javax/swing/ClosureOnly", "java/lang/ClosureOnly", "java/closure/Only")) {
            assertTrue(assertThrows(IOException.class, () -> image.header(name)).getMessage().contains("fallback forbidden"));
        }
        // The default boot graph excludes the incubator module, so its package is available to the jar.
        assertEquals("kotlin-stdlib", image.header("jdk/incubator/vector/ClosureOnly").module());
        assertEquals("kotlin-stdlib", image.header("odd/ClosureOnly").module());
    }

    @Test void linkingUsesCapturedJarBytesWithoutInitializingClasses() throws Exception {
        String property = "achates.jdkclosure.link.initialized";
        assertNull(System.getProperty(property));
        ClassNode root = type("odd/LinkOnly", "java/lang/Object");
        // The link runs in the link child (F4), not in this JVM: an initializer that ran would set the property there, where this test cannot
        // read it, so it halts that JVM as well, which the next request and the end of the links would report.
        method(root, "<clinit>", "()V", Opcodes.ACC_STATIC,
                new LdcInsnNode(property), new LdcInsnNode("ran"),
                new MethodInsnNode(Opcodes.INVOKESTATIC, "java/lang/System", "setProperty",
                        "(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;", false),
                new InsnNode(Opcodes.POP),
                new MethodInsnNode(Opcodes.INVOKESTATIC, "java/lang/Runtime", "getRuntime", "()Ljava/lang/Runtime;", false),
                new IntInsnNode(Opcodes.BIPUSH, 42),
                new MethodInsnNode(Opcodes.INVOKEVIRTUAL, "java/lang/Runtime", "halt", "(I)V", false),
                new InsnNode(Opcodes.RETURN));
        method(root, "f", "()I", Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC,
                new InsnNode(Opcodes.ICONST_0), new InsnNode(Opcodes.IRETURN));
        ClassWriter writer = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        root.accept(writer);
        Path path = jar("captured.jar", Map.of(root.name + ".class", writer.toByteArray()));
        JdkImage image = JdkImage.withKotlin(path);
        Files.delete(path);
        image.linkJarClass(root.name);
        image.linkJarClass(root.name);
        assertNull(System.getProperty(property));
        Process child = image.kotlin().linkProcess().process();
        assertTrue(child.isAlive(), "the link child is still there: no initializer ran in it");
        image.endLinks(); // stops with the child's status if the initializer had halted it
        assertEquals(0, child.exitValue());
    }

    @Test void jarClassesMustDeriveAndVerifyEvenWhenTheCliAlreadyHasTheirNames() throws Exception {
        ClassNode newer = type("kotlin/UInt", "java/lang/Object");
        newer.version = Opcodes.V22;
        ClassNode finalSuper = type("odd/FinalSuper", "java/lang/Integer");
        ClassNode badBody = type("odd/BadBody", "java/lang/Object");
        method(badBody, "bad", "()I", Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, new InsnNode(Opcodes.RETURN));
        JdkImage image = JdkImage.withKotlin(jar("unlinkable.jar", Map.of(
                newer.name + ".class", bytes(newer), finalSuper.name + ".class", bytes(finalSuper),
                badBody.name + ".class", bytes(badBody))));
        assertInstanceOf(UnsupportedClassVersionError.class,
                assertThrows(IOException.class, () -> image.linkJarClass(newer.name)).getCause());
        assertInstanceOf(IncompatibleClassChangeError.class,
                assertThrows(IOException.class, () -> image.linkJarClass(finalSuper.name)).getCause());
        assertInstanceOf(VerifyError.class,
                assertThrows(IOException.class, () -> image.linkJarClass(badBody.name)).getCause());
        image.endLinks();
    }

    @Test void reachFollowsInitializationDispatchImageCallbacksAndReflectiveSites() throws Exception {
        ClassNode root = type("p/Root", "java/lang/Object");
        ClassNode base = type("p/Base", "java/lang/Object");
        ClassNode sub = type("p/Sub", "p/Base");
        MethodInsnNode reflection = new MethodInsnNode(Opcodes.INVOKESTATIC, "java/lang/Class", "forName", "(Ljava/lang/String;)Ljava/lang/Class;", false);
        method(root, "run", "()V", Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC,
                new TypeInsnNode(Opcodes.NEW, "p/Sub"),
                new MethodInsnNode(Opcodes.INVOKEVIRTUAL, "p/Base", "f", "()V", false), new InsnNode(Opcodes.RETURN));
        method(base, "f", "()V", Opcodes.ACC_PUBLIC, new InsnNode(Opcodes.RETURN));
        method(sub, "f", "()V", Opcodes.ACC_PUBLIC, reflection, new InsnNode(Opcodes.RETURN));
        method(sub, "load", "()V", Opcodes.ACC_PUBLIC,
                new MethodInsnNode(Opcodes.INVOKEVIRTUAL, "java/security/SecureClassLoader", "loadClass",
                        "(Ljava/lang/String;)Ljava/lang/Class;", false), new InsnNode(Opcodes.RETURN));
        method(sub, "toString", "()Ljava/lang/String;", Opcodes.ACC_PUBLIC, new InsnNode(Opcodes.ACONST_NULL), new InsnNode(Opcodes.ARETURN));
        method(sub, "<clinit>", "()V", Opcodes.ACC_STATIC,
                new LdcInsnNode("Lp/Root;"), new LdcInsnNode(Type.getObjectType("p/Root")),
                new InvokeDynamicInsnNode("site", "()V", new Handle(Opcodes.H_INVOKESTATIC, "p/Root", "bootstrap", "()V", false)),
                new LdcInsnNode(new ConstantDynamic("constantSite", "Ljava/lang/Object;",
                        new Handle(Opcodes.H_INVOKESTATIC, "p/Root", "bootstrap", "()V", false))),
                new MethodInsnNode(Opcodes.INVOKEVIRTUAL, "p/Sub", "load", "()V", false),
                new InsnNode(Opcodes.RETURN));
        JdkImage image = JdkImage.withKotlin(jar("reach.jar", Map.of("p/Root.class", bytes(root), "p/Base.class", bytes(base), "p/Sub.class", bytes(sub))));
        var reach = new KotlinReach(image).render(List.of(new MethodId("p/Root", "run", "()V")));
        assertTrue(reach.contains("reach method p/Sub#f()V"));
        assertTrue(reach.contains("reach method p/Base#f()V"));
        assertTrue(reach.contains("reach method p/Sub#<clinit>()V"));
        assertTrue(reach.contains("reach image-override p/Sub#toString()Ljava/lang/String;"));
        assertTrue(reach.contains("reach reflective-loader java/lang/Class#forName(Ljava/lang/String;)Ljava/lang/Class; <- p/Sub#f()V"));
        assertTrue(reach.contains("reach reflective-loader java/security/SecureClassLoader#loadClass(Ljava/lang/String;)Ljava/lang/Class; <- p/Sub#load()V"));
        assertTrue(reach.contains("reach invokedynamic constant constantSiteLjava/lang/Object; <- p/Sub#<clinit>()V"));
        assertTrue(reach.stream().anyMatch(l -> l.startsWith("reach counts ") && l.endsWith("invokedynamic=2 reflective-loaders=2")));
        assertEquals(2, reach.stream().filter(l -> l.startsWith("reach constant ")).count());
    }

    @Test void missingReachTargetIsAnError() throws Exception {
        ClassNode root = type("p/Root", "java/lang/Object");
        method(root, "run", "()V", Opcodes.ACC_STATIC,
                new MethodInsnNode(Opcodes.INVOKESTATIC, "p/Root", "missing", "()V", false), new InsnNode(Opcodes.RETURN));
        JdkImage image = JdkImage.withKotlin(jar("missing.jar", Map.of("p/Root.class", bytes(root))));
        assertTrue(assertThrows(IOException.class, () -> new KotlinReach(image).render(List.of(new MethodId("p/Root", "run", "()V"))))
                .getMessage().contains("unresolved reach call"));
    }
}
