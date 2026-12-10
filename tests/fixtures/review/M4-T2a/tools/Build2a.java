package review;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.io.StringWriter;
import java.lang.reflect.Field;
import java.net.URL;
import java.net.URLClassLoader;
import java.net.URI;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.jar.Attributes;
import java.util.jar.JarEntry;
import java.util.jar.JarOutputStream;
import java.util.jar.Manifest;
import javax.tools.JavaCompiler;
import javax.tools.JavaFileObject;
import javax.tools.SimpleJavaFileObject;
import javax.tools.StandardJavaFileManager;
import javax.tools.ToolProvider;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/** The reviewer's builders for M4-T2a: Java sources compiled in process, class files written with ASM, jars, and the JVM's own view of a class path. */
final class Build2a {
    private Build2a() {}

    /** Compiles the sources ({@code path -> text}, e.g. {@code p/A.java}) with javac ({@code -g --release 21}) into {@code out}, against {@code cp}. */
    static void javac(Path out, Map<String, String> sources, List<Path> cp) throws IOException {
        Files.createDirectories(out);
        JavaCompiler jc = ToolProvider.getSystemJavaCompiler();
        StringWriter log = new StringWriter();
        try (StandardJavaFileManager fm = jc.getStandardFileManager(null, null, StandardCharsets.UTF_8)) {
            List<JavaFileObject> units = new ArrayList<>();
            for (var e : sources.entrySet()) {
                String text = e.getValue();
                units.add(new SimpleJavaFileObject(URI.create("string:///" + e.getKey()), JavaFileObject.Kind.SOURCE) {
                    @Override public CharSequence getCharContent(boolean ignore) { return text; }
                });
            }
            List<String> opts = new ArrayList<>(List.of("-g", "--release", "21", "-proc:none", "-nowarn", "-d", out.toString()));
            if (!cp.isEmpty()) {
                StringBuilder sb = new StringBuilder();
                for (Path p : cp) sb.append(sb.length() == 0 ? "" : java.io.File.pathSeparator).append(p);
                opts.add("-cp");
                opts.add(sb.toString());
            }
            if (!jc.getTask(log, fm, null, opts, null, units).call()) throw new IOException("javac: " + log);
        }
    }

    /** Writes class files ({@code internal name -> bytes}) under {@code dir}. */
    static void write(Path dir, Map<String, byte[]> classes) throws IOException {
        for (var e : classes.entrySet()) {
            Path p = dir.resolve(e.getKey() + ".class");
            Files.createDirectories(p.getParent());
            Files.write(p, e.getValue());
        }
    }

    /** Puts every file under {@code dir} into the jar {@code jar} (entries by relative path), with {@code manifest} when not null. */
    static Path jar(Path jar, Path dir, Manifest manifest) throws IOException {
        Files.createDirectories(jar.getParent());
        try (OutputStream fo = Files.newOutputStream(jar);
             JarOutputStream jo = manifest == null ? new JarOutputStream(fo) : new JarOutputStream(fo, manifest)) {
            List<Path> files;
            try (var s = Files.walk(dir)) { files = s.filter(Files::isRegularFile).sorted().toList(); }
            for (Path f : files) {
                jo.putNextEntry(new JarEntry(dir.relativize(f).toString().replace('\\', '/')));
                jo.write(Files.readAllBytes(f));
                jo.closeEntry();
            }
        }
        return jar;
    }

    /** A manifest that says {@code Multi-Release: true}. */
    static Manifest multiRelease() {
        Manifest m = new Manifest();
        m.getMainAttributes().put(Attributes.Name.MANIFEST_VERSION, "1.0");
        m.getMainAttributes().put(new Attributes.Name("Multi-Release"), "true");
        return m;
    }

    /** A class with a default constructor; {@code access} for the class; the caller adds methods and fields and calls {@link #done}. */
    static ClassWriter begin(String name, String superName, int access, String... interfaces) {
        return begin(Opcodes.V17, name, superName, access, interfaces);
    }

    /** As {@link #begin(String, String, int, String...)}, with the class file's version (round 3: {@code ACC_MODULE} below 53.0). */
    static ClassWriter begin(int version, String name, String superName, int access, String... interfaces) {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS) {
            @Override protected String getCommonSuperClass(String a, String b) { return "java/lang/Object"; }
        };
        cw.visit(version, access | ((access & Opcodes.ACC_INTERFACE) == 0 ? Opcodes.ACC_SUPER : 0), name, null, superName, interfaces.length == 0 ? null : interfaces);
        if ((access & Opcodes.ACC_INTERFACE) == 0) {
            MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "()V", null, null);
            mv.visitCode();
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitMethodInsn(Opcodes.INVOKESPECIAL, superName, "<init>", "()V", false);
            mv.visitInsn(Opcodes.RETURN);
            mv.visitMaxs(0, 0);
            mv.visitEnd();
        }
        return cw;
    }

    /** {@code <access> int <name>() { return k; }} (an instance method; {@code ACC_STATIC} in access for a static one). */
    static void constant(ClassWriter cw, int access, String name, int k) {
        MethodVisitor mv = cw.visitMethod(access, name, "()I", null, null);
        mv.visitCode();
        mv.visitLdcInsn(k);
        mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
    }

    /** {@code abstract int <name>()}. */
    static void abstractMethod(ClassWriter cw, int access, String name) {
        cw.visitMethod(access | Opcodes.ACC_ABSTRACT, name, "()I", null, null).visitEnd();
    }

    /** {@code public static int call(<param> o) { return o.<name>(); }} with the instruction given ({@code INVOKEVIRTUAL} or {@code INVOKEINTERFACE}) naming {@code owner}. */
    static void caller(ClassWriter cw, String param, String owner, String name, int opcode) {
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "call", "(L" + param + ";)I", null, null);
        mv.visitCode();
        mv.visitVarInsn(Opcodes.ALOAD, 0);
        mv.visitMethodInsn(opcode, owner, name, "()I", opcode == Opcodes.INVOKEINTERFACE);
        mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
    }

    static byte[] done(ClassWriter cw) {
        cw.visitEnd();
        return cw.toByteArray();
    }

    /** A loader over the class path, as the JVM's application loader reads it (parent: the platform loader). */
    static URLClassLoader loader(List<Path> roots) throws IOException {
        URL[] urls = new URL[roots.size()];
        for (int i = 0; i < urls.length; i++) urls[i] = roots.get(i).toUri().toURL();
        return new URLClassLoader(urls, ClassLoader.getPlatformClassLoader());
    }

    private static Object unsafe;

    /** An object of {@code c} with every field zero, no constructor run ({@code sun.misc.Unsafe.allocateInstance}). */
    static Object allocate(Class<?> c) throws ReflectiveOperationException {
        if (unsafe == null) {
            Field f = Class.forName("sun.misc.Unsafe").getDeclaredField("theUnsafe");
            f.setAccessible(true);
            unsafe = f.get(null);
        }
        return unsafe.getClass().getMethod("allocateInstance", Class.class).invoke(unsafe, c);
    }

    static byte[] bytes(String s) { return s.getBytes(StandardCharsets.UTF_8); }

    static String text(ByteArrayOutputStream b) { return b.toString(StandardCharsets.UTF_8); }
}
