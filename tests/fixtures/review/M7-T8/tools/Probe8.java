package achates.lift;

import java.lang.module.ModuleFinder;
import java.lang.module.ModuleReader;
import java.lang.module.ModuleReference;
import java.net.URL;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.TreeSet;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * Reviewer's probe of M7-T8 (O7): {@code World.jdkClass} and KS4's {@code LibraryExceptions.modeled}, the product's code, asked in a
 * JVM started with whatever module options run.sh gives it. In package {@code achates.lift} for the package-private World.
 *
 *   names <names out> <copies dir>   (a default JVM) one class of every system module, the reviewer's controls and the owner of every
 *                                     JDK row of achates.ir.JdkModels and every predefined class; a trivial class-path copy of each
 *   subject <names file> <copies>    for each name, in a world whose class path is the copies: World.jdkClass, the origin of
 *                                     World.known and the SHA-256 of the bytes it read (the image's or the copy's), and, last, the
 *                                     rule O7 replaced (this JVM's system loader has a jrt resource); a first line says what this
 *                                     JVM's own boot layer is
 *   modeled                          LibraryExceptions.modeled on a planted pinned-library jar: copies of image classes from in and
 *                                     out of the default layer, each with a library subclass
 *   shadow <pinned jar> <out jar> o7|absent   O7's plant (docs/reviews/M6-T2d-f1.md, lines 529 to 534) for the CLI's render: the
 *                                     pinned jar's entries, then a trivial jdk/jshell/JShellException (o7), or a jdk/jshell class
 *                                     that the image does not have (absent), and kotlin/review/ZException extending it
 *   program <dir>                    an analysed program for `achates extract`: copies of jdk/jshell/JShellException (a default-layer
 *                                     class) and sun/tools/jps/Jps (jdk.jcmd, outside the layer), p/E and p/F extending them, and
 *                                     p/Main with e(I)I and f(I)I, each throwing a fresh p/E or p/F for a negative argument
 */
public final class Probe8 {
    public static void main(String[] args) throws Exception {
        switch (args[0]) {
            case "names" -> names(Path.of(args[1]), Path.of(args[2]));
            case "subject" -> subject(Path.of(args[1]), Path.of(args[2]));
            case "modeled" -> modeled();
            case "shadow" -> shadow(Path.of(args[1]), Path.of(args[2]), args[3]);
            case "program" -> program(Path.of(args[1]));
            default -> throw new IllegalArgumentException(args[0]);
        }
    }

    /** The reviewer's controls: names that no module of the image has, in and out of the layer's packages. */
    static final List<String> CONTROLS = List.of(
            "jdk/jshell/NotAnImageClass8",            // a package of a default-layer module, no such class
            "java/lang/NotAnImageClass8",             // java.base's package, no such class
            "jdk/incubator/vector/NotAnImageClass8",  // a package of an image module outside the layer
            "sun/tools/jps/NotAnImageClass8",         // likewise (jdk.jcmd)
            "Review8NoPackage",                       // the unnamed package
            "review8/p/NotAnywhere");                 // a package of no module

    static void names(Path out, Path copies) throws Exception {
        TreeSet<String> names = new TreeSet<>();
        List<ModuleReference> modules = new ArrayList<>(ModuleFinder.ofSystem().findAll());
        modules.sort(java.util.Comparator.comparing(m -> m.descriptor().name()));
        for (ModuleReference m : modules) {
            try (ModuleReader r = m.open()) {
                Optional<String> first = r.list()
                        .filter(n -> n.endsWith(".class") && n.contains("/") && !n.endsWith("module-info.class") && !n.endsWith("package-info.class"))
                        .sorted().findFirst();
                first.ifPresent(n -> names.add(n.substring(0, n.length() - ".class".length())));
            }
        }
        // the modules that hold service providers only, or that are in the layer by binding alone, by a class each of their own
        names.addAll(List.of("jdk/random/L32X64MixRandom", "sun/util/resources/cldr/provider/CLDRLocaleDataMetaInfo",
                "jdk/jshell/JShellException", "sun/tools/jps/Jps", "jdk/incubator/vector/IntVector", "sun/misc/Unsafe",
                "jdk/internal/misc/Unsafe", "java/sql/Date", "com/sun/net/httpserver/HttpServer"));
        names.addAll(CONTROLS);
        for (achates.ir.JdkModels.Row row : achates.ir.JdkModels.admitted()) {
            String owner = row.id().substring(0, row.id().indexOf('#'));
            names.add(owner.replace('.', '/'));
        }
        names.addAll(World.PREDEFINED);
        Files.write(out, names);
        for (String name : names) {
            ClassWriter cw = new ClassWriter(0);
            cw.visit(Opcodes.V1_8, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, "java/lang/Object", null);
            MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "()V", null, null);
            mv.visitCode();
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
            mv.visitInsn(Opcodes.RETURN);
            mv.visitMaxs(1, 1);
            mv.visitEnd();
            cw.visitEnd();
            Path p = copies.resolve(name + ".class");
            Files.createDirectories(p.getParent() == null ? copies : p.getParent());
            Files.write(p, cw.toByteArray());
        }
    }

    static void subject(Path namesFile, Path copies) throws Exception {
        World world = new World(ClassPath.of(List.of(copies)), true);
        StringBuilder out = new StringBuilder();
        out.append("# this JVM's own boot layer: ").append(ModuleLayer.boot().modules().size()).append(" modules; jdk.jshell ")
                .append(ModuleLayer.boot().findModule("jdk.jshell").isPresent() ? "in" : "out").append("; jdk.incubator.vector ")
                .append(ModuleLayer.boot().findModule("jdk.incubator.vector").isPresent() ? "in" : "out").append('\n');
        for (String name : Files.readAllLines(namesFile)) {
            String verdict;
            try {
                verdict = world.jdkClass(name) ? "jdk" : "not";
                World.Known k = world.known(name);
                verdict += "\t" + (k == null ? "null\t-" : k.origin() + "\t" + java.util.HexFormat.of().formatHex(
                        java.security.MessageDigest.getInstance("SHA-256").digest(k.bytes())).substring(0, 16));
            } catch (Throwable t) {
                verdict = "stop " + t + "\t-\t-";
            }
            URL url = ClassLoader.getSystemClassLoader().getResource(name + ".class");
            String old = url != null && "jrt".equals(url.getProtocol()) ? "jdk" : "not";
            out.append(name).append('\t').append(verdict).append('\t').append(old).append('\n');
        }
        System.out.print(out);
    }

    /** A pinned-library jar (every class platform, as LibraryRoots reads one) with copies of image classes and their subclasses. */
    static void modeled() throws Exception {
        Map<String, String> copies = new LinkedHashMap<>();
        copies.put("jdk/jshell/JShellException", "java/lang/Exception");           // default layer, outside java.se (O7's plant)
        copies.put("java/sql/SQLWarning", "java/lang/Exception");                   // java.se, outside java.base
        copies.put("jdk/random/L32X64MixRandom", "java/lang/RuntimeException");    // in the layer by service binding alone
        copies.put("sun/tools/jps/Jps", "java/lang/RuntimeException");             // image module outside the layer (KS4 keeps it)
        copies.put("jdk/incubator/vector/IntVector", "java/lang/RuntimeException");// incubator, outside the layer (G2)
        copies.put("jdk/jshell/NotAnImageClass8", "java/lang/RuntimeException");   // a layer package without the class
        Map<String, byte[]> classes = new LinkedHashMap<>();
        Map<String, String> children = new LinkedHashMap<>();
        int i = 0;
        for (Map.Entry<String, String> e : copies.entrySet()) {
            classes.put(e.getKey().replace('/', '.'), exception(e.getKey(), e.getValue()));
            String child = "kotlin/review8/Child" + (i++) + "Exception";
            classes.put(child.replace('/', '.'), exception(child, e.getKey()));
            children.put(child, e.getKey());
        }
        ClassPath path = ClassPath.ofClasses(classes, classes.keySet());
        StringBuilder out = new StringBuilder();
        for (Map.Entry<String, String> e : children.entrySet()) {
            String verdict;
            try {
                verdict = LibraryExceptions.modeled(path, e.getKey().replace('/', '.')) ? "modeled" : "not";
            } catch (Throwable t) {
                verdict = "stop " + t;
            }
            out.append(e.getKey()).append(" extends ").append(e.getValue()).append('\t').append(verdict).append('\n');
        }
        System.out.print(out);
    }

    static void shadow(Path pinned, Path out, String plant) throws Exception {
        try (var in = new java.util.zip.ZipFile(pinned.toFile());
             var zip = new java.util.zip.ZipOutputStream(Files.newOutputStream(out))) {
            for (var e : java.util.Collections.list(in.entries())) {
                zip.putNextEntry(new java.util.zip.ZipEntry(e.getName()));
                try (var s = in.getInputStream(e)) { s.transferTo(zip); }
                zip.closeEntry();
            }
            String[][] plants = plant.equals("o7")
                    ? new String[][]{{"jdk/jshell/JShellException", "java/lang/Exception"}, {"kotlin/review/ZException", "jdk/jshell/JShellException"}}
                    : new String[][]{{"jdk/jshell/NotAnImageClass8", "java/lang/Exception"}, {"kotlin/review/ZException", "jdk/jshell/NotAnImageClass8"}};
            for (String[] c : plants) {
                zip.putNextEntry(new java.util.zip.ZipEntry(c[0] + ".class"));
                zip.write(exception(c[0], c[1]));
                zip.closeEntry();
            }
        }
    }

    static void program(Path dir) throws Exception {
        Map<String, byte[]> classes = new LinkedHashMap<>();
        classes.put("jdk/jshell/JShellException", exception("jdk/jshell/JShellException", "java/lang/Exception"));
        classes.put("p/E", exception("p/E", "jdk/jshell/JShellException"));
        classes.put("sun/tools/jps/Jps", exception("sun/tools/jps/Jps", "java/lang/RuntimeException"));
        classes.put("p/F", exception("p/F", "sun/tools/jps/Jps"));
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
        cw.visit(Opcodes.V1_8, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "p/Main", null, "java/lang/Object", null);
        for (String[] m : new String[][]{{"e", "p/E"}, {"f", "p/F"}}) {
            MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, m[0], "(I)I", null, null);
            mv.visitCode();
            org.objectweb.asm.Label ok = new org.objectweb.asm.Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitJumpInsn(Opcodes.IFGE, ok);
            mv.visitTypeInsn(Opcodes.NEW, m[1]);
            mv.visitInsn(Opcodes.DUP);
            mv.visitMethodInsn(Opcodes.INVOKESPECIAL, m[1], "<init>", "()V", false);
            mv.visitInsn(Opcodes.ATHROW);
            mv.visitLabel(ok);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.ICONST_1);
            mv.visitInsn(Opcodes.IADD);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitMaxs(0, 0);
            mv.visitEnd();
        }
        cw.visitEnd();
        classes.put("p/Main", cw.toByteArray());
        for (Map.Entry<String, byte[]> e : classes.entrySet()) {
            Path f = dir.resolve(e.getKey() + ".class");
            Files.createDirectories(f.getParent());
            Files.write(f, e.getValue());
        }
    }

    /** A class with L35's two trivial constructors, each calling the superclass's of the same descriptor. */
    static byte[] exception(String name, String superName) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(Opcodes.V1_8, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, superName, null);
        for (String desc : List.of("()V", "(Ljava/lang/String;)V")) {
            MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", desc, null, null);
            mv.visitCode();
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            if (desc.length() > 3) mv.visitVarInsn(Opcodes.ALOAD, 1);
            mv.visitMethodInsn(Opcodes.INVOKESPECIAL, superName, "<init>", desc, false);
            mv.visitInsn(Opcodes.RETURN);
            mv.visitMaxs(2, 2);
            mv.visitEnd();
        }
        cw.visitEnd();
        return cw.toByteArray();
    }
}
