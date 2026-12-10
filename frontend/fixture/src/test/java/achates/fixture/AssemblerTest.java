package achates.fixture;

import static org.junit.jupiter.api.Assertions.assertArrayEquals;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.stream.Stream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassVisitor;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * The {@code .asm} assembler (docs/fixture-format.md section 7) on listings under this module's test resources: every class it
 * writes is loaded and run by the JDK's verifier and interpreter, and every kind of error gives no class file at all.
 */
@Tag("fast")
class AssemblerTest {
  @TempDir Path tmp;

  private static String listing(String name) {
    try (var in = AssemblerTest.class.getResourceAsStream("/asm/" + name)) {
      return new String(in.readAllBytes(), java.nio.charset.StandardCharsets.UTF_8);
    } catch (IOException e) {
      throw new UncheckedIOException(e);
    }
  }

  /** Loads the classes of an assembled listing in a loader of their own; linking runs the verifier. */
  private static final class Loader extends ClassLoader {
    private final Map<String, byte[]> classes;

    Loader(Map<String, byte[]> classes) {
      super(ClassLoader.getPlatformClassLoader());
      this.classes = classes;
    }

    @Override
    protected Class<?> findClass(String name) throws ClassNotFoundException {
      byte[] b = classes.get(name.replace('.', '/'));
      if (b == null) {
        throw new ClassNotFoundException(name);
      }
      return defineClass(name, b, 0, b.length);
    }
  }

  private static Object call(Map<String, byte[]> classes, String cls, String method, Class<?>[] types, Object... args) throws Exception {
    Class<?> c = Class.forName(cls, true, new Loader(classes));
    Method m = c.getMethod(method, types);
    try {
      return m.invoke(null, args);
    } catch (InvocationTargetException e) {
      throw (Exception) e.getCause();
    }
  }

  private static Object run(Map<String, byte[]> classes, String cls, String method, Object... args) throws Exception {
    Class<?>[] types = new Class<?>[args.length];
    for (int i = 0; i < args.length; i++) {
      types[i] = args[i] instanceof Integer ? int.class : args[i] instanceof Long ? long.class : args[i].getClass();
    }
    return call(classes, cls, method, types, args);
  }

  private static AssemblerErrorProbe fails(String text) {
    Assembler.AsmError e = assertThrows(Assembler.AsmError.class, () -> Assembler.assemble(text));
    return new AssemblerErrorProbe(e);
  }

  private record AssemblerErrorProbe(Assembler.AsmError e) {
    void at(int line, String... words) {
      assertEquals(line, e.line(), e.getMessage());
      for (String w : words) {
        assertTrue(e.getMessage().contains(w), "'" + w + "' in: " + e.getMessage());
      }
    }
  }

  private static final String HEAD = ".class t/A 52\n";

  @Test
  void theStackOperationsNoCompilerEmitsRunUnderTheVerifier() throws Exception {
    Map<String, byte[]> k = Assembler.assemble(listing("Stack.asm"));
    assertEquals(List.of("t/Stack"), List.copyOf(k.keySet()));
    assertEquals(-4, run(k, "t.Stack", "swapSub", 7, 3));
    assertEquals(42L, run(k, "t.Stack", "dup2x1", 5, 21L));
    assertEquals(17L, run(k, "t.Stack", "dup2x2", 3L, 10L));
    assertEquals(7, run(k, "t.Stack", "pop2", 99L));
  }

  @Test
  void everyKindOfConstantAndOperand() throws Exception {
    Map<String, byte[]> k = Assembler.assemble(listing("Stack.asm"));
    assertEquals("a\tb\"c\\dA ; not a comment".length(), run(k, "t.Stack", "str"));
    assertEquals(5_000_000_000L, run(k, "t.Stack", "big"));
    assertEquals(-1.5f, run(k, "t.Stack", "fl"));
    assertTrue(Double.isNaN((Double) run(k, "t.Stack", "nan")));
    assertEquals(Float.NEGATIVE_INFINITY, run(k, "t.Stack", "inf"));
    assertEquals(123456789, run(k, "t.Stack", "wideInt"));
    assertEquals("java.lang.String", run(k, "t.Stack", "cls"));
    assertEquals("n=5", run(k, "t.Stack", "concat", 5));
    assertEquals(3, run(k, "t.Stack", "dims"));
    assertEquals(8, run(k, "t.Stack", "arrays", 4));
    assertEquals(9, run(k, "t.Stack", "loop", 7));
    assertEquals(1005, run(k, "t.Stack", "wide", 5));
    assertEquals(1, run(k, "t.Stack", "bump")); // each call loads the class again: the counter starts at 0 every time
  }

  @Test
  void switchesAndHandlers() throws Exception {
    Map<String, byte[]> k = Assembler.assemble(listing("Stack.asm"));
    assertEquals(List.of(-1, 10, 20, 30, -1), List.of(run(k, "t.Stack", "ts", 0), run(k, "t.Stack", "ts", 1), run(k, "t.Stack", "ts", 2), run(k, "t.Stack", "ts", 3), run(k, "t.Stack", "ts", 4)));
    assertEquals(List.of(10, 20, -1), List.of(run(k, "t.Stack", "ls", -5), run(k, "t.Stack", "ls", 1000), run(k, "t.Stack", "ls", 7)));
    assertEquals(3, run(k, "t.Stack", "div", 7, 2));
    assertEquals(-1, run(k, "t.Stack", "div", 7, 0));
  }

  @Test
  void jsrAndRetAssembleBelowVersion50() throws Exception {
    Map<String, byte[]> k = Assembler.assemble(listing("JsrRet.asm"));
    assertEquals(49, major(k.get("spec/JsrRet")));
    assertEquals(5, run(k, "spec.JsrRet", "f", 5));
  }

  @Test
  void anIrreducibleLoopGetsItsFrames() throws Exception {
    Map<String, byte[]> k = Assembler.assemble(listing("Irreducible.asm"));
    assertEquals(50, major(k.get("spec/Irreducible")));
    assertEquals(10, run(k, "spec.Irreducible", "f", 0));
    assertEquals(10, run(k, "spec.Irreducible", "f", 5));
    assertEquals(13, run(k, "spec.Irreducible", "f", 11));
  }

  @Test
  void severalClassesWithSuperclassesAndInterfaces() throws Exception {
    Map<String, byte[]> k = Assembler.assemble(listing("Multi.asm"));
    assertEquals(List.of("t/Shape", "t/Base", "t/Sq", "t/Tri", "t/Multi"), List.copyOf(k.keySet()));
    assertEquals(49, run(k, "t.Multi", "run", 7));
    assertEquals(10, run(k, "t.Multi", "pick", 1));
    assertEquals(10, run(k, "t.Multi", "pick", 0));
    assertEquals(1, run(k, "t.Multi", "thrown"));
    Loader l = new Loader(k);
    assertTrue(Class.forName("t.Shape", false, l).isInterface());
    assertTrue(java.lang.reflect.Modifier.isAbstract(Class.forName("t.Base", false, l).getModifiers()));
    assertEquals("t.Base", Class.forName("t.Sq", false, l).getSuperclass().getName());
  }

  @Test
  void theOutputIsTheSameEveryTime() {
    for (String n : List.of("Stack.asm", "JsrRet.asm", "Irreducible.asm", "Multi.asm")) {
      Map<String, byte[]> a = Assembler.assemble(listing(n));
      Map<String, byte[]> b = Assembler.assemble(listing(n));
      assertEquals(a.keySet(), b.keySet());
      a.forEach((name, bytes) -> assertArrayEquals(bytes, b.get(name), name));
    }
  }

  private static String interfaceCall(int major, String mnemonic, String suffix) {
    return ".class t/A " + major + "\n.method public f ()V\n"
        + (mnemonic.equals("invokespecial") ? "  aload_0\n" : "")
        + "  " + mnemonic + " java/lang/Object g ()V" + suffix + "\n  return\n.end\n";
  }

  private record Invocation(int opcode, String owner, String name, String descriptor, boolean itf) {}

  /** Checks both the constant-pool tag and the call decoded from the emitted bytes, without loading this deliberately invalid call. */
  private static void assertCallReference(byte[] bytes, String mnemonic, boolean itf) {
    ClassReader reader = new ClassReader(bytes);
    List<Integer> referenceTags = new ArrayList<>();
    for (int i = 1; i < reader.getItemCount(); i++) {
      int item = reader.getItem(i);
      if (item != 0) {
        int tag = reader.readByte(item - 1);
        if (tag == 10 || tag == 11) { // CONSTANT_Methodref / CONSTANT_InterfaceMethodref (JVMS 4.4.2)
          referenceTags.add(tag);
        }
      }
    }
    assertEquals(List.of(itf ? 11 : 10), referenceTags);
    List<Invocation> calls = new ArrayList<>();
    reader.accept(new ClassVisitor(Opcodes.ASM9) {
      @Override
      public MethodVisitor visitMethod(int access, String name, String descriptor, String signature, String[] exceptions) {
        return new MethodVisitor(Opcodes.ASM9) {
          @Override
          public void visitMethodInsn(int opcode, String owner, String name, String descriptor, boolean isInterface) {
            calls.add(new Invocation(opcode, owner, name, descriptor, isInterface));
          }
        };
      }
    }, 0);
    int opcode = mnemonic.equals("invokestatic") ? Opcodes.INVOKESTATIC : Opcodes.INVOKESPECIAL;
    assertEquals(List.of(new Invocation(opcode, "java/lang/Object", "g", "()V", itf)), calls);
  }

  @Test
  void explicitInterfaceReferencesOverrideAClassOwnerFromVersion52Onward() {
    for (int version = 52; version <= 65; version++) {
      for (String mnemonic : List.of("invokestatic", "invokespecial")) {
        byte[] bytes = Assembler.assemble(interfaceCall(version, mnemonic, " itf ; explicit reference kind")).get("t/A");
        assertEquals(version, major(bytes));
        assertCallReference(bytes, mnemonic, true);
        assertCallReference(Assembler.assemble(interfaceCall(version, mnemonic, "")).get("t/A"), mnemonic, false);
      }
    }
    // An older class elsewhere in the listing does not restrict this class's call.
    assertCallReference(Assembler.assemble(".class t/Old 51\n" + interfaceCall(52, "invokestatic", " itf")).get("t/A"), "invokestatic", true);
  }

  @Test
  void explicitInterfaceReferencesNeedVersion52() {
    for (int version = 45; version < 52; version++) {
      for (String mnemonic : List.of("invokestatic", "invokespecial")) {
        String text = interfaceCall(version, mnemonic, " itf");
        Assembler.AsmError error = assertThrows(Assembler.AsmError.class, () -> Assembler.assemble(text));
        assertEquals(mnemonic.equals("invokespecial") ? 4 : 3, error.line());
        assertEquals(mnemonic + " itf needs class-file major version 52 or later, got " + version, error.getMessage());
      }
    }
  }

  @Test
  void itfIsOnlyAnOptionalFourthOperandOnStaticAndSpecialCalls() {
    for (String mnemonic : List.of("invokevirtual", "invokeinterface")) {
      fails(HEAD + ".method static f ()V\n  " + mnemonic + " java/lang/Object g ()V itf\n.end\n")
          .at(3, "itf is only allowed on invokestatic and invokespecial");
    }
    for (String mnemonic : List.of("invokestatic", "invokespecial")) {
      fails(interfaceCall(52, mnemonic, " other")).at(mnemonic.equals("invokespecial") ? 4 : 3, "takes 3 operands, got 4");
      fails(interfaceCall(52, mnemonic, " itf itf")).at(mnemonic.equals("invokespecial") ? 4 : 3, "takes 3 operands, got 5");
    }
    for (var example : List.of(
        Map.entry("nop itf", "takes no operand, got 1"),
        Map.entry("iload_0 itf", "takes no operand, got 1"),
        Map.entry("bipush 1 itf", "takes 1 operand, got 2"),
        Map.entry("newarray int itf", "takes 1 operand, got 2"),
        Map.entry("iload 0 itf", "takes 1 operand, got 2"),
        Map.entry("iinc 0 1 itf", "takes 2 operands, got 3"),
        Map.entry("ldc 1 itf", "ldc takes one constant"),
        Map.entry("getstatic t/A x I itf", "takes 3 operands, got 4"),
        Map.entry("new java/lang/Object itf", "takes 1 operand, got 2"),
        Map.entry("multianewarray [[I 2 itf", "takes 2 operands, got 3"),
        Map.entry("goto L itf", "takes 1 operand, got 2"),
        Map.entry("tableswitch 0: L default: L itf", "tableswitch has no 'default: <label>' at its end"),
        Map.entry("lookupswitch 0:L default:L itf", "lookupswitch takes"),
        Map.entry("invokedynamic g ()V t/Boot boot ()V itf", "'itf' is not a constant"))) {
      fails(HEAD + ".method static f ()V\n  " + example.getKey() + "\n.end\n").at(3, example.getValue());
    }
  }

  @Test
  void anInvalidItfInALaterClassWritesNoClasses() throws IOException {
    Path src = tmp.resolve("Itf.asm");
    Files.writeString(src, ".class t/Good 65\n" + interfaceCall(51, "invokestatic", " itf"));
    Path out = Files.createDirectories(tmp.resolve("out"));
    List<Compilers.Problem> problems = Assembler.assemble(src, out);
    assertEquals(1, problems.size());
    assertEquals(4, problems.get(0).line());
    assertEquals("invokestatic itf needs class-file major version 52 or later, got 51", problems.get(0).message());
    try (Stream<Path> files = Files.walk(out)) {
      assertEquals(List.of(out), files.toList());
    }
  }

  @Test
  void noDebugAttributesAreWritten() {
    String all = new String(Assembler.assemble(listing("Stack.asm")).get("t/Stack"), java.nio.charset.StandardCharsets.ISO_8859_1);
    assertTrue(!all.contains("LineNumberTable") && !all.contains("LocalVariableTable") && !all.contains("SourceFile"));
  }

  @Test
  void theFileFormWritesClassFilesUnderTheirPackages() throws IOException {
    Path src = tmp.resolve("Multi.asm");
    Files.writeString(src, listing("Multi.asm"));
    Path out = Files.createDirectories(tmp.resolve("out"));
    assertEquals(List.of(), Assembler.assemble(src, out));
    for (String c : List.of("Shape", "Base", "Sq", "Tri", "Multi")) {
      assertTrue(Files.isRegularFile(out.resolve("t/" + c + ".class")), c);
    }
  }

  // ---- errors: never a partial class ----------------------------------------------------------------------------

  @Test
  void anUnknownMnemonic() {
    fails(HEAD + ".method static f ()V\n  nop\n  frobnicate\n  return\n.end\n").at(4, "unknown mnemonic", "frobnicate");
    fails(HEAD + ".method static f ()V\n  RETURN\n.end\n").at(3, "unknown mnemonic");
    fails(HEAD + ".method static f ()V\n  wide\n  return\n.end\n").at(3, "unknown mnemonic");
    fails(HEAD + ".method static f ()V\n  goto_w L\nL:\n  return\n.end\n").at(3, "unknown mnemonic");
  }

  @Test
  void anUndefinedLabel() {
    fails(HEAD + ".method static f ()V\n  goto Nowhere\n  return\n.end\n").at(3, "undefined label Nowhere");
    fails(HEAD + ".method static f ()V\nS:\n  nop\nE:\n  return\n  .catch any S E Missing\n.end\n").at(7, "undefined label Missing");
    // a label of another method is not in scope
    fails(HEAD + ".method static f ()V\nL:\n  return\n.end\n.method static g ()V\n  goto L\n.end\n").at(7, "undefined label L");
  }

  @Test
  void aDuplicateLabel() {
    fails(HEAD + ".method static f ()V\nL:\n  nop\nL:\n  return\n.end\n").at(5, "label L is defined twice", "line 3");
  }

  @Test
  void aMissingEnd() {
    fails(HEAD + ".method static f ()V\n  return\n").at(2, "missing .end");
    fails(HEAD + ".method static f ()V\n  return\n.method static g ()V\n  return\n.end\n").at(4, "inside a method");
  }

  @Test
  void aClassWithoutAName() {
    fails(".class 52\n").at(1, ".class takes");
    fails(".class t/A\n").at(1, "major version");
    fails("").at(0, "no .class");
    fails(".method static f ()V\n  return\n.end\n").at(1, "before the first .class");
    fails(".class t/A 99\n").at(1, "major version");
  }

  @Test
  void operandsAreChecked() {
    fails(HEAD + ".method static f ()V\n  bipush 200\n  return\n.end\n").at(3, "bipush", "outside");
    fails(HEAD + ".method static f ()V\n  bipush\n  return\n.end\n").at(3, "takes 1 operand");
    fails(HEAD + ".method static f ()V\n  return 1\n.end\n").at(3, "takes no operand");
    fails(HEAD + ".method static f ()V\n  ldc 1.5\n  return\n.end\n").at(3, "not a constant");
    fails(HEAD + ".method static f ()V\n  ldc \"abc\n  return\n.end\n").at(3, "unterminated");
    fails(HEAD + ".method static f ()V\n  ldc \"a\\qb\"\n  return\n.end\n").at(3, "escape");
    fails(HEAD + ".method static f ()V\n  newarray string\n  return\n.end\n").at(3, "newarray takes");
    fails(HEAD + ".method static f ()V\n  invokestatic t/A g (Q)V\n  return\n.end\n").at(3, "method descriptor");
    fails(HEAD + ".method static f ()V\n  getstatic t/A x V\n  return\n.end\n").at(3, "field descriptor");
    fails(HEAD + ".method static f ()V\n  multianewarray I 1\n  return\n.end\n").at(3, "array descriptor");
    fails(HEAD + ".method static f ()V\n  tableswitch 1: A B\nA:\nB:\n  return\n.end\n").at(3, "default");
    fails(HEAD + ".method static f ()V\n  lookupswitch 1:A 1:A default:A\nA:\n  return\n.end\n").at(3, "twice");
    fails(HEAD + ".method static f (I)V\n  iinc 0\n  return\n.end\n").at(3, "takes 2 operands");
  }

  @Test
  void methodsAndFields() {
    fails(HEAD + ".method sttic f ()V\n  return\n.end\n").at(2, "unknown flag");
    fails(HEAD + ".method static f\n  return\n.end\n").at(2, "method descriptor");
    fails(HEAD + ".method static f ()V\n.end\n").at(2, "no instructions");
    fails(HEAD + ".method abstract f ()V\n  return\n.end\n").at(2, "abstract method", "body");
    fails(HEAD + ".method static f ()V\n  return\n.end\n.field static x I\n").at(5, "after the first method");
    fails(HEAD + ".super a/B\n.super a/C\n").at(3, "twice");
    fails(HEAD + ".frob\n").at(2, "unknown directive");
    fails(HEAD + ".end\n").at(2, ".end outside");
    fails(HEAD + ".class t/A 52\n").at(2, "twice");
  }

  @Test
  void jsrNeedsAnOldClassFile() {
    fails(".class t/A 50\n.method static f ()V\nL:\n  jsr L\n  return\n.end\n").at(2, "jsr and ret need");
  }

  @Test
  void aBadListingWritesNothingNotEvenItsGoodClasses() throws IOException {
    Path src = tmp.resolve("Two.asm");
    Files.writeString(src, ".class t/Good 52\n.method static f ()V\n  return\n.end\n.class t/Bad 52\n.method static f ()V\n  nonsense\n.end\n");
    Path out = Files.createDirectories(tmp.resolve("out"));
    List<Compilers.Problem> p = Assembler.assemble(src, out);
    assertEquals(1, p.size());
    assertEquals(7, p.get(0).line());
    try (Stream<Path> s = Files.walk(out)) {
      assertEquals(List.of(out), s.toList());
    }
  }

  private static int major(byte[] cls) {
    return ((cls[6] & 0xff) << 8) | (cls[7] & 0xff);
  }
}
