import java.util.*; import java.util.jar.*; import java.util.zip.*; import java.io.*;
import org.objectweb.asm.*;
/** Probe (M6-T2a redesign r1, docs/notes/m6-t2a-r1.md, section 3): the packages of the pinned kotlin-stdlib jar (its root class
 *  entries, as the lifter reads a multi-release jar), and every class name its class files reference that is not a class of the
 *  jar: by CONSTANT_Class or a descriptor (NameAndType, MethodType, a member's), split into "in a package of the jar" and "in no
 *  package of the jar and not in the JDK image"; and every dotted String constant that could name a class, in a package of the
 *  jar that lacks it, or outside the jar's packages and the image with a capitalised last segment.
 *  Usage: java -cp <asm jar> Refs.java <kotlin-stdlib jar> */
public class Refs {
  public static void main(String[] a) throws Exception {
    Map<String,byte[]> cls = new TreeMap<>();
    try (JarFile j = new JarFile(a[0], false)) {
      for (var e = j.entries(); e.hasMoreElements();) { ZipEntry z = e.nextElement(); String n = z.getName();
        if (n.endsWith(".class") && !n.startsWith("META-INF/") && !n.endsWith("module-info.class")) cls.put(n.substring(0, n.length()-6), j.getInputStream(z).readAllBytes()); }
    }
    Set<String> pk = new TreeSet<>(); for (String n : cls.keySet()) pk.add(n.contains("/") ? n.substring(0, n.lastIndexOf('/')) : "");
    System.out.println("classes " + cls.size() + ", packages " + pk.size());
    for (String p : pk) System.out.println("package " + p.replace('/', '.'));
    Map<String,Set<String>> outside = new TreeMap<>(), inPkgMissing = new TreeMap<>(), strings = new TreeMap<>(), others = new TreeMap<>();
    ClassLoader plat = ClassLoader.getPlatformClassLoader();
    for (var en : cls.entrySet()) {
      ClassReader r = new ClassReader(en.getValue()); char[] buf = new char[r.getMaxStringLength() + 1];
      Set<String> refs = new TreeSet<>(); Set<String> strs = new TreeSet<>();
      for (int i = 1; i < r.getItemCount(); i++) { int off = r.getItem(i); if (off == 0) continue; int tag = en.getValue()[off - 1];
        if (tag == 7) refs.add(r.readUTF8(off, buf));
        else if (tag == 12) desc(r.readUTF8(off + 2, buf), refs);
        else if (tag == 16) desc(r.readUTF8(off, buf), refs);
        else if (tag == 8) { String s = r.readUTF8(off, buf); if (s.matches("[A-Za-z_$][\\w$]*(\\.[A-Za-z_$][\\w$]*)+")) strs.add(s.replace('.', '/')); }
      }
      r.accept(new ClassVisitor(Opcodes.ASM9) {
        public FieldVisitor visitField(int ac, String n, String d, String s, Object v) { desc(d, refs); return null; }
        public MethodVisitor visitMethod(int ac, String n, String d, String s, String[] ex) { desc(d, refs); return null; }
      }, ClassReader.SKIP_CODE);
      for (String c : refs) { while (c.startsWith("[")) c = c.substring(1); if (c.startsWith("L") && c.endsWith(";")) c = c.substring(1, c.length()-1); if (c.length() <= 1) continue;
        classify(c, en.getKey(), cls, pk, plat, outside, inPkgMissing); }
      for (String s : strs) { String p = s.contains("/") ? s.substring(0, s.lastIndexOf('/')) : "";
        if (pk.contains(p) && !cls.containsKey(s)) strings.computeIfAbsent(s, k -> new TreeSet<>()).add(en.getKey());
        else if (!pk.contains(p) && plat.getResource(s + ".class") == null && Character.isUpperCase(s.charAt(s.lastIndexOf('/') + 1))) others.computeIfAbsent(s, k -> new TreeSet<>()).add(en.getKey()); }
    }
    System.out.println("== referenced, in no package of the jar and not in the image: " + outside.size());
    outside.forEach((k, v) -> System.out.println("outside " + k + " <- " + v.size() + " e.g. " + v.iterator().next()));
    System.out.println("== referenced, in a package of the jar but not a class of the jar: " + inPkgMissing.size());
    inPkgMissing.forEach((k, v) -> System.out.println("pkg-missing " + k + " <- " + v));
    System.out.println("== dotted String constants naming a class in a package of the jar that the jar lacks: " + strings.size());
    strings.forEach((k, v) -> System.out.println("string " + k + " <- " + v));
    System.out.println("== dotted String constants with a capitalised last segment, outside the jar's packages and not in the image: " + others.size());
    others.forEach((k, v) -> System.out.println("other-string " + k + " <- " + v));
  }
  static void desc(String d, Set<String> out) { int i = 0; while ((i = d.indexOf('L', i)) >= 0) { int e = d.indexOf(';', i); if (e < 0) break; String c = d.substring(i + 1, e); if (!c.isEmpty() && c.indexOf('(') < 0) out.add(c); i = e + 1; } }
  static void classify(String c, String from, Map<String,byte[]> cls, Set<String> pk, ClassLoader plat, Map<String,Set<String>> outside, Map<String,Set<String>> missing) {
    if (cls.containsKey(c)) return; String p = c.contains("/") ? c.substring(0, c.lastIndexOf('/')) : "";
    if (pk.contains(p)) { missing.computeIfAbsent(c, k -> new TreeSet<>()).add(from); return; }
    if (plat.getResource(c + ".class") != null) return;
    outside.computeIfAbsent(c, k -> new TreeSet<>()).add(from);
  }
}
