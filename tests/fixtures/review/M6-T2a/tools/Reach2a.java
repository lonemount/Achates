package review;

import java.io.IOException;
import java.io.InputStream;
import java.io.UncheckedIOException;
import java.nio.file.Path;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Deque;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.jar.JarFile;
import java.util.zip.ZipEntry;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldInsnNode;
import org.objectweb.asm.tree.InvokeDynamicInsnNode;
import org.objectweb.asm.tree.LdcInsnNode;
import org.objectweb.asm.tree.MethodInsnNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.TypeInsnNode;

/**
 * Reviewer probe of M6-T2a, step 0, round 2 (docs/reviews/M6-T2a.md): the code of the pinned standard library that a K row, one of
 * L29's three calls or KS4's constructor can run, at method granularity, as an over-approximation. From the roots: every invoke
 * target resolved in the jar (a virtual or interface call adds the resolved method and every override in a jar subclass of the
 * owner); the static initializer of every class whose static member, constructor or static method the reach uses, and of its jar
 * superclasses; and, for every jar class the reach instantiates or initializes, each of its methods that overrides a method of an
 * image superclass or superinterface (the image may call it back). Image methods are closed by P2 and are not expanded. The
 * result lists the reached methods and classes, every string and class constant, every invokedynamic and every call of a
 * reflective loader (Class.forName, ClassLoader.loadClass, ServiceLoader, newInstance, Method.invoke, MethodHandles) in the reach:
 * the names that "a name that reflection loads" (KU3) could add. Not a fixture; a helper of tools/P2k2a.java.
 */
final class Reach2a {
  private final Map<String, byte[]> raw = new TreeMap<>();
  private final Map<String, ClassNode> nodes = new HashMap<>();
  private final Map<String, List<String>> subtypes = new HashMap<>();
  private final ClassLoader platform = ClassLoader.getPlatformClassLoader();
  private final Set<String> reached = new TreeSet<>();
  private final Set<String> classes = new TreeSet<>();
  private final Set<String> initialized = new TreeSet<>();
  private final Set<String> strings = new TreeSet<>();
  private final Set<String> reflective = new TreeSet<>();
  private final Set<String> indy = new TreeSet<>();
  private final Set<String> imageCalls = new TreeSet<>();
  private final Set<String> overrides = new TreeSet<>();
  private final Deque<String> work = new ArrayDeque<>();

  private Reach2a(Path jar) throws IOException {
    try (JarFile j = new JarFile(jar.toFile(), false)) {
      for (var e = j.entries(); e.hasMoreElements();) {
        ZipEntry z = e.nextElement();
        String n = z.getName();
        if (n.endsWith(".class") && !n.startsWith("META-INF/")) {
          raw.put(n.substring(0, n.length() - 6), j.getInputStream(z).readAllBytes());
        }
      }
    }
    for (String n : raw.keySet()) {
      ClassNode c = node(n);
      if (c.superName != null) {
        subtypes.computeIfAbsent(c.superName, k -> new ArrayList<>()).add(n);
      }
      for (String i : c.interfaces) {
        subtypes.computeIfAbsent(i, k -> new ArrayList<>()).add(n);
      }
    }
  }

  /** The lines of the reach from {@code roots} ({@code owner.name(desc)...}, class-file spelling) over the jar. */
  static List<String> run(Path jar, List<String> roots) throws IOException {
    Reach2a r = new Reach2a(jar);
    for (String root : roots) {
      String owner = root.substring(0, root.lastIndexOf('.', root.indexOf('(')));
      r.add(owner, root.substring(owner.length() + 1, root.indexOf('(')), root.substring(root.indexOf('(')));
      r.init(owner);
    }
    while (!r.work.isEmpty()) {
      String m = r.work.poll();
      String owner = m.substring(0, m.lastIndexOf('.', m.indexOf('(')));
      MethodNode mn = r.method(owner, m.substring(owner.length() + 1, m.indexOf('(')), m.substring(m.indexOf('(')));
      if (mn == null || mn.instructions == null) {
        continue;
      }
      for (AbstractInsnNode in : mn.instructions) {
        if (in instanceof MethodInsnNode mi) {
          r.call(mi, m);
        } else if (in instanceof FieldInsnNode fi && (fi.getOpcode() == Opcodes.GETSTATIC || fi.getOpcode() == Opcodes.PUTSTATIC)) {
          r.init(fi.owner);
        } else if (in instanceof TypeInsnNode ti && ti.getOpcode() == Opcodes.NEW) {
          r.init(ti.desc);
          r.instantiated(ti.desc);
        } else if (in instanceof LdcInsnNode l && l.cst instanceof String s) {
          r.strings.add("\"" + s + "\" <- " + m);
        } else if (in instanceof LdcInsnNode l && l.cst instanceof Type t) {
          r.strings.add("class " + t + " <- " + m);
        } else if (in instanceof InvokeDynamicInsnNode id) {
          r.indy.add(id.name + id.desc + " <- " + m);
        }
      }
    }
    List<String> out = new ArrayList<>();
    out.add("reach " + r.reached.size() + " methods of " + r.classes.size() + " jar classes (" + r.initialized.size() + " initialized), " + r.imageCalls.size() + " distinct image targets, "
        + r.overrides.size() + " overrides of image methods, " + r.strings.size() + " string or class constants, " + r.indy.size() + " invokedynamic, " + r.reflective.size() + " reflective loaders");
    for (String s : r.reached) {
      out.add("reach method " + s);
    }
    for (String s : r.classes) {
      out.add("reach class " + s + (r.initialized.contains(s) ? " (initialized)" : ""));
    }
    for (String s : r.imageCalls) {
      out.add("reach image " + s);
    }
    for (String s : r.strings) {
      out.add("reach constant " + s);
    }
    for (String s : r.indy) {
      out.add("reach invokedynamic " + s);
    }
    for (String s : r.reflective) {
      out.add("reach REFLECTIVE " + s);
    }
    return out;
  }

  private ClassNode node(String n) {
    return nodes.computeIfAbsent(n, k -> {
      ClassNode c = new ClassNode();
      new ClassReader(raw.get(k)).accept(c, ClassReader.SKIP_FRAMES);
      return c;
    });
  }

  private MethodNode method(String owner, String name, String desc) {
    for (MethodNode m : node(owner).methods) {
      if (m.name.equals(name) && m.desc.equals(desc)) {
        return m;
      }
    }
    return null;
  }

  /** The jar class that declares name/desc, from owner up its superclasses and interfaces, or null when the image declares it first. */
  private String declaring(String owner, String name, String desc) {
    if (!raw.containsKey(owner)) {
      return null;
    }
    if (method(owner, name, desc) != null) {
      return owner;
    }
    ClassNode c = node(owner);
    if (c.superName != null) {
      String d = declaring(c.superName, name, desc);
      if (d != null) {
        return d;
      }
    }
    for (String i : c.interfaces) {
      String d = declaring(i, name, desc);
      if (d != null) {
        return d;
      }
    }
    return null;
  }

  private void add(String owner, String name, String desc) {
    if (!raw.containsKey(owner)) {
      imageCalls.add(owner + "." + name + desc);
      return;
    }
    String m = owner + "." + name + desc;
    if (reached.add(m)) {
      work.add(m);
      classes.add(owner);
    }
  }

  private void init(String c) {
    if (!raw.containsKey(c) || !initialized.add(c)) {
      return;
    }
    classes.add(c);
    if (method(c, "<clinit>", "()V") != null) {
      add(c, "<clinit>", "()V");
    }
    ClassNode n = node(c);
    if (n.superName != null) {
      init(n.superName);
    }
    instantiated(c);
  }

  /** A jar class the reach holds an object of: its overrides of image methods may be called by the image. */
  private void instantiated(String c) {
    if (!raw.containsKey(c)) {
      return;
    }
    classes.add(c);
    for (MethodNode m : node(c).methods) {
      if ((m.access & (Opcodes.ACC_STATIC | Opcodes.ACC_PRIVATE)) != 0 || m.name.startsWith("<")) {
        continue;
      }
      if (imageDeclares(node(c), m.name, m.desc)) {
        overrides.add(c + "." + m.name + m.desc);
        add(c, m.name, m.desc);
      }
    }
  }

  private boolean imageDeclares(ClassNode c, String name, String desc) {
    List<String> supers = new ArrayList<>();
    if (c.superName != null) {
      supers.add(c.superName);
    }
    supers.addAll(c.interfaces);
    for (String s : supers) {
      if (raw.containsKey(s)) {
        if (imageDeclares(node(s), name, desc)) {
          return true;
        }
        continue;
      }
      try (InputStream in = platform.getResourceAsStream(s + ".class")) {
        if (in == null) {
          continue;
        }
        ClassNode sn = new ClassNode();
        new ClassReader(in).accept(sn, ClassReader.SKIP_CODE);
        for (MethodNode m : sn.methods) {
          if (m.name.equals(name) && m.desc.equals(desc) && (m.access & Opcodes.ACC_PRIVATE) == 0) {
            return true;
          }
        }
        if (imageDeclares(sn, name, desc)) {
          return true;
        }
      } catch (IOException e) {
        throw new UncheckedIOException(e);
      }
    }
    return false;
  }

  private void call(MethodInsnNode mi, String from) {
    String o = mi.owner.startsWith("[") ? "java/lang/Object" : mi.owner;
    boolean loader = o.equals("java/lang/Class") && (mi.name.equals("forName") || mi.name.equals("newInstance"))
        || o.equals("java/lang/ClassLoader") && mi.name.equals("loadClass")
        || o.startsWith("java/util/ServiceLoader")
        || o.equals("java/lang/reflect/Constructor") && mi.name.equals("newInstance")
        || o.equals("java/lang/reflect/Method") && mi.name.equals("invoke")
        || o.startsWith("java/lang/invoke/MethodHandle");
    if (loader) {
      reflective.add(o + "." + mi.name + mi.desc + " <- " + from);
    }
    String d = declaring(o, mi.name, mi.desc);
    if (d == null) {
      imageCalls.add(o + "." + mi.name + mi.desc);
      if (raw.containsKey(o)) {
        init(o);
      }
      return;
    }
    if (mi.getOpcode() == Opcodes.INVOKESTATIC) {
      init(d);
    }
    add(d, mi.name, mi.desc);
    if (mi.getOpcode() == Opcodes.INVOKEVIRTUAL || mi.getOpcode() == Opcodes.INVOKEINTERFACE) {
      Deque<String> subs = new ArrayDeque<>(subtypes.getOrDefault(o, List.of()));
      Set<String> seen = new HashSet<>();
      while (!subs.isEmpty()) {
        String s = subs.poll();
        if (!seen.add(s)) {
          continue;
        }
        if (method(s, mi.name, mi.desc) != null) {
          add(s, mi.name, mi.desc);
        }
        subs.addAll(subtypes.getOrDefault(s, List.of()));
      }
    }
  }
}
