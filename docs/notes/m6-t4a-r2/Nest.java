import java.util.*;
import org.objectweb.asm.*;

/**
 * M6-T4a, the second redesign (decision "M6-T4a-r2"): does the pinned JVM's own nest-host determination, read through
 * Class.getNestHost() in a fresh loader that has not run the call, predict the outcome of a constructor chain whose calls
 * reach a private <init> of another class? Each case writes a sealed root R (abstract, PermittedSubclasses, version 65, a
 * private <init>()V that calls Object.<init>()V), a final leaf L whose public <init>()V calls its superclass's <init>()V,
 * and optionally an intermediate node M and a nest host H, with the nest attributes the case names. "run" is new L() in a
 * fresh loader; "nest" is the prediction in a second fresh loader: every call of the chain from a class X to a private
 * <init> of its superclass Y is allowed when X.getNestHost() == Y.getNestHost() (X's host asked first, as JVMS 5.4.4 orders
 * the two); "linked" is the same prediction in a third fresh loader after the leaf is linked and initialized.
 */
public class Nest {
  static final String OBJ = "java/lang/Object";

  record Cls(String name, int access, String sup, String[] permitted, int ctorAccess, String host, String[] members, int version) {}

  static byte[] gen(Cls c) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(c.version, (c.access & Opcodes.ACC_INTERFACE) != 0 ? c.access : c.access | Opcodes.ACC_SUPER, c.name, null, c.sup, null);
    if (c.host != null) cw.visitNestHost(c.host);
    if (c.members != null) for (String m : c.members) cw.visitNestMember(m);
    if (c.permitted != null) for (String p : c.permitted) cw.visitPermittedSubclass(p);
    if ((c.access & Opcodes.ACC_INTERFACE) == 0) {
      MethodVisitor mv = cw.visitMethod(c.ctorAccess, "<init>", "()V", null, null);
      mv.visitCode();
      mv.visitVarInsn(Opcodes.ALOAD, 0);
      mv.visitMethodInsn(Opcodes.INVOKESPECIAL, c.sup, "<init>", "()V", false);
      mv.visitInsn(Opcodes.RETURN);
      mv.visitMaxs(0, 0);
      mv.visitEnd();
    }
    cw.visitEnd();
    return cw.toByteArray();
  }

  static final class Loader extends ClassLoader {
    final Map<String, byte[]> bytes;
    Loader(Map<String, byte[]> bytes) { super(ClassLoader.getPlatformClassLoader()); this.bytes = bytes; }
    @Override protected Class<?> findClass(String n) throws ClassNotFoundException {
      byte[] b = bytes.get(n.replace('.', '/'));
      if (b == null) throw new ClassNotFoundException(n);
      return defineClass(n, b, 0, b.length);
    }
  }

  static String brief(Throwable t) {
    String m = String.valueOf(t.getMessage());
    m = m.replaceAll(" \\(.*", "");
    return t.getClass().getSimpleName() + (m.length() > 110 ? ": " + m.substring(0, 110) + "..." : ": " + m);
  }

  static String run(Map<String, byte[]> b, String leaf) {
    try {
      Class<?> l = Class.forName(leaf.replace('/', '.'), false, new Loader(b));
      l.getDeclaredConstructor().newInstance();
      return "ok";
    } catch (java.lang.reflect.InvocationTargetException e) {
      return brief(e.getCause());
    } catch (Throwable t) {
      return "load " + brief(t);
    }
  }

  /** The prediction: every private <init> on the chain is called by a nestmate. */
  static String nest(Map<String, byte[]> b, String leaf, boolean linkFirst, Map<String, Integer> ctorAccess) {
    try {
      Class<?> x = Class.forName(leaf.replace('/', '.'), linkFirst, new Loader(b));
      List<String> hosts = new ArrayList<>();
      boolean ok = true;
      while (x.getSuperclass() != null && x.getSuperclass() != Object.class) {
        Class<?> y = x.getSuperclass();
        Integer acc = ctorAccess.get(y.getName().replace('.', '/'));
        if (acc != null && (acc & Opcodes.ACC_PRIVATE) != 0) {
          Class<?> hx = x.getNestHost();
          Class<?> hy = y.getNestHost();
          hosts.add(x.getSimpleName() + "->" + hx.getSimpleName() + " " + y.getSimpleName() + "->" + hy.getSimpleName());
          ok &= hx == hy;
        }
        x = y;
      }
      return (ok ? "ok" : "IllegalAccessError") + " " + hosts;
    } catch (Throwable t) {
      return "load " + brief(t);
    }
  }

  public static void main(String[] a) {
    int v = Opcodes.V21;
    int ABS = Opcodes.ACC_PUBLIC | Opcodes.ACC_ABSTRACT, FIN = Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, PUB = Opcodes.ACC_PUBLIC;
    int PRIV = Opcodes.ACC_PRIVATE, PKG = 0;
    int IFACE = Opcodes.ACC_PUBLIC | Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT;
    // name -> classes; R and L always; the leaf is the last class named L or the one named in leafOf.
    LinkedHashMap<String, List<Cls>> cases = new LinkedHashMap<>();
    String[] none = null;
    cases.put("n01 root host, lists the leaf (javac's JN)", List.of(
        new Cls("n01/R", ABS, OBJ, new String[] {"n01/L"}, PRIV, null, new String[] {"n01/L"}, v),
        new Cls("n01/L", FIN, "n01/R", none, PUB, "n01/R", none, v)));
    cases.put("n02 no nest attributes", List.of(
        new Cls("n02/R", ABS, OBJ, new String[] {"n02/L"}, PRIV, null, none, v),
        new Cls("n02/L", FIN, "n02/R", none, PUB, null, none, v)));
    cases.put("n03 leaf names the root as host, root has no NestMembers", List.of(
        new Cls("n03/R", ABS, OBJ, new String[] {"n03/L"}, PRIV, null, none, v),
        new Cls("n03/L", FIN, "n03/R", none, PUB, "n03/R", none, v)));
    cases.put("n04 root lists the leaf, leaf has no NestHost", List.of(
        new Cls("n04/R", ABS, OBJ, new String[] {"n04/L"}, PRIV, null, new String[] {"n04/L"}, v),
        new Cls("n04/L", FIN, "n04/R", none, PUB, null, none, v)));
    cases.put("n05 leaf names the root, root lists another class", List.of(
        new Cls("n05/R", ABS, OBJ, new String[] {"n05/L"}, PRIV, null, new String[] {"n05/Other"}, v),
        new Cls("n05/L", FIN, "n05/R", none, PUB, "n05/R", none, v)));
    cases.put("n06 a third class hosts both (javac's nested hierarchy in an outer class)", List.of(
        new Cls("n06/H", PUB, OBJ, none, PUB, null, new String[] {"n06/R", "n06/L"}, v),
        new Cls("n06/R", ABS, OBJ, new String[] {"n06/L"}, PRIV, "n06/H", none, v),
        new Cls("n06/L", FIN, "n06/R", none, PUB, "n06/H", none, v)));
    cases.put("n07 a third class lists the leaf only", List.of(
        new Cls("n07/H", PUB, OBJ, none, PUB, null, new String[] {"n07/L"}, v),
        new Cls("n07/R", ABS, OBJ, new String[] {"n07/L"}, PRIV, "n07/H", none, v),
        new Cls("n07/L", FIN, "n07/R", none, PUB, "n07/H", none, v)));
    cases.put("n08 both name a host that is not found", List.of(
        new Cls("n08/R", ABS, OBJ, new String[] {"n08/L"}, PRIV, "n08/Missing", none, v),
        new Cls("n08/L", FIN, "n08/R", none, PUB, "n08/Missing", none, v)));
    cases.put("n09 the leaf at version 52 names the root, root lists it", List.of(
        new Cls("n09/R", ABS, OBJ, new String[] {"n09/L"}, PRIV, null, new String[] {"n09/L"}, v),
        new Cls("n09/L", FIN, "n09/R", none, PUB, "n09/R", none, Opcodes.V1_8)));
    cases.put("n10 a host in another package lists both", List.of(
        new Cls("o10/H", PUB, OBJ, none, PUB, null, new String[] {"n10/R", "n10/L"}, v),
        new Cls("n10/R", ABS, OBJ, new String[] {"n10/L"}, PRIV, "o10/H", none, v),
        new Cls("n10/L", FIN, "n10/R", none, PUB, "o10/H", none, v)));
    cases.put("n11 an interface hosts both", List.of(
        new Cls("n11/H", IFACE, OBJ, none, PUB, null, new String[] {"n11/R", "n11/L"}, v),
        new Cls("n11/R", ABS, OBJ, new String[] {"n11/L"}, PRIV, "n11/H", none, v),
        new Cls("n11/L", FIN, "n11/R", none, PUB, "n11/H", none, v)));
    cases.put("n12 the root host lists the leaf twice in NestMembers", List.of(
        new Cls("n12/R", ABS, OBJ, new String[] {"n12/L"}, PRIV, null, new String[] {"n12/L", "n12/L"}, v),
        new Cls("n12/L", FIN, "n12/R", none, PUB, "n12/R", none, v)));
    cases.put("n13 the leaf hosts the root", List.of(
        new Cls("n13/R", ABS, OBJ, new String[] {"n13/L"}, PRIV, "n13/L", none, v),
        new Cls("n13/L", FIN, "n13/R", none, PUB, null, new String[] {"n13/R"}, v)));
    cases.put("n14 a package-private intermediate node, both below the root host (javac's JM)", List.of(
        new Cls("n14/R", ABS, OBJ, new String[] {"n14/M"}, PRIV, null, new String[] {"n14/M", "n14/L"}, v),
        new Cls("n14/M", ABS, "n14/R", new String[] {"n14/L"}, PKG, "n14/R", none, v),
        new Cls("n14/L", FIN, "n14/M", none, PUB, "n14/R", none, v)));
    cases.put("n15 as n14, the root does not list the intermediate node", List.of(
        new Cls("n15/R", ABS, OBJ, new String[] {"n15/M"}, PRIV, null, new String[] {"n15/L"}, v),
        new Cls("n15/M", ABS, "n15/R", new String[] {"n15/L"}, PKG, "n15/R", none, v),
        new Cls("n15/L", FIN, "n15/M", none, PUB, "n15/R", none, v)));
    cases.put("n16 a host with both NestHost and NestMembers", List.of(
        new Cls("n16/H", PUB, OBJ, none, PUB, "n16/X", new String[] {"n16/R", "n16/L"}, v),
        new Cls("n16/X", PUB, OBJ, none, PUB, null, new String[] {"n16/H"}, v),
        new Cls("n16/R", ABS, OBJ, new String[] {"n16/L"}, PRIV, "n16/H", none, v),
        new Cls("n16/L", FIN, "n16/R", none, PUB, "n16/H", none, v)));
    cases.put("n17 the leaf names an array class as its host", List.of(
        new Cls("n17/R", ABS, OBJ, new String[] {"n17/L"}, PRIV, null, new String[] {"n17/L"}, v),
        new Cls("n17/L", FIN, "n17/R", none, PUB, "[Ln17/R;", none, v)));
    cases.put("n18 the leaf names itself as its host", List.of(
        new Cls("n18/R", ABS, OBJ, new String[] {"n18/L"}, PRIV, null, new String[] {"n18/L"}, v),
        new Cls("n18/L", FIN, "n18/R", none, PUB, "n18/L", none, v)));
    cases.put("n19 a private intermediate node called by a leaf, all below the root host", List.of(
        new Cls("n19/R", ABS, OBJ, new String[] {"n19/M"}, PKG, null, new String[] {"n19/M", "n19/L"}, v),
        new Cls("n19/M", ABS, "n19/R", new String[] {"n19/L"}, PRIV, "n19/R", none, v),
        new Cls("n19/L", FIN, "n19/M", none, PUB, "n19/R", none, v)));
    cases.put("n20 a third class at version 54 lists both (NestMembers below 55)", List.of(
        new Cls("n20/H", PUB, OBJ, none, PUB, null, new String[] {"n20/R", "n20/L"}, Opcodes.V10),
        new Cls("n20/R", ABS, OBJ, new String[] {"n20/L"}, PRIV, "n20/H", none, v),
        new Cls("n20/L", FIN, "n20/R", none, PUB, "n20/H", none, v)));

    int agree = 0, total = 0;
    for (Map.Entry<String, List<Cls>> e : cases.entrySet()) {
      Map<String, byte[]> b = new HashMap<>();
      Map<String, Integer> acc = new HashMap<>();
      String leaf = null;
      for (Cls c : e.getValue()) {
        b.put(c.name, gen(c));
        acc.put(c.name, c.ctorAccess);
        if (c.name.endsWith("/L")) leaf = c.name;
      }
      String run = run(b, leaf);
      String nest = nest(b, leaf, false, acc);
      String linked = nest(b, leaf, true, acc);
      boolean same = run.split(":")[0].equals(nest.split(" ")[0]) && nest.split(" ")[0].equals(linked.split(" ")[0]);
      total++;
      if (same) agree++;
      System.out.println((same ? "agree   " : "DIFFER  ") + e.getKey());
      System.out.println("  run:    " + run);
      System.out.println("  nest:   " + nest);
      System.out.println("  linked: " + linked);
    }
    System.out.println("cases " + total + ", the nest test agrees with the run on " + agree);

    // The flags of an <init> (JVMS 4.6), at version 61 (the lowest a node can have, CF4) and 65: a final class F whose <init>()V
    // carries one more flag, loaded and linked, then new F().
    // A flag the format check refuses never reaches a call; one it admits must not change what the call does.
    String[][] flags = {{"static", "8"}, {"final", "16"}, {"synchronized", "32"}, {"native", "256"}, {"abstract", "1024"},
        {"strict", "2048"}, {"varargs", "128"}, {"synthetic", "4096"}, {"bridge", "64"}};
    for (int fv : new int[] {Opcodes.V17, Opcodes.V21}) for (String[] f : flags) {
      int extra = Integer.parseInt(f[1]);
      String n = "f" + (fv & 0xffff) + "/" + f[0].substring(0, 1).toUpperCase() + f[0].substring(1);
      ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
      cw.visit(fv, FIN | Opcodes.ACC_SUPER, n, null, OBJ, null);
      MethodVisitor mv = cw.visitMethod(PUB | extra, "<init>", "()V", null, null);
      if ((extra & (Opcodes.ACC_NATIVE | Opcodes.ACC_ABSTRACT)) == 0) {
        mv.visitCode();
        if ((extra & Opcodes.ACC_STATIC) == 0) mv.visitVarInsn(Opcodes.ALOAD, 0);
        if ((extra & Opcodes.ACC_STATIC) == 0) mv.visitMethodInsn(Opcodes.INVOKESPECIAL, OBJ, "<init>", "()V", false);
        mv.visitInsn(Opcodes.RETURN);
        mv.visitMaxs(0, 0);
      }
      mv.visitEnd();
      cw.visitEnd();
      Map<String, byte[]> b = Map.of(n, cw.toByteArray());
      String out;
      try {
        Class<?> c = Class.forName(n.replace('/', '.'), true, new Loader(b));
        try {
          c.getDeclaredConstructor().newInstance();
          out = "loads, links, new completes";
        } catch (java.lang.reflect.InvocationTargetException e) {
          out = "loads, links, new throws " + brief(e.getCause());
        } catch (Throwable t) {
          out = "loads, links, reflection " + brief(t);
        }
      } catch (Throwable t) {
        out = "load " + brief(t);
      }
      System.out.println("<init> v" + (fv & 0xffff) + " " + f[0] + ": " + out);
    }
  }
}
