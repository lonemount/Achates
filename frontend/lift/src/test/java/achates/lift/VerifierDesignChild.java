package achates.lift;

import static org.objectweb.asm.Opcodes.*;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.objectweb.asm.ClassWriter;

/** Child JVM for G0 and G7, and to keep VM-failure probes out of the test worker. */
public final class VerifierDesignChild {
    private VerifierDesignChild() {}
    public static void main(String[] args) throws Exception {
        if (args[0].equals("links")) {
            for (int version : new int[]{50, 51}) {
                ClassWriter r = VerifierShapes.type("v/R", V21, "java/lang/Object");
                VerifierShapes.method(r, ACC_PUBLIC | ACC_STATIC, "m", "()I", mv -> { mv.visitTypeInsn(NEW, "v/T"); mv.visitInsn(POP); mv.visitInsn(ICONST_1); mv.visitInsn(IRETURN); });
                Map<String, byte[]> classes = Map.of("v.R", r.toByteArray(), "v.T", VerifierShapes.simple("v/T", version, "java/lang/Object"));
                try {
                    var doc = ConstantsTest.document(classes, "v.R#m()I");
                    System.out.println(version + ": " + (doc.methods().getFirst() instanceof achates.ir.Ir.Refused refused
                            ? refused.reasons().stream().map(achates.ir.Ir.Reason::code).toList() : List.of()));
                } catch (LiftFailure e) { System.out.println(version + ": tool " + e.methodId()); }
            }
        } else if (args[0].equals("walks")) {
            Map<String, byte[]> classes = VerifierShapes.chain("v/C", 6000, 0);
            ClassWriter get = VerifierShapes.type("v/Get", V21, "java/lang/Object");
            VerifierShapes.method(get, ACC_PUBLIC | ACC_STATIC, "g", "(Lv/C5999;)I", mv -> {
                mv.visitVarInsn(ALOAD, 0); mv.visitFieldInsn(GETFIELD, "v/C5999", "x", "I"); mv.visitInsn(IRETURN);
            });
            VerifierShapes.put(classes, "v/Get", get.toByteArray());
            for (int stack : new int[]{1, 8}) {
                Throwable[] failed = new Throwable[1];
                Thread t = new Thread(null, () -> {
                    try {
                        World world = new World(ClassPath.ofClasses(classes), true);
                        for (int warm = 0; warm < 30; warm++) {
                            if (!world.resolveField("v/C5999", "x", "I").found().orElseThrow().declaring().name.equals("v/C0")) { throw new AssertionError("wrong field"); }
                        }
                        JvmVerifier.Result link = new JvmVerifier(world).link("v.C5999");
                        if (link.outcome() != JvmVerifier.Outcome.NOT_LINKED) { throw new AssertionError(link); }
                        var doc = ConstantsTest.document(classes, "v.Get#g(Lv/C5999;)I");
                        if (!(doc.methods().getFirst() instanceof achates.ir.Ir.Refused refused)
                                || !refused.reasons().stream().anyMatch(r -> r.code().equals("UNSUPPORTED_INSN") && r.detail().orElse("").equals("getfield"))) {
                            throw new AssertionError("deep getfield must be refused at the link bound: " + doc);
                        }
                    } catch (Throwable e) { failed[0] = e; }
                }, "walk", stack * 1024L * 1024, false);
                t.start(); t.join();
                if (failed[0] != null) { throw new AssertionError("walk", failed[0]); }
                System.out.println("field resolves on " + stack + " MiB");
            }
            Map<String, byte[]> deepest = VerifierShapes.chain("v/D", 360, 0);
            Throwable[] failed = new Throwable[1];
            Thread t = new Thread(null, () -> {
                try {
                    if (VerifierShapes.verifier(deepest).link("v.D359").outcome() != JvmVerifier.Outcome.LINKED) { throw new AssertionError("bound chain"); }
                } catch (Throwable e) { failed[0] = e; }
            }, "one-MiB-caller", 1024L * 1024, false);
            t.start(); t.join();
            if (failed[0] != null) { throw new AssertionError(failed[0]); }
            System.out.println("bound chain links from 1 MiB caller");
        } else if (args[0].equals("vm")) {
            World world = new World(name -> { throw new InternalError("reader VM failure"); }, false);
            JvmVerifier broken = new JvmVerifier(world);
            if (broken.link("v.Missing").outcome() != JvmVerifier.Outcome.TOOL) { throw new AssertionError("VM failure passed"); }
            try { broken.require("v.Missing#m()I", "v.Missing", "m", "()I", true); throw new AssertionError("VM failure passed"); }
            catch (LiftFailure expected) {
                if (!expected.methodId().equals("v.Missing#m()I")) { throw new AssertionError("missing id"); }
                System.out.println("VM failure stops before verdict");
            }
            JvmVerifier verifier = VerifierShapes.verifier(Map.of("v.T", VerifierShapes.simple("v/T", V21, "java/lang/Object")));
            Thread.currentThread().interrupt();
            try {
                verifier.require("v.T#m()I", "v.T", "m", "()I", true);
                throw new AssertionError("interrupted wait passed");
            } catch (LiftFailure expected) {
                if (!Thread.currentThread().isInterrupted()) { throw new AssertionError("interrupt lost"); }
                System.out.println("interrupted wait stops with method id=" + expected.methodId());
            } finally { Thread.interrupted(); }
        } else { throw new AssertionError(args[0]); }
    }
}
