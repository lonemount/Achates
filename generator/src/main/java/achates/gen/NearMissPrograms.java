package achates.gen;

import achates.verify.Rng;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;

/** Bounded single-rule changes, derived from docs/ownership.md sections 3, 6 and 7. */
public final class NearMissPrograms {
  private NearMissPrograms() {}

  public record Expectation(int index, String id, String rule, String code) {}

  private record Recipe(String rule, String code, String descriptor,
      String javaGood, String javaBad, String kotlinGood, String kotlinBad) {}

  private static final List<Recipe> RECIPES = List.of(
      new Recipe("params-borrowed", "ALIAS_STORE", "([[I[I)V",
          "void probe(int[][] a, int[] b) { a[0] = new int[K]; }",
          "void probe(int[][] a, int[] b) { a[0] = b; }",
          "fun probe(a: Array<IntArray>, b: IntArray) { a[0] = IntArray(K) }",
          "fun probe(a: Array<IntArray>, b: IntArray) { a[0] = b }"),
      new Recipe("params-borrowed", "ALIAS_RETURN", "([I)[I",
          "int[] probe(int[] a) { return new int[K]; }", "int[] probe(int[] a) { return a; }",
          "fun probe(a: IntArray): IntArray = IntArray(K)", "fun probe(a: IntArray): IntArray = a"),
      new Recipe("fresh-allocations", "ALIAS_STORE", "([[I[[I)V",
          "void probe(int[][] a, int[][] b) { int[] t = new int[K]; a[0] = t; b[0] = new int[K]; }",
          "void probe(int[][] a, int[][] b) { int[] t = new int[K]; a[0] = t; b[0] = t; }",
          "fun probe(a: Array<IntArray>, b: Array<IntArray>) { val t = IntArray(K); a[0] = t; b[0] = IntArray(K) }",
          "fun probe(a: Array<IntArray>, b: Array<IntArray>) { val t = IntArray(K); a[0] = t; b[0] = t }"),
      new Recipe("merge-paths", "AMBIGUOUS_PATH", "(I[I[I)I",
          "int probe(int x, int[] a, int[] b) { int[] t; if (x == 0) t = a; else t = a; return t[0] + K; }",
          "int probe(int x, int[] a, int[] b) { int[] t; if (x == 0) t = a; else t = b; return t[0] + K; }",
          "fun probe(x: Int, a: IntArray, b: IntArray): Int { val t = if (x == 0) a else a; return t[0] + K }",
          "fun probe(x: Int, a: IntArray, b: IntArray): Int { val t = if (x == 0) a else b; return t[0] + K }"),
      new Recipe("null-elements", "NULL_ELEMENTS", "()[I",
          "int[] probe() { return new int[K]; }", "int[] probe() { return null; }",
          "fun <T : IntArray?> probe(): T = IntArray(K) as T", "fun <T : IntArray?> probe(): T = null as T"),
      new Recipe("field-nonnull", "NULLABLE_FIELD", "(Lgen/OWNERBox;)V",
          "void probe(OWNERBox b) { b.r = new int[K]; }", "void probe(OWNERBox b) { b.r = null; }",
          "fun probe(b: OWNERBox<IntArray?>) { b.r = IntArray(K) }", "fun probe(b: OWNERBox<IntArray?>) { b.r = null }"),
      new Recipe("call-sites", "ALIAS_ARGS", "([I[I)V",
          "void probe(int[] a, int[] b) { touch(a, b); }", "void probe(int[] a, int[] b) { touch(a, a); }",
          "fun probe(a: IntArray, b: IntArray) { touch(a, b) }", "fun probe(a: IntArray, b: IntArray) { touch(a, a) }"),
      new Recipe("type-classes:leaf", "UNSUPPORTED_TYPE", "(Lgen/OWNERLeaf;)I",
          "int probe(OWNERLeaf b) { return b.n + K; }", "int probe(OWNERLeaf b) { return b.n + K; }",
          "fun probe(b: OWNERLeaf): Int = b.n + K", "fun probe(b: OWNERLeaf): Int = b.n + K"),
      new Recipe("identity", "IDENTITY", "([I[I)Z",
          "boolean probe(int[] a, int[] b) { return a == null; }", "boolean probe(int[] a, int[] b) { return a == b; }",
          "fun probe(a: IntArray?, b: IntArray?): Boolean = a === null", "fun probe(a: IntArray?, b: IntArray?): Boolean = a === b"),
      new Recipe("statics", "MUTABLE_STATIC", "(I)I",
          "int probe(int x) { return K; }", "int probe(int x) { state = K; return K; }",
          "fun probe(x: Int): Int = K", "fun probe(x: Int): Int { state = K; return K }"),
      new Recipe("monitors", "MONITOR", "(I)I",
          "int probe(int x) { return x + K; }", "synchronized int probe(int x) { return x + K; }",
          "fun probe(x: Int): Int = x + K", "@Synchronized fun probe(x: Int): Int = x + K"));

  /** Rotate through every recipe; at least eleven programs cover every recipe for any seed. */
  public static List<Expectation> expectations(long seed, int count) {
    List<Expectation> out = new ArrayList<>();
    for (int i = 0; i < count; i++) {
      String owner = String.format(java.util.Locale.ROOT, "G%04d", i);
      Recipe r = recipe(seed, i);
      out.add(new Expectation(i, "gen." + owner + "#probe" + r.descriptor().replace("OWNER", owner), r.rule(), r.code()));
    }
    return List.copyOf(out);
  }

  private static Recipe recipe(long seed, int index) {
    return RECIPES.get((Math.floorMod(seed, RECIPES.size()) + index) % RECIPES.size());
  }

  static Generator.Result generate(Generator.Options o) throws Generator.GenException {
    var base = Generator.generate(new Generator.Options(o.seed(), o.count(), o.lang(), o.features(), false));
    Map<String, byte[]> files = new TreeMap<>(base.files());
    files.remove(Generator.MANIFEST);
    var expectations = expectations(o.seed(), o.count());
    for (Expectation e : expectations) {
      String owner = String.format(java.util.Locale.ROOT, "G%04d", e.index());
      Recipe r = recipe(o.seed(), e.index());
      int k = 1 + Rng.forStream(o.seed(), "near-miss:" + e.index()).nextInt(7);
      for (String ext : List.of("java", "kt")) {
        String path = "src/gen/" + owner + "." + ext;
        if (!files.containsKey(path)) continue;
        String source = new String(files.get(path), StandardCharsets.UTF_8);
        files.put("valid/" + path, bytes(extend(source, owner, r, k, ext, false)));
        files.put(path, bytes(extend(source, owner, r, k, ext, true)));
      }
    }
    // Use the ordinary manifest writer for both source trees and the base metadata.
    String manifest = Generator.manifest(o, files.keySet(), base.methods());
    StringBuilder mutations = new StringBuilder(",\n  \"near_misses\": [\n");
    for (Expectation e : expectations) {
      mutations.append("    {\"index\": ").append(e.index()).append(", \"id\": \"").append(e.id())
          .append("\", \"rule\": \"").append(e.rule()).append("\", \"code\": \"").append(e.code()).append("\"},\n");
    }
    mutations.setLength(mutations.length() - 2);
    mutations.append("\n  ]\n}\n");
    // Replace the writer's final newline/closing brace/newline with the additional member.
    files.put(Generator.MANIFEST, bytes(manifest.substring(0, manifest.length() - 3) + mutations));
    return new Generator.Result(files, base.histogram(), base.methods(), base.kotlin());
  }

  private static String extend(String base, String owner, Recipe r, int k, String ext, boolean bad) {
    // A recipe is straight-line except for one bounded join, well inside the m4 envelope.
    if (!MethodSize.fits(new MethodSize.Parts(100, 5, 10))) throw new IllegalStateException("near-miss exceeds MethodSize");
    boolean java = ext.equals("java");
    String method = java ? (bad ? r.javaBad() : r.javaGood()) : (bad ? r.kotlinBad() : r.kotlinGood());
    method = method.replace("OWNER", owner).replace("K", Integer.toString(k));
    String helper = "";
    String members = "";
    switch (r.rule()) {
      case "field-nonnull" -> helper = java
          ? "final class " + owner + "Box { public int[] r; public " + owner + "Box() { r = new int[1]; } }\n"
          : "class " + owner + "Box<T : IntArray?> { @JvmField var r: T = IntArray(1) as T }\n";
      case "call-sites" -> members = java
          ? "  public static void touch(int[] a, int[] b) { a[0] = b[0] + " + k + "; }\n"
          : "fun touch(a: IntArray, b: IntArray) { a[0] = b[0] + " + k + " }\n";
      case "statics" -> members = java ? "  public static int state;\n" : "@JvmField var state: Int = 0\n";
      case "type-classes:leaf" -> {
        helper = java ? "class " + owner + "Leaf { public int n; }\n" : "open class " + owner + "Leaf { @JvmField var n: Int = 0 }\n";
        if (bad) helper += java ? "final class " + owner + "Child extends " + owner + "Leaf {}\n"
            : "class " + owner + "Child: " + owner + "Leaf()\n";
      }
      default -> { }
    }
    if (!java) return base + "\n" + method + "\n" + members + helper;
    // The first class is the m4 static owner; its methods contain braces, so find the class's closing brace by depth.
    int opening = base.indexOf('{');
    int depth = 1, closing = opening;
    while (depth > 0) {
      char c = base.charAt(++closing);
      if (c == '{') depth++;
      if (c == '}') depth--;
    }
    return base.substring(0, closing) + "  public static " + method + "\n" + members + base.substring(closing) + helper;
  }

  private static byte[] bytes(String s) { return s.getBytes(StandardCharsets.UTF_8); }
}
