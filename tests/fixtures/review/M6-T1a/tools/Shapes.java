import java.nio.file.*;
import java.util.*;
import java.util.stream.*;
import org.objectweb.asm.*;
import org.objectweb.asm.tree.*;
/** Pins the bytecode shapes of the probe classes: every member with its flags, and for each method which Kotlin null intrinsics
 *  it calls and how many null tests, casts and instanceofs it holds. */
public class Shapes {
  public static void main(String[] args) throws Exception {
    List<Path> files = new ArrayList<>();
    for (String a : args) try (Stream<Path> s = Files.walk(Path.of(a))) { s.filter(p -> p.toString().endsWith(".class")).sorted().forEach(files::add); }
    for (Path f : files) {
      ClassNode cn = new ClassNode();
      new ClassReader(Files.readAllBytes(f)).accept(cn, 0);
      System.out.println("class " + cn.name + " v" + (cn.version & 0xffff) + " access=0x" + Integer.toHexString(cn.access) + " super=" + cn.superName + " metadata=" + (cn.visibleAnnotations == null ? 0 : cn.visibleAnnotations.stream().filter(a -> a.desc.equals("Lkotlin/Metadata;")).count()));
      for (FieldNode fn : cn.fields) System.out.println("  field " + fn.name + ":" + fn.desc + " 0x" + Integer.toHexString(fn.access));
      for (MethodNode m : cn.methods) {
        TreeMap<String, Integer> calls = new TreeMap<>(); int ifn = 0, cc = 0, io = 0;
        for (AbstractInsnNode p : m.instructions) {
          if (p instanceof MethodInsnNode mi && mi.owner.equals("kotlin/jvm/internal/Intrinsics")) calls.merge(mi.name, 1, Integer::sum);
          if (p.getOpcode() == Opcodes.IFNULL || p.getOpcode() == Opcodes.IFNONNULL) ifn++;
          if (p.getOpcode() == Opcodes.CHECKCAST) cc++;
          if (p.getOpcode() == Opcodes.INSTANCEOF) io++;
        }
        System.out.println("  method " + m.name + m.desc + " 0x" + Integer.toHexString(m.access) + " intrinsics=" + calls + " nulltests=" + ifn + " checkcast=" + cc + " instanceof=" + io);
      }
    }
  }
}
