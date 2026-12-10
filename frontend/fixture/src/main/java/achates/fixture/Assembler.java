package achates.fixture;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.function.BiConsumer;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Handle;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.util.Printer;

/**
 * The test-only assembler (docs/fixture-format.md section 7): turns a {@code .asm} listing into class files through ASM. It
 * verifies nothing: it computes max stack and max locals, and for class-file version 50 or later the stack map frames
 * ({@code COMPUTE_FRAMES}), and writes no debug attributes. A listing with an error (an unknown mnemonic, an undefined or
 * duplicate label, a missing {@code .end}, a malformed operand) gives an {@link AsmError} and no class file at all.
 */
public final class Assembler {
  private Assembler() {}

  /** The first problem of a listing. {@code line} is 1-based; 0 when the listing as a whole is wrong. */
  public static final class AsmError extends RuntimeException {
    private static final long serialVersionUID = 1L;
    private final int line;

    AsmError(int line, String message) {
      super(message);
      this.line = line;
    }

    public int line() {
      return line;
    }
  }

  /** The text that stands for this assembler in a build log. */
  public static String version() {
    return "assembler (ASM " + Opcodes.ASM9 + ")";
  }

  /** Assembles the listing {@code source}; writes {@code <outDir>/<internal name>.class} for each class, or nothing when there is an error. */
  public static List<Compilers.Problem> assemble(Path source, Path outDir) {
    try {
      Map<String, byte[]> classes = assemble(Files.readString(source, StandardCharsets.UTF_8));
      for (Map.Entry<String, byte[]> e : classes.entrySet()) {
        Path f = outDir.resolve(e.getKey() + ".class");
        Files.createDirectories(f.getParent());
        Files.write(f, e.getValue());
      }
      return List.of();
    } catch (AsmError e) {
      return List.of(new Compilers.Problem(e.line(), e.getMessage()));
    } catch (IOException e) {
      throw new UncheckedIOException(e);
    }
  }

  /** The class files of the listing {@code text}, by internal name, in the order of the listing (the primary class first). */
  public static Map<String, byte[]> assemble(String text) {
    RawClass.Listing listing = RawClass.listing(text);
    List<ClassModel> model = parse(listing.ordinary(), listing.boundaries());
    Map<String, ClassModel> byName = new LinkedHashMap<>();
    for (ClassModel c : model) {
      if (listing.raw().containsKey(c.name)) throw new AsmError(c.line, "class " + c.name + " twice");
      if (byName.put(c.name, c) != null) {
        throw new AsmError(c.line, "class " + c.name + " twice");
      }
    }
    Map<String, byte[]> out = new LinkedHashMap<>();
    for (ClassModel c : model) {
      out.put(c.name, write(c, byName));
    }
    for (RawClass c : listing.raw().values()) out.put(c.name, c.write());
    return out;
  }

  /** Checks entry declarations using listing text alone, without decoding or writing class files. */
  static void stopEntries(String text, Header.Stop stop, List<String> entries) {
    RawClass.Listing listing = RawClass.listing(text);
    List<ClassModel> ordinary = parse(listing.ordinary(), listing.boundaries());
    Map<String, ClassModel> classes = new LinkedHashMap<>();
    for (ClassModel c : ordinary) {
      if (classes.putIfAbsent(c.name, c) != null || listing.raw().containsKey(c.name))
        throw new AsmError(c.line, "class " + c.name + " twice");
    }
    if (!classes.containsKey(stop.cls().replace('.', '/')) && !listing.raw().containsKey(stop.cls().replace('.', '/')))
      throw new AsmError(stop.line(), "stop class is not a block of the listing");
    for (String id : entries) {
      int hash = id.indexOf('#'), paren = id.indexOf('(', hash);
      String owner = id.substring(0, hash).replace('.', '/'), name = id.substring(hash + 1, paren), desc = id.substring(paren);
      ClassModel c = classes.get(owner);
      RawClass raw = listing.raw().get(owner);
      boolean exists = c != null && c.methods.stream().anyMatch(m -> m.name.equals(name) && m.desc.equals(desc) && (m.access & Opcodes.ACC_ABSTRACT) == 0);
      if (!exists && !(raw != null && raw.entry(name, desc))) throw new AsmError(stop.line(), "entry has no declared method with code: " + id);
    }
  }

  /** The classes eligible for ordinary selectors and witnesses (raw blocks have no such role). */
  static java.util.Set<String> ordinaryClasses(String text) {
    var listing = RawClass.listing(text);
    return parse(listing.ordinary(), listing.boundaries()).stream().map(c -> c.name).collect(java.util.stream.Collectors.toSet());
  }

  // ---- the model of a listing ------------------------------------------------------------------------------------

  /** One instruction, replayed on a method visitor once every class of the listing is known. */
  private interface Emit extends BiConsumer<MethodVisitor, Map<String, ClassModel>> {}

  private static final class MethodModel {
    final int line;
    final int access;
    final String name;
    final String desc;
    final List<Emit> body = new ArrayList<>();
    final List<Object[]> catches = new ArrayList<>(); // {type or null, start, end, handler}
    final Map<String, Label> labels = new HashMap<>();
    final Map<String, Integer> defined = new HashMap<>();
    final Map<String, Integer> used = new LinkedHashMap<>();
    boolean jsr;

    MethodModel(int line, int access, String name, String desc) {
      this.line = line;
      this.access = access;
      this.name = name;
      this.desc = desc;
    }

    Label label(String name, int line) {
      used.putIfAbsent(name, line);
      return labels.computeIfAbsent(name, k -> new Label());
    }
  }

  private record FieldModel(int line, int access, String name, String desc) {}

  private static final class ClassModel {
    final int line;
    final int access;
    final String name;
    final int major;
    final boolean isInterface;
    String superName;
    final List<String> interfaces = new ArrayList<>();
    final List<FieldModel> fields = new ArrayList<>();
    final List<MethodModel> methods = new ArrayList<>();

    ClassModel(int line, int access, String name, int major, boolean isInterface) {
      this.line = line;
      this.access = access;
      this.name = name;
      this.major = major;
      this.isInterface = isInterface;
    }
  }

  // ---- the parser ------------------------------------------------------------------------------------------------

  private static final Pattern LABEL = Pattern.compile("[A-Za-z_][A-Za-z0-9_]*");
  private static final Pattern INT = Pattern.compile("-?[0-9]+");
  private static final Pattern DEC = Pattern.compile("-?(?:[0-9]+(?:\\.[0-9]*)?|\\.[0-9]+)(?:[eE][+-]?[0-9]+)?");
  private static final Pattern CASE = Pattern.compile("\\s*(-?[0-9]+|default)\\s*:\\s*([A-Za-z_][A-Za-z0-9_]*)\\s*");

  private static final Map<String, Integer> METHOD_FLAGS =
      Map.of("public", Opcodes.ACC_PUBLIC, "private", Opcodes.ACC_PRIVATE, "protected", Opcodes.ACC_PROTECTED, "static", Opcodes.ACC_STATIC,
          "final", Opcodes.ACC_FINAL, "abstract", Opcodes.ACC_ABSTRACT, "synchronized", Opcodes.ACC_SYNCHRONIZED);
  private static final Map<String, Integer> FIELD_FLAGS =
      Map.of("public", Opcodes.ACC_PUBLIC, "private", Opcodes.ACC_PRIVATE, "protected", Opcodes.ACC_PROTECTED, "static", Opcodes.ACC_STATIC,
          "final", Opcodes.ACC_FINAL, "volatile", Opcodes.ACC_VOLATILE, "transient", Opcodes.ACC_TRANSIENT);
  private static final Map<String, Integer> NEWARRAY =
      Map.of("boolean", Opcodes.T_BOOLEAN, "char", Opcodes.T_CHAR, "float", Opcodes.T_FLOAT, "double", Opcodes.T_DOUBLE, "byte", Opcodes.T_BYTE,
          "short", Opcodes.T_SHORT, "int", Opcodes.T_INT, "long", Opcodes.T_LONG);

  /** Mnemonic to opcode, from ASM's own table (so no spelling is written twice); {@code wide} is the assembler's choice, not the listing's. */
  private static final Map<String, Integer> MNEMONICS = new HashMap<>();

  static {
    for (int op = 0; op < Printer.OPCODES.length; op++) {
      String m = Printer.OPCODES[op].toLowerCase(java.util.Locale.ROOT);
      if (!m.isEmpty()) {
        MNEMONICS.put(m, op);
      }
    }
    MNEMONICS.remove("wide");
  }

  private static List<ClassModel> parse(String text, java.util.Set<Integer> rawBoundaries) {
    List<ClassModel> classes = new ArrayList<>();
    ClassModel cur = null;
    MethodModel m = null;
    String[] lines = text.split("\n", -1);
    boolean header = true;
    for (int i = 0; i < lines.length; i++) {
      int no = i + 1;
      if (rawBoundaries.contains(no)) cur = null;
      String raw = lines[i].endsWith("\r") ? lines[i].substring(0, lines[i].length() - 1) : lines[i];
      if (header && raw.startsWith("//")) {
        continue; // the fixture header (section 2)
      }
      List<String> t = tokens(raw, no);
      if (t.isEmpty()) {
        continue;
      }
      header = false;
      String head = t.get(0);
      if (m != null) {
        if (head.equals(".end")) {
          if (t.size() != 1) {
            throw new AsmError(no, ".end takes no operand");
          }
          finish(m, no);
          cur.methods.add(m);
          m = null;
        } else if (head.equals(".catch")) {
          if (t.size() != 5) {
            throw new AsmError(no, ".catch takes a class (or 'any'), a start label, an end label and a handler label");
          }
          m.catches.add(
              new Object[] {t.get(1).equals("any") ? null : internalName(t.get(1), no), m.label(label(t.get(2), no), no), m.label(label(t.get(3), no), no),
                  m.label(label(t.get(4), no), no)});
        } else if (head.startsWith(".")) {
          throw new AsmError(no, "directive " + head + " inside a method (is a '.end' missing?)");
        } else if (t.size() == 1 && head.endsWith(":")) {
          String name = label(head.substring(0, head.length() - 1), no);
          if (m.defined.putIfAbsent(name, no) != null) {
            throw new AsmError(no, "label " + name + " is defined twice (first on line " + m.defined.get(name) + ")");
          }
          Label l = m.labels.computeIfAbsent(name, k -> new Label()); // a definition is not a use
          m.body.add((mv, cs) -> mv.visitLabel(l));
        } else {
          instruction(m, t, no, cur.major);
        }
        continue;
      }
      switch (head) {
        case ".class" -> {
          cur = classLine(t, no);
          classes.add(cur);
        }
        case ".super" -> {
          need(cur, head, no);
          if (t.size() != 2) {
            throw new AsmError(no, ".super takes one internal class name");
          }
          if (cur.superName != null) {
            throw new AsmError(no, ".super twice in class " + cur.name);
          }
          cur.superName = internalName(t.get(1), no);
        }
        case ".implements" -> {
          need(cur, head, no);
          if (t.size() != 2) {
            throw new AsmError(no, ".implements takes one internal class name");
          }
          cur.interfaces.add(internalName(t.get(1), no));
        }
        case ".field" -> {
          need(cur, head, no);
          if (!cur.methods.isEmpty()) {
            throw new AsmError(no, ".field after the first method of class " + cur.name + " (section 7)");
          }
          if (t.size() < 3) {
            throw new AsmError(no, ".field takes flags, a name and a descriptor");
          }
          int access = flags(t.subList(1, t.size() - 2), FIELD_FLAGS, no);
          String name = memberName(t.get(t.size() - 2), no);
          cur.fields.add(new FieldModel(no, access, name, fieldDescriptor(t.get(t.size() - 1), no)));
        }
        case ".method" -> {
          need(cur, head, no);
          if (t.size() < 3) {
            throw new AsmError(no, ".method takes flags, a name and a descriptor");
          }
          int access = flags(t.subList(1, t.size() - 2), METHOD_FLAGS, no);
          String name = memberName(t.get(t.size() - 2), no);
          m = new MethodModel(no, access, name, methodDescriptor(t.get(t.size() - 1), no));
        }
        case ".end" -> throw new AsmError(no, ".end outside a method");
        case ".catch" -> throw new AsmError(no, ".catch outside a method");
        default -> throw new AsmError(no, (head.startsWith(".") ? "unknown directive " : "text outside a method: ") + head);
      }
    }
    if (m != null) {
      throw new AsmError(m.line, "missing .end: method " + m.name + m.desc + " is not closed");
    }
    if (classes.isEmpty()) {
      throw new AsmError(0, "no .class line");
    }
    return classes;
  }

  private static void need(ClassModel cur, String directive, int no) {
    if (cur == null) {
      throw new AsmError(no, directive + " before the first .class");
    }
  }

  private static String label(String s, int no) {
    if (!LABEL.matcher(s).matches()) {
      throw new AsmError(no, "'" + s + "' is not a label name ([A-Za-z_][A-Za-z0-9_]*)");
    }
    return s;
  }

  private static ClassModel classLine(List<String> t, int no) {
    if (t.size() < 3) {
      throw new AsmError(no, ".class takes optional flags, an internal name and a major version");
    }
    int access = 0;
    boolean isInterface = false;
    boolean isAbstract = false;
    for (String f : t.subList(1, t.size() - 2)) {
      switch (f) {
        case "final" -> access |= Opcodes.ACC_FINAL;
        case "abstract" -> isAbstract = true;
        case "interface" -> isInterface = true;
        default -> throw new AsmError(no, "unknown class flag '" + f + "' (final, abstract, interface)");
      }
    }
    String name = internalName(t.get(t.size() - 2), no);
    if (!INT.matcher(t.get(t.size() - 1)).matches()) {
      throw new AsmError(no, "the major version '" + t.get(t.size() - 1) + "' is not a decimal integer");
    }
    int major = Integer.parseInt(t.get(t.size() - 1));
    if (major < 45 || major > 65) {
      throw new AsmError(no, "major version " + major + " is outside 45..65 (the pinned JDK 21)");
    }
    access |= Opcodes.ACC_PUBLIC | (isInterface ? Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT : Opcodes.ACC_SUPER);
    if (isAbstract) {
      access |= Opcodes.ACC_ABSTRACT;
    }
    return new ClassModel(no, access, name, major, isInterface);
  }

  private static int flags(List<String> words, Map<String, Integer> allowed, int no) {
    int access = 0;
    for (String w : words) {
      Integer f = allowed.get(w);
      if (f == null) {
        throw new AsmError(no, "unknown flag '" + w + "' (allowed: " + String.join(", ", new java.util.TreeSet<>(allowed.keySet())) + ")");
      }
      if ((access & f) != 0) {
        throw new AsmError(no, "flag '" + w + "' twice");
      }
      access |= f;
    }
    return access;
  }

  private static String internalName(String s, int no) {
    if (s.isEmpty() || s.contains(".") || s.contains(";") || s.contains("[") || s.startsWith("/") || s.endsWith("/") || s.contains("//") || s.contains("\"")) {
      throw new AsmError(no, "'" + s + "' is not an internal class name (a/b/C)");
    }
    return s;
  }

  /** An owner of a member reference: an internal name, or an array descriptor (for {@code clone} on an array). */
  private static String owner(String s, int no) {
    return s.startsWith("[") ? fieldDescriptor(s, no) : internalName(s, no);
  }

  private static String memberName(String s, int no) {
    if (s.equals("<init>") || s.equals("<clinit>")) {
      return s;
    }
    if (s.isEmpty() || s.matches(".*[.;\\[/<>\"].*")) {
      throw new AsmError(no, "'" + s + "' is not a member name");
    }
    return s;
  }

  private static String fieldDescriptor(String d, int no) {
    int end = skipField(d, 0);
    if (end != d.length()) {
      throw new AsmError(no, "'" + d + "' is not a field descriptor");
    }
    return d;
  }

  private static String methodDescriptor(String d, int no) {
    int i = 0;
    if (!d.startsWith("(")) {
      throw new AsmError(no, "'" + d + "' is not a method descriptor");
    }
    i++;
    while (i < d.length() && d.charAt(i) != ')') {
      i = skipField(d, i);
      if (i < 0) {
        throw new AsmError(no, "'" + d + "' is not a method descriptor");
      }
    }
    if (i >= d.length()) {
      throw new AsmError(no, "'" + d + "' is not a method descriptor");
    }
    i++;
    if (d.startsWith("V", i) && i + 1 == d.length()) {
      return d;
    }
    if (skipField(d, i) != d.length()) {
      throw new AsmError(no, "'" + d + "' is not a method descriptor");
    }
    return d;
  }

  /** The index after the field descriptor at {@code i}, or -1 when there is none. */
  private static int skipField(String d, int i) {
    int dims = 0;
    while (i < d.length() && d.charAt(i) == '[') {
      i++;
      dims++;
    }
    if (dims > 255 || i >= d.length()) {
      return -1;
    }
    char c = d.charAt(i);
    if ("ZBCSIJFD".indexOf(c) >= 0) {
      return i + 1;
    }
    if (c == 'L') {
      int semi = d.indexOf(';', i);
      if (semi < i + 2 || d.substring(i + 1, semi).matches(".*[.\\[;].*")) {
        return -1;
      }
      return semi + 1;
    }
    return -1;
  }

  /**
   * Splits a line into tokens: whitespace separates, a double-quoted string is one token (kept with its quotes), and a
   * {@code ;} at the start of a token begins a comment (a {@code ;} inside a token, as in {@code Ljava/lang/String;}, is part of it).
   */
  static List<String> tokens(String line, int no) {
    List<String> out = new ArrayList<>();
    int i = 0;
    int n = line.length();
    while (i < n) {
      char c = line.charAt(i);
      if (c == ' ' || c == '\t') {
        i++;
      } else if (c == ';') {
        break; // a comment starts where a token would (a descriptor's own ';' is inside its token)
      } else if (c == '"') {
        int j = i + 1;
        while (j < n && line.charAt(j) != '"') {
          j += line.charAt(j) == '\\' ? 2 : 1;
        }
        if (j >= n) {
          throw new AsmError(no, "unterminated string constant");
        }
        out.add(line.substring(i, j + 1));
        i = j + 1;
      } else {
        int j = i;
        while (j < n && " \t".indexOf(line.charAt(j)) < 0) {
          j++;
        }
        out.add(line.substring(i, j));
        i = j;
      }
    }
    return out;
  }

  private static void finish(MethodModel m, int no) {
    for (Map.Entry<String, Integer> u : m.used.entrySet()) {
      if (!m.defined.containsKey(u.getKey())) {
        throw new AsmError(u.getValue(), "undefined label " + u.getKey() + " in method " + m.name + m.desc);
      }
    }
    boolean bodyless = (m.access & Opcodes.ACC_ABSTRACT) != 0;
    int instructions = m.body.size() - m.defined.size();
    if (bodyless && (instructions > 0 || !m.defined.isEmpty() || !m.catches.isEmpty())) {
      throw new AsmError(m.line, "abstract method " + m.name + m.desc + " has a body");
    }
    if (!bodyless && instructions == 0) {
      throw new AsmError(m.line, "method " + m.name + m.desc + " has no instructions (an abstract method says 'abstract')");
    }
  }

  // ---- instructions ----------------------------------------------------------------------------------------------

  private static void instruction(MethodModel m, List<String> t, int no, int major) {
    String mn = t.get(0);
    Integer boxed = MNEMONICS.get(mn);
    if (boxed == null) {
      throw new AsmError(no, "unknown mnemonic '" + mn + "'");
    }
    int op = boxed;
    List<String> a = t.subList(1, t.size());
    if (op >= 26 && op <= 45 || op >= 59 && op <= 78) { // iload_0 .. aload_3, istore_0 .. astore_3
      arity(mn, a, 0, no);
      int base = op <= 45 ? Opcodes.ILOAD + (op - 26) / 4 : Opcodes.ISTORE + (op - 59) / 4;
      int slot = op <= 45 ? (op - 26) % 4 : (op - 59) % 4;
      m.body.add((mv, cs) -> mv.visitVarInsn(base, slot));
      return;
    }
    switch (op) {
      case Opcodes.BIPUSH, Opcodes.SIPUSH -> {
        arity(mn, a, 1, no);
        int v = intIn(a.get(0), op == Opcodes.BIPUSH ? Byte.MIN_VALUE : Short.MIN_VALUE, op == Opcodes.BIPUSH ? Byte.MAX_VALUE : Short.MAX_VALUE, mn, no);
        m.body.add((mv, cs) -> mv.visitIntInsn(op, v));
      }
      case Opcodes.NEWARRAY -> {
        arity(mn, a, 1, no);
        Integer atype = NEWARRAY.get(a.get(0));
        if (atype == null) {
          throw new AsmError(no, "newarray takes one of " + String.join(", ", new java.util.TreeSet<>(NEWARRAY.keySet())) + ", not '" + a.get(0) + "'");
        }
        m.body.add((mv, cs) -> mv.visitIntInsn(op, atype));
      }
      case Opcodes.ILOAD, Opcodes.LLOAD, Opcodes.FLOAD, Opcodes.DLOAD, Opcodes.ALOAD, Opcodes.ISTORE, Opcodes.LSTORE, Opcodes.FSTORE, Opcodes.DSTORE,
          Opcodes.ASTORE, Opcodes.RET -> {
        arity(mn, a, 1, no);
        int v = intIn(a.get(0), 0, 65535, mn, no);
        m.jsr |= op == Opcodes.RET;
        m.body.add((mv, cs) -> mv.visitVarInsn(op, v));
      }
      case Opcodes.IINC -> {
        arity(mn, a, 2, no);
        int v = intIn(a.get(0), 0, 65535, mn, no);
        int d = intIn(a.get(1), Short.MIN_VALUE, Short.MAX_VALUE, mn, no);
        m.body.add((mv, cs) -> mv.visitIincInsn(v, d));
      }
      case Opcodes.LDC, 19, 20 -> { // ldc, ldc_w, ldc2_w: ASM picks the form
        Object[] c = constant(a, 0, no);
        if (c[1] != null && (Integer) c[1] != a.size()) {
          throw new AsmError(no, "ldc takes one constant");
        }
        Object k = c[0];
        m.body.add((mv, cs) -> mv.visitLdcInsn(k));
      }
      case Opcodes.GETSTATIC, Opcodes.PUTSTATIC, Opcodes.GETFIELD, Opcodes.PUTFIELD -> {
        arity(mn, a, 3, no);
        String o = owner(a.get(0), no);
        String n = memberName(a.get(1), no);
        String d = fieldDescriptor(a.get(2), no);
        m.body.add((mv, cs) -> mv.visitFieldInsn(op, o, n, d));
      }
      case Opcodes.INVOKEVIRTUAL, Opcodes.INVOKESPECIAL, Opcodes.INVOKESTATIC, Opcodes.INVOKEINTERFACE -> {
        boolean itf = a.size() == 4 && a.get(3).equals("itf");
        if (itf) {
          if (op != Opcodes.INVOKESTATIC && op != Opcodes.INVOKESPECIAL) {
            throw new AsmError(no, "itf is only allowed on invokestatic and invokespecial");
          }
          if (major < 52) {
            throw new AsmError(no, mn + " itf needs class-file major version 52 or later, got " + major);
          }
        } else {
          arity(mn, a, 3, no);
        }
        String o = owner(a.get(0), no);
        String n = memberName(a.get(1), no);
        String d = methodDescriptor(a.get(2), no);
        m.body.add((mv, cs) -> mv.visitMethodInsn(op, o, n, d, itf || op == Opcodes.INVOKEINTERFACE || isInterface(o, cs)));
      }
      case Opcodes.INVOKEDYNAMIC -> {
        if (a.size() < 5) {
          throw new AsmError(no, "invokedynamic takes a name, a descriptor, a bootstrap owner, name and descriptor, then constants");
        }
        String n = memberName(a.get(0), no);
        String d = methodDescriptor(a.get(1), no);
        String bo = internalName(a.get(2), no);
        String bn = memberName(a.get(3), no);
        String bd = methodDescriptor(a.get(4), no);
        List<Object> args = new ArrayList<>();
        int i = 5;
        while (i < a.size()) {
          Object[] c = constant(a, i, no);
          args.add(c[0]);
          i = (Integer) c[1];
        }
        m.body.add((mv, cs) -> mv.visitInvokeDynamicInsn(n, d, new Handle(Opcodes.H_INVOKESTATIC, bo, bn, bd, isInterface(bo, cs)), args.toArray()));
      }
      case Opcodes.NEW, Opcodes.CHECKCAST, Opcodes.INSTANCEOF, Opcodes.ANEWARRAY -> {
        arity(mn, a, 1, no);
        String o = op == Opcodes.NEW ? internalName(a.get(0), no) : owner(a.get(0), no);
        m.body.add((mv, cs) -> mv.visitTypeInsn(op, o));
      }
      case Opcodes.MULTIANEWARRAY -> {
        arity(mn, a, 2, no);
        String d = fieldDescriptor(a.get(0), no);
        if (!d.startsWith("[")) {
          throw new AsmError(no, "multianewarray takes an array descriptor, not '" + d + "'");
        }
        int dims = intIn(a.get(1), 1, 255, mn, no);
        m.body.add((mv, cs) -> mv.visitMultiANewArrayInsn(d, dims));
      }
      case Opcodes.GOTO, Opcodes.JSR, Opcodes.IFEQ, Opcodes.IFNE, Opcodes.IFLT, Opcodes.IFGE, Opcodes.IFGT, Opcodes.IFLE, Opcodes.IF_ICMPEQ,
          Opcodes.IF_ICMPNE, Opcodes.IF_ICMPLT, Opcodes.IF_ICMPGE, Opcodes.IF_ICMPGT, Opcodes.IF_ICMPLE, Opcodes.IF_ACMPEQ, Opcodes.IF_ACMPNE,
          Opcodes.IFNULL, Opcodes.IFNONNULL -> {
        arity(mn, a, 1, no);
        Label l = m.label(label(a.get(0), no), no);
        m.jsr |= op == Opcodes.JSR;
        m.body.add((mv, cs) -> mv.visitJumpInsn(op, l));
      }
      case Opcodes.TABLESWITCH -> tableSwitch(m, a, no);
      case Opcodes.LOOKUPSWITCH -> lookupSwitch(m, a, no);
      default -> {
        arity(mn, a, 0, no);
        m.body.add((mv, cs) -> mv.visitInsn(op));
      }
    }
  }

  private static void arity(String mn, List<String> a, int n, int no) {
    if (a.size() != n) {
      throw new AsmError(no, mn + " takes " + (n == 0 ? "no operand" : n + (n == 1 ? " operand" : " operands")) + ", got " + a.size());
    }
  }

  private static int intIn(String s, int lo, int hi, String mn, int no) {
    if (!INT.matcher(s).matches()) {
      throw new AsmError(no, mn + ": '" + s + "' is not a decimal integer");
    }
    try {
      int v = Integer.parseInt(s);
      if (v >= lo && v <= hi) {
        return v;
      }
    } catch (NumberFormatException e) {
      // falls through
    }
    throw new AsmError(no, mn + ": " + s + " is outside " + lo + ".." + hi);
  }

  /** {@code tableswitch <low>: L L … default: L}. */
  private static void tableSwitch(MethodModel m, List<String> a, int no) {
    String rest = String.join(" ", a);
    int colon = rest.indexOf(':');
    if (colon < 0) {
      throw new AsmError(no, "tableswitch takes '<low>: <label> … default: <label>'");
    }
    int low = intIn(rest.substring(0, colon).strip(), Integer.MIN_VALUE, Integer.MAX_VALUE, "tableswitch", no);
    String tail = rest.substring(colon + 1).strip();
    Matcher d = Pattern.compile("(.*?)\\bdefault\\s*:\\s*([A-Za-z_][A-Za-z0-9_]*)").matcher(tail);
    if (!d.matches()) {
      throw new AsmError(no, "tableswitch has no 'default: <label>' at its end");
    }
    List<Label> labels = new ArrayList<>();
    for (String l : d.group(1).strip().isEmpty() ? new String[0] : d.group(1).strip().split("\\s+")) {
      labels.add(m.label(label(l, no), no));
    }
    if (labels.isEmpty()) {
      throw new AsmError(no, "tableswitch has no case label");
    }
    long high = (long) low + labels.size() - 1;
    if (high > Integer.MAX_VALUE) {
      throw new AsmError(no, "tableswitch: the cases run past the largest int");
    }
    Label dflt = m.label(label(d.group(2), no), no);
    m.body.add((mv, cs) -> mv.visitTableSwitchInsn(low, (int) high, dflt, labels.toArray(Label[]::new)));
  }

  /** {@code lookupswitch <key>:L <key>:L … default:L}. */
  private static void lookupSwitch(MethodModel m, List<String> a, int no) {
    String rest = String.join(" ", a);
    List<Integer> keys = new ArrayList<>();
    List<Label> labels = new ArrayList<>();
    Label dflt = null;
    int pos = 0;
    Matcher c = CASE.matcher(rest);
    while (pos < rest.length()) {
      if (!c.find(pos) || c.start() != pos) {
        throw new AsmError(no, "lookupswitch takes '<key>:<label> … default:<label>'");
      }
      Label l = m.label(label(c.group(2), no), no);
      if (c.group(1).equals("default")) {
        if (dflt != null) {
          throw new AsmError(no, "lookupswitch has two defaults");
        }
        dflt = l;
      } else {
        int k = intIn(c.group(1), Integer.MIN_VALUE, Integer.MAX_VALUE, "lookupswitch", no);
        if (keys.contains(k)) {
          throw new AsmError(no, "lookupswitch: key " + k + " twice");
        }
        keys.add(k);
        labels.add(l);
      }
      pos = c.end();
    }
    if (dflt == null) {
      throw new AsmError(no, "lookupswitch has no 'default:<label>'");
    }
    int[] k = keys.stream().mapToInt(Integer::intValue).toArray();
    Label d = dflt;
    m.body.add((mv, cs) -> mv.visitLookupSwitchInsn(d, k, labels.toArray(Label[]::new)));
  }

  /** The constant at {@code a[i]}: {@code {value, index after it}}. */
  private static Object[] constant(List<String> a, int i, int no) {
    if (i >= a.size()) {
      throw new AsmError(no, "ldc takes a constant");
    }
    String s = a.get(i);
    if (s.equals("class")) {
      if (i + 1 >= a.size()) {
        throw new AsmError(no, "'class' takes an internal name");
      }
      String n = a.get(i + 1);
      return new Object[] {Type.getObjectType(n.startsWith("[") ? fieldDescriptor(n, no) : internalName(n, no)), i + 2};
    }
    if (s.startsWith("\"")) {
      return new Object[] {unescape(s.substring(1, s.length() - 1), no), i + 1};
    }
    if (INT.matcher(s).matches()) {
      return new Object[] {intIn(s, Integer.MIN_VALUE, Integer.MAX_VALUE, "ldc", no), i + 1};
    }
    if (s.endsWith("L") && INT.matcher(s.substring(0, s.length() - 1)).matches()) {
      try {
        return new Object[] {Long.parseLong(s.substring(0, s.length() - 1)), i + 1};
      } catch (NumberFormatException e) {
        throw new AsmError(no, "ldc: " + s + " is outside the range of a long");
      }
    }
    if (s.endsWith("F") || s.endsWith("D")) {
      String body = s.substring(0, s.length() - 1);
      boolean f = s.endsWith("F");
      double v;
      switch (body) {
        case "NaN" -> v = Double.NaN;
        case "Inf" -> v = Double.POSITIVE_INFINITY;
        case "-Inf" -> v = Double.NEGATIVE_INFINITY;
        default -> {
          if (!DEC.matcher(body).matches()) {
            throw new AsmError(no, "ldc: '" + s + "' is not a constant");
          }
          Object parsed = f ? (Object) Float.parseFloat(body) : (Object) Double.parseDouble(body);
          return new Object[] {parsed, i + 1};
        }
      }
      return new Object[] {f ? (Object) (float) v : (Object) v, i + 1};
    }
    throw new AsmError(no, "ldc: '" + s + "' is not a constant (42, 42L, 1.5F, 1.5D, \"text\" or class <name>)");
  }

  static String unescape(String s, int no) {
    StringBuilder sb = new StringBuilder();
    for (int i = 0; i < s.length(); i++) {
      char c = s.charAt(i);
      if (c != '\\') {
        sb.append(c);
        continue;
      }
      if (++i >= s.length()) {
        throw new AsmError(no, "a string ends in a lone backslash");
      }
      switch (s.charAt(i)) {
        case '\\' -> sb.append('\\');
        case '"' -> sb.append('"');
        case 'n' -> sb.append('\n');
        case 't' -> sb.append('\t');
        case 'u' -> {
          if (i + 5 > s.length()) {
            throw new AsmError(no, "\\u needs four hex digits");
          }
          String hex = s.substring(i + 1, i + 5);
          if (!hex.matches("[0-9a-fA-F]{4}")) {
            throw new AsmError(no, "\\u needs four hex digits, not '" + hex + "'");
          }
          sb.append((char) Integer.parseInt(hex, 16));
          i += 4;
        }
        default -> throw new AsmError(no, "unknown escape \\" + s.charAt(i) + " (\\\\ \\\" \\n \\t \\uXXXX)");
      }
    }
    return sb.toString();
  }

  // ---- writing the class files -----------------------------------------------------------------------------------

  private static byte[] write(ClassModel c, Map<String, ClassModel> listing) {
    boolean frames = c.major >= 50;
    ClassWriter cw =
        new ClassWriter(frames ? ClassWriter.COMPUTE_FRAMES : ClassWriter.COMPUTE_MAXS) {
          @Override
          protected String getCommonSuperClass(String a, String b) {
            return commonSuper(a, b, listing);
          }
        };
    cw.visit(c.major, c.access, c.name, null, c.superName != null ? c.superName : "java/lang/Object", c.interfaces.toArray(String[]::new));
    for (FieldModel f : c.fields) {
      cw.visitField(f.access(), f.name(), f.desc(), null, null).visitEnd();
    }
    MethodModel at = null;
    try {
      for (MethodModel m : c.methods) {
        at = m;
        MethodVisitor mv = cw.visitMethod(m.access, m.name, m.desc, null, null);
        if ((m.access & Opcodes.ACC_ABSTRACT) == 0) {
          if (frames && m.jsr) {
            throw new AsmError(m.line, "jsr and ret need class-file major version below 50 (no stack map frames): " + m.name + m.desc);
          }
          mv.visitCode();
          for (Object[] k : m.catches) {
            mv.visitTryCatchBlock((Label) k[1], (Label) k[2], (Label) k[3], (String) k[0]);
          }
          for (Emit e : m.body) {
            e.accept(mv, listing);
          }
          mv.visitMaxs(0, 0);
        }
        mv.visitEnd();
      }
      cw.visitEnd();
      return cw.toByteArray();
    } catch (AsmError e) {
      throw e;
    } catch (RuntimeException e) {
      throw new AsmError(at == null ? c.line : at.line, "ASM could not assemble " + (at == null ? "class " + c.name : "method " + at.name + at.desc) + ": " + e);
    }
  }

  /** True when {@code name} is an interface: a class of the listing, or a class of the JDK. */
  private static boolean isInterface(String name, Map<String, ClassModel> listing) {
    ClassModel c = listing.get(name);
    if (c != null) {
      return c.isInterface;
    }
    Class<?> k = jdkClass(name);
    return k != null && k.isInterface();
  }

  private static Class<?> jdkClass(String name) {
    if (name.startsWith("[")) {
      return null;
    }
    try {
      return Class.forName(name.replace('/', '.'), false, ClassLoader.getPlatformClassLoader());
    } catch (ClassNotFoundException | LinkageError e) {
      return null;
    }
  }

  /** The least common superclass for {@code COMPUTE_FRAMES}, over the listing's classes and the JDK's; never loads a fixture class. */
  private static String commonSuper(String a, String b, Map<String, ClassModel> listing) {
    if (a.equals(b)) {
      return a;
    }
    if (isInterface(a, listing) || isInterface(b, listing)) {
      return "java/lang/Object";
    }
    List<String> chain = new ArrayList<>();
    for (String x = a; x != null; x = superOf(x, listing)) {
      chain.add(x);
    }
    for (String y = b; y != null; y = superOf(y, listing)) {
      if (chain.contains(y)) {
        return y;
      }
    }
    return "java/lang/Object";
  }

  private static String superOf(String name, Map<String, ClassModel> listing) {
    if (name.equals("java/lang/Object")) {
      return null;
    }
    ClassModel c = listing.get(name);
    if (c != null) {
      return c.superName != null ? c.superName : "java/lang/Object";
    }
    Class<?> k = jdkClass(name);
    if (k == null) {
      throw new AsmError(0, "cannot compute stack map frames: class " + name + " is neither in the listing nor in the JDK");
    }
    return k.getSuperclass() == null ? null : k.getSuperclass().getName().replace('.', '/');
  }
}
