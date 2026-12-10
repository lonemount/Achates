package achates.gen;

import achates.verify.Rng;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/** Kotlin M6 recipes, with Java twins wherever Java can express the same operation. */
final class M6Programs {
  private M6Programs() {}

  static final List<String> BINS =
      List.of(
          "kotlin:nullable-parameter",
          "kotlin:nullable-return",
          "kotlin:elvis",
          "kotlin:bang-bang",
          "kotlin:safe-call",
          "kotlin:let",
          "kotlin:unsigned-arithmetic:I",
          "kotlin:unsigned-division:I",
          "kotlin:unsigned-remainder:I",
          "kotlin:unsigned-comparison:I",
          "kotlin:unsigned-conversion:I",
          "kotlin:unsigned-arithmetic:J",
          "kotlin:unsigned-division:J",
          "kotlin:unsigned-remainder:J",
          "kotlin:unsigned-comparison:J",
          "kotlin:unsigned-conversion:J",
          "kotlin:data-class",
          "kotlin:data-copy",
          "kotlin:data-component",
          "kotlin:default-argument",
          "kotlin:companion-const",
          "kotlin:companion-val",
          "kotlin:sealed-if-is",
          "kotlin:sealed-when-no-subject");

  record Extras(String owner, int fallback, int step, int bias) {
    String data() {
      return owner + "Data";
    }

    String constants() {
      return owner + "Constants";
    }

    String shape() {
      return owner + "Shape";
    }

    String point() {
      return owner + "Point";
    }

    String pair() {
      return owner + "Pair";
    }

    String empty() {
      return owner + "Empty";
    }

    /** The node conditional's three arms in kotlinc's form: javac and ECJ then write checkcast after each constructor. */
    String nodes() {
      return "k > 0 ? (" + shape() + ") (Object) new " + point() + "(k) : k < 0 ? (" + shape() + ") (Object) new " + pair()
          + "(k, -k) : (" + shape() + ") (Object) new " + empty() + "()";
    }

    List<Generator.MethodInfo> methods() {
      var out = new ArrayList<Generator.MethodInfo>();
      method(out, owner, "nullableSafe([I)I", "kotlin:safe-call");
      method(out, owner, "nullableLet([I)I", "kotlin:let");
      method(out, owner, "nullableBang([I)I", "kotlin:bang-bang");
      method(out, owner, "nullableReturn([IZ)[I", "kotlin:nullable-return", "kotlin");
      method(out, owner, "uintArithmetic(II)I", "kotlin:unsigned-arithmetic:I");
      method(out, owner, "uintDivide(II)I", "kotlin:unsigned-division:I");
      method(out, owner, "uintRemainder(II)I", "kotlin:unsigned-remainder:I");
      method(out, owner, "uintCompare(II)I", "kotlin:unsigned-comparison:I");
      method(out, owner, "uintConvert(I)J", "kotlin:unsigned-conversion:I");
      method(out, owner, "ulongArithmetic(JJ)J", "kotlin:unsigned-arithmetic:J");
      method(out, owner, "ulongDivide(JJ)J", "kotlin:unsigned-division:J");
      method(out, owner, "ulongRemainder(JJ)J", "kotlin:unsigned-remainder:J");
      method(out, owner, "ulongCompare(JJ)I", "kotlin:unsigned-comparison:J");
      method(out, owner, "ulongConvert(J)I", "kotlin:unsigned-conversion:J");
      method(out, owner, "defaultValue(II)I", "kotlin:default-argument");
      method(out, owner, "defaultValue(I)I", "kotlin:default-argument");
      method(out, owner, "useDefault(I)I", "kotlin:default-argument");
      method(out, owner, "companionValue(I)I", "kotlin:companion-val");
      method(out, owner, "makeData(I)Lgen/" + data() + ";", "kotlin:data-class");
      method(out, owner, "dataCopy(Lgen/" + data() + ";I)Lgen/" + data() + ";", "kotlin:data-copy");
      method(out, owner, "dataComponents(Lgen/" + data() + ";)I", "kotlin:data-component");
      method(out, owner, "sealedIf(I)I", "kotlin:sealed-if-is");
      method(out, owner, "sealedWhen(I)I", "kotlin:sealed-when-no-subject");
      method(out, data(), "<init>(II)V", "kotlin:data-class");
      method(out, data(), "component1()I", "kotlin:data-component");
      method(out, data(), "component2()I", "kotlin:data-component");
      method(out, data(), "copy(II)Lgen/" + data() + ";", "kotlin:data-copy");
      method(out, point(), "<init>(I)V", "kotlin:sealed-if-is");
      method(out, pair(), "<init>(II)V", "kotlin:sealed-when-no-subject");
      method(out, empty(), "<init>()V", "kotlin:sealed-when-no-subject");
      return List.copyOf(out);
    }

    /** The entries present in the requested source language; {@code both} retains the Kotlin-only nullable return. */
    List<Generator.MethodInfo> methods(String lang) {
      return methods().stream()
          .filter(method -> method.lang() == null || !lang.equals("java"))
          .toList();
    }

    private static void method(
        List<Generator.MethodInfo> out, String cls, String signature, String focus) {
      out.add(new Generator.MethodInfo("gen." + cls + "#" + signature, focus));
    }

    private static void method(
        List<Generator.MethodInfo> out, String cls, String signature, String focus, String lang) {
      out.add(new Generator.MethodInfo("gen." + cls + "#" + signature, focus, lang));
    }

    Map<String, Integer> counts() {
      var counts = new LinkedHashMap<String, Integer>();
      counts.put("kotlin:nullable-parameter", 4);
      counts.put("kotlin:nullable-return", 1);
      counts.put("kotlin:elvis", 2);
      counts.put("kotlin:bang-bang", 1);
      counts.put("kotlin:safe-call", 2);
      counts.put("kotlin:let", 1);
      counts.put("kotlin:unsigned-arithmetic:I", 3);
      counts.put("kotlin:unsigned-division:I", 1);
      counts.put("kotlin:unsigned-remainder:I", 1);
      counts.put("kotlin:unsigned-comparison:I", 2);
      counts.put("kotlin:unsigned-conversion:I", 2);
      counts.put("kotlin:unsigned-arithmetic:J", 3);
      counts.put("kotlin:unsigned-division:J", 1);
      counts.put("kotlin:unsigned-remainder:J", 1);
      counts.put("kotlin:unsigned-comparison:J", 2);
      counts.put("kotlin:unsigned-conversion:J", 3);
      counts.put("kotlin:data-class", 1);
      counts.put("kotlin:data-copy", 1);
      counts.put("kotlin:data-component", 2);
      counts.put("kotlin:default-argument", 2);
      counts.put("kotlin:companion-const", 1);
      counts.put("kotlin:companion-val", 1);
      counts.put("kotlin:sealed-if-is", 2);
      counts.put("kotlin:sealed-when-no-subject", 1);
      return counts;
    }

    String java(String base) {
      String source = milestone(base);
      int end = source.indexOf("\n}\n\n");
      if (end < 0) {
        throw new IllegalStateException("m6 Java base has no outer-class end: " + owner);
      }
      String methods =
          "\n  public static int nullableSafe(int[] a) { return a == null ? "
              + fallback
              + " : a.length; }\n"
              + "  public static int nullableLet(int[] a) { return a == null ? "
              + fallback
              + " : a.length + (a.length == 0 ? 0 : a[0]); }\n"
              + "  public static int nullableBang(int[] a) { return a.length; }\n"
              + "  public static int uintArithmetic(int x, int y) { return (x + y) * (y - 1); }\n"
              + "  public static int uintDivide(int x, int y) { return java.lang.Integer.divideUnsigned(x, y); }\n"
              + "  public static int uintRemainder(int x, int y) { return java.lang.Integer.remainderUnsigned(x, y); }\n"
              + "  public static int uintCompare(int x, int y) { return java.lang.Integer.compareUnsigned(x, y); }\n"
              + "  public static long uintConvert(int x) { return java.lang.Integer.toUnsignedLong(x); }\n"
              + "  public static long ulongArithmetic(long x, long y) { return (x + y) * (y - 1L); }\n"
              + "  public static long ulongDivide(long x, long y) { return java.lang.Long.divideUnsigned(x, y); }\n"
              + "  public static long ulongRemainder(long x, long y) { return java.lang.Long.remainderUnsigned(x, y); }\n"
              + "  public static int ulongCompare(long x, long y) { return java.lang.Long.compareUnsigned(x, y); }\n"
              + "  public static int ulongConvert(long x) { return (int)x; }\n"
              + "  public static int defaultValue(int x, int y) { return x + y; }\n"
              + "  public static int defaultValue(int x) { return defaultValue(x, "
              + fallback
              + "); }\n"
              + "  public static int useDefault(int x) { return defaultValue(x); }\n"
              + "  public static int companionValue(int x) { return x + "
              + constants()
              + ".STEP + "
              + constants()
              + ".BIAS; }\n"
              + "  public static "
              + data()
              + " makeData(int x) { return new "
              + data()
              + "(x); }\n"
              + "  public static "
              + data()
              + " dataCopy("
              + data()
              + " d, int dx) { return d.copy(d.x() + dx, d.y()); }\n"
              + "  public static int dataComponents("
              + data()
              + " d) { return d.component1() + d.component2(); }\n"
              + "  public static int sealedIf(int k) { "
              + shape()
              + " x = "
              + nodes()
              + "; if (x instanceof "
              + point()
              + " p) return k; "
              + "if (x instanceof "
              + pair()
              + " q) return -k; return 0; }\n"
              + "  public static int sealedWhen(int k) { "
              + shape()
              + " x = "
              + nodes()
              + "; if (x instanceof "
              + point()
              + " p && k >= 0) return k; if (x instanceof "
              + point()
              + " p) return -k; if (x instanceof "
              + pair()
              + " q) return k + k; if (x instanceof "
              + empty()
              + ") return 0; return -1; }\n";
      String classes =
          "record "
              + data()
              + "(int x, int y) {\n"
              + "  "
              + data()
              + "(int x) { this(x, "
              + fallback
              + "); }\n"
              + "  int component1() { return x; }\n"
              + "  int component2() { return y; }\n"
              + "  "
              + data()
              + " copy(int x, int y) { return new "
              + data()
              + "(x, y); }\n"
              + "  static "
              + data()
              + " gen(int seed) { return new "
              + data()
              + "(seed - 3, seed * 5); }\n"
              + "}\n\n"
              + "final class "
              + constants()
              + " {\n"
              + "  static final int STEP = "
              + step
              + ";\n"
              + "  static final int BIAS = "
              + bias
              + ";\n"
              + "  private "
              + constants()
              + "() {}\n"
              + "}\n\n"
              + "sealed abstract class "
              + shape()
              + " permits "
              + point()
              + ", "
              + pair()
              + ", "
              + empty()
              + " {}\n"
              + "final class "
              + point()
              + " extends "
              + shape()
              + " { private final int value; "
              + point()
              + "(int value) { this.value = value; } int value() { return value; } }\n"
              + "final class "
              + pair()
              + " extends "
              + shape()
              + " { private final int left; private final int right; "
              + pair()
              + "(int left, int right) { this.left = left; this.right = right; } int left() { return left; } int right() { return right; } }\n"
              + "final class "
              + empty()
              + " extends "
              + shape()
              + " {}\n";
      return source.substring(0, end) + methods + source.substring(end) + "\n" + classes;
    }

    String kotlin(String base) {
      return milestone(base)
          + "\nfun nullableSafe(a: IntArray?): Int = a?.size ?: "
          + fallback
          + "\n"
          + "fun nullableLet(a: IntArray?): Int = a?.let { it.size + (if (it.size == 0) 0 else it[0]) } ?: "
          + fallback
          + "\n"
          + "fun nullableBang(a: IntArray?): Int = a!!.size\n"
          + "fun nullableReturn(a: IntArray?, keep: Boolean): IntArray? = if (keep && a != null) java.util.Arrays.copyOf(a, a.size) else null\n"
          + "@kotlin.jvm.JvmName(\"uintArithmetic\") fun uintArithmetic(x: UInt, y: UInt): UInt = (x + y) * (y - 1u)\n"
          + "@kotlin.jvm.JvmName(\"uintDivide\") fun uintDivide(x: UInt, y: UInt): UInt = x / y\n"
          + "@kotlin.jvm.JvmName(\"uintRemainder\") fun uintRemainder(x: UInt, y: UInt): UInt = x % y\n"
          + "@kotlin.jvm.JvmName(\"uintCompare\") fun uintCompare(x: UInt, y: UInt): Int = if (x < y) -1 else if (x > y) 1 else 0\n"
          + "@kotlin.jvm.JvmName(\"uintConvert\") fun uintConvert(x: Int): Long = x.toUInt().toLong()\n"
          + "@kotlin.jvm.JvmName(\"ulongArithmetic\") fun ulongArithmetic(x: ULong, y: ULong): ULong = (x + y) * (y - 1uL)\n"
          + "@kotlin.jvm.JvmName(\"ulongDivide\") fun ulongDivide(x: ULong, y: ULong): ULong = x / y\n"
          + "@kotlin.jvm.JvmName(\"ulongRemainder\") fun ulongRemainder(x: ULong, y: ULong): ULong = x % y\n"
          + "@kotlin.jvm.JvmName(\"ulongCompare\") fun ulongCompare(x: ULong, y: ULong): Int = if (x < y) -1 else if (x > y) 1 else 0\n"
          + "@kotlin.jvm.JvmName(\"ulongConvert\") fun ulongConvert(x: Long): Int = x.toULong().toUInt().toInt()\n"
          + "@kotlin.jvm.JvmOverloads fun defaultValue(x: Int, y: Int = "
          + fallback
          + "): Int = x + y\n"
          + "fun useDefault(x: Int): Int = defaultValue(x)\n"
          + "fun companionValue(x: Int): Int = x + "
          + constants()
          + ".STEP + "
          + constants()
          + ".BIAS\n"
          + "fun makeData(x: Int): "
          + data()
          + " = "
          + data()
          + "(x)\n"
          + "fun dataCopy(d: "
          + data()
          + ", dx: Int): "
          + data()
          + " = d.copy(x = d.x + dx)\n"
          + "fun dataComponents(d: "
          + data()
          + "): Int = d.component1() + d.component2()\n"
          + "fun sealedIf(k: Int): Int { val x: "
          + shape()
          + " = if (k > 0) "
          + point()
          + "(k) else if (k < 0) "
          + pair()
          + "(k, -k) else "
          + empty()
          + "(); if (x is "
          + point()
          + ") { val p: "
          + point()
          + " = x; return k }; if (x is "
          + pair()
          + ") { val q: "
          + pair()
          + " = x; return -k }; return 0 }\n"
          + "fun sealedWhen(k: Int): Int { val x: "
          + shape()
          + " = if (k > 0) "
          + point()
          + "(k) else if (k < 0) "
          + pair()
          + "(k, -k) else "
          + empty()
          + "(); return when { x is "
          + point()
          + " && k >= 0 -> { val p: "
          + point()
          + " = x; k }; x is "
          + point()
          + " -> { val p: "
          + point()
          + " = x; -k }; x is "
          + pair()
          + " -> { val q: "
          + pair()
          + " = x; k + k }; x is "
          + empty()
          + " -> 0; else -> -1 } }\n\n"
          + "data class "
          + data()
          + "(val x: Int, val y: Int = "
          + fallback
          + ") {\n  companion object {\n    @JvmStatic fun gen(seed: Int): "
          + data()
          + " = "
          + data()
          + "(seed - 3, seed * 5)\n  }\n}\n\n"
          + "class "
          + constants()
          + " { companion object { const val STEP: Int = "
          + step
          + "; @JvmField val BIAS: Int = "
          + bias
          + " } }\n\n"
          + "sealed class "
          + shape()
          + "\n"
          + "class "
          + point()
          + "(val value: Int) : "
          + shape()
          + "()\n"
          + "class "
          + pair()
          + "(val left: Int, val right: Int) : "
          + shape()
          + "()\n"
          + "class "
          + empty()
          + " : "
          + shape()
          + "()\n";
    }

    private static String milestone(String source) {
      String marker = "// milestone: M5";
      int at = source.indexOf(marker);
      if (at < 0) {
        throw new IllegalStateException("m6 base has no M5 source header");
      }
      return source.substring(0, at) + "// milestone: M6" + source.substring(at + marker.length());
    }
  }

  static Extras extras(long seed, int index, String owner) {
    Rng rng = Rng.forStream(seed, "kotlin6:" + index);
    return new Extras(owner, rng.nextInt(31) - 15, rng.nextInt(7) + 1, rng.nextInt(31) - 15);
  }
}
