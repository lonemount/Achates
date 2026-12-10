import java.nio.file.*;
import java.util.*;
import org.objectweb.asm.*;
import org.objectweb.asm.tree.*;

/** Rewrites a class file's kotlin.Metadata annotation or its members, one job per group of arguments separated by `--`:
 *    in.class out.class d2 <old> <new>        replace a string of the metadata's d2 table (a name the facts use)
 *    in.class out.class mv <a> <b> <c>        set the metadata version
 *    in.class out.class rename-method <o> <n> rename a method in the class file (its fact then names no member)
 *    in.class out.class dup <old> <new>       add a second kotlin.Metadata annotation, with one d2 string replaced
 *    in.class out.class invisible             move the annotation to RuntimeInvisibleAnnotations
 *  The JVM runs such a class as before: the annotation decides nothing at run time (expected/jvm.txt). */
public class Forge {
  public static void main(String[] args) throws Exception {
    List<List<String>> jobs = new ArrayList<>();
    List<String> cur = new ArrayList<>();
    for (String a : args) { if (a.equals("--")) { jobs.add(cur); cur = new ArrayList<>(); } else cur.add(a); }
    if (!cur.isEmpty()) jobs.add(cur);
    for (List<String> j : jobs) run(j.toArray(String[]::new));
  }
  @SuppressWarnings("unchecked")
  static void run(String[] a) throws Exception {
    ClassNode cn = new ClassNode();
    new ClassReader(Files.readAllBytes(Path.of(a[0]))).accept(cn, 0);
    AnnotationNode md = cn.visibleAnnotations.stream().filter(x -> x.desc.equals("Lkotlin/Metadata;")).findFirst().orElseThrow();
    switch (a[2]) {
      case "d2" -> { List<Object> d2 = (List<Object>) md.values.get(md.values.indexOf("d2") + 1); int n = 0; for (int i = 0; i < d2.size(); i++) if (d2.get(i).equals(a[3])) { d2.set(i, a[4]); n++; } System.out.println(a[2] + " " + a[3] + "->" + a[4] + ": replaced " + n); }
      case "mv" -> { int[] mv = {Integer.parseInt(a[3]), Integer.parseInt(a[4]), Integer.parseInt(a[5])}; md.values.set(md.values.indexOf("mv") + 1, mv); System.out.println("mv " + Arrays.toString(mv)); }
      case "rename-method" -> { int n = 0; for (MethodNode m : cn.methods) if (m.name.equals(a[3])) { m.name = a[4]; n++; } System.out.println("rename-method " + a[3] + "->" + a[4] + ": " + n); }
      case "dup" -> { AnnotationNode c = new AnnotationNode(md.desc); c.values = new ArrayList<>(md.values); List<Object> d2 = new ArrayList<>((List<Object>) md.values.get(md.values.indexOf("d2") + 1)); for (int i = 0; i < d2.size(); i++) if (d2.get(i).equals(a[3])) d2.set(i, a[4]); c.values.set(c.values.indexOf("d2") + 1, d2); cn.visibleAnnotations.add(c); System.out.println("dup: 2 annotations"); }
      case "invisible" -> { cn.visibleAnnotations.remove(md); if (cn.invisibleAnnotations == null) cn.invisibleAnnotations = new ArrayList<>(); cn.invisibleAnnotations.add(md); System.out.println("invisible"); }
      default -> throw new IllegalArgumentException(a[2]);
    }
    ClassWriter cw = new ClassWriter(0);
    cn.accept(cw);
    Files.createDirectories(Path.of(a[1]).getParent());
    Files.write(Path.of(a[1]), cw.toByteArray());
  }
}
