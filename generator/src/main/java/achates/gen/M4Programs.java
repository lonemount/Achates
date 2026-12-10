package achates.gen;

import achates.verify.Rng;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/** Finite object recipes, added to the bounded m3 tree. No inheritance or unbounded work. */
final class M4Programs {
  private M4Programs() {}

  static final List<String> BINS = List.of("object:final", "object:leaf", "object:value",
      "object:fields", "object:constructor", "object:instance-method", "call:instance",
      "call:static", "call:array", "call:narrow", "call:void", "call:object");

  /** Each program owns one additional class. One in four is a leaf, one in four a value. */
  record Objects(String owner, boolean leaf, boolean value, int initial, long wide) {
    String name() { return owner + "Obj"; }
    String descriptor() { return "Lgen/" + name() + ";"; }

    List<Generator.MethodInfo> methods() {
      List<Generator.MethodInfo> out = new ArrayList<>();
      method(out, name(), "<init>()V", "object:constructor");
      method(out, name(), "read()J", "object:instance-method");
      method(out, owner, "make()" + descriptor(), "call:object");
      method(out, owner, "use(I)J", "call:instance");
      if (!value) {
        method(out, name(), "bump(BSCZ)V", "call:narrow");
        method(out, name(), "touch([I)V", "call:array");
        method(out, owner, "relay([I)V", "call:static");
        method(out, owner, "narrow(BSCZ)B", "call:narrow");
        method(out, owner, "fresh(I)[I", "call:array");
        method(out, name(), "copy(I)[I", "call:array");
      }
      return List.copyOf(out);
    }

    private static void method(List<Generator.MethodInfo> out, String cls, String signature, String focus) {
      // Conservative envelope for these straight-line recipes, including Kotlin temporaries and receiver.
      // Tests compare it with actual bytecode under all three compilers.
      if (!MethodSize.fits(new MethodSize.Parts(100, 5, 10))) {
        throw new IllegalStateException("m4 method exceeds MethodSize: " + signature);
      }
      out.add(new Generator.MethodInfo("gen." + cls + "#" + signature, focus));
    }

    Map<String, Integer> counts() {
      var out = new java.util.LinkedHashMap<String, Integer>();
      for (String bin : BINS) out.put(bin, 0);
      out.put(leaf ? "object:leaf" : "object:final", 1);
      out.put("object:value", value ? 1 : 0);
      out.put("object:fields", 2);
      out.put("object:constructor", 1);
      out.put("object:instance-method", value ? 1 : 4);
      out.put("call:instance", value ? 1 : 2);
      out.put("call:object", 1);
      out.put("call:static", value ? 1 : 4);
      if (!value) {
        out.put("call:array", 2);
        out.put("call:narrow", 2);
        out.put("call:void", 2);
      }
      return out;
    }

    String java(String base) {
      String extra = "  public static " + name() + " make() { return new " + name() + "(); }\n"
          + "  public static long use(int x) { " + name() + " o = make(); "
          + (value ? "" : "o.bump((byte)x, (short)x, (char)x, x == 0); ")
          + "return o.read() + x; }\n"
          + (value ? "" : "  public static void relay(int[] a) { a[0] = a[0] + 1; }\n"
              + "  public static byte narrow(byte b, short s, char c, boolean z) { return (byte)(b + s + c + (z ? 1 : 0)); }\n"
              + "  public static int[] fresh(int x) { return new int[(x & 7) + 1]; }\n");
      int end = base.lastIndexOf('}');
      return base.substring(0, end) + extra + "}\n\n"
          + (leaf ? "" : "final ") + "class " + name() + " {\n"
          + "  public " + (value ? "final " : "") + "int n;\n"
          + "  public " + (value ? "final " : "") + "long w;\n"
          + "  public " + name() + "() { n = " + initial + "; w = " + wide + "L; }\n"
          + "  public long read() { return n + w; }\n"
          + (value ? "" : "  public void bump(byte b, short s, char c, boolean z) { n = n + " + owner + ".narrow(b, s, c, z); }\n"
              + "  public void touch(int[] a) { a[0] = a[0] + n; " + owner + ".relay(a); }\n"
              + "  public int[] copy(int x) { return " + owner + ".fresh(x); }\n")
          + "}\n";
    }

    String kotlin(String base) {
      String open = leaf ? "open " : "";
      return base + "\nfun make(): " + name() + " = " + name() + "()\n"
          + "fun use(x: Int): Long { val o = make(); "
          + (value ? "" : "o.bump(x.toByte(), x.toShort(), x.toChar(), x == 0); ")
          + "return o.read() + x.toLong() }\n"
          + (value ? "" : "fun relay(a: IntArray) { a[0] = a[0] + 1 }\n"
              + "fun narrow(b: Byte, s: Short, c: Char, z: Boolean): Byte = (b.toInt() + s.toInt() + c.code + (if (z) 1 else 0)).toByte()\n"
              + "fun fresh(x: Int): IntArray = IntArray((x and 7) + 1)\n")
          + open + "class " + name() + " {\n"
          + "  @JvmField " + (value ? "val" : "var") + " n: Int = " + initial + "\n"
          + "  @JvmField " + (value ? "val" : "var") + " w: Long = " + wide + "L\n"
          + "  " + open + "fun read(): Long = n.toLong() + w\n"
          + (value ? "" : "  " + open + "fun bump(b: Byte, s: Short, c: Char, z: Boolean) { n = n + narrow(b, s, c, z) }\n"
              + "  " + open + "fun touch(a: IntArray) { a[0] = a[0] + n; relay(a) }\n"
              + "  " + open + "fun copy(x: Int): IntArray = fresh(x)\n")
          + "}\n";
    }
  }

  static Objects objects(long seed, int index, String owner) {
    Rng rng = Rng.forStream(seed, "objects4:" + index);
    int kind = Math.floorMod(Math.floorMod(seed, 4) + index, 4);
    return new Objects(owner, kind == 0, kind == 1, rng.nextInt(2001) - 1000, rng.nextInt(2001) - 1000L);
  }
}
