package achates.gen;

import static org.junit.jupiter.api.Assertions.*;

import achates.fixture.SourceSet;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.util.HexFormat;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodInsnNode;

@Tag("fast")
class M6GeneratorTest {
  @TempDir Path tmp;

  private record Pin(long seed, int count, String features) {}

  private static final Map<Pin, String> R11 =
      Map.ofEntries(
          Map.entry(new Pin(1, 4, "m1"), "660ac8b73e98f6146d083936e13b880e7422063577704eb566a815ae3a657d22"),
          Map.entry(new Pin(1, 4, "m2"), "cc8c7877e05ad76c0789a205e5b3f140ec7c3c2bd30e38aef37d60ac224653e7"),
          Map.entry(new Pin(1, 4, "m3"), "36fc06e5b26693b4be239002562f558cf72e449ae643ce9c6281e221e88cfbb3"),
          Map.entry(new Pin(1, 4, "m4"), "7b34cdc50a141085ede96d44a64e2c84b70b2d6a6748b2d21a81fd9f63caa757"),
          Map.entry(new Pin(1, 4, "m5"), "f8b2497eee52d1a719aa2bc6728bff781ba4314098a28ea41b5358c7e28fafdb"),
          Map.entry(new Pin(-7, 3, "m1"), "f2686f4c3a1a7e76ac0997652063ada5447304430b288653d10981a5951310b7"),
          Map.entry(new Pin(-7, 3, "m2"), "3970609d923dbcef8fa1e898de74134cc5e034f8e092d5d059d6a4174b94a67f"),
          Map.entry(new Pin(-7, 3, "m3"), "d6f9916d035c619a229e4d2b6fc4e7d7ace020b5f4742cfeae0816c27ff8a0f5"),
          Map.entry(new Pin(-7, 3, "m4"), "eb01ad567c6f27b9cefa239f9d18ba23459ce7c1f10e49eef7fb71d3603ad121"),
          Map.entry(new Pin(-7, 3, "m5"), "6c7aacb1f75f3894d09da22a2532405f6cf1ec3b5a453c3b93b1d57c9c8e7a5c"));

  @Test
  void existingFeatureSetsStayByteForByteOnNamedSeeds() throws Exception {
    for (var pin : R11.entrySet()) {
      var options = new Generator.Options(pin.getKey().seed(), pin.getKey().count(), "both", pin.getKey().features(), false);
      assertEquals(pin.getValue(), digest(Generator.generate(options).files()), pin.getKey().toString());
    }
  }

  @Test
  void m6IsDeterministicPrefixCompleteAndContainsEverySourceConstruct() throws Exception {
    var options = new Generator.Options(1, 50, "both", Generator.FEATURES_M6, false);
    var whole = Generator.generate(options);
    var again = Generator.generate(options);
    var prefix = Generator.generate(new Generator.Options(1, 4, "both", Generator.FEATURES_M6, false));
    assertEquals(List.of(), whole.histogram().zeroBins());
    assertTrue(whole.histogram().counts().keySet().stream().noneMatch(bin -> bin.startsWith("kotlin:")));
    assertTrue(whole.kotlin().values().stream().noneMatch(n -> n == 0));
    assertEquals(whole.methods().size(), whole.histogram().methods());
    assertEquals(whole.files().keySet(), again.files().keySet());
    whole.files().forEach((name, bytes) -> assertArrayEquals(bytes, again.files().get(name), name));
    prefix.files().forEach(
        (name, bytes) -> {
          if (name.startsWith("src/")) assertArrayEquals(bytes, whole.files().get(name), name);
        });

    String kotlin = text(whole, "src/gen/G0000.kt");
    Map<String, Integer> one = m6Uses(kotlin);
    assertEquals(M6Programs.extras(1, 0, "G0000").counts(), one);
    M6Programs.BINS.forEach(bin -> assertEquals(one.get(bin) * 50, whole.kotlin().get(bin), bin));
    for (String construct :
        List.of(
            "IntArray?",
            "?.size ?:",
            "?.let {",
            "!!.",
            "UInt",
            "ULong",
            "data class G0000Data",
            "@JvmStatic fun gen(seed: Int): G0000Data",
            ".copy(x =",
            ".component1()",
            "y: Int =",
            "companion object { const val STEP",
            "sealed class G0000Shape",
            "if (x is G0000Point)",
            "when { x is G0000Point")) {
      assertTrue(kotlin.contains(construct), construct);
    }
    String java = text(whole, "src/gen/G0000.java");
    assertTrue(kotlin.contains("java.util.Arrays.copyOf(a, a.size)"));
    assertFalse(java.contains("nullableReturn"));
    assertTrue(java.contains("sealed abstract class G0000Shape permits G0000Point, G0000Pair"));
    assertTrue(java.contains("static G0000Data gen(int seed)"));
    assertTrue(java.contains("instanceof G0000Point p"));
    assertTrue(java.contains("instanceof G0000Pair q"));
    String manifest = text(whole, Generator.MANIFEST);
    assertTrue(manifest.contains("\"features\": \"m6\""));
    assertFalse(manifest.contains("G0000Data#gen("), "the input hook builds the differential's inputs; no entry is judged for it");
    assertTrue(manifest.contains("{\"id\": \"gen.G0000#nullableReturn([IZ)[I\", \"focus\": \"kotlin:nullable-return\", \"lang\": \"kotlin\"}"));
    var javaOnly = Generator.generate(new Generator.Options(1, 1, "java", Generator.FEATURES_M6, false));
    var bothOne = Generator.generate(new Generator.Options(1, 1, "both", Generator.FEATURES_M6, false));
    assertFalse(text(javaOnly, Generator.MANIFEST).contains("nullableReturn"));
    assertEquals(javaOnly.methods().size(), javaOnly.histogram().methods());
    assertEquals(javaOnly.methods().size() + 1, bothOne.methods().size());
    assertEquals(bothOne.methods().size(), bothOne.histogram().methods());
  }

  @Tag("gate")
  @Test
  void m6CompilesToTheDeclaredDataDefaultCompanionAndInstanceofShapes() throws Exception {
    var result = Generator.generate(new Generator.Options(1, 1, "both", Generator.FEATURES_M6, false));
    for (String compiler : List.of("javac", "ecj", "kotlinc")) {
      String extension = compiler.equals("kotlinc") ? ".kt" : ".java";
      Path root = Files.createDirectories(tmp.resolve(compiler));
      Path source = root.resolve("G0000" + extension);
      Files.write(source, result.files().get("src/gen/G0000" + extension));
      Path classes = Files.createDirectories(root.resolve("classes"));
      assertEquals(List.of(), SourceSet.compile(compiler, List.of(source), classes, null).errors(), compiler);

      ClassNode facade = read(classes, "G0000");
      ClassNode data = read(classes, "G0000Data");
      ClassNode constants = read(classes, "G0000Constants");
      ClassNode shape = read(classes, "G0000Shape");
      for (String signature :
          List.of(
              "nullableSafe([I)I",
              "nullableLet([I)I",
              "nullableBang([I)I",
              "uintArithmetic(II)I",
              "uintDivide(II)I",
              "uintRemainder(II)I",
              "uintCompare(II)I",
              "uintConvert(I)J",
              "ulongArithmetic(JJ)J",
              "ulongDivide(JJ)J",
              "ulongRemainder(JJ)J",
              "ulongCompare(JJ)I",
              "ulongConvert(J)I",
              "defaultValue(II)I",
              "defaultValue(I)I",
              "dataCopy(Lgen/G0000Data;I)Lgen/G0000Data;",
              "dataComponents(Lgen/G0000Data;)I",
              "sealedIf(I)I",
              "sealedWhen(I)I")) {
        assertTrue(hasMethod(facade, signature), compiler + " " + signature);
      }
      assertEquals(compiler.equals("kotlinc"), hasMethod(facade, "nullableReturn([IZ)[I"), compiler);
      assertTrue(hasMethod(data, "component1()I"), compiler);
      assertTrue(hasMethod(data, "component2()I"), compiler);
      assertTrue(hasMethod(data, "copy(II)Lgen/G0000Data;"), compiler);
      assertTrue(
          data.methods.stream()
              .anyMatch(
                  method ->
                      method.name.equals("gen")
                          && method.desc.equals("(I)Lgen/G0000Data;")
                          && (method.access & Opcodes.ACC_STATIC) != 0),
          compiler + ": the data class has the static input hook of docs/fixture-format.md 9.1");
      assertTrue(constants.fields.stream().anyMatch(field -> field.name.equals("STEP")), compiler);
      assertTrue(constants.fields.stream().anyMatch(field -> field.name.equals("BIAS")), compiler);
      assertEquals(
          java.util.Set.of("gen/G0000Point", "gen/G0000Pair", "gen/G0000Empty"),
          java.util.Set.copyOf(shape.permittedSubclasses),
          compiler);
      assertTrue(instanceofCount(facade, "sealedIf") >= 2, compiler);
      long whenInstanceof = instanceofCount(facade, "sealedWhen");
      assertTrue(whenInstanceof >= 2, compiler + " instanceof count " + whenInstanceof);
      assertEquals(0, shape.access & Opcodes.ACC_INTERFACE, compiler);
      if (compiler.equals("kotlinc")) {
        assertTrue(facade.methods.stream().anyMatch(method -> method.name.equals("defaultValue$default")));
        assertTrue(
            facade.methods.stream()
                .filter(method -> method.name.equals("nullableReturn"))
                .flatMap(method -> java.util.stream.StreamSupport.stream(method.instructions.spliterator(), false))
                .filter(MethodInsnNode.class::isInstance)
                .map(MethodInsnNode.class::cast)
                .anyMatch(call -> call.owner.equals("java/util/Arrays") && call.name.equals("copyOf") && call.desc.equals("([II)[I")));
      }
    }
  }

  private static String text(Generator.Result result, String name) {
    return new String(result.files().get(name), StandardCharsets.UTF_8);
  }

  private static Map<String, Integer> m6Uses(String source) {
    Map<String, Integer> counts = new java.util.LinkedHashMap<>();
    counts.put("kotlin:nullable-parameter", regexCount(source, "\\b\\w+: IntArray\\?"));
    counts.put("kotlin:nullable-return", occurrences(source, "): IntArray?"));
    counts.put("kotlin:elvis", occurrences(source, "?:"));
    counts.put("kotlin:bang-bang", occurrences(source, "!!"));
    counts.put("kotlin:safe-call", occurrences(source, "?."));
    counts.put("kotlin:let", occurrences(source, ".let {"));
    counts.put("kotlin:unsigned-arithmetic:I", operators(line(source, "fun uintArithmetic"), "+", "*", "-"));
    counts.put("kotlin:unsigned-division:I", occurrences(line(source, "fun uintDivide"), "/"));
    counts.put("kotlin:unsigned-remainder:I", occurrences(line(source, "fun uintRemainder"), "%"));
    counts.put("kotlin:unsigned-comparison:I", operators(line(source, "fun uintCompare"), "<", ">"));
    counts.put("kotlin:unsigned-conversion:I", occurrences(line(source, "fun uintConvert"), ".to"));
    counts.put("kotlin:unsigned-arithmetic:J", operators(line(source, "fun ulongArithmetic"), "+", "*", "-"));
    counts.put("kotlin:unsigned-division:J", occurrences(line(source, "fun ulongDivide"), "/"));
    counts.put("kotlin:unsigned-remainder:J", occurrences(line(source, "fun ulongRemainder"), "%"));
    counts.put("kotlin:unsigned-comparison:J", operators(line(source, "fun ulongCompare"), "<", ">"));
    counts.put("kotlin:unsigned-conversion:J", occurrences(line(source, "fun ulongConvert"), ".to"));
    counts.put("kotlin:data-class", occurrences(source, "data class G0000Data"));
    counts.put("kotlin:data-copy", occurrences(source, ".copy("));
    counts.put("kotlin:data-component", occurrences(source, ".component"));
    counts.put("kotlin:default-argument", occurrences(source, "y: Int ="));
    counts.put("kotlin:companion-const", occurrences(source, "const val STEP"));
    counts.put("kotlin:companion-val", occurrences(source, "val BIAS"));
    counts.put("kotlin:sealed-if-is", occurrences(line(source, "fun sealedIf"), "x is "));
    counts.put("kotlin:sealed-when-no-subject", occurrences(line(source, "fun sealedWhen"), "when {"));
    return counts;
  }

  private static int operators(String text, String... operators) {
    int count = 0;
    for (String operator : operators) count += occurrences(text, " " + operator + " ");
    return count;
  }

  private static int regexCount(String text, String regex) {
    int count = 0;
    var matcher = java.util.regex.Pattern.compile(regex).matcher(text);
    while (matcher.find()) count++;
    return count;
  }

  private static int occurrences(String text, String token) {
    int count = 0;
    for (int at = 0; (at = text.indexOf(token, at)) >= 0; at += token.length()) count++;
    return count;
  }

  private static String line(String source, String token) {
    int at = source.indexOf(token);
    assertTrue(at >= 0, token);
    int end = source.indexOf('\n', at);
    return source.substring(at, end);
  }

  private static String digest(Map<String, byte[]> files) throws Exception {
    MessageDigest all = MessageDigest.getInstance("SHA-256");
    for (var file : new TreeMap<>(files).entrySet()) {
      all.update(file.getKey().getBytes(StandardCharsets.UTF_8));
      all.update((byte) 0);
      byte[] one = MessageDigest.getInstance("SHA-256").digest(file.getValue());
      all.update(HexFormat.of().formatHex(one).getBytes(StandardCharsets.UTF_8));
      all.update((byte) '\n');
    }
    return HexFormat.of().formatHex(all.digest());
  }

  private static ClassNode read(Path classes, String name) throws Exception {
    var node = new ClassNode();
    new ClassReader(Files.readAllBytes(classes.resolve("gen/" + name + ".class"))).accept(node, 0);
    return node;
  }

  private static boolean hasMethod(ClassNode node, String signature) {
    return node.methods.stream().anyMatch(method -> (method.name + method.desc).equals(signature));
  }

  private static long instanceofCount(ClassNode node, String name) {
    return node.methods.stream()
        .filter(method -> method.name.equals(name))
        .flatMap(method -> java.util.stream.StreamSupport.stream(method.instructions.spliterator(), false))
        .filter(instruction -> instruction.getOpcode() == Opcodes.INSTANCEOF)
        .count();
  }
}
