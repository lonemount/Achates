package achates.lift;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.List;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.ConstantDynamic;
import org.objectweb.asm.Handle;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/** Program generators from M5-T1a's six design-review rounds; no verdict reader is copied. */
final class ConstantProbes implements Opcodes {
    private ConstantProbes() {}
    private static final int BIG_STACK = 50000;
    private static final int BIG_LOCALS = 60000;
    private static final String[][] NARROW = {{"Z2", "Z", "2"}, {"Z3", "Z", "3"}, {"B300", "B", "300"}, {"Cm1", "C", "-1"}, {"S70000", "S", "70000"}, {"PZ", "Z", null}, {"PB", "B", null}};
    private static Map<String, byte[]> javac(String file, String source) {
        Map<String, byte[]> out = new LinkedHashMap<>();
        Compile.java("review." + file.substring(0, file.length() - 5), source).forEach((k, v) -> out.put(k.replace('.', '/'), v));
        return out;
    }
  static int u2(byte[] b, int at) {
    return (b[at] & 0xFF) << 8 | b[at + 1] & 0xFF;
  }

  static Map<String, byte[]> generated() {
    Map<String, byte[]> out = new LinkedHashMap<>();
    out.put("review/BigFrame", frameClass("review/BigFrame", BIG_STACK, BIG_LOCALS));
    out.put("review/CondyClock", condyClock());
    out.put("review/ClockInit3", clockInit3());
    out.put("review/NarrowConst", narrowConst());
    return out;
  }

  static Map<String, byte[]> generated2() {
    Map<String, byte[]> out = new LinkedHashMap<>();
    out.put("review/MaxFrame", frameClass("review/MaxFrame", 65535, 65535));
    out.put("review/MhWrite52", mhWrite("review/MhWrite52", 52));
    out.put("review/MhWrite53", mhWrite("review/MhWrite53", 53));
    out.put("review/NameClinit", named("review/NameClinit", "<clinit>"));
    out.put("review/NameInit", named("review/NameInit", "<init>"));
    out.put("review/NameQuote", named("review/NameQuote", "a b\"c"));
    out.put("review/NameLine", named("review/NameLine", "a\nb»«"));
    out.put("review/NtD", nestTable("review/NtD", "review/NtC"));
    out.put("review/NtC", nestReader("review/NtC", "review/NtD"));
    out.put("review/NlD", nestTable("review/NlD", null));
    out.put("review/NlC", nestReader("review/NlC", "review/NlD"));
    return out;
  }

  static ClassWriter table(String owner, int version, int access, String fname) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
    cw.visit(version, ACC_PUBLIC | ACC_SUPER, owner, null, "java/lang/Object", null);
    cw.visitField(access | ACC_STATIC | ACC_FINAL, fname, "[I", null, null).visitEnd();
    MethodVisitor mv = cw.visitMethod(ACC_STATIC, "<clinit>", "()V", null, null);
    mv.visitCode();
    mv.visitInsn(ICONST_1);
    mv.visitIntInsn(NEWARRAY, T_INT);
    mv.visitInsn(DUP);
    mv.visitInsn(ICONST_0);
    mv.visitInsn(ICONST_1);
    mv.visitInsn(IASTORE);
    mv.visitFieldInsn(PUTSTATIC, owner, fname, "[I");
    mv.visitInsn(RETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    return cw;
  }

  static void readerOf(ClassWriter cw, String owner, String fname) {
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "f", "()I", null, null);
    mv.visitCode();
    mv.visitFieldInsn(GETSTATIC, owner, fname, "[I");
    mv.visitInsn(ICONST_0);
    mv.visitInsn(IALOAD);
    mv.visitInsn(IRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
  }

  static byte[] mhWrite(String owner, int version) {
    ClassWriter cw = table(owner, version, ACC_PUBLIC, "T");
    readerOf(cw, owner, "T");
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "reset", "()V", null, null);
    mv.visitCode();
    mv.visitLdcInsn(new Handle(H_PUTSTATIC, owner, "T", "[I", false));
    mv.visitInsn(ICONST_1);
    mv.visitIntInsn(NEWARRAY, T_INT);
    mv.visitInsn(DUP);
    mv.visitInsn(ICONST_0);
    mv.visitIntInsn(BIPUSH, 99);
    mv.visitInsn(IASTORE);
    mv.visitMethodInsn(INVOKEVIRTUAL, "java/lang/invoke/MethodHandle", "invokeExact", "([I)V", false);
    mv.visitInsn(RETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  static byte[] named(String owner, String fname) {
    ClassWriter cw = table(owner, 65, ACC_PUBLIC, fname);
    readerOf(cw, owner, fname);
    cw.visitEnd();
    return cw.toByteArray();
  }

  static byte[] nestTable(String owner, String member) {
    return nestTable(owner, member, 61);
  }

  static byte[] nestReader(String owner, String host) {
    return nestReader(owner, host, 61);
  }

  static byte[] nestTable(String owner, String member, int version) {
    ClassWriter cw = table(owner, version, ACC_PRIVATE, "T");
    if (member != null) {
      cw.visitNestMember(member);
    }
    cw.visitEnd();
    return cw.toByteArray();
  }

  static byte[] nestReader(String owner, String host, int version) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
    cw.visit(version, ACC_PUBLIC | ACC_SUPER, owner, null, "java/lang/Object", null);
    cw.visitNestHost(host);
    readerOf(cw, host, "T");
    cw.visitEnd();
    return cw.toByteArray();
  }

  static Map<String, byte[]> generated3() {
    Map<String, byte[]> out = new LinkedHashMap<>();
    out.put("review/OvlTwin", overlong("review/OvlTwin", 47, true, true));
    out.put("review/OvlCtl", overlong("review/OvlCtl", 47, true, false));
    out.put("review/OvlOnly", overlong("review/OvlOnly", 47, false, true));
    out.put("review/OvD", table("review/OvD", 65, ACC_PUBLIC, "A").toByteArray());
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(47, ACC_PUBLIC | ACC_SUPER, "review/OvlRef", null, "java/lang/Object", null);
    readerOf(cw, "review/OvD", "QQ");
    cw.visitEnd();
    out.put("review/OvlRef", toOverlong(cw.toByteArray()));
    out.put("review/Ovl48", overlong("review/Ovl48", 48, true, true));
    out.put("review/NameNul", named("review/NameNul", "a\u0000b"));
    out.put("review/NameSurr", named("review/NameSurr", "a\ud800b"));
    out.put("review/NamePair", named("review/NamePair", "a😀b"));
    cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, "review/ScalarCV", null, "java/lang/Object", null);
    cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "T", "J", null, 7L).visitEnd();
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "f", "()J", null, null);
    mv.visitCode();
    mv.visitFieldInsn(GETSTATIC, "review/ScalarCV", "T", "J");
    mv.visitInsn(LRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    out.put("review/ScalarCV", cw.toByteArray());
    return out;
  }

  static byte[] overlong(String owner, int version, boolean plain, boolean readOverlong) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(version, ACC_PUBLIC | ACC_SUPER, owner, null, "java/lang/Object", null);
    if (plain) {
      cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "A", "[I", null, null).visitEnd();
    }
    cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "QQ", "[I", null, null).visitEnd();
    MethodVisitor mv = cw.visitMethod(ACC_STATIC, "<clinit>", "()V", null, null);
    mv.visitCode();
    for (String[] f : plain ? new String[][] {{"A", "1"}, {"QQ", "2"}} : new String[][] {{"QQ", "2"}}) {
      mv.visitInsn(ICONST_1);
      mv.visitIntInsn(NEWARRAY, T_INT);
      mv.visitInsn(DUP);
      mv.visitInsn(ICONST_0);
      mv.visitInsn(ICONST_0 + Integer.parseInt(f[1]));
      mv.visitInsn(IASTORE);
      mv.visitFieldInsn(PUTSTATIC, owner, f[0], "[I");
    }
    mv.visitInsn(RETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    readerOf(cw, owner, readOverlong ? "QQ" : "A");
    cw.visitEnd();
    return toOverlong(cw.toByteArray());
  }

  static byte[] toOverlong(byte[] b) {
    byte[] from = {0, 2, 'Q', 'Q'};
    int at = -1;
    for (int i = 0; i + from.length <= b.length; i++) {
      if (java.util.Arrays.equals(b, i, i + from.length, from, 0, from.length)) {
        if (at >= 0) {
          throw new IllegalStateException("two Utf8 entries QQ");
        }
        at = i;
      }
    }
    byte[] c = b.clone();
    c[at + 2] = (byte) 0xc1;
    c[at + 3] = (byte) 0x81;
    return c;
  }

  static Map<String, byte[]> generated4() {
    Map<String, byte[]> out = new LinkedHashMap<>();
    out.put("review/NoD", nestTable("review/NoD", "review/NestOld", 52));
    out.put("review/NestOld", nestReader("review/NestOld", "review/NoD", 52));
    out.put("review/NaD", nestTable("review/NaD", "review/NestOldA", 54));
    out.put("review/NestOldA", nestReader("review/NestOldA", "review/NaD", 55));
    out.put("review/NbD", nestTable("review/NbD", "review/NestOldB", 55));
    out.put("review/NestOldB", nestReader("review/NestOldB", "review/NbD", 54));
    out.put("review/NcD", nestTable("review/NcD", "review/Nest55", 55));
    out.put("review/Nest55", nestReader("review/Nest55", "review/NcD", 55));
    for (String c : List.of("review/FmP", "review/FmQ")) {
      ClassWriter cw = new ClassWriter(0);
      cw.visit(49, ACC_PUBLIC | ACC_SUPER, c, null, "java/lang/Object", null);
      cw.visitEnd();
      out.put(c, cw.toByteArray());
    }
    out.put("review/Fm50", failMerge("review/Fm50", 50, false, 8));
    out.put("review/Fm50F", failMerge("review/Fm50F", 50, true, 9));
    out.put("review/Fm51", failMerge("review/Fm51", 51, false, 10));
    return out;
  }

  static byte[] failMerge(String owner, int version, boolean frames, int k) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS | (frames ? ClassWriter.COMPUTE_FRAMES : 0)) {
      @Override
      protected String getCommonSuperClass(String a, String b) {
        return "java/lang/Object";
      }
    };
    cw.visit(version, ACC_PUBLIC | ACC_SUPER, owner, null, "java/lang/Object", null);
    cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "T", "[I", null, null).visitEnd();
    MethodVisitor mv = cw.visitMethod(ACC_STATIC, "<clinit>", "()V", null, null);
    mv.visitCode();
    mv.visitInsn(ICONST_1);
    mv.visitIntInsn(NEWARRAY, T_INT);
    mv.visitInsn(DUP);
    mv.visitInsn(ICONST_0);
    mv.visitIntInsn(BIPUSH, k);
    mv.visitInsn(IASTORE);
    mv.visitFieldInsn(PUTSTATIC, owner, "T", "[I");
    mv.visitInsn(RETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    mv = cw.visitMethod(ACC_STATIC, "h", "(ZLreview/FmP;Lreview/FmQ;)Ljava/lang/Object;", null, null);
    mv.visitCode();
    Label second = new Label();
    Label join = new Label();
    mv.visitVarInsn(ILOAD, 0);
    mv.visitJumpInsn(IFEQ, second);
    mv.visitVarInsn(ALOAD, 1);
    mv.visitJumpInsn(GOTO, join);
    mv.visitLabel(second);
    mv.visitVarInsn(ALOAD, 2);
    mv.visitLabel(join);
    mv.visitInsn(ARETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    readerOf(cw, owner, "T");
    cw.visitEnd();
    return cw.toByteArray();
  }

  static Map<String, byte[]> generated5() {
    Map<String, byte[]> out = new LinkedHashMap<>();
    for (String kind : List.of("ok", "dup", "both", "len", "src", "fin", "miss")) {
      String h = "review/H5" + kind;
      out.put(h, host5(h, kind, h + "D", h + "R"));
      ClassWriter cw = table(h + "D", 65, ACC_PRIVATE, "T");
      cw.visitNestHost(h);
      cw.visitEnd();
      out.put(h + "D", cw.toByteArray());
      cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
      cw.visit(65, ACC_PUBLIC | ACC_SUPER, h + "R", null, "java/lang/Object", null);
      cw.visitNestHost(h);
      readerOf(cw, h + "D", "T");
      cw.visitEnd();
      out.put(h + "R", cw.toByteArray());
    }
    ClassWriter fin = new ClassWriter(0);
    fin.visit(65, ACC_PUBLIC | ACC_FINAL | ACC_SUPER, "review/Fin5", null, "java/lang/Object", null);
    fin.visitEnd();
    out.put("review/Fin5", fin.toByteArray());
    ClassWriter cw = table("review/H5rdupD", 65, ACC_PRIVATE, "T");
    cw.visitNestMember("review/H5rdupR");
    cw.visitEnd();
    out.put("review/H5rdupD", cw.toByteArray());
    cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, "review/H5rdupR", null, "java/lang/Object", null);
    cw.visitNestHost("review/H5rdupD");
    cw.visitAttribute(classes("NestHost", false, 0, "review/H5rdupD"));
    readerOf(cw, "review/H5rdupD", "T");
    cw.visitEnd();
    out.put("review/H5rdupR", cw.toByteArray());
    cw = table("review/H5ddupD", 65, ACC_PRIVATE, "T");
    cw.visitNestMember("review/H5ddupR");
    cw.visitAttribute(classes("NestMembers", true, 0, "review/H5ddupR"));
    cw.visitEnd();
    out.put("review/H5ddupD", cw.toByteArray());
    out.put("review/H5ddupR", nestReader("review/H5ddupR", "review/H5ddupD", 65));
    out.put("review/N551D", nestTable("review/N551D", "review/Nest551", 1 << 16 | 55));
    out.put("review/Nest551", nestReader("review/Nest551", "review/N551D", 1 << 16 | 55));
    out.put("review/Fm50W", wrongFrame50());
    return out;
  }

  static byte[] host5(String owner, String kind, String d, String r) {
    ClassWriter cw = new ClassWriter(0);
    String sup = kind.equals("fin") ? "review/Fin5" : kind.equals("miss") ? "review/Gone5" : "java/lang/Object";
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, owner, null, sup, null);
    switch (kind) {
      case "dup" -> cw.visitAttribute(classes("NestMembers", true, 0, d, r));
      case "both" -> cw.visitNestHost("review/Other5");
      case "len" -> cw.visitAttribute(classes("NestMembers", true, 2, d, r));
      case "src" -> {
        cw.visitSource("H5src.java", null);
        cw.visitAttribute(new org.objectweb.asm.Attribute("SourceFile") {
          @Override
          protected org.objectweb.asm.ByteVector write(ClassWriter w, byte[] code, int len, int maxStack, int maxLocals) {
            return new org.objectweb.asm.ByteVector().putShort(w.newUTF8("Other5.java"));
          }
        });
      }
      default -> { }
    }
    if (!kind.equals("len")) {
      cw.visitNestMember(d);
      cw.visitNestMember(r);
    }
    cw.visitEnd();
    return cw.toByteArray();
  }

  static org.objectweb.asm.Attribute classes(String name, boolean counted, int pad, String... classes) {
    return new org.objectweb.asm.Attribute(name) {
      @Override
      protected org.objectweb.asm.ByteVector write(ClassWriter w, byte[] code, int len, int maxStack, int maxLocals) {
        org.objectweb.asm.ByteVector v = new org.objectweb.asm.ByteVector();
        if (counted) {
          v.putShort(classes.length);
        }
        for (String c : classes) {
          v.putShort(w.newClass(c));
        }
        for (int i = 0; i < pad; i++) {
          v.putByte(0);
        }
        return v;
      }
    };
  }

  static byte[] wrongFrame50() {
    return wrongFrame50("review/Fm50W", 50);
  }

  static byte[] wrongFrame50(String owner, int version) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(version, ACC_PUBLIC | ACC_SUPER, owner, null, "java/lang/Object", null);
    cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "T", "[I", null, null).visitEnd();
    MethodVisitor mv = cw.visitMethod(ACC_STATIC, "<clinit>", "()V", null, null);
    mv.visitCode();
    mv.visitInsn(ICONST_1);
    mv.visitIntInsn(NEWARRAY, T_INT);
    mv.visitInsn(DUP);
    mv.visitInsn(ICONST_0);
    mv.visitIntInsn(BIPUSH, 11);
    mv.visitInsn(IASTORE);
    mv.visitFieldInsn(PUTSTATIC, owner, "T", "[I");
    mv.visitInsn(RETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    mv = cw.visitMethod(ACC_STATIC, "h", "(I)I", null, null);
    mv.visitCode();
    Label join = new Label();
    mv.visitVarInsn(ILOAD, 0);
    mv.visitJumpInsn(IFEQ, join);
    mv.visitInsn(ICONST_1);
    mv.visitInsn(IRETURN);
    mv.visitLabel(join);
    mv.visitFrame(F_NEW, 1, new Object[] {FLOAT}, 0, new Object[0]);
    mv.visitInsn(ICONST_2);
    mv.visitInsn(IRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    readerOf(cw, owner, "T");
    cw.visitEnd();
    return cw.toByteArray();
  }

  static Map<String, byte[]> javac5() throws IOException {
    Map<String, byte[]> out = javac("HfOuter.java", "package review;\n\nclass HfBase {}\n\nclass HfOuter extends HfBase {\n"
        + "  static class B {\n    private static final int[] T = {1};\n  }\n\n"
        + "  static class A {\n    public static int f() {\n      return B.T[0];\n    }\n  }\n}\n");
    out.putAll(javac("HfBase.java", "package review;\n\nfinal class HfBase {}\n"));
    return out;
  }

  static Map<String, byte[]> generated6() {
    Map<String, byte[]> out = new LinkedHashMap<>();
    out.put("review/H6selfH", host5("review/H6selfH", "dup", "review/H6self", "review/H6self"));
    ClassWriter cw = table("review/H6self", 65, ACC_PRIVATE, "T");
    cw.visitNestHost("review/H6selfH");
    readerOf(cw, "review/H6self", "T");
    cw.visitEnd();
    out.put("review/H6self", cw.toByteArray());
    for (String[] k : new String[][] {{"pkg", "src", "0"}, {"prot", "fin", "" + ACC_PROTECTED}}) {
      String h = "review/H6" + k[0];
      out.put(h + "H", host5(h + "H", k[1], h + "D", h + "R"));
      cw = table(h + "D", 65, Integer.parseInt(k[2]), "T");
      cw.visitNestHost(h + "H");
      cw.visitEnd();
      byte[] d = cw.toByteArray();
      out.put(h + "D", k[0].equals("pkg") ? notPublic(d) : d);
      cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
      cw.visit(65, ACC_PUBLIC | ACC_SUPER, h + "R", null, "java/lang/Object", null);
      cw.visitNestHost(h + "H");
      readerOf(cw, h + "D", "T");
      cw.visitEnd();
      out.put(h + "R", cw.toByteArray());
    }
    ClassWriter fin = new ClassWriter(0);
    fin.visit(65, ACC_PUBLIC | ACC_FINAL | ACC_SUPER, "review/Fin5", null, "java/lang/Object", null);
    fin.visitEnd();
    out.put("review/Fin5", fin.toByteArray());
    out.put("review/p6/H6pubH", host5("review/p6/H6pubH", "dup", "review/p6/H6pubD", "review/p6/H6pubD"));
    cw = table("review/p6/H6pubD", 65, ACC_PUBLIC, "T");
    cw.visitNestHost("review/p6/H6pubH");
    cw.visitEnd();
    out.put("review/p6/H6pubD", cw.toByteArray());
    cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, "review/H6pubR", null, "java/lang/Object", null);
    readerOf(cw, "review/p6/H6pubD", "T");
    cw.visitEnd();
    out.put("review/H6pubR", cw.toByteArray());
    cw = table("review/S6okD", 65, ACC_PUBLIC, "T");
    cw.visitEnd();
    out.put("review/S6okD", cw.toByteArray());
    cw = new ClassWriter(0);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, "review/S6okSub", null, "review/S6okD", null);
    cw.visitEnd();
    out.put("review/S6okSub", cw.toByteArray());
    cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, "review/S6okR", null, "java/lang/Object", null);
    readerOf(cw, "review/S6okSub", "T");
    cw.visitEnd();
    out.put("review/S6okR", cw.toByteArray());
    cw = table("review/p6/P6D", 65, ACC_PROTECTED, "T");
    cw.visitEnd();
    out.put("review/p6/P6D", cw.toByteArray());
    cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, "review/P6R", null, "review/p6/P6D", null);
    readerOf(cw, "review/p6/P6D", "T");
    cw.visitEnd();
    out.put("review/P6R", cw.toByteArray());
    out.put("review/Fm50W1", wrongFrame50("review/Fm50W1", 1 << 16 | 50));
    return out;
  }

  static byte[] notPublic(byte[] b) {
    ClassReader r = new ClassReader(b);
    byte[] x = b.clone();
    int at = r.header;
    int flags = u2(x, at) & ~ACC_PUBLIC;
    x[at] = (byte) (flags >> 8);
    x[at + 1] = (byte) flags;
    return x;
  }

  static byte[] narrowConst() {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
    cw.visit(52, ACC_PUBLIC | ACC_SUPER, "review/NarrowConst", null, "java/lang/Object", null);
    for (String[] f : NARROW) {
      cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, f[0], f[1], null, f[2] == null ? null : Integer.valueOf(f[2])).visitEnd();
    }
    cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "AZ", "[Z", null, null).visitEnd();
    MethodVisitor mv = cw.visitMethod(ACC_STATIC, "<clinit>", "()V", null, null);
    mv.visitCode();
    mv.visitInsn(ICONST_2);
    mv.visitFieldInsn(PUTSTATIC, "review/NarrowConst", "PZ", "Z");
    mv.visitIntInsn(SIPUSH, 300);
    mv.visitFieldInsn(PUTSTATIC, "review/NarrowConst", "PB", "B");
    mv.visitInsn(ICONST_1);
    mv.visitIntInsn(NEWARRAY, T_BOOLEAN);
    mv.visitInsn(DUP);
    mv.visitInsn(ICONST_0);
    mv.visitInsn(ICONST_2);
    mv.visitInsn(BASTORE);
    mv.visitFieldInsn(PUTSTATIC, "review/NarrowConst", "AZ", "[Z");
    mv.visitInsn(RETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    for (String[] f : NARROW) {
      mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "g_" + f[0], "()I", null, null);
      mv.visitCode();
      mv.visitFieldInsn(GETSTATIC, "review/NarrowConst", f[0], f[1]);
      mv.visitInsn(IRETURN);
      mv.visitMaxs(0, 0);
      mv.visitEnd();
    }
    mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "g_AZ", "()I", null, null);
    mv.visitCode();
    mv.visitFieldInsn(GETSTATIC, "review/NarrowConst", "AZ", "[Z");
    mv.visitInsn(ICONST_0);
    mv.visitInsn(BALOAD);
    mv.visitInsn(IRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  static byte[] frameClass(String owner, int maxStack, int maxLocals) {
    ClassWriter cw = new ClassWriter(0);
    cw.visit(52, ACC_PUBLIC | ACC_SUPER, owner, null, "java/lang/Object", null);
    cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "T", "[I", null, null).visitEnd();
    MethodVisitor mv = cw.visitMethod(ACC_STATIC, "<clinit>", "()V", null, null);
    mv.visitCode();
    mv.visitInsn(ICONST_1);
    mv.visitIntInsn(NEWARRAY, T_INT);
    mv.visitFieldInsn(PUTSTATIC, owner, "T", "[I");
    mv.visitInsn(RETURN);
    mv.visitMaxs(maxStack, maxLocals);
    mv.visitEnd();
    reader(cw, owner, "[I", false);
    cw.visitEnd();
    return cw.toByteArray();
  }

  static byte[] condyClock() {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
    cw.visit(55, ACC_PUBLIC | ACC_SUPER, "review/CondyClock", null, "java/lang/Object", null);
    cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "T", "[J", null, null).visitEnd();
    MethodVisitor mv = cw.visitMethod(ACC_STATIC, "<clinit>", "()V", null, null);
    mv.visitCode();
    mv.visitInsn(ICONST_1);
    mv.visitIntInsn(NEWARRAY, T_LONG);
    mv.visitInsn(DUP);
    mv.visitInsn(ICONST_0);
    Handle bsm = new Handle(H_INVOKESTATIC, "java/lang/invoke/ConstantBootstraps", "invoke",
        "(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/invoke/MethodHandle;[Ljava/lang/Object;)Ljava/lang/Object;", false);
    mv.visitLdcInsn(new ConstantDynamic("now", "J", bsm, new Handle(H_INVOKESTATIC, "java/lang/System", "nanoTime", "()J", false)));
    mv.visitInsn(LASTORE);
    mv.visitFieldInsn(PUTSTATIC, "review/CondyClock", "T", "[J");
    mv.visitInsn(RETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    reader(cw, "review/CondyClock", "[J", true);
    cw.visitEnd();
    return cw.toByteArray();
  }

  static byte[] clockInit3() {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(49, ACC_PUBLIC | ACC_SUPER, "review/ClockInit3", null, "java/lang/Object", null);
    cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "T", "[J", null, null).visitEnd();
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_ABSTRACT, "<clinit>", "()V", null, null);
    mv.visitCode();
    mv.visitInsn(ICONST_1);
    mv.visitIntInsn(NEWARRAY, T_LONG);
    mv.visitInsn(DUP);
    mv.visitInsn(ICONST_0);
    mv.visitMethodInsn(INVOKESTATIC, "java/lang/System", "nanoTime", "()J", false);
    mv.visitInsn(LASTORE);
    mv.visitFieldInsn(PUTSTATIC, "review/ClockInit3", "T", "[J");
    mv.visitInsn(RETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    reader(cw, "review/ClockInit3", "[J", true);
    cw.visitEnd();
    return cw.toByteArray();
  }

  static void reader(ClassWriter cw, String owner, String desc, boolean computed) {
    boolean isLong = desc.equals("[J");
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "f", isLong ? "()J" : "()I", null, null);
    mv.visitCode();
    mv.visitFieldInsn(GETSTATIC, owner, "T", desc);
    mv.visitInsn(ICONST_0);
    mv.visitInsn(isLong ? LALOAD : IALOAD);
    mv.visitInsn(isLong ? LRETURN : IRETURN);
    mv.visitMaxs(computed ? 0 : 2, 0);
    mv.visitEnd();
  }
  static Map<String, byte[]> chainClasses(String kind, int n) {
    Map<String, byte[]> m = new LinkedHashMap<>();
    boolean iface = kind.equals("iface");
    String d = iface ? "review/DeepIface" : "review/DeepSuper";
    for (int i = 0; i < n; i++) {
      ClassWriter cw = new ClassWriter(0);
      if (iface) {
        cw.visit(52, ACC_PUBLIC | ACC_INTERFACE | ACC_ABSTRACT, "review/di/I" + i, null, "java/lang/Object", i + 1 < n ? new String[] {"review/di/I" + (i + 1)} : null);
      } else {
        cw.visit(52, ACC_PUBLIC | ACC_SUPER, "review/ds/C" + i, null, i + 1 < n ? "review/ds/C" + (i + 1) : "java/lang/Object", null);
      }
      cw.visitEnd();
      m.put(iface ? "review/di/I" + i : "review/ds/C" + i, cw.toByteArray());
    }
    ClassWriter cw = new ClassWriter(0);
    cw.visit(52, ACC_PUBLIC | ACC_SUPER, d, null, "java/lang/Object", iface ? new String[] {"review/di/I0"} : null);
    cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "T", "[I", null, null).visitEnd();
    MethodVisitor mv = cw.visitMethod(ACC_STATIC, "<clinit>", "()V", null, null);
    mv.visitCode();
    mv.visitInsn(ICONST_1);
    mv.visitIntInsn(NEWARRAY, T_INT);
    mv.visitFieldInsn(PUTSTATIC, d, "T", "[I");
    mv.visitInsn(RETURN);
    mv.visitMaxs(1, 0);
    mv.visitEnd();
    if (!iface) {
      mv = cw.visitMethod(ACC_STATIC, "g", "(Lreview/ds/C0;)Lreview/ds/C" + (n - 1) + ";", null, null);
      mv.visitCode();
      mv.visitVarInsn(ALOAD, 0);
      mv.visitInsn(ARETURN);
      mv.visitMaxs(1, 1);
      mv.visitEnd();
    }
    reader(cw, d, "[I", false);
    cw.visitEnd();
    m.put(d, cw.toByteArray());
    return m;
  }

}
