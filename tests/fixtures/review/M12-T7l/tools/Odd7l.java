package achates.jvmrun;

import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.jar.JarEntry;
import java.util.jar.JarOutputStream;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * Reviewer tool for M12-T7l, round 3 (no fixture marker). The preparation ({@code RunShape.prepareClassFamily}) loads and links the classes that
 * an owner's class file names, and "never fails": what does not load or link is left to the call. Round 2 found one family it let out (the class
 * loader's unchecked refusal). This holds every family, with class files made here by ASM:
 * <ol>
 *   <li><b>refused classes</b>: an owner {@code Use<k>} whose {@code use()} calls {@code f()} of a class that the class loader or the JVM refuses
 *       (a prohibited package, a truncated file, a file of another name, a body the verifier refuses, a class-file version of the future, an absent
 *       superclass, a final superclass, a superclass cycle, an initializer that throws, an interface, an absent method), and a sound one. On a new
 *       class loader, {@code use()} is called twice without the preparation: that is the JVM's own answer. On another new class loader the
 *       preparation of the owner runs first: it throws nothing, and the two calls give the same two answers.</li>
 *   <li><b>unusual names</b>: an owner whose constant pool names a class with an unusual name (a NUL, a lone surrogate, a space, a percent sign, a
 *       colon, a backslash, a line end, a name of 65,000 characters, 30,000 segments, and the names the JVM's format check refuses). The
 *       preparation looks for the companion of each by resource name outside its {@code try}; it throws nothing, from a class directory and from
 *       a jar.</li>
 * </ol>
 * Usage: {@code Odd7l <empty scratch directory>}. Prints each family's answers, {@code FAIL} lines and one summary line; exit 1 on any failure.
 */
public final class Odd7l {
  private static final List<String> bad = new ArrayList<>();
  private static Method prepare;
  private static Method reader;

  public static void main(String[] args) throws Exception {
    Path dir = Path.of(args[0], "cls");
    try {
      prepare = RunShape.class.getDeclaredMethod("prepareClassFamily", String.class, ClassLoader.class);
      prepare.setAccessible(true);
      reader = RunShape.class.getDeclaredMethod("referencedClasses", String.class, ClassLoader.class);
      reader.setAccessible(true);
    } catch (NoSuchMethodException e) {
      System.out.println("FAIL RunShape has no prepareClassFamily(String, ClassLoader) or no referencedClasses(String, ClassLoader)");
      System.exit(1);
    }
    int families = refused(dir);
    int names = unusual(dir, Path.of(args[0], "odd.jar"));
    for (String line : bad) System.out.println("FAIL " + line);
    System.out.println((bad.isEmpty() ? "ok   " : "FAIL ") + "the preparation throws nothing and changes no later answer: " + families
        + " refused or sound classes, each called twice with and without it; " + names + " unusual names from a directory and from a jar"
        + (bad.isEmpty() ? "" : "; " + bad.size() + " failures"));
    System.exit(bad.isEmpty() ? 0 : 1);
  }

  // ---- 1. refused classes -------------------------------------------------------------------------------------------------------------------

  private static int refused(Path dir) throws Exception {
    // family -> the class name used; the files are written by make().
    var families = new LinkedHashMap<String, String>();
    families.put("sound", "odd7l/Sound");
    families.put("prohibited", "java/x7l/Bad");
    families.put("truncated", "odd7l/Cut");
    families.put("misnamed", "odd7l/Mis");
    families.put("verify", "odd7l/Ver");
    families.put("version", "odd7l/Fut");
    families.put("nosuper", "odd7l/NoSup");
    families.put("finalsuper", "odd7l/FinSup");
    families.put("cycle", "odd7l/CycA");
    families.put("clinit", "odd7l/Init");
    families.put("interface", "odd7l/Itf");
    families.put("nomethod", "odd7l/NoF");
    families.put("absent", "odd7l/Absent");

    write(dir, "odd7l/Sound", target("odd7l/Sound", "java/lang/Object", Opcodes.V21, 0, true, false, true));
    write(dir, "java/x7l/Bad", target("java/x7l/Bad", "java/lang/Object", Opcodes.V21, 0, true, false, true));
    byte[] whole = target("odd7l/Cut", "java/lang/Object", Opcodes.V21, 0, true, false, true);
    write(dir, "odd7l/Cut", java.util.Arrays.copyOf(whole, whole.length / 2));
    write(dir, "odd7l/Mis", target("odd7l/Other", "java/lang/Object", Opcodes.V21, 0, true, false, true));
    write(dir, "odd7l/Ver", target("odd7l/Ver", "java/lang/Object", Opcodes.V21, 0, false, false, true));
    write(dir, "odd7l/Fut", target("odd7l/Fut", "java/lang/Object", 99, 0, true, false, true));
    write(dir, "odd7l/NoSup", target("odd7l/NoSup", "odd7l/Gone", Opcodes.V21, 0, true, false, true));
    write(dir, "odd7l/FinSup", target("odd7l/FinSup", "java/lang/String", Opcodes.V21, 0, true, false, true));
    write(dir, "odd7l/CycA", target("odd7l/CycA", "odd7l/CycB", Opcodes.V21, 0, true, false, true));
    write(dir, "odd7l/CycB", target("odd7l/CycB", "odd7l/CycA", Opcodes.V21, 0, true, false, true));
    write(dir, "odd7l/Init", target("odd7l/Init", "java/lang/Object", Opcodes.V21, 0, true, true, true));
    write(dir, "odd7l/Itf", target("odd7l/Itf", "java/lang/Object", Opcodes.V21, Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT, true, false, true));
    write(dir, "odd7l/NoF", target("odd7l/NoF", "java/lang/Object", Opcodes.V21, 0, true, false, false));
    int k = 0;
    var owners = new LinkedHashMap<String, String>();
    for (var family : families.entrySet()) {
      String owner = "odd7l/Use" + k++;
      var cw = new ClassWriter(0);
      cw.visit(Opcodes.V21, Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, owner, null, "java/lang/Object", null);
      MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "use", "()I", null, null);
      mv.visitCode();
      mv.visitMethodInsn(Opcodes.INVOKESTATIC, family.getValue(), "f", "()I", false);
      mv.visitInsn(Opcodes.IRETURN);
      mv.visitMaxs(1, 0);
      mv.visitEnd();
      cw.visitEnd();
      write(dir, owner, cw.toByteArray());
      owners.put(family.getKey(), owner.replace('/', '.'));
    }

    URL[] urls = {dir.toUri().toURL()};
    for (var family : owners.entrySet()) {
      String own, prepared;
      try (var loader = new URLClassLoader(urls, ClassLoader.getPlatformClassLoader())) {
        own = twice(family.getValue(), loader);
      }
      try (var loader = new URLClassLoader(urls, ClassLoader.getPlatformClassLoader())) {
        try {
          prepare.invoke(RunShape.STATIC, family.getValue(), loader);
        } catch (InvocationTargetException e) {
          bad.add("refused class, " + family.getKey() + ": the preparation throws " + e.getCause() + " (the JVM's own answers: " + own + ")");
          continue;
        }
        prepared = twice(family.getValue(), loader);
      }
      System.out.println("     " + family.getKey() + ": the JVM's own answers: " + own + "; after the preparation: " + prepared);
      if (!own.equals(prepared)) bad.add("refused class, " + family.getKey() + ": the JVM's own answers are " + own + ", after the preparation " + prepared);
      boolean value = own.equals("7, 7");
      if (value != family.getKey().equals("sound")) bad.add("refused class, " + family.getKey() + ": the probe is not what it says: the JVM's own answers are " + own);
    }
    return owners.size();
  }

  /** {@code use()} twice: each answer is the value, or the class of what the call throws. */
  private static String twice(String owner, ClassLoader loader) {
    var answers = new ArrayList<String>();
    for (int n = 0; n < 2; n++) {
      try {
        answers.add(String.valueOf(Class.forName(owner, true, loader).getDeclaredMethod("use").invoke(null)));
      } catch (InvocationTargetException e) {
        answers.add(e.getCause().getClass().getName());
      } catch (Throwable t) {
        answers.add("outside the call: " + t.getClass().getName());
      }
    }
    return String.join(", ", answers);
  }

  /** A class with {@code static int f()} returning 7; {@code sound} false gives a body the verifier refuses; {@code throwing} an initializer that throws. */
  private static byte[] target(String name, String superName, int version, int access, boolean sound, boolean throwing, boolean withF) {
    var cw = new ClassWriter(0);
    cw.visit(version, Opcodes.ACC_PUBLIC | access, name, null, superName, null);
    if (withF) {
      MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "f", "()I", null, null);
      mv.visitCode();
      mv.visitIntInsn(Opcodes.BIPUSH, 7);
      mv.visitInsn(sound ? Opcodes.IRETURN : Opcodes.ARETURN);
      mv.visitMaxs(1, 0);
      mv.visitEnd();
    }
    if (throwing) {
      MethodVisitor mv = cw.visitMethod(Opcodes.ACC_STATIC, "<clinit>", "()V", null, null);
      mv.visitCode();
      mv.visitInsn(Opcodes.ICONST_1);
      mv.visitInsn(Opcodes.ICONST_0);
      mv.visitInsn(Opcodes.IDIV);
      mv.visitInsn(Opcodes.POP);
      mv.visitInsn(Opcodes.RETURN);
      mv.visitMaxs(2, 0);
      mv.visitEnd();
    }
    cw.visitEnd();
    return cw.toByteArray();
  }

  private static void write(Path dir, String name, byte[] bytes) throws Exception {
    Path file = dir.resolve(name + ".class");
    Files.createDirectories(file.getParent());
    Files.write(file, bytes);
  }

  // ---- 2. unusual names ---------------------------------------------------------------------------------------------------------------------

  private static int unusual(Path dir, Path jar) throws Exception {
    char nul = (char) 0, high = (char) 0xD800, low = (char) 0xDC00, separator = (char) 0x2028, last = (char) 0xFFFF, backslash = (char) 92;
    char lineEnd = (char) 10, quote = (char) 34;
    String[] names = {
      "a" + nul + "b", "a" + high + "b", "" + low, "a b", "a%zzb", "a%", "a:b", "a" + backslash + "b", "a" + lineEnd + "b", "a?b", "a#b", "a*b",
      "a" + quote + "b", "a|b", "" + (char) 0xE9 + (char) 0x4E2D, "" + (char) 0xD83D + (char) 0xDE00, "x".repeat(65000), "a/".repeat(30000) + "b",
      "a!/b", "file:", "~", "$", "-", "CON", "a" + separator + "b", "a" + last + "b",
      // Refused by the JVM's format check when the owner is defined; the preparation reads the file before that.
      "", "..", "../x", "/abs/x", "a//b", "a.b", "a;b", "!/", "http://x/y", "jar:file:/x!/y"};
    var owners = new ArrayList<String>();
    try (var out = new JarOutputStream(Files.newOutputStream(jar))) {
      for (int k = 0; k < names.length; k++) {
        String owner = "odd7l/Named" + k;
        var cw = new ClassWriter(0);
        cw.visit(Opcodes.V21, Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, owner, null, "java/lang/Object", null);
        cw.newClass(names[k]);
        cw.visitEnd();
        write(dir, owner, cw.toByteArray());
        out.putNextEntry(new JarEntry(owner + ".class"));
        out.write(cw.toByteArray());
        out.closeEntry();
        owners.add(owner.replace('/', '.'));
      }
    }
    for (URL url : new URL[] {dir.toUri().toURL(), jar.toUri().toURL()}) {
      String where = url.getPath().endsWith(".jar") ? "a jar" : "a directory";
      for (int k = 0; k < names.length; k++) {
        String show = "name " + k + " (" + names[k].length() + " characters)";
        try (var loader = new URLClassLoader(new URL[] {url}, ClassLoader.getPlatformClassLoader())) {
          // The probe is what it says: the preparation's reader sees the name.
          @SuppressWarnings("unchecked")
          var read = (List<String>) reader.invoke(null, owners.get(k), loader);
          if (!read.contains(names[k].replace('/', '.'))) bad.add("unusual name, " + show + ", from " + where + ": the reader does not name it");
          prepare.invoke(RunShape.STATIC, owners.get(k), loader);
        } catch (InvocationTargetException e) {
          bad.add("unusual name, " + show + ", from " + where + ": the preparation throws " + e.getCause());
        }
      }
    }
    return names.length;
  }
}
