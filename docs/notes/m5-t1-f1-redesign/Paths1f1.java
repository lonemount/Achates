import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.lang.invoke.MethodHandles;
import java.lang.invoke.MethodType;
import java.lang.management.ManagementFactory;
import java.lang.management.ThreadMXBean;
import java.net.URL;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.stream.Stream;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * The architect's measurement for M5-T1-f1's redesign (docs/notes/m5-t1-f1-redesign.md). Not a check, not the lifter.
 *
 * <p>For a class X, P(X) is the number of paths in its supertype graph that start at X (the nodes of the graph unfolded into a
 * tree): P(X) = 1 + the sum of P(Y) over X's direct superclass and direct superinterfaces, with the JDK's classes read from the
 * running JDK's image (as World reads them) and a class that is on no path counted as 1. S(X) is X with its supertypes in the index
 * (what a link of X defines from the class path, before the verifier asks for anything). W(X) is the sum of P over S(X).
 *
 * <pre>
 * --units DIR [STDLIB_JAR]  one index per fixture unit (DIR/compiler/group/part/Name), kotlinc units with the standard library
 * --jars JAR...             one index of all the jars (first entry of a name wins)
 * --cost                    HotSpot's CPU time for define-and-link of generated shapes, by W
 * </pre>
 */
public final class Paths1f1 {
  record Node(String name, String sup, String[] itfs, int major, int minor, int methods) {}

  static final Map<String, Node> JDK = new HashMap<>();
  static final Set<String> NOT_JDK = new HashSet<>();

  static Node parse(byte[] b) {
    ClassReader r = new ClassReader(b);
    int[] count = new int[1];
    r.accept(new org.objectweb.asm.ClassVisitor(Opcodes.ASM9) {
      @Override
      public MethodVisitor visitMethod(int a, String n, String d, String s, String[] e) {
        count[0]++;
        return null;
      }
    }, ClassReader.SKIP_CODE | ClassReader.SKIP_DEBUG | ClassReader.SKIP_FRAMES);
    int minor = ((b[4] & 0xff) << 8) | (b[5] & 0xff);
    int major = ((b[6] & 0xff) << 8) | (b[7] & 0xff);
    return new Node(r.getClassName(), r.getSuperName(), r.getInterfaces(), major, minor, count[0]);
  }

  static Node jdk(String n) {
    Node k = JDK.get(n);
    if (k != null || NOT_JDK.contains(n)) {
      return k;
    }
    URL u = ClassLoader.getSystemClassLoader().getResource(n + ".class");
    if (u == null || !"jrt".equals(u.getProtocol())) {
      NOT_JDK.add(n);
      return null;
    }
    try (InputStream in = u.openStream()) {
      k = parse(in.readAllBytes());
    } catch (IOException e) {
      throw new RuntimeException(e);
    }
    JDK.put(n, k);
    return k;
  }

  /** The node of n: the JDK's first (World.known), then the index. */
  static Node node(Map<String, Node> idx, String n) {
    Node k = jdk(n);
    return k != null ? k : idx.get(n);
  }

  static List<String> supers(Node k) {
    List<String> out = new ArrayList<>();
    if (k.sup() != null) {
      out.add(k.sup());
    }
    out.addAll(List.of(k.itfs()));
    return out;
  }

  static final long CAP = 1L << 60;
  static final long CYCLE = -1;

  /** P over the index and the JDK, by an iterative post-order with three colours; a cycle gives CYCLE to the classes on it and above. */
  static long p(Map<String, Node> idx, Map<String, Long> memo, String root) {
    Long have = memo.get(root);
    if (have != null) {
      return have;
    }
    Map<String, Integer> colour = new HashMap<>();
    ArrayDeque<String> stack = new ArrayDeque<>();
    stack.push(root);
    while (!stack.isEmpty()) {
      String c = stack.peek();
      if (memo.containsKey(c)) {
        stack.pop();
        continue;
      }
      Node k = node(idx, c);
      if (k == null) {
        memo.put(c, 1L);
        stack.pop();
        continue;
      }
      Integer col = colour.get(c);
      if (col == null) {
        colour.put(c, 1);
        for (String s : supers(k)) {
          if (!memo.containsKey(s)) {
            if (Integer.valueOf(1).equals(colour.get(s))) {
              memo.put(s, CYCLE); // s is on the path: a cycle
            } else {
              stack.push(s);
            }
          }
        }
      } else {
        long sum = 1;
        for (String s : supers(k)) {
          long v = memo.getOrDefault(s, CYCLE);
          if (v == CYCLE) {
            sum = CYCLE;
            break;
          }
          sum = Math.min(CAP, sum + v);
        }
        memo.put(c, sum);
        stack.pop();
      }
    }
    return memo.get(root);
  }

  /** S(X): X and its supertypes that the index has and the JDK does not. */
  static Set<String> s(Map<String, Node> idx, String x) {
    Set<String> seen = new LinkedHashSet2();
    ArrayDeque<String> todo = new ArrayDeque<>();
    todo.add(x);
    while (!todo.isEmpty()) {
      String c = todo.poll();
      if (jdk(c) != null || !idx.containsKey(c) || !seen.add(c)) {
        continue;
      }
      todo.addAll(supers(idx.get(c)));
    }
    return seen;
  }

  static final class LinkedHashSet2 extends java.util.LinkedHashSet<String> {}

  /** The longest chain of index classes from x (an iterative post-order; cycles give -1). */
  static int depth(Map<String, Node> idx, Map<String, Integer> memo, String x) {
    ArrayDeque<String> stack = new ArrayDeque<>();
    Set<String> open = new HashSet<>();
    stack.push(x);
    while (!stack.isEmpty()) {
      String c = stack.peek();
      if (memo.containsKey(c)) {
        stack.pop();
        continue;
      }
      if (jdk(c) != null || !idx.containsKey(c)) {
        memo.put(c, 0);
        stack.pop();
        continue;
      }
      if (open.add(c)) {
        for (String t : supers(idx.get(c))) {
          if (!memo.containsKey(t)) {
            if (open.contains(t)) {
              memo.put(t, -1);
            } else {
              stack.push(t);
            }
          }
        }
      } else {
        int d = 0;
        for (String t : supers(idx.get(c))) {
          int v = memo.getOrDefault(t, -1);
          if (v < 0) {
            d = -1;
            break;
          }
          d = Math.max(d, v);
        }
        memo.put(c, d < 0 ? -1 : d + 1);
        stack.pop();
      }
    }
    return memo.get(x);
  }

  static final class Stats {
    long classes;
    long maxP = 0;
    String maxPAt = "";
    long maxW = 0;
    String maxWAt = "";
    int maxS = 0;
    String maxSAt = "";
    int maxD = 0;
    String maxDAt = "";
    long cycles = 0;
    long at50 = 0;
    final TreeMap<Integer, Long> pHist = new TreeMap<>();
    final TreeMap<Integer, Long> wHist = new TreeMap<>();
    final TreeMap<String, Long> versions = new TreeMap<>();

    static int bucket(long v) {
      int b = 0;
      while (v >= 10) {
        v /= 10;
        b++;
      }
      return b;
    }

    void add(String where, Map<String, Node> idx) {
      addSubjects(where, idx, idx.keySet());
    }

    void addSubjects(String where, Map<String, Node> idx, Set<String> subjects) {
      Map<String, Long> pm = new HashMap<>();
      Map<String, Integer> dm = new HashMap<>();
      for (String x : subjects) {
        if (jdk(x) != null) {
          continue;
        }
        classes++;
        Node k = idx.get(x);
        versions.merge(k.major() + "", 1L, Long::sum);
        long p = p(idx, pm, x);
        if (p == CYCLE) {
          cycles++;
          continue;
        }
        Set<String> sx = s(idx, x);
        if (sx.stream().anyMatch(y -> idx.get(y).major() == 50)) {
          at50++;
        }
        long w = 0;
        for (String y : sx) {
          w = Math.min(CAP, w + p(idx, pm, y));
        }
        int d = depth(idx, dm, x);
        pHist.merge(bucket(p), 1L, Long::sum);
        wHist.merge(bucket(w), 1L, Long::sum);
        if (p > maxP) {
          maxP = p;
          maxPAt = where + x;
        }
        if (w > maxW) {
          maxW = w;
          maxWAt = where + x;
        }
        if (sx.size() > maxS) {
          maxS = sx.size();
          maxSAt = where + x;
        }
        if (d > maxD) {
          maxD = d;
          maxDAt = where + x;
        }
      }
    }

    void print(String title) {
      System.out.println("== " + title);
      System.out.println("classes " + classes + "; majors " + versions + "; on a supertype cycle " + cycles
          + "; whose link verifies a class of major 50 (G6: itself or a supertype on the class path) " + at50);
      System.out.println("max P " + maxP + " at " + maxPAt);
      System.out.println("max W (sum of P over S) " + maxW + " at " + maxWAt);
      System.out.println("max |S| " + maxS + " at " + maxSAt);
      System.out.println("max depth (longest chain of index classes) " + maxD + " at " + maxDAt);
      System.out.println("P by decade (10^k <= P < 10^(k+1)): " + pHist);
      System.out.println("W by decade: " + wHist);
    }
  }

  static void readJar(Path jar, Map<String, Node> idx) throws IOException {
    try (ZipFile z = new ZipFile(jar.toFile())) {
      for (ZipEntry e : java.util.Collections.list(z.entries())) {
        String n = e.getName();
        if (!n.endsWith(".class") || n.startsWith("META-INF/") || n.endsWith("module-info.class") || n.endsWith("package-info.class")) {
          continue;
        }
        try (InputStream in = z.getInputStream(e)) {
          byte[] b = in.readAllBytes();
          Node k;
          try {
            k = parse(b);
          } catch (RuntimeException ex) {
            continue;
          }
          idx.putIfAbsent(k.name(), k);
        }
      }
    }
  }

  static void readJarBytes(Path jar, Map<String, byte[]> out) throws IOException {
    try (ZipFile z = new ZipFile(jar.toFile())) {
      for (ZipEntry e : java.util.Collections.list(z.entries())) {
        String n = e.getName();
        if (!n.endsWith(".class") || n.startsWith("META-INF/") || n.endsWith("module-info.class") || n.endsWith("package-info.class")) {
          continue;
        }
        try (InputStream in = z.getInputStream(e)) {
          byte[] b = in.readAllBytes();
          try {
            out.putIfAbsent(parse(b).name(), b);
          } catch (RuntimeException ex) {
            // not a class file ASM reads: left out of the measurement
          }
        }
      }
    }
  }

  static void readDirBytes(Path dir, Map<String, byte[]> out) throws IOException {
    try (Stream<Path> s = Files.walk(dir)) {
      for (Path f : s.filter(p -> p.toString().endsWith(".class")).sorted().toList()) {
        if (!f.getFileName().toString().equals("module-info.class")) {
          byte[] b = Files.readAllBytes(f);
          out.putIfAbsent(parse(b).name(), b);
        }
      }
    }
  }

  static void readDir(Path dir, Map<String, Node> idx) throws IOException {
    try (Stream<Path> s = Files.walk(dir)) {
      for (Path f : s.filter(p -> p.toString().endsWith(".class")).sorted().toList()) {
        if (f.getFileName().toString().equals("module-info.class")) {
          continue;
        }
        Node k = parse(Files.readAllBytes(f));
        idx.putIfAbsent(k.name(), k);
      }
    }
  }

  // ---- cost: HotSpot's define-and-link by W --------------------------------------------------------------------------------

  static byte[] iface(String name, String[] supers, int defaults, int abstracts) {
    ClassWriter cw = new ClassWriter(0);
    cw.visit(Opcodes.V21, Opcodes.ACC_PUBLIC | Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT, name, null, "java/lang/Object", supers);
    for (int i = 0; i < defaults; i++) {
      MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "d" + i, "()V", null, null);
      mv.visitCode();
      mv.visitInsn(Opcodes.RETURN);
      mv.visitMaxs(0, 1);
      mv.visitEnd();
    }
    for (int i = 0; i < abstracts; i++) {
      cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_ABSTRACT, "a" + i, "()V", null, null).visitEnd();
    }
    cw.visitEnd();
    return cw.toByteArray();
  }

  static byte[] cls(String name, String sup, String[] itfs) {
    ClassWriter cw = new ClassWriter(0);
    cw.visit(Opcodes.V21, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, sup, itfs);
    MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "()V", null, null);
    mv.visitCode();
    mv.visitVarInsn(Opcodes.ALOAD, 0);
    mv.visitMethodInsn(Opcodes.INVOKESPECIAL, sup, "<init>", "()V", false);
    mv.visitInsn(Opcodes.RETURN);
    mv.visitMaxs(1, 1);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  /** Supertypes first, from the index, with a seen set; then link the target as JvmVerifier.linkClass does. */
  static final class WorkList extends ClassLoader {
    final Map<String, byte[]> index;

    WorkList(Map<String, byte[]> index) {
      super("paths1f1", ClassLoader.getPlatformClassLoader());
      this.index = index;
    }

    @Override
    protected Class<?> loadClass(String name, boolean resolve) throws ClassNotFoundException {
      synchronized (getClassLoadingLock(name)) {
        Class<?> c = findLoadedClass(name);
        if (c != null) {
          return c;
        }
        String in = name.replace('.', '/');
        if (!index.containsKey(in)) {
          return getParent().loadClass(name);
        }
        List<String> order = new ArrayList<>();
        Set<String> seen = new HashSet<>();
        ArrayDeque<Object[]> todo = new ArrayDeque<>();
        todo.push(new Object[] {in, false});
        while (!todo.isEmpty()) {
          Object[] top = todo.pop();
          String x = (String) top[0];
          if ((Boolean) top[1]) {
            order.add(x);
            continue;
          }
          if (!seen.add(x) || findLoadedClass(x.replace('/', '.')) != null) {
            continue;
          }
          todo.push(new Object[] {x, true});
          for (String y : supers(parse(index.get(x)))) {
            if (index.containsKey(y) && !seen.contains(y)) {
              todo.push(new Object[] {y, false});
            }
          }
        }
        for (String x : order) {
          byte[] b = index.get(x);
          defineClass(x.replace('/', '.'), b, 0, b.length);
        }
        return findLoadedClass(name);
      }
    }
  }

  /** G1 to G4 as the redesign states them: image first, then the index, supertypes first; W = the sum of P over what it defines. */
  static final class Counting extends ClassLoader {
    final Map<String, byte[]> bytes;
    final Map<String, Node> idx;
    final Map<String, Long> pm;
    long w;
    int defined;
    long maxP;

    Counting(Map<String, byte[]> bytes, Map<String, Node> idx, Map<String, Long> pm) {
      super("paths1f1-count", ClassLoader.getPlatformClassLoader());
      this.bytes = bytes;
      this.idx = idx;
      this.pm = pm;
    }

    @Override
    protected Class<?> loadClass(String name, boolean resolve) throws ClassNotFoundException {
      synchronized (getClassLoadingLock(name)) {
        Class<?> c = findLoadedClass(name);
        if (c != null) {
          return c;
        }
        String in = name.replace('.', '/');
        if (jdk(in) != null) {
          return getParent().loadClass(name);
        }
        if (!bytes.containsKey(in) || in.startsWith("java/")) {
          throw new ClassNotFoundException(name);
        }
        List<String> order = new ArrayList<>();
        Set<String> seen = new HashSet<>();
        ArrayDeque<Object[]> todo = new ArrayDeque<>();
        todo.push(new Object[] {in, false});
        while (!todo.isEmpty()) {
          Object[] top = todo.pop();
          String x = (String) top[0];
          if ((Boolean) top[1]) {
            order.add(x);
            continue;
          }
          if (!seen.add(x) || findLoadedClass(x.replace('/', '.')) != null) {
            continue;
          }
          todo.push(new Object[] {x, true});
          for (String y : supers(idx.get(x))) {
            if (jdk(y) == null && bytes.containsKey(y) && !seen.contains(y)) {
              todo.push(new Object[] {y, false});
            }
          }
        }
        for (String x : order) {
          long p = p(idx, pm, x);
          if (p == CYCLE) {
            throw new ClassCircularityError(x);
          }
          w += p;
          defined++;
          maxP = Math.max(maxP, p);
          byte[] b = bytes.get(x);
          defineClass(x.replace('/', '.'), b, 0, b.length);
        }
        return findLoadedClass(name);
      }
    }
  }

  /** --links: Link(T) for every class T of the index (L12's link of its own class), each in a fresh counting loader. */
  static void links(String title, Map<String, byte[]> bytes, Set<String> subjects) throws Exception {
    Map<String, Node> idx = nodes(bytes);
    Map<String, Long> pm = new HashMap<>();
    TreeMap<Integer, Long> wHist = new TreeMap<>();
    TreeMap<String, Long> outcomes = new TreeMap<>();
    long maxW = 0, maxCount = 0, maxPa = 0;
    String maxWAt = "", maxCountAt = "";
    ThreadMXBean mx = ManagementFactory.getThreadMXBean();
    long cpu0 = mx.getCurrentThreadCpuTime();
    for (String t : subjects) {
      if (jdk(t) != null || t.startsWith("java/")) {
        continue;
      }
      Counting l = new Counting(bytes, idx, pm);
      String outcome;
      try {
        Class<?> c = Class.forName(t.replace('/', '.'), false, l);
        MethodHandles.Lookup lookup = MethodHandles.privateLookupIn(c, MethodHandles.lookup());
        lookup.findVirtual(c, "getClass", MethodType.methodType(Class.class));
        outcome = "links";
      } catch (Throwable e) {
        Throwable r = e;
        while (r.getCause() != null && !(r instanceof LinkageError)) {
          r = r.getCause();
        }
        outcome = "not linked: " + r.getClass().getSimpleName();
      }
      outcomes.merge(outcome, 1L, Long::sum);
      wHist.merge(Stats.bucket(l.w), 1L, Long::sum);
      if (l.w > maxW) {
        maxW = l.w;
        maxWAt = t;
      }
      if (l.defined > maxCount) {
        maxCount = l.defined;
        maxCountAt = t;
      }
      maxPa = Math.max(maxPa, l.maxP);
    }
    long cpu = mx.getCurrentThreadCpuTime() - cpu0;
    System.out.println("== " + title);
    System.out.println("links " + outcomes + "; CPU " + String.format("%.1f", cpu / 1e9) + " s");
    System.out.println("max W of a link (the sum of P over every class it defines, the verifier's included) " + maxW + " at " + maxWAt);
    System.out.println("max classes a link defines " + maxCount + " at " + maxCountAt + "; max P of a class a link defines " + maxPa);
    System.out.println("W by decade: " + wHist);
  }

  record Cost(long defineNs, long linkNs, String error) {}

  static long stack = 8L << 20;

  static Cost cost(Map<String, byte[]> index, String target) throws Exception {
    ThreadMXBean mx = ManagementFactory.getThreadMXBean();
    Cost[] out = new Cost[1];
    Thread t = new Thread(null, () -> {
      long t0 = mx.getCurrentThreadCpuTime();
      try {
        WorkList l = new WorkList(index);
        Class<?> c = Class.forName(target.replace('/', '.'), false, l);
        long t1 = mx.getCurrentThreadCpuTime();
        MethodHandles.privateLookupIn(c, MethodHandles.lookup()).findVirtual(c, "getClass", MethodType.methodType(Class.class));
        long t2 = mx.getCurrentThreadCpuTime();
        out[0] = new Cost(t1 - t0, t2 - t1, null);
      } catch (Throwable e) {
        out[0] = new Cost(mx.getCurrentThreadCpuTime() - t0, 0, e.toString());
      }
    }, "paths1f1", stack);
    t.start();
    t.join();
    return out[0];
  }

  static Map<String, Node> nodes(Map<String, byte[]> index) {
    Map<String, Node> out = new HashMap<>();
    index.forEach((k, v) -> out.put(k, parse(v)));
    return out;
  }

  static long w(Map<String, byte[]> index, String target) {
    Map<String, Node> idx = nodes(index);
    Map<String, Long> pm = new HashMap<>();
    long w = 0;
    for (String y : s(idx, target)) {
      w += p(idx, pm, y);
    }
    return w;
  }

  static void report(String shape, Map<String, byte[]> index, String target) throws Exception {
    Map<String, Node> idx = nodes(index);
    long p = p(idx, new HashMap<>(), target);
    long w = w(index, target);
    Cost c = cost(index, target);
    System.out.printf("%-58s classes %5d  P %9d  W %10d  define %8.3f s  link %7.3f s%s%n", shape, index.size(), p, w, c.defineNs() / 1e9,
        c.linkNs() / 1e9, c.error() == null ? "" : "  (" + c.error() + ")");
  }

  /** Interfaces A_k, B_k extend A_{k-1}, B_{k-1}; A_0 has the defaults and abstracts; the subject class implements A_n, B_n. */
  static String ladder(Map<String, byte[]> idx, String tag, int n, int defaults, int abstracts) {
    idx.put(tag + "/A0", iface(tag + "/A0", new String[0], defaults, abstracts));
    idx.put(tag + "/B0", iface(tag + "/B0", new String[0], 0, 0));
    for (int k = 1; k <= n; k++) {
      String[] s = {tag + "/A" + (k - 1), tag + "/B" + (k - 1)};
      idx.put(tag + "/A" + k, iface(tag + "/A" + k, s, 0, 0));
      idx.put(tag + "/B" + k, iface(tag + "/B" + k, s, 0, 0));
    }
    idx.put(tag + "/S", cls(tag + "/S", "java/lang/Object", new String[] {tag + "/A" + n, tag + "/B" + n}));
    return tag + "/S";
  }

  static String ifaceChain(Map<String, byte[]> idx, String tag, int n) {
    idx.put(tag + "/I0", iface(tag + "/I0", new String[0], 0, 0));
    for (int k = 1; k < n; k++) {
      idx.put(tag + "/I" + k, iface(tag + "/I" + k, new String[] {tag + "/I" + (k - 1)}, 0, 0));
    }
    idx.put(tag + "/S", cls(tag + "/S", "java/lang/Object", new String[] {tag + "/I" + (n - 1)}));
    return tag + "/S";
  }

  static String superChain(Map<String, byte[]> idx, String tag, int n) {
    idx.put(tag + "/C0", cls(tag + "/C0", "java/lang/Object", new String[0]));
    for (int k = 1; k < n; k++) {
      idx.put(tag + "/C" + k, cls(tag + "/C" + k, tag + "/C" + (k - 1), new String[0]));
    }
    return tag + "/C" + (n - 1);
  }

  /** I_k extends every I_j, j < k; the subject implements I_{n-1}. */
  static String allEarlier(Map<String, byte[]> idx, String tag, int n, int defaults) {
    for (int k = 0; k < n; k++) {
      String[] s = new String[k];
      for (int j = 0; j < k; j++) {
        s[j] = tag + "/I" + j;
      }
      idx.put(tag + "/I" + k, iface(tag + "/I" + k, s, k == 0 ? defaults : 0, 0));
    }
    idx.put(tag + "/S", cls(tag + "/S", "java/lang/Object", new String[] {tag + "/I" + (n - 1)}));
    return tag + "/S";
  }

  public static void main(String[] a) throws Exception {
    switch (a[0]) {
      case "--units" -> {
        Path root = Path.of(a[1]);
        Map<String, Node> stdlib = new LinkedHashMap<>();
        if (a.length > 2) {
          readJar(Path.of(a[2]), stdlib);
        }
        Stats all = new Stats();
        int units = 0;
        try (Stream<Path> s = Files.walk(root, 4)) {
          for (Path u : s.filter(p -> root.relativize(p).getNameCount() == 4 && Files.isDirectory(p)).sorted().toList()) {
            Map<String, Node> idx = new LinkedHashMap<>();
            readDir(u, idx);
            if (root.relativize(u).getName(0).toString().equals("kotlinc")) {
              Set<String> own = new HashSet<>(idx.keySet()); // the unit's own classes are the subjects; the stdlib's are --jars'
              stdlib.forEach(idx::putIfAbsent);
              all.addSubjects(root.relativize(u) + ": ", idx, own);
            } else {
              all.add(root.relativize(u) + ": ", idx);
            }
            units++;
          }
        }
        all.print("the record: " + units + " units of " + root + (a.length > 2 ? ", kotlinc units with " + a[2] : ""));
      }
      case "--jars" -> {
        Map<String, Node> idx = new LinkedHashMap<>();
        for (int i = 1; i < a.length; i++) {
          readJar(Path.of(a[i]), idx);
        }
        Stats st = new Stats();
        st.add("", idx);
        st.print((a.length - 1) + " jar(s), one index");
      }
      case "--links" -> {
        Map<String, byte[]> bytes = new LinkedHashMap<>();
        for (int i = 1; i < a.length; i++) {
          readJarBytes(Path.of(a[i]), bytes);
        }
        links((a.length - 1) + " jar(s), one index: Link(T) for each class", bytes, new java.util.TreeSet<>(bytes.keySet()));
      }
      case "--links-units" -> {
        Path root = Path.of(a[1]);
        Map<String, byte[]> stdlib = new LinkedHashMap<>();
        readJarBytes(Path.of(a[2]), stdlib);
        Map<String, byte[]> all = new LinkedHashMap<>();
        // every unit alone, its own classes the subjects; the results are summed by printing one block per compiler
        try (Stream<Path> st = Files.walk(root, 4)) {
          List<Path> units = st.filter(p -> root.relativize(p).getNameCount() == 4 && Files.isDirectory(p)).sorted().toList();
          long maxW = 0;
          String at = "";
          TreeMap<String, Long> outcomes = new TreeMap<>();
          for (Path u : units) {
            Map<String, byte[]> bytes = new LinkedHashMap<>();
            readDirBytes(u, bytes);
            Set<String> own = new java.util.TreeSet<>(bytes.keySet());
            if (root.relativize(u).getName(0).toString().equals("kotlinc")) {
              stdlib.forEach(bytes::putIfAbsent);
            }
            Map<String, Node> idx = nodes(bytes);
            Map<String, Long> pm = new HashMap<>();
            for (String t : own) {
              if (jdk(t) != null || t.startsWith("java/")) {
                continue;
              }
              Counting l = new Counting(bytes, idx, pm);
              String outcome;
              try {
                Class<?> c = Class.forName(t.replace('/', '.'), false, l);
                MethodHandles.privateLookupIn(c, MethodHandles.lookup()).findVirtual(c, "getClass", MethodType.methodType(Class.class));
                outcome = "links";
              } catch (Throwable e) {
                outcome = "not linked";
              }
              outcomes.merge(outcome, 1L, Long::sum);
              if (l.w > maxW) {
                maxW = l.w;
                at = root.relativize(u) + ": " + t + " (" + l.defined + " classes)";
              }
            }
          }
          System.out.println("== the record, " + units.size() + " units: Link(T) for each class of a unit, over the unit (kotlinc's with the stdlib)");
          System.out.println("links " + outcomes);
          System.out.println("max W of a link " + maxW + " at " + at);
        }
      }
      case "--depth" -> {
        // N2: the deepest chain under W_L, linked on a thread of the given KiB (a child JVM: a native overflow kills it). Run it
        // under `ulimit -c 1`: a core_pattern that pipes to a handler ignores a limit of 0.
        stack = Long.parseLong(a[3]) << 10;
        int n = Integer.parseInt(a[2]);
        Map<String, byte[]> idx = new LinkedHashMap<>();
        String t = a[1].equals("super") ? superChain(idx, "d" + n, n) : ifaceChain(idx, "d" + n, n);
        Cost c = cost(idx, t);
        System.out.println(a[1] + " chain of " + n + " (W " + w(idx, t) + ") on a thread of " + a[3] + " KiB: "
            + (c.error() == null ? "links" : c.error()));
      }
      case "--cost" -> {
        int scale = a.length > 1 ? Integer.parseInt(a[1]) : 1;
        // warm the JVM's define-and-link path
        for (int i = 0; i < 20; i++) {
          Map<String, byte[]> idx = new LinkedHashMap<>();
          cost(idx, superChain(idx, "warm" + i, 20));
        }
        for (int n : new int[] {10, 12, 14, 15, 16, 18}) {
          Map<String, byte[]> idx = new LinkedHashMap<>();
          report("ladder n=" + n + ", one default method", idx, ladder(idx, "ld" + n, n, 1, 0));
        }
        for (int n : new int[] {10, 12, 14, 16}) {
          Map<String, byte[]> idx = new LinkedHashMap<>();
          report("ladder n=" + n + ", no default method", idx, ladder(idx, "ln" + n, n, 0, 0));
        }
        for (int m : new int[] {10, 100, 1000}) {
          for (int n : new int[] {8, 10, 12}) {
            Map<String, byte[]> idx = new LinkedHashMap<>();
            report("ladder n=" + n + ", one default and " + m + " abstract methods", idx, ladder(idx, "lm" + m + "x" + n, n, 1, m));
          }
        }
        for (int m : new int[] {10, 100, 1000}) {
          for (int n : new int[] {8, 10, 12}) {
            Map<String, byte[]> idx = new LinkedHashMap<>();
            report("ladder n=" + n + ", " + m + " default methods", idx, ladder(idx, "lD" + m + "x" + n, n, m, 0));
          }
        }
        for (int n : new int[] {100, 256, 362, 512, 1024}) {
          Map<String, byte[]> idx = new LinkedHashMap<>();
          report("interface chain of " + n, idx, ifaceChain(idx, "ic" + n, n));
        }
        for (int n : new int[] {100, 256, 362, 512, 1024}) {
          Map<String, byte[]> idx = new LinkedHashMap<>();
          report("superclass chain of " + n, idx, superChain(idx, "sc" + n, n));
        }
        for (int n : new int[] {8, 12, 14, 16}) {
          Map<String, byte[]> idx = new LinkedHashMap<>();
          report("all-earlier interfaces n=" + n + ", one default", idx, allEarlier(idx, "ae" + n, n, 1));
        }
      }
      default -> throw new IllegalArgumentException(a[0]);
    }
  }
}
