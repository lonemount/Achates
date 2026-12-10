import achates.evidence.MonitorRun;
import java.nio.file.*;
import java.util.*;
import org.objectweb.asm.*;
/** A legal module descriptor (ACC_MODULE, 53, a Module attribute) beside a fixture's class: what MonitorRun does with the unit's class set. */
public class Mod {
  public static void main(String[] a) throws Exception {
    Path dir = Path.of(a[0]);
    ClassWriter cw = new ClassWriter(0);
    cw.visit(Opcodes.V9, Opcodes.ACC_MODULE, "module-info", null, null, null);
    ModuleVisitor mv = cw.visitModule("m", 0, null); mv.visitRequire("java.base", Opcodes.ACC_MANDATED, null); mv.visitEnd();
    cw.visitEnd();
    Files.write(dir.resolve("module-info.class"), cw.toByteArray());
    cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "p/W", null, "java/lang/Object", null);
    MethodVisitor m = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "f", "()I", null, null);
    m.visitCode(); m.visitInsn(Opcodes.ICONST_1); m.visitInsn(Opcodes.IRETURN); m.visitMaxs(0, 0); m.visitEnd();
    m = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "w", "()V", null, null);
    m.visitCode(); m.visitMethodInsn(Opcodes.INVOKESTATIC, "p/W", "f", "()I", false); m.visitInsn(Opcodes.POP); m.visitInsn(Opcodes.RETURN); m.visitMaxs(0, 0); m.visitEnd();
    cw.visitEnd();
    Files.write(dir.resolve("p/W.class"), cw.toByteArray());
    var targets = List.of(new MonitorRun.Target("p/W", "f", "()I", List.of()));
    for (List<String> classes : List.of(List.of("p.W"), List.of("module-info", "p.W"))) {
      var r = MonitorRun.run(List.of(dir), "p.W", "w", targets, new MonitorRun.Options(MonitorRun.Mode.MONITOR, "p.W", classes, Set.of(), Set.of()));
      System.out.println("classes " + classes + ": failure " + r.failure() + ", seen " + r.seen().size());
    }
  }
}
