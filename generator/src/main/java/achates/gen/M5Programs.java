package achates.gen;

import achates.verify.Rng;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/** Small Java/Kotlin twins over D2/D3's tables and E3's 29 admitted descriptors. */
final class M5Programs {
  private M5Programs() {}

  record Element(String descriptor, String java, String kotlin, String array, String factory) {}
  static final List<Element> ELEMENTS = List.of(
      new Element("I", "int", "Int", "IntArray", "intArrayOf"),
      new Element("J", "long", "Long", "LongArray", "longArrayOf"),
      new Element("B", "byte", "Byte", "ByteArray", "byteArrayOf"),
      new Element("S", "short", "Short", "ShortArray", "shortArrayOf"),
      new Element("C", "char", "Char", "CharArray", "charArrayOf"),
      new Element("Z", "boolean", "Boolean", "BooleanArray", "booleanArrayOf"));
  static final List<Integer> SHIFTS = List.of(0, 31, 32, 63, 64);
  /** Above every compiled recipe, including pseudo-instructions; checked under all compilers. */
  static final MethodSize.Parts ENVELOPE = new MethodSize.Parts(160, 6, 12);
  static final List<String> BINS = bins();

  private static List<String> bins() {
    var bins = new ArrayList<String>();
    for (Element e : ELEMENTS) {
      bins.add("constant:[" + e.descriptor());
      bins.add("constant:[[" + e.descriptor());
      bins.add("jdk:java/util/Arrays#fill([" + e.descriptor() + e.descriptor() + ")V");
      bins.add("jdk:java/util/Arrays#copyOf([" + e.descriptor() + "I)[" + e.descriptor());
    }
    bins.add("jdk:java/lang/System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V");
    for (String width : List.of("I", "J")) {
      for (String name : List.of("abs", "min", "max")) {
        bins.add("jdk:java/lang/Math#" + name + "(" + width + (name.equals("abs") ? "" : width) + ")" + width);
      }
      String cls = width.equals("I") ? "Integer" : "Long";
      for (String name : List.of("numberOfLeadingZeros", "numberOfTrailingZeros", "bitCount")) {
        bins.add("jdk:java/lang/" + cls + "#" + name + "(" + width + ")I");
      }
      for (String name : List.of("rotateLeft", "rotateRight")) {
        bins.add("jdk:java/lang/" + cls + "#" + name + "(" + width + "I)" + width);
      }
      bins.add("edge:abs-min:" + width);
      bins.add("edge:leading-zero:" + width);
      for (int shift : SHIFTS) bins.add("edge:rotate:" + width + ":" + shift);
    }
    bins.addAll(List.of("constant:loop", "edge:copy-negative", "edge:fill-empty",
        "edge:arraycopy-up", "edge:arraycopy-down", "edge:arraycopy-range"));
    return List.copyOf(bins);
  }

  record Extras(String owner, Element element, boolean wide, int shift, int initial) {
    String width() { return wide ? "J" : "I"; }
    String scalarJava() { return wide ? "long" : "int"; }
    String scalarKotlin() { return wide ? "Long" : "Int"; }
    String bitsClass() { return wide ? "java.lang.Long" : "java.lang.Integer"; }
    String zero() { return wide ? "0L" : "0"; }
    String min() { return wide ? "(-9223372036854775807L - 1L)" : "(-2147483647 - 1)"; }
    String arrayDescriptor() { return "[" + element.descriptor(); }

    List<Generator.MethodInfo> methods() {
      if (!MethodSize.fits(ENVELOPE)) throw new IllegalStateException("m5 recipe exceeds MethodSize");
      var out = new ArrayList<Generator.MethodInfo>();
      method(out, "tableSum()J", "constant:" + arrayDescriptor());
      method(out, "gridSum()J", "constant:[" + arrayDescriptor());
      method(out, "jdkMath(" + width() + width() + ")" + width(), "edge:abs-min:" + width());
      method(out, "jdkBits(" + width() + ")I", "edge:leading-zero:" + width());
      method(out, "jdkRotate(" + width() + "I)" + width(), "edge:rotate:" + width() + ":" + shift);
      method(out, "jdkCopy(" + arrayDescriptor() + element.descriptor() + "I)" + arrayDescriptor(), "jdk:java/util/Arrays#copyOf(" + arrayDescriptor() + "I)" + arrayDescriptor());
      method(out, "jdkCopyNegative(" + arrayDescriptor() + ")" + arrayDescriptor(), "edge:copy-negative");
      method(out, "jdkFillEmpty(" + element.descriptor() + ")" + arrayDescriptor(), "edge:fill-empty");
      method(out, "jdkMoveUp(" + arrayDescriptor() + ")V", "edge:arraycopy-up");
      method(out, "jdkMoveDown(" + arrayDescriptor() + ")V", "edge:arraycopy-down");
      method(out, "jdkMoveBad(" + arrayDescriptor() + ")V", "edge:arraycopy-range");
      return List.copyOf(out);
    }

    private void method(List<Generator.MethodInfo> out, String signature, String focus) {
      out.add(new Generator.MethodInfo("gen." + owner + "#" + signature, focus));
    }

    Map<String, Integer> counts() {
      var counts = new LinkedHashMap<String, Integer>();
      for (String bin : BINS) counts.put(bin, 0);
      counts.put("constant:" + arrayDescriptor(), 1);
      counts.put("constant:[" + arrayDescriptor(), 1);
      counts.put("constant:loop", 3);
      counts.put("jdk:java/util/Arrays#fill(" + arrayDescriptor() + element.descriptor() + ")V", 2);
      counts.put("jdk:java/util/Arrays#copyOf(" + arrayDescriptor() + "I)" + arrayDescriptor(), 2);
      counts.put("jdk:java/lang/System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", 3);
      for (String name : List.of("abs", "min", "max")) {
        counts.put("jdk:java/lang/Math#" + name + "(" + width() + (name.equals("abs") ? "" : width()) + ")" + width(), name.equals("abs") ? 2 : 1);
      }
      String cls = wide ? "Long" : "Integer";
      for (String name : List.of("numberOfLeadingZeros", "numberOfTrailingZeros", "bitCount")) {
        counts.put("jdk:java/lang/" + cls + "#" + name + "(" + width() + ")I", name.equals("numberOfLeadingZeros") ? 2 : 1);
      }
      for (String name : List.of("rotateLeft", "rotateRight")) {
        counts.put("jdk:java/lang/" + cls + "#" + name + "(" + width() + "I)" + width(), 1);
      }
      for (String bin : List.of("edge:abs-min:" + width(), "edge:leading-zero:" + width(),
          "edge:rotate:" + width() + ":" + shift, "edge:copy-negative", "edge:fill-empty",
          "edge:arraycopy-up", "edge:arraycopy-down", "edge:arraycopy-range")) counts.put(bin, 1);
      return counts;
    }

    private String javaLiteral(int n) {
      return switch (element.descriptor()) {
        case "J" -> n + "L";
        case "B", "S", "C" -> "(" + element.java() + ")" + n;
        case "Z" -> n == 0 ? "false" : "true";
        default -> Integer.toString(n);
      };
    }

    private String kotlinLiteral(int n) {
      return switch (element.descriptor()) {
        case "J" -> n + "L";
        case "B", "S", "C" -> "(" + n + ").to" + element.kotlin() + "()";
        case "Z" -> n == 0 ? "false" : "true";
        default -> Integer.toString(n);
      };
    }

    String java(String base) {
      String t = element.java(), a = t + "[]", w = scalarJava(), b = bitsClass();
      String read = element.descriptor().equals("Z") ? "(TABLE[i] ? 1L : 0L)" : "TABLE[i]";
      String gridRead = element.descriptor().equals("Z") ? "(GRID[i][j] ? 1L : 0L)" : "GRID[i][j]";
      String extra = "  public static final " + a + " TABLE = {" + javaLiteral(initial) + ", " + javaLiteral(0) + ", " + javaLiteral(1) + "};\n"
          + "  public static final " + t + "[][] GRID = {{" + javaLiteral(1) + "}, {}, {" + javaLiteral(initial) + ", " + javaLiteral(0) + "}};\n"
          + "  public static long tableSum() { long s = 0L; for (int i = 0; i < TABLE.length; i++) s += " + read + "; return s; }\n"
          + "  public static long gridSum() { long s = 0L; for (int i = 0; i < GRID.length; i++) for (int j = 0; j < GRID[i].length; j++) s += " + gridRead + "; return s; }\n"
          + "  public static " + w + " jdkMath(" + w + " x, " + w + " y) { return java.lang.Math.abs(x) + java.lang.Math.min(x, y) + java.lang.Math.max(x, y) + java.lang.Math.abs(" + min() + "); }\n"
          + "  public static int jdkBits(" + w + " x) { return " + b + ".numberOfLeadingZeros(x) + " + b + ".numberOfTrailingZeros(x) + " + b + ".bitCount(x) + " + b + ".numberOfLeadingZeros(" + zero() + "); }\n"
          + "  public static " + w + " jdkRotate(" + w + " x, int n) { return " + b + ".rotateLeft(x, n) ^ " + b + ".rotateRight(x, " + shift + "); }\n"
          + "  public static " + a + " jdkCopy(" + a + " a, " + t + " v, int n) { java.util.Arrays.fill(a, v); return java.util.Arrays.copyOf(a, n); }\n"
          + "  public static " + a + " jdkCopyNegative(" + a + " a) { return java.util.Arrays.copyOf(a, -1); }\n"
          + "  public static " + a + " jdkFillEmpty(" + t + " v) { " + a + " a = new " + t + "[0]; java.util.Arrays.fill(a, v); return a; }\n"
          + "  public static void jdkMoveUp(" + a + " a) { java.lang.System.arraycopy(a, 0, a, 1, 3); }\n"
          + "  public static void jdkMoveDown(" + a + " a) { java.lang.System.arraycopy(a, 1, a, 0, 3); }\n"
          + "  public static void jdkMoveBad(" + a + " a) { java.lang.System.arraycopy(a, -1, a, 0, 1); }\n";
      int end = base.lastIndexOf('}');
      return header("javac, ecj") + base.substring(0, end) + extra + base.substring(end);
    }

    private String header(String compilers) {
      return "// achates-fixture\n// source: tricky-source\n// feature: " + owner
          + "\n// compilers: " + compilers
          + "\n// milestone: M5\n// verdict: ACCEPT\n// evidence: diff+monitor\n// covers: corner:negative-array-size\n"
          + "// method: jdkCopy(" + arrayDescriptor() + element.descriptor() + "I)" + arrayDescriptor()
          + "\n// bound: #2 in -3..40\n\n";
    }

    String kotlin(String base) {
      String t = element.kotlin(), a = element.array(), w = scalarKotlin(), b = bitsClass(), f = element.factory();
      String conversion = element.descriptor().equals("C") ? ".code.toLong()" : ".toLong()";
      String read = element.descriptor().equals("Z") ? "(if (TABLE[i]) 1L else 0L)" : "TABLE[i]" + conversion;
      String gridRead = element.descriptor().equals("Z") ? "(if (GRID[i][j]) 1L else 0L)" : "GRID[i][j]" + conversion;
      return header("kotlinc") + base + "\n@JvmField val TABLE: " + a + " = " + f + "(" + kotlinLiteral(initial) + ", " + kotlinLiteral(0) + ", " + kotlinLiteral(1) + ")\n"
          + "@JvmField val GRID: Array<" + a + "> = arrayOf(" + f + "(" + kotlinLiteral(1) + "), " + f + "(), " + f + "(" + kotlinLiteral(initial) + ", " + kotlinLiteral(0) + "))\n"
          + "fun tableSum(): Long { var s = 0L; var i = 0; while (i < TABLE.size) { s += " + read + "; i++ }; return s }\n"
          + "fun gridSum(): Long { var s = 0L; var i = 0; while (i < GRID.size) { var j = 0; while (j < GRID[i].size) { s += " + gridRead + "; j++ }; i++ }; return s }\n"
          + "fun jdkMath(x: " + w + ", y: " + w + "): " + w + " = java.lang.Math.abs(x) + java.lang.Math.min(x, y) + java.lang.Math.max(x, y) + java.lang.Math.abs(" + min() + ")\n"
          + "fun jdkBits(x: " + w + "): Int = " + b + ".numberOfLeadingZeros(x) + " + b + ".numberOfTrailingZeros(x) + " + b + ".bitCount(x) + " + b + ".numberOfLeadingZeros(" + zero() + ")\n"
          + "fun jdkRotate(x: " + w + ", n: Int): " + w + " = " + b + ".rotateLeft(x, n) xor " + b + ".rotateRight(x, " + shift + ")\n"
          + "fun jdkCopy(a: " + a + ", v: " + t + ", n: Int): " + a + " { java.util.Arrays.fill(a, v); return java.util.Arrays.copyOf(a, n) }\n"
          + "fun jdkCopyNegative(a: " + a + "): " + a + " = java.util.Arrays.copyOf(a, -1)\n"
          + "fun jdkFillEmpty(v: " + t + "): " + a + " { val a = " + a + "(0); java.util.Arrays.fill(a, v); return a }\n"
          + "fun jdkMoveUp(a: " + a + ") { java.lang.System.arraycopy(a, 0, a, 1, 3) }\n"
          + "fun jdkMoveDown(a: " + a + ") { java.lang.System.arraycopy(a, 1, a, 0, 3) }\n"
          + "fun jdkMoveBad(a: " + a + ") { java.lang.System.arraycopy(a, -1, a, 0, 1) }\n";
    }
  }

  static Extras extras(long seed, int index, String owner) {
    // Modular arithmetic before addition keeps the schedule stable even for the extreme long seeds.
    Element element = ELEMENTS.get((Math.floorMod(seed, ELEMENTS.size()) + index) % ELEMENTS.size());
    boolean wide = (Math.floorMod(seed, 2) + index) % 2 != 0;
    int shift = SHIFTS.get((Math.floorMod(seed, SHIFTS.size()) + index / 2) % SHIFTS.size());
    int initial = Rng.forStream(seed, "jdk5:" + index).nextInt(255) - 127;
    return new Extras(owner, element, wide, shift, initial);
  }
}
