// M5-T1a, the third redesign: R3-N2 on the record. For each class file under a directory, its static fields whose name 2.2's rule
// forbids (U+0000 to U+0020, U+007F, . ; [ / # ( ) < > " \\, an unpaired surrogate), and the class names that it forbids.
//   java -cp "$L/*" StaticNames.java build/fixtures      > static-names.txt
import java.nio.file.*; import java.util.*; import java.util.stream.*; import org.objectweb.asm.*; import org.objectweb.asm.tree.*;
public class StaticNames {
  static boolean ok(String s) {
    if (s.isEmpty()) return false;
    for (int i = 0; i < s.length(); i++) {
      char c = s.charAt(i);
      if (c <= 0x20 || c == 0x7f || ".;[/#()<>\"\\".indexOf(c) >= 0) return false;
      if (Character.isHighSurrogate(c)) { if (i + 1 < s.length() && Character.isLowSurrogate(s.charAt(i + 1))) { i++; continue; } return false; }
      if (Character.isLowSurrogate(c)) return false;
    }
    return true;
  }
  public static void main(String[] a) throws Exception {
    int files = 0, statics = 0, bad = 0, badClass = 0;
    try (Stream<Path> s = Files.walk(Path.of(a[0]))) {
      for (Path p : s.filter(x -> x.toString().endsWith(".class")).sorted().toList()) {
        files++;
        ClassNode cn = new ClassNode(); new ClassReader(Files.readAllBytes(p)).accept(cn, ClassReader.SKIP_CODE);
        for (String part : cn.name.split("/")) if (!ok(part)) { badClass++; System.out.println("class name\t" + p); break; }
        for (FieldNode f : cn.fields) if ((f.access & Opcodes.ACC_STATIC) != 0) { statics++; if (!ok(f.name)) { bad++; System.out.println("static field\t" + p + "\t" + f.name); } }
      }
    }
    System.out.println("class files " + files + ", static fields " + statics + ", static field names 2.2 forbids " + bad + ", class names 2.2 forbids " + badClass);
  }
}
