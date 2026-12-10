package review;

import java.io.IOException;
import java.io.InputStream;
import java.net.URL;
import java.net.URLClassLoader;
import java.security.CodeSigner;
import java.security.CodeSource;
import java.util.Set;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassVisitor;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * One configuration of the product: the trusted components (and the set's drivers, which sit in their packages to reach their
 * package-private seams) defined by this loader alone, child first, from the planted copy if any, then the drivers, then the
 * install's jars. Every method of {@link #HOOKS} gets {@code Hooks.hit("<class>.<method>")} at its entry; nothing else of the
 * bytes changes. Everything else (ASM, Jackson, the Kotlin library, {@link Hooks}, {@link Plants}) comes from the parent, shared.
 */
public final class Child extends URLClassLoader {
    static { registerAsParallelCapable(); }

    private static final String[] OWNED = {"achates.ir.", "achates.lift.", "achates.structure.", "achates.own.", "achates.emit."};

    /** The callees a check can make throw: each is named at its site in the drivers. */
    static final Set<String> HOOKS = Set.of(
            "achates/lift/ClassFiles$Checks.check",            // L1
            "achates/lift/ClassFiles.reader",                  // L18 (a RuntimeException out of the reader's call)
            "achates/lift/ClassFiles.parse",                   // L21 (World.jdkFile's parse)
            "achates/lift/Code.readChecked",                   // L3
            "achates/lift/Code.readInitializer",               // L19
            "achates/lift/Calls.sites",                        // L4
            "achates/lift/Translator.translateBlocks",         // L5
            "achates/lift/Translator.lift",                    // L6
            "achates/lift/TypeAnalysis$Verifier.unaryOperation", // L9, L10
            "achates/lift/TypeAnalysis.castCannotThrow",       // L10 (the world's failure inside the analysis)
            "achates/lift/ConstantExtraction.maximumFrame",    // L11
            "achates/lift/ConstantExtraction$OnlyD.<init>",    // L11, the measurement's worker; L13, the loader's construction
            "achates/lift/ConstantExtraction$OnlyD.define",    // L11, the JVM's answer defining MaximumFrame (round 2)
            "achates/ir/Ir$FieldKey.name",                     // L13, the key's name before findStaticGetter (round 2)
            "achates/ir/Ir$Prim.descriptor",                   // L13, the getter's type before findStaticGetter (round 2)
            "achates/lift/ConstantValues$Value.<init>",        // L13, the list of values after invoke (round 2)
            "achates/lift/JvmVerifier.verifierChoice",         // L14
            "achates/lift/JvmVerifier$Scratch.<init>",         // L15
            "achates/lift/JvmVerifier$1.define",               // L16 (G0's fourth check)
            "achates/lift/JvmVerifier$Self.measureProblem",    // L17
            "achates/lift/Flow.leaders",                       // L20
            "achates/lift/Exceptions$ExnFrame.execute",        // V1
            "achates/lift/Statics$Flow.newOperation",          // V2
            "achates/lift/Statics.writes",                     // V2 (counted: the flow runs once)
            "achates/structure/Finish.finish",                 // S1
            "achates/structure/Structurer.method",             // S2
            "achates/ir/IrWriter.write",                       // S3
            "achates/own/OwnChecker.run",                      // O1, E2
            "achates/emit/LeanEmitter.program");               // E1

    static boolean hooked(String key) { return HOOKS.contains(key); }

    public Child(URL[] urls, ClassLoader parent) { super(urls, parent); }

    static boolean owned(String name) {
        for (String p : OWNED) { if (name.startsWith(p)) { return true; } }
        return false;
    }

    @Override
    protected Class<?> loadClass(String name, boolean resolve) throws ClassNotFoundException {
        if (!owned(name)) { return super.loadClass(name, resolve); }
        synchronized (getClassLoadingLock(name)) {
            Class<?> c = findLoadedClass(name);
            if (c == null) {
                String resource = name.replace('.', '/') + ".class";
                URL url = findResource(resource);
                if (url == null) { throw new ClassNotFoundException(name); }
                byte[] bytes;
                try (InputStream in = url.openStream()) { bytes = in.readAllBytes(); }
                catch (IOException e) { throw new ClassNotFoundException(name, e); }
                bytes = hook(name.replace('.', '/'), bytes);
                URL base = source(url, resource);
                c = defineClass(name, bytes, 0, bytes.length, new CodeSource(base, (CodeSigner[]) null));
            }
            if (resolve) { resolveClass(c); }
            return c;
        }
    }

    private static URL source(URL url, String resource) {
        try {
            String s = url.toString();
            if (s.startsWith("jar:")) { return new URL(s.substring(4, s.indexOf("!/"))); }
            return new URL(s.substring(0, s.length() - resource.length()));
        } catch (java.net.MalformedURLException e) {
            return null;
        }
    }

    private static byte[] hook(String internal, byte[] bytes) {
        boolean any = false;
        for (String k : HOOKS) { if (k.startsWith(internal + ".")) { any = true; break; } }
        if (!any) { return bytes; }
        ClassReader reader = new ClassReader(bytes);
        ClassWriter writer = new ClassWriter(reader, ClassWriter.COMPUTE_MAXS);
        reader.accept(new ClassVisitor(Opcodes.ASM9, writer) {
            @Override
            public MethodVisitor visitMethod(int access, String name, String desc, String sig, String[] exc) {
                MethodVisitor mv = super.visitMethod(access, name, desc, sig, exc);
                String key = internal + "." + name;
                if (!HOOKS.contains(key) || (access & (Opcodes.ACC_ABSTRACT | Opcodes.ACC_NATIVE)) != 0) { return mv; }
                return new MethodVisitor(Opcodes.ASM9, mv) {
                    @Override
                    public void visitCode() {
                        super.visitCode();
                        super.visitLdcInsn(key);
                        super.visitMethodInsn(Opcodes.INVOKESTATIC, "review/Hooks", "hit", "(Ljava/lang/String;)V", false);
                    }
                };
            }
        }, 0);
        return writer.toByteArray();
    }
}
