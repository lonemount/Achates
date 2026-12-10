package achates.gen;

import static org.junit.jupiter.api.Assertions.*;
import achates.fixture.SourceSet;
import java.lang.reflect.Array;
import java.lang.reflect.InvocationTargetException;
import java.net.URLClassLoader;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodInsnNode;

/** Verify the recipes' claims from bytecode and actual JVM outcomes, independently of the pipeline. */
@Tag("gate")
class M5CompiledTest {
  @TempDir Path tmp;

  @Test
  void allCompilersKeepDescriptorsGrammarBoundsAndEdgeOutcomes() throws Exception {
    long seed = 20261009;
    int count = 10; // Six element types and every rotation distance for both widths.
    var generated = Generator.generate(new Generator.Options(seed, count, "both", "m5", false));
    for (String compiler : List.of("javac", "ecj", "kotlinc")) {
      Path root = Files.createDirectories(tmp.resolve(compiler));
      var sources = new java.util.ArrayList<Path>();
      for (var f : generated.files().entrySet()) {
        if (!f.getKey().endsWith(compiler.equals("kotlinc") ? ".kt" : ".java")) continue;
        Path source = root.resolve(f.getKey());
        Files.createDirectories(source.getParent());
        Files.write(source, f.getValue());
        sources.add(source);
      }
      Path classes = Files.createDirectories(root.resolve("classes"));
      assertEquals(List.of(), SourceSet.compile(compiler, sources, classes, null).errors(), compiler);
      Map<String, Integer> calls = new HashMap<>();
      Set<String> ids = new HashSet<>();
      try (var loader = new URLClassLoader(new java.net.URL[] {classes.toUri().toURL()}, getClass().getClassLoader())) {
        for (int i = 0; i < count; i++) {
          String owner = String.format("G%04d", i);
          var extra = M5Programs.extras(seed, i, owner);
          byte[] bytes = Files.readAllBytes(classes.resolve("gen/" + owner + ".class"));
          ClassNode node = new ClassNode();
          new ClassReader(bytes).accept(node, 0);
          AllocationBounds.check(node, sources.get(i), classes);
          ClassNode object = new ClassNode();
          new ClassReader(Files.readAllBytes(classes.resolve("gen/" + owner + "Obj.class"))).accept(object, 0);
          AllocationBounds.check(object, sources.get(i), classes);
          Set<String> extraIds = new HashSet<>();
          extra.methods().forEach(m -> extraIds.add(m.id()));
          for (var method : node.methods) {
            String id = "gen." + owner + "#" + method.name + method.desc;
            ids.add(id);
            if (extraIds.contains(id) || method.name.equals("<clinit>")) {
              assertTrue(method.instructions.size() <= M5Programs.ENVELOPE.javac(), compiler + " " + id + " instructions " + method.instructions.size());
              assertTrue(method.maxLocals <= MethodSize.LOCALS_SLACK + 2 * M5Programs.ENVELOPE.paramSlots() + M5Programs.ENVELOPE.liveSlots(), id);
              assertTrue(method.maxStack <= MethodSize.STACK, id);
              for (var instruction : method.instructions) {
                if (instruction instanceof MethodInsnNode call) {
                  assertNotEquals("<clinit>", method.name, "initializer must contain no call: " + call.owner);
                  if (call.owner.startsWith("java/")) {
                    String bin = "jdk:" + call.owner + "#" + call.name + call.desc;
                    assertTrue(M5Programs.BINS.contains(bin), compiler + " " + id + " unlisted " + bin);
                    calls.merge(bin, 1, Integer::sum);
                  }
                }
                assertNotEquals(Opcodes.INVOKEDYNAMIC, instruction.getOpcode(), id);
              }
            }
          }
          assertTrue(ids.containsAll(extraIds), compiler + " " + owner + " missing descriptor");
          checkOutcomes(loader.loadClass("gen." + owner), extra);
        }
      }
      generated.histogram().counts().forEach((bin, n) -> {
        if (bin.startsWith("jdk:")) assertEquals(n, calls.getOrDefault(bin, 0), compiler + " " + bin);
      });
    }
  }

  private static void checkOutcomes(Class<?> cls, M5Programs.Extras extra) throws Exception {
    Object constant = cls.getField("TABLE").get(null);
    long sum = sum(constant);
    assertEquals(sum, cls.getMethod("tableSum").invoke(null));
    Object grid = cls.getField("GRID").get(null);
    long gridSum = 0;
    for (int i = 0; i < Array.getLength(grid); i++) gridSum += sum(Array.get(grid, i));
    assertEquals(gridSum, cls.getMethod("gridSum").invoke(null));
    Class<?> aType = constant.getClass(), t = aType.getComponentType();
    Object table = Array.newInstance(t, 3);
    Object v = Array.get(constant, 0);
    Object copy = cls.getMethod("jdkCopy", aType, t, int.class).invoke(null, table, v, 5);
    assertEquals(5, Array.getLength(copy));
    assertNotSame(table, copy);
    for (int i = 0; i < 3; i++) {
      assertEquals(v, Array.get(table, i));
      assertEquals(v, Array.get(copy, i));
    }
    assertEquals(Array.get(Array.newInstance(t, 1), 0), Array.get(copy, 3));
    Object shorter = cls.getMethod("jdkCopy", aType, t, int.class).invoke(null, table, v, 1);
    assertEquals(1, Array.getLength(shorter));
    assertEquals(v, Array.get(shorter, 0));
    var boundedNegative = assertThrows(InvocationTargetException.class,
        () -> cls.getMethod("jdkCopy", aType, t, int.class).invoke(null, table, v, -3));
    assertInstanceOf(NegativeArraySizeException.class, boundedNegative.getCause());
    assertEquals(40, Array.getLength(cls.getMethod("jdkCopy", aType, t, int.class).invoke(null, table, v, 40)));
    assertEquals(0, Array.getLength(cls.getMethod("jdkFillEmpty", t).invoke(null, v)));
    var negative = assertThrows(InvocationTargetException.class, () -> cls.getMethod("jdkCopyNegative", aType).invoke(null, table));
    assertInstanceOf(NegativeArraySizeException.class, negative.getCause());
    var range = assertThrows(InvocationTargetException.class, () -> cls.getMethod("jdkMoveBad", aType).invoke(null, table));
    assertInstanceOf(ArrayIndexOutOfBoundsException.class, range.getCause());
    // Distinct cells make both overlap directions visible even for boolean arrays.
    Object a = Array.newInstance(t, 4);
    Object one = Array.get(cls.getField("GRID").get(null), 0);
    Object valueOne = Array.get(one, 0);
    Array.set(a, 0, valueOne);
    cls.getMethod("jdkMoveUp", aType).invoke(null, a);
    assertEquals(valueOne, Array.get(a, 0));
    assertEquals(valueOne, Array.get(a, 1));
    assertEquals(Array.get(Array.newInstance(t, 1), 0), Array.get(a, 2));
    assertEquals(Array.get(Array.newInstance(t, 1), 0), Array.get(a, 3));
    Array.set(a, 3, valueOne);
    cls.getMethod("jdkMoveDown", aType).invoke(null, a);
    assertEquals(valueOne, Array.get(a, 0));
    assertEquals(Array.get(Array.newInstance(t, 1), 0), Array.get(a, 1));
    assertEquals(valueOne, Array.get(a, 2));
    assertEquals(valueOne, Array.get(a, 3));
    if (extra.wide()) {
      long x = -3L, y = 7L;
      assertEquals(Math.abs(x) + Math.min(x, y) + Math.max(x, y) + Math.abs(Long.MIN_VALUE), cls.getMethod("jdkMath", long.class, long.class).invoke(null, x, y));
      assertEquals(192, cls.getMethod("jdkBits", long.class).invoke(null, 0L));
      for (int shift : M5Programs.SHIFTS) assertEquals(Long.rotateLeft(x, shift) ^ Long.rotateRight(x, extra.shift()), cls.getMethod("jdkRotate", long.class, int.class).invoke(null, x, shift));
    } else {
      int x = -3, y = 7;
      assertEquals(Math.abs(x) + Math.min(x, y) + Math.max(x, y) + Math.abs(Integer.MIN_VALUE), cls.getMethod("jdkMath", int.class, int.class).invoke(null, x, y));
      assertEquals(96, cls.getMethod("jdkBits", int.class).invoke(null, 0));
      for (int shift : M5Programs.SHIFTS) assertEquals(Integer.rotateLeft(x, shift) ^ Integer.rotateRight(x, extra.shift()), cls.getMethod("jdkRotate", int.class, int.class).invoke(null, x, shift));
    }
  }

  private static long sum(Object array) {
    long sum = 0;
    for (int i = 0; i < Array.getLength(array); i++) {
      Object value = Array.get(array, i);
      if (value instanceof Boolean b) sum += b ? 1 : 0;
      else if (value instanceof Character c) sum += c;
      else sum += ((Number) value).longValue();
    }
    return sum;
  }
}
