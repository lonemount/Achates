package achates.conformance;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNull;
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
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassVisitor;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

@Tag("fast")
class JdkInstructionTest {
  private static final Map<String, String> METHODS = Map.of(
      "abs", "abs", "min", "min", "max", "max", "nlz", "numberOfLeadingZeros", "ntz", "numberOfTrailingZeros",
      "bitcount", "bitCount", "rotl", "rotateLeft", "rotr", "rotateRight", "fill", "fill", "copyof", "copyOf");
  private static final Map<String, String> UNSIGNED = Map.ofEntries(
      Map.entry("jdk_integer_divide_unsigned", "java/lang/Integer.divideUnsigned(II)I"),
      Map.entry("jdk_integer_remainder_unsigned", "java/lang/Integer.remainderUnsigned(II)I"),
      Map.entry("jdk_integer_compare_unsigned", "java/lang/Integer.compareUnsigned(II)I"),
      Map.entry("jdk_integer_to_unsigned_long", "java/lang/Integer.toUnsignedLong(I)J"),
      Map.entry("jdk_long_divide_unsigned", "java/lang/Long.divideUnsigned(JJ)J"),
      Map.entry("jdk_long_remainder_unsigned", "java/lang/Long.remainderUnsigned(JJ)J"),
      Map.entry("jdk_long_compare_unsigned", "java/lang/Long.compareUnsigned(JJ)I"),
      Map.entry("kotlin_uint_constructor", "kotlin/UInt.constructor-impl(I)I"),
      Map.entry("kotlin_ulong_constructor", "kotlin/ULong.constructor-impl(J)J"),
      Map.entry("kotlin_ubyte_constructor", "kotlin/UByte.constructor-impl(B)B"),
      Map.entry("kotlin_ushort_constructor", "kotlin/UShort.constructor-impl(S)S"),
      Map.entry("kotlin_intrinsics_compare_i", "kotlin/jvm/internal/Intrinsics.compare(II)I"),
      Map.entry("kotlin_uint_compare", "kotlin/UnsignedKt.uintCompare(II)I"),
      Map.entry("kotlin_ulong_compare", "kotlin/UnsignedKt.ulongCompare(JJ)I"));

  @Test
  void everyWrapperCallsItsExactExternalRow(@TempDir Path tmp) throws Exception {
    int count = 0;
    for (Op op : Ops.all()) {
      if (!JdkInstruction.supports(op)) {
        continue;
      }
      count++;
      List<String> calls = new ArrayList<>();
      Instruction.write(op, Set.of(), tmp);
      new ClassReader(Files.readAllBytes(tmp.resolve("Conf.class"))).accept(new ClassVisitor(Opcodes.ASM9) {
        @Override
        public MethodVisitor visitMethod(int access, String name, String desc, String signature, String[] exceptions) {
          if (!name.equals("run")) {
            return null;
          }
          return new MethodVisitor(Opcodes.ASM9) {
            @Override
            public void visitMethodInsn(int opcode, String owner, String name, String desc, boolean itf) {
              assertEquals(Opcodes.INVOKESTATIC, opcode);
              calls.add(owner + "." + name + desc);
            }
          };
        }
      }, 0);
      String expected = UNSIGNED.get(op.name());
      String[] p = op.name().split("_");
      if (expected == null && p[1].equals("arraycopy")) {
        expected = "java/lang/System.arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V";
      } else if (expected == null) {
        String owner = switch (p[1]) {
          case "math" -> "java/lang/Math";
          case "integer" -> "java/lang/Integer";
          case "long" -> "java/lang/Long";
          case "arrays" -> "java/util/Arrays";
          default -> throw new AssertionError(op.name());
        };
        String descriptor = Instruction.descriptor(op);
        if (p[2].equals("fill")) {
          descriptor = descriptor.substring(0, descriptor.indexOf(')') + 1) + "V";
        }
        expected = owner + "." + METHODS.get(p[2]) + descriptor;
      }
      assertEquals(List.of(expected), calls, op.name());
    }
    assertEquals(48, count);
  }

  @Test
  void evidenceJvmClasspathContainsThePinnedKotlinLibrary() throws Exception {
    String kotlin = Path.of(kotlin.Unit.class.getProtectionDomain().getCodeSource().getLocation().toURI()).toString();
    assertTrue(List.of(Harness.jvmClasspath().split(java.util.regex.Pattern.quote(java.io.File.pathSeparator))).contains(kotlin));
  }

  private static String batch(Path dir, String op, String args) throws Exception {
    Op operation = Ops.find(op).orElseThrow();
    Instruction.write(operation, Set.of(), dir);
    ByteArrayOutputStream out = new ByteArrayOutputStream();
    ByteArrayOutputStream err = new ByteArrayOutputStream();
    int rc = JvmBatch.run(operation, dir, new BufferedReader(new StringReader(
        "{\"v\":\"achates-value/0.1\",\"args\":" + args + "}\n")),
        new PrintStream(out, true, StandardCharsets.UTF_8), new PrintStream(err, true, StandardCharsets.UTF_8));
    assertEquals(0, rc, err.toString(StandardCharsets.UTF_8));
    return out.toString(StandardCharsets.UTF_8).strip();
  }

  @Test
  void explicitIdentityChangesOverlapAndDoesNotLeakBetweenCalls(@TempDir Path tmp) throws Exception {
    assertTrue(batch(tmp, "jdk_arraycopy_i", "[[1,2,3],0,[],1,2,true]").contains("\"ok\":[1,1,2]"));
    assertTrue(batch(tmp, "jdk_arraycopy_i", "[[1,2,3],0,[1,2,3],1,2,false]").contains("\"ok\":[1,1,2]"));
    assertTrue(batch(tmp, "jdk_arraycopy_i", "[[1,2,3],0,[],1,2,false]").contains("java.lang.ArrayIndexOutOfBoundsException"));
    assertTrue(batch(tmp, "jdk_arraycopy_i", "[[1,2,3],1,null,0,2,true]").contains("\"ok\":[2,3,3]"));
    assertTrue(batch(tmp, "jdk_arraycopy_i", "[null,0,[1,2,3],0,0,true]").contains("java.lang.NullPointerException"));
  }

  @Test
  void modeDisagreementsRetainTheInputAndBothAnswers() {
    assertNull(Harness.jvmDisagreement(List.of("input"), List.of("same"), List.of("same")));
    String failure = Harness.jvmDisagreement(List.of("input"), List.of("one"), List.of("two"));
    assertTrue(failure.contains("row 1: input; interpreted one; compiled two"));
  }
}
