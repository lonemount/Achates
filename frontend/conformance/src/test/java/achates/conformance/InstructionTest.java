package achates.conformance;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.PrintStream;
import java.io.StringReader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.stream.Stream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassVisitor;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/** The ground truth runs the instruction itself: the class of each operation holds that instruction and nothing else. */
@Tag("fast")
class InstructionTest {
  private static final Map<String, Integer> EXPECTED = Map.ofEntries(Map.entry("iadd", Opcodes.IADD), Map.entry("isub", Opcodes.ISUB),
      Map.entry("imul", Opcodes.IMUL), Map.entry("idiv", Opcodes.IDIV), Map.entry("irem", Opcodes.IREM), Map.entry("iand", Opcodes.IAND),
      Map.entry("ior", Opcodes.IOR), Map.entry("ixor", Opcodes.IXOR), Map.entry("ishl", Opcodes.ISHL), Map.entry("ishr", Opcodes.ISHR),
      Map.entry("iushr", Opcodes.IUSHR), Map.entry("ineg", Opcodes.INEG), Map.entry("ladd", Opcodes.LADD), Map.entry("lsub", Opcodes.LSUB),
      Map.entry("lmul", Opcodes.LMUL), Map.entry("ldiv", Opcodes.LDIV), Map.entry("lrem", Opcodes.LREM), Map.entry("land", Opcodes.LAND),
      Map.entry("lor", Opcodes.LOR), Map.entry("lxor", Opcodes.LXOR), Map.entry("lshl", Opcodes.LSHL), Map.entry("lshr", Opcodes.LSHR),
      Map.entry("lushr", Opcodes.LUSHR), Map.entry("lneg", Opcodes.LNEG), Map.entry("i2l", Opcodes.I2L), Map.entry("l2i", Opcodes.L2I),
      Map.entry("i2b", Opcodes.I2B), Map.entry("i2s", Opcodes.I2S), Map.entry("i2c", Opcodes.I2C));

  private static final Set<String> CONVERSIONS = Set.of("ofBool", "toBool", "ofByte", "ofShort", "ofChar", "toByte", "toShort", "toChar");

  /** The instruction of a load or a store, by the letter of the array type ({@code z} is the {@code boolean[]} that {@code baload} also reads). */
  private static final Map<Character, Integer> LOADS = Map.of('i', Opcodes.IALOAD, 'l', Opcodes.LALOAD, 'b', Opcodes.BALOAD, 'z', Opcodes.BALOAD,
      'c', Opcodes.CALOAD, 's', Opcodes.SALOAD, 'a', Opcodes.AALOAD);
  private static final Map<Character, Integer> STORES = Map.of('i', Opcodes.IASTORE, 'l', Opcodes.LASTORE, 'b', Opcodes.BASTORE, 'z', Opcodes.BASTORE,
      'c', Opcodes.CASTORE, 's', Opcodes.SASTORE, 'a', Opcodes.AASTORE);

  private static final Map<String, Integer> JUMPS = Map.of("icmpeq", Opcodes.IF_ICMPEQ, "icmpne", Opcodes.IF_ICMPNE, "icmplt", Opcodes.IF_ICMPLT,
      "icmpge", Opcodes.IF_ICMPGE, "icmpgt", Opcodes.IF_ICMPGT, "icmple", Opcodes.IF_ICMPLE);

  /** The opcodes of the instructions of {@code run} other than loads, in order (a return included); {@code iinc} is 132. */
  private static List<Integer> instructions(Path classFile) throws Exception {
    List<Integer> ops = new ArrayList<>();
    String[] descriptor = new String[1];
    new ClassReader(Files.readAllBytes(classFile)).accept(new ClassVisitor(Opcodes.ASM9) {
      @Override
      public MethodVisitor visitMethod(int access, String name, String desc, String signature, String[] exceptions) {
        if (!name.equals("run")) {
          return null;
        }
        descriptor[0] = desc;
        return new MethodVisitor(Opcodes.ASM9) {
          @Override
          public void visitInsn(int opcode) {
            ops.add(opcode);
          }

          @Override
          public void visitIincInsn(int varIndex, int increment) {
            ops.add(Opcodes.IINC);
          }

          @Override
          public void visitJumpInsn(int opcode, org.objectweb.asm.Label label) {
            ops.add(opcode);
          }

          @Override
          public void visitMethodInsn(int opcode, String owner, String name, String desc, boolean itf) {
            ops.add(opcode);
          }

          @Override
          public void visitLdcInsn(Object value) {
            ops.add(Opcodes.LDC);
          }

          @Override
          public void visitIntInsn(int opcode, int operand) {
            ops.add(opcode);   // bipush, sipush and newarray
          }

          @Override
          public void visitMultiANewArrayInsn(String descriptor, int dimensions) {
            ops.add(Opcodes.MULTIANEWARRAY);
          }

          @Override
          public void visitFieldInsn(int opcode, String owner, String name, String descriptor) {
            ops.add(opcode);
          }

          @Override
          public void visitTypeInsn(int opcode, String type) {
            ops.add(opcode);
          }
        };
      }
    }, 0);
    assertTrue(descriptor[0] != null, "no run method in " + classFile);
    return ops;
  }

  @Test
  void theProgramOfEachOperationIsTheInstructionAndAReturn(@TempDir Path tmp) throws Exception {
    for (Op op : Ops.all()) {
      Path dir = tmp.resolve(op.name());
      Instruction.write(op, Set.of(1L, -1L, 200L), dir);
      if (op.immediate() != null) {
        for (long d : new long[] {1, -1, 200}) {
          assertEquals(List.of(Opcodes.IINC, Opcodes.IRETURN), instructions(dir.resolve(Instruction.immediateClass(d) + ".class")), op.name());
        }
        continue;
      }
      List<Integer> ops = instructions(dir.resolve("Conf.class"));
      int ret = switch (op.result().valueType().descriptor().charAt(0)) {
        case 'J' -> Opcodes.LRETURN;
        case '[' -> Opcodes.ARETURN;
        default -> Opcodes.IRETURN;
      };
      String n = op.name();
      if (JdkInstruction.supports(op)) {
        assertEquals(n.startsWith("jdk_arraycopy_")
            ? List.of(Opcodes.IFEQ, Opcodes.INVOKESTATIC, ret) : List.of(Opcodes.INVOKESTATIC, ret), ops,
            n + " directly calls the JDK and returns its result or the written array");
      } else if (n.startsWith("getfield") || n.startsWith("putfield")) {
        var expected = new ArrayList<>(List.of(Opcodes.IFEQ, Opcodes.NEW, Opcodes.DUP, Opcodes.INVOKESPECIAL,
            Opcodes.GOTO, Opcodes.ACONST_NULL));
        if (n.startsWith("putfield")) {
          expected.addAll(List.of(Opcodes.DUP, Opcodes.PUTFIELD));
        }
        expected.addAll(List.of(Opcodes.GETFIELD, Opcodes.IRETURN));
        assertEquals(expected, ops, n + " executes its field access without casts or masks");
      } else if (CONVERSIONS.contains(n)) {
        assertEquals(List.of(Opcodes.IRETURN), ops, n);
      } else if (n.equals("isnull") || n.equals("notnull")) {
        assertEquals(List.of(n.equals("isnull") ? Opcodes.IFNULL : Opcodes.IFNONNULL, Opcodes.ICONST_0, Opcodes.IRETURN, Opcodes.ICONST_1, Opcodes.IRETURN),
            ops, n + " is its jump, and true when the jump is taken");
      } else if (n.equals("arraylength")) {
        assertEquals(List.of(Opcodes.ARRAYLENGTH, Opcodes.IRETURN), ops, n);
      } else if (n.startsWith("newarray")) {
        assertEquals(List.of(Opcodes.NEWARRAY, Opcodes.ARETURN), ops, n);
      } else if (n.startsWith("multianewarray")) {
        assertEquals(List.of(Opcodes.MULTIANEWARRAY, Opcodes.ARETURN), ops, n);
      } else if (n.length() == 6 && n.endsWith("aload")) {
        assertEquals(List.of(LOADS.get(n.charAt(0)), ret), ops, n + " is its load and a return");
      } else if (n.length() == 7 && n.endsWith("astore")) {
        assertEquals(List.of(STORES.get(n.charAt(0)), Opcodes.ARETURN), ops, n + " is its store, then the array that it wrote is returned");
      } else if (n.equals("lcmp")) {
        assertEquals(List.of(Opcodes.LCMP, Opcodes.IRETURN), ops, op.name());
      } else if (JUMPS.containsKey(n)) {
        assertEquals(List.of(JUMPS.get(op.name()), Opcodes.ICONST_0, Opcodes.IRETURN, Opcodes.ICONST_1, Opcodes.IRETURN), ops,
            op.name() + " is its if_icmp<cond>, and true when the jump is taken");
      } else {
        assertEquals(List.of(EXPECTED.get(op.name()), ret), ops, op.name() + " compiles to its instruction only");
      }
    }
  }

  @Test
  void everyOperationIsEitherCompiledOrGenerated() {
    for (Op op : Ops.all()) {
      assertEquals(EXPECTED.containsKey(op.name()), Instruction.fromSource(op), op.name());
    }
  }

  @Test
  void immediateClassNamesAreDistinct() {
    assertEquals("Imm_5", Instruction.immediateClass(5));
    assertEquals("Imm_m5", Instruction.immediateClass(-5));
    assertEquals("Imm_0", Instruction.immediateClass(0));
  }

  private static String run(String op, Set<Long> immediates, String... lines) throws Exception {
    Path dir = Files.createTempDirectory("instruction-test");
    Instruction.write(Ops.find(op).orElseThrow(), immediates, dir);
    ByteArrayOutputStream out = new ByteArrayOutputStream();
    ByteArrayOutputStream err = new ByteArrayOutputStream();
    int rc = JvmBatch.run(Ops.find(op).orElseThrow(), dir, new BufferedReader(new StringReader(String.join("\n", lines) + "\n")),
        new PrintStream(out, true, StandardCharsets.UTF_8), new PrintStream(err, true, StandardCharsets.UTF_8));
    assertEquals(0, rc, err.toString(StandardCharsets.UTF_8));
    try (Stream<Path> s = Files.walk(dir)) {
      for (Path p : s.sorted(java.util.Comparator.reverseOrder()).toList()) {
        Files.delete(p);
      }
    }
    return out.toString(StandardCharsets.UTF_8);
  }

  private static String in(String args) {
    return "{\"v\":\"achates-value/0.1\",\"args\":[" + args + "]}";
  }

  private static String ok(String v) {
    return "{\"v\":\"achates-value/0.1\",\"ok\":" + v + ",\"post\":[]}\n";
  }

  @Test
  void theJvmGivesTheJvmsAnswersOnTheCornerCases() throws Exception {
    // JVMS §6.5: the answers below are the ones the specification gives, not computed here
    assertEquals(ok("-2147483648") + "{\"v\":\"achates-value/0.1\",\"throw\":\"java.lang.ArithmeticException\"}\n" + ok("0"),
        run("idiv", Set.of(), in("-2147483648,-1"), in("5,0"), in("0,5")));
    assertEquals(ok("2") + ok("-2147483648") + ok("1"), run("ishl", Set.of(), in("1,33"), in("1,-1"), in("1,32")));
    assertEquals(ok("\"1\"") + ok("\"-9223372036854775808\""), run("lshl", Set.of(), in("\"1\",64"), in("\"1\",-1")));
    assertEquals(ok("\"-1\"") + ok("\"1\""), run("lshr", Set.of(), in("\"-1\",100"), in("\"2\",1")));
    assertEquals(ok("\"-2147483648\"") + ok("\"-1\""), run("i2l", Set.of(), in("-2147483648"), in("-1")));
    assertEquals(ok("0") + ok("-1"), run("l2i", Set.of(), in("\"4294967296\""), in("\"9223372036854775807\"")));
  }

  @Test
  void toBoolOfOtherValuesThanZeroAndOneNarrowsByTheLowBit() throws Exception {
    // JVMS §6.5 ireturn: a boolean method returns the value and 1
    assertEquals(ok("false") + ok("true") + ok("false") + ok("true") + ok("true"),
        run("toBool", Set.of(), in("0"), in("1"), in("2"), in("3"), in("-1")));
  }

  @Test
  void lcmpComparesAllSixtyFourBitsSigned() throws Exception {
    // JVMS §6.5 lcmp: 1, 0 or -1 as signed integers; the low 32 bits alone would say 4294967296 = 0
    assertEquals(ok("1") + ok("0") + ok("-1") + ok("-1") + ok("1"),
        run("lcmp", Set.of(), in("\"4294967296\",\"0\""), in("\"5\",\"5\""), in("\"-9223372036854775808\",\"9223372036854775807\""),
            in("\"-1\",\"0\""), in("\"9223372036854775807\",\"-9223372036854775808\"")));
  }

  @Test
  void theConditionsAreSignedAndTrueWhenTheJumpIsTaken() throws Exception {
    // -1 < 1 signed (unsigned: 4294967295 > 1); MIN < MAX; equal operands
    String rows[] = {in("-1,1"), in("1,-1"), in("5,5"), in("-2147483648,2147483647")};
    assertEquals(ok("false") + ok("false") + ok("true") + ok("false"), run("icmpeq", Set.of(), rows));
    assertEquals(ok("true") + ok("true") + ok("false") + ok("true"), run("icmpne", Set.of(), rows));
    assertEquals(ok("true") + ok("false") + ok("false") + ok("true"), run("icmplt", Set.of(), rows));
    assertEquals(ok("false") + ok("true") + ok("true") + ok("false"), run("icmpge", Set.of(), rows));
    assertEquals(ok("false") + ok("true") + ok("false") + ok("false"), run("icmpgt", Set.of(), rows));
    assertEquals(ok("true") + ok("false") + ok("true") + ok("true"), run("icmple", Set.of(), rows));
  }

  @Test
  void iincWrapsAndTakesTheWideImmediate() throws Exception {
    assertEquals(ok("-2147483648") + ok("2147483647") + ok("-32768"),
        run("iinc", Set.of(1L, -1L, -32768L), in("2147483647,1"), in("-2147483648,-1"), in("0,-32768")));
  }

  private static final String NPE = "{\"v\":\"achates-value/0.1\",\"throw\":\"java.lang.NullPointerException\"}\n";
  private static final String AIOOBE = "{\"v\":\"achates-value/0.1\",\"throw\":\"java.lang.ArrayIndexOutOfBoundsException\"}\n";
  private static final String NASE = "{\"v\":\"achates-value/0.1\",\"throw\":\"java.lang.NegativeArraySizeException\"}\n";

  @Test
  void fieldsRoundTripUnnarrowedIntsAndNullReceiversThrow() throws Exception {
    assertEquals(ok("-2147483648") + NPE, run("putfield", Set.of(), in("true,7,-2147483648"), in("false,7,9")));
    assertEquals(ok("0") + ok("1") + ok("1") + NPE,
        run("putfieldZ", Set.of(), in("true,true,2"), in("true,false,3"), in("true,false,-1"), in("false,true,2")));
    assertEquals(ok("44") + ok("-128") + ok("-1") + NPE,
        run("putfieldB", Set.of(), in("true,7,300"), in("true,7,128"), in("true,7,255"), in("false,7,256")));
    assertEquals(ok("-32768") + ok("1") + NPE,
        run("putfieldS", Set.of(), in("true,7,32768"), in("true,7,65537"), in("false,7,65536")));
    assertEquals(ok("65535") + ok("0") + NPE,
        run("putfieldC", Set.of(), in("true,7,-1"), in("true,7,65536"), in("false,7,-1")));
    assertEquals(ok("7") + NPE, run("getfield", Set.of(), in("true,7"), in("false,7")));
    assertEquals(ok("1") + NPE, run("getfieldZ", Set.of(), in("true,true"), in("false,true")));
    assertEquals(ok("-128") + NPE, run("getfieldB", Set.of(), in("true,-128"), in("false,-128")));
    assertEquals(ok("-32768") + NPE, run("getfieldS", Set.of(), in("true,-32768"), in("false,-32768")));
    assertEquals(ok("65535") + NPE, run("getfieldC", Set.of(), in("true,65535"), in("false,65535")));
  }

  @Test
  void booleanStoresRunTheLegacyClassVersionsAndRequireTheirAgreement(@TempDir Path dir) throws Exception {
    Op op = Ops.find("zastore").orElseThrow();
    Instruction.write(op, Set.of(), dir);
    for (int version : List.of(49, 50, 65)) {
      Path p = dir.resolve(version == 65 ? "Conf.class" : "Conf" + version + ".class");
      ClassReader cr = new ClassReader(Files.readAllBytes(p));
      assertEquals(version, cr.readUnsignedShort(6));
      assertEquals(List.of(Opcodes.BASTORE, Opcodes.ARETURN), instructions(p));
    }
    // Replace only the old class's store with a no-op: the current class still answers correctly.
    var writer = new org.objectweb.asm.ClassWriter(0);
    new ClassReader(Files.readAllBytes(dir.resolve("Conf49.class"))).accept(new ClassVisitor(Opcodes.ASM9, writer) {
      @Override
      public MethodVisitor visitMethod(int access, String name, String desc, String sig, String[] exceptions) {
        return new MethodVisitor(Opcodes.ASM9, super.visitMethod(access, name, desc, sig, exceptions)) {
          @Override
          public void visitInsn(int opcode) {
            if (opcode == Opcodes.BASTORE) {
              super.visitInsn(Opcodes.POP);
              super.visitInsn(Opcodes.POP);
              super.visitInsn(Opcodes.POP);
            } else {
              super.visitInsn(opcode);
            }
          }
        };
      }
    }, 0);
    Files.write(dir.resolve("Conf49.class"), writer.toByteArray());
    var out = new ByteArrayOutputStream();
    var err = new ByteArrayOutputStream();
    assertEquals(1, JvmBatch.run(op, dir, new BufferedReader(new StringReader(in("[false],0,3") + "\n")),
        new PrintStream(out), new PrintStream(err)));
    assertEquals("", out.toString());
    assertTrue(err.toString().contains("class version 49 disagrees"), err.toString());
  }

  @Test
  void theNarrowingInstructionsAndConversionsKeepTheLowBitsAndExtend() throws Exception {
    // JVMS §6.5 i2b, i2s, i2c: truncate to 8 or 16 bits, then sign-extend (i2c: zero-extend)
    assertEquals(ok("-128") + ok("-1") + ok("0") + ok("127"), run("i2b", Set.of(), in("128"), in("255"), in("256"), in("127")));
    assertEquals(ok("-32768") + ok("-1") + ok("0"), run("i2s", Set.of(), in("32768"), in("65535"), in("65536")));
    assertEquals(ok("65535") + ok("0") + ok("32768"), run("i2c", Set.of(), in("-1"), in("65536"), in("32768")));
    // ireturn from a byte, short or char method narrows the same way
    assertEquals(ok("-56") + ok("-1"), run("toByte", Set.of(), in("200"), in("-1")));
    assertEquals(ok("-32768") + ok("1"), run("toShort", Set.of(), in("32768"), in("65537")));
    assertEquals(ok("65535") + ok("1"), run("toChar", Set.of(), in("-1"), in("65537")));
    // a byte, short or char parameter holds its value as an int: negative bytes sign-extended, a char not
    assertEquals(ok("-128") + ok("127"), run("ofByte", Set.of(), in("-128"), in("127")));
    assertEquals(ok("-32768"), run("ofShort", Set.of(), in("-32768")));
    assertEquals(ok("65535"), run("ofChar", Set.of(), in("65535")));
  }

  @Test
  void loadsExtendAndTestTheReferenceBeforeTheIndex() throws Exception {
    assertEquals(ok("-1") + ok("127") + AIOOBE + AIOOBE + NPE + NPE, run("baload", Set.of(), in("[-1,127],0"), in("[-1,127],1"), in("[-1,127],2"),
        in("[-1,127],-1"), in("null,0"), in("null,-1")), "a null reference is tested before the index");
    assertEquals(ok("65535") + ok("0"), run("caload", Set.of(), in("[65535,0],0"), in("[65535,0],1")));
    assertEquals(ok("-32768"), run("saload", Set.of(), in("[-32768],0")));
    assertEquals(ok("1") + ok("0"), run("zaload", Set.of(), in("[true,false],0"), in("[true,false],1")));
    assertEquals(ok("\"-9223372036854775808\""), run("laload", Set.of(), in("[\"-9223372036854775808\"],0")));
    assertEquals(ok("[2,3]") + ok("null") + AIOOBE, run("aaload", Set.of(), in("[[1],[2,3]],1"), in("[null],0"), in("[[1]],1")));
    assertEquals(AIOOBE + AIOOBE, run("iaload", Set.of(), in("[1],2147483647"), in("[],-2147483648")));
  }

  @Test
  void storesTruncateTheValueAndReturnTheArray() throws Exception {
    // bastore keeps the low 8 bits; on a boolean[] it keeps the low bit: 2 is false, 3 is true (JVMS §6.5 bastore)
    assertEquals(ok("[44,0]") + ok("[-128]") + ok("[-1]"), run("bastore", Set.of(), in("[0,0],0,300"), in("[0],0,128"), in("[0],0,-1")));
    assertEquals(ok("[true,true]") + ok("[false,true]") + ok("[true]"),
        run("zastore", Set.of(), in("[false,true],0,3"), in("[true,true],0,2"), in("[false],0,-1")));
    assertEquals(ok("[1]") + ok("[65535]"), run("castore", Set.of(), in("[0],0,65537"), in("[0],0,-1")));
    assertEquals(ok("[-32768]"), run("sastore", Set.of(), in("[0],0,32768")));
    assertEquals(ok("[0,-2147483648]") + AIOOBE + NPE, run("iastore", Set.of(), in("[0,1],1,-2147483648"), in("[0,1],2,5"), in("null,0,5")));
    assertEquals(ok("[\"4294967296\"]"), run("lastore", Set.of(), in("[\"0\"],0,\"4294967296\"")));
    assertEquals(ok("[[1],null]") + ok("[null]"), run("aastore", Set.of(), in("[[1],[2]],1,null"), in("[[1]],0,null")));
  }

  @Test
  void allocationTestsEveryCountBeforeItMakesAnything() throws Exception {
    assertEquals(NASE + ok("[]") + ok("[0,0,0]"), run("newarrayI", Set.of(), in("-1"), in("0"), in("3")));
    assertEquals(ok("[false,false]"), run("newarrayZ", Set.of(), in("2")));
    // JVMS §6.5 multianewarray: a negative count in any position throws, also after a zero; a zero builds nothing below it
    assertEquals(NASE + NASE + ok("[[],[]]") + ok("[]"), run("multianewarrayI", Set.of(), in("0,-1"), in("2,-1"), in("2,0"), in("0,2")));
    assertEquals(ok("[[[\"0\"]]]") + NASE, run("multianewarrayJ3", Set.of(), in("1,1,1"), in("1,1,-1")));
  }

  @Test
  void lengthAndNullTests() throws Exception {
    assertEquals(ok("0") + ok("3") + NPE, run("arraylength", Set.of(), in("[]"), in("[1,2,3]"), in("null")));
    assertEquals(ok("true") + ok("false"), run("isnull", Set.of(), in("null"), in("[]")));
    assertEquals(ok("false") + ok("true"), run("notnull", Set.of(), in("null"), in("[]")));
  }
}
