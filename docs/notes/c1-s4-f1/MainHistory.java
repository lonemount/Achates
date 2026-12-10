import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.objectweb.asm.MethodVisitor;
import static org.objectweb.asm.Opcodes.*;

/**
 * C1-S4-f1, the architect's round 3 (decision "C1-S4-f1-r2"): does a witness's run on `main` depend on an earlier witness of the
 * same JVM? It reuses the reviewer's round-2 class writers (tools/Late.java, compiled beside this file) and runs MonitorRun.run,
 * the call EvidenceJudge makes in the CLI's own process, under `main`'s weave (variants.sh's `main` build first on the class path).
 *   (1) L0's witness calls a site that names jdk/proxy1/$Proxy0 without making it; L1's witness makes it with the boot loader.
 *   (2) probe/Prop#t(m, i, j) calls the fixture method move(m[i], m[j], Integer.getInteger("r3.p", 0)), which writes b[1] when
 *       its n is above 0; probe/PropDriver#set sets that system property, and #w calls t with one row under both arguments.
 *
 *   tests/fixtures/review/C1-S4-f1/step0/round2/variants.sh . <scratch>/var
 *   javac -d <scratch>/h -cp '<scratch>/var/v/main:<install>/lib/*' tests/fixtures/review/C1-S4-f1/step0/round2/tools/Late.java docs/notes/c1-s4-f1/MainHistory.java
 *   java -cp '<scratch>/h:<scratch>/var/v/main:<install>/lib/*' MainHistory <scratch>/hist
 */
public final class MainHistory {
  public static void main(String[] args) throws Exception {
    Path base = Path.of(args[0]), l0 = base.resolve("L0"), l1 = base.resolve("L1"), pr = base.resolve("Prop");
    for (Path p : List.of(l0, l1, pr)) Files.createDirectories(p);
    Late.cp = l0; Late.proxyCase("none", true);
    Late.cp = l1; Late.proxyCase("null", true);
    Late.cp = pr; prop();
    var targets = List.of(Late.target("probe/Late", "t", "(Ljava/lang/Object;[[III)V", 1));
    String[] classes = {"probe.H", "probe.Late", "probe.LateDriver"};
    System.out.println("(1) a class that an earlier witness defines by the boot loader");
    Late.cp = l0; Late.print("L0's witness, the first run of this JVM", Late.run("probe/LateDriver", "w", targets, classes));
    Late.cp = l1; Late.print("L1's witness, which makes jdk.proxy1.$Proxy0 by the boot loader", Late.run("probe/LateDriver", "w", targets, classes));
    Late.cp = l0; Late.print("L0's witness again, the same inputs, after L1's", Late.run("probe/LateDriver", "w", targets, classes));
    System.out.println("(2) a system property that an earlier witness sets, read by a fixture call");
    var t = List.of(Late.target("probe/Prop", "t", "([[III)V", 0));
    String[] prop = {"probe.Prop", "probe.PropDriver"};
    Late.cp = pr;
    Late.print("Prop's witness w, before any witness set r3.p", Late.run("probe/PropDriver", "w", t, prop));
    Late.print("Prop's witness set, another part's witness, which sets r3.p", Late.run("probe/PropDriver", "set", t, prop));
    Late.print("Prop's witness w again, the same inputs, after set's", Late.run("probe/PropDriver", "w", t, prop));
  }

  static void prop() throws Exception {
    Late.write("probe/Prop", cw -> {
      cw.visit(V17, ACC_PUBLIC | ACC_SUPER, "probe/Prop", null, "java/lang/Object", null);
      MethodVisitor mv = cw.visitMethod(ACC_STATIC, "move", "([I[II)V", null, null);
      var skip = new org.objectweb.asm.Label();
      mv.visitCode();
      mv.visitVarInsn(ILOAD, 2); mv.visitJumpInsn(IFLE, skip);
      mv.visitVarInsn(ALOAD, 1); mv.visitInsn(ICONST_1); mv.visitIntInsn(BIPUSH, 99); mv.visitInsn(IASTORE);
      mv.visitLabel(skip); mv.visitInsn(RETURN); mv.visitMaxs(0, 0); mv.visitEnd();
      mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "t", "([[III)V", null, null);
      mv.visitCode();
      mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ILOAD, 1); mv.visitInsn(AALOAD);
      mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ILOAD, 2); mv.visitInsn(AALOAD);
      mv.visitLdcInsn("r3.p"); mv.visitInsn(ICONST_0);
      mv.visitMethodInsn(INVOKESTATIC, "java/lang/Integer", "getInteger", "(Ljava/lang/String;I)Ljava/lang/Integer;", false);
      mv.visitMethodInsn(INVOKEVIRTUAL, "java/lang/Integer", "intValue", "()I", false);
      mv.visitMethodInsn(INVOKESTATIC, "probe/Prop", "move", "([I[II)V", false);
      mv.visitInsn(RETURN); mv.visitMaxs(0, 0); mv.visitEnd();
    });
    Late.write("probe/PropDriver", cw -> {
      cw.visit(V17, ACC_SUPER, "probe/PropDriver", null, "java/lang/Object", null);
      MethodVisitor mv = cw.visitMethod(ACC_STATIC, "w", "()V", null, null);
      mv.visitCode(); Late.rows(mv); mv.visitInsn(ICONST_1); mv.visitInsn(ICONST_1);
      mv.visitMethodInsn(INVOKESTATIC, "probe/Prop", "t", "([[III)V", false);
      mv.visitInsn(RETURN); mv.visitMaxs(0, 0); mv.visitEnd();
      mv = cw.visitMethod(ACC_STATIC, "set", "()V", null, null);
      mv.visitCode(); mv.visitLdcInsn("r3.p"); mv.visitLdcInsn("1");
      mv.visitMethodInsn(INVOKESTATIC, "java/lang/System", "setProperty", "(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;", false);
      mv.visitInsn(POP); mv.visitInsn(RETURN); mv.visitMaxs(0, 0); mv.visitEnd();
    });
  }
}
