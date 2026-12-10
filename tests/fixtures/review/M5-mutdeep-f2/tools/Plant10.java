// A helper of probes10r.sh (review of M5-mutdeep-f2, step 0, round 10), not a fixture. Copies a jar with one class entry changed:
//   append <in.jar> <out.jar> <entry>                 one byte (0) added at the end of the entry's bytes (P24's plants B1 to B3)
//   ldc    <in.jar> <out.jar> <entry> <old> <new>      every ldc of the String <old> in the class's code becomes <new>
//   long   <in.jar> <out.jar> <entry> <old> <new>      every ldc of the long <old> in the class's code becomes <new>
//   annot  <in.jar> <out.jar> <entry> <field> <element> <old> <new>
//                                                      the String element <element> of an annotation on the field <field>, <old>, becomes <new>
//                                                      (a picocli option's defaultValue: the default that a command line without the option gets)
// Every other entry is copied with its name and bytes, in the same order. ASM comes from the install:
//   java --class-path '<install>/lib/asm-9.10.1.jar' tests/fixtures/review/M5-mutdeep-f2/tools/Plant10.java <mode> ...
// Prints how many constants it replaced; exits 1 when it replaced none (a plant that changes nothing proves nothing).
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Collections;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import java.util.zip.ZipOutputStream;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassVisitor;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

public class Plant10 {
  static int replaced = 0;

  public static void main(String[] args) throws Exception {
    String mode = args[0];
    Path in = Path.of(args[1]), out = Path.of(args[2]);
    String target = args[3];
    boolean found = false;
    try (ZipFile z = new ZipFile(in.toFile()); OutputStream o = Files.newOutputStream(out); ZipOutputStream zo = new ZipOutputStream(o)) {
      for (ZipEntry e : Collections.list(z.entries())) {
        byte[] bytes;
        try (InputStream s = z.getInputStream(e)) {
          bytes = s.readAllBytes();
        }
        if (e.getName().equals(target)) {
          found = true;
          bytes = switch (mode) {
            case "append" -> { byte[] b = java.util.Arrays.copyOf(bytes, bytes.length + 1); replaced = 1; yield b; }
            case "ldc" -> rewrite(bytes, args[4], args[5]);
            case "long" -> rewrite(bytes, Long.parseLong(args[4]), Long.parseLong(args[5]));
            case "annot" -> annot(bytes, args[4], args[5], args[6], args[7]);
            default -> throw new IllegalArgumentException("mode: " + mode);
          };
        }
        ZipEntry n = new ZipEntry(e.getName());
        zo.putNextEntry(n);
        if (!e.isDirectory()) zo.write(bytes);
        zo.closeEntry();
      }
    }
    if (!found) {
      System.out.println("Plant10: no entry " + target + " in " + in);
      System.exit(1);
    }
    System.out.println("Plant10 " + mode + " " + target + ": " + replaced + " replaced");
    System.exit(replaced == 0 ? 1 : 0);
  }

  static byte[] annot(byte[] cls, String field, String element, String from, String to) {
    ClassReader cr = new ClassReader(cls);
    ClassWriter cw = new ClassWriter(cr, 0);
    cr.accept(new ClassVisitor(Opcodes.ASM9, cw) {
      @Override
      public org.objectweb.asm.FieldVisitor visitField(int access, String name, String desc, String sig, Object value) {
        org.objectweb.asm.FieldVisitor fv = super.visitField(access, name, desc, sig, value);
        if (!name.equals(field)) return fv;
        return new org.objectweb.asm.FieldVisitor(Opcodes.ASM9, fv) {
          @Override
          public org.objectweb.asm.AnnotationVisitor visitAnnotation(String adesc, boolean visible) {
            return new org.objectweb.asm.AnnotationVisitor(Opcodes.ASM9, super.visitAnnotation(adesc, visible)) {
              @Override
              public void visit(String n, Object v) {
                if (n.equals(element) && from.equals(v)) {
                  replaced++;
                  super.visit(n, to);
                } else {
                  super.visit(n, v);
                }
              }
            };
          }
        };
      }
    }, 0);
    return cw.toByteArray();
  }

  static byte[] rewrite(byte[] cls, Object from, Object to) {
    ClassReader cr = new ClassReader(cls);
    ClassWriter cw = new ClassWriter(cr, 0);
    cr.accept(new ClassVisitor(Opcodes.ASM9, cw) {
      @Override
      public MethodVisitor visitMethod(int access, String name, String desc, String sig, String[] ex) {
        return new MethodVisitor(Opcodes.ASM9, super.visitMethod(access, name, desc, sig, ex)) {
          @Override
          public void visitLdcInsn(Object value) {
            if (from.equals(value)) {
              replaced++;
              super.visitLdcInsn(to);
            } else {
              super.visitLdcInsn(value);
            }
          }
        };
      }
    }, 0);
    return cw.toByteArray();
  }
}
